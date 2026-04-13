import { useState } from "react";
import "./App.css";

interface PredictionResult {
  food: string;
  calories: number;
  confidence: number;
}

interface HistoryItem {
  id: string;
  food: string;
  calories: number;
  confidence: number;
  timestamp: string;
}

function App() {
  const [selectedFile, setSelectedFile] = useState<File | null>(null);
  const [preview, setPreview] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);
  const [result, setResult] = useState<PredictionResult | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [history, setHistory] = useState<HistoryItem[]>([]);

  const handleFileSelect = (event: React.ChangeEvent<HTMLInputElement>) => {
    const file = event.target.files?.[0];
    if (file) {
      setSelectedFile(file);
      setError(null);

      // Create preview
      const reader = new FileReader();
      reader.onloadend = () => {
        setPreview(reader.result as string);
      };
      reader.readAsDataURL(file);
    }
  };

  const handleUpload = async () => {
    if (!selectedFile) {
      setError("Please select an image first");
      return;
    }

    const formData = new FormData();
    formData.append("file", selectedFile);

    setLoading(true);
    setError(null);

    try {
      const response = await fetch("http://localhost:8000/predict", {
        method: "POST",
        body: formData,
      });

      if (!response.ok) {
        throw new Error("Failed to predict food");
      }

      const data = await response.json();
      setResult(data);

      // Add to history
      const newHistoryItem: HistoryItem = {
        id: Date.now().toString(),
        food: data.food,
        calories: data.calories,
        confidence: data.confidence,
        timestamp: new Date().toLocaleTimeString(),
      };
      setHistory([newHistoryItem, ...history.slice(0, 9)]); // Keep last 10
    } catch (err) {
      setError(
        `Error: ${err instanceof Error ? err.message : "Unknown error"}`,
      );
    } finally {
      setLoading(false);
    }
  };

  const handleReset = () => {
    setSelectedFile(null);
    setPreview(null);
    setResult(null);
    setError(null);
  };

  return (
    <div className="container">
      <header className="header">
        <h1>🍕 Food Calorie Estimator</h1>
        <p>Upload an image of food to estimate calories</p>
      </header>

      <main className="main-content">
        <div className="upload-section">
          <div className="upload-box">
            <label htmlFor="file-input" className="file-label">
              <div className="upload-icon">📷</div>
              <p>Click to select or drag image</p>
              <input
                id="file-input"
                type="file"
                accept="image/*"
                onChange={handleFileSelect}
                className="file-input"
              />
            </label>
          </div>

          {preview && (
            <div className="preview-section">
              <h3>Preview</h3>
              <img src={preview} alt="preview" className="preview-image" />
            </div>
          )}

          <div className="button-group">
            <button
              onClick={handleUpload}
              disabled={!selectedFile || loading}
              className="btn btn-primary"
            >
              {loading ? "🔄 Analyzing..." : "✨ Estimate Calories"}
            </button>
            {selectedFile && (
              <button onClick={handleReset} className="btn btn-secondary">
                Clear
              </button>
            )}
          </div>

          {error && <div className="error-message">{error}</div>}

          {result && (
            <div className="result-card">
              <h2>Results</h2>
              <div className="result-content">
                <div className="food-label">
                  <span className="label">Detected Food:</span>
                  <span className="value">{result.food.toUpperCase()}</span>
                </div>
                <div className="calories">
                  <span className="label">Estimated Calories:</span>
                  <span className="value">{result.calories} kcal</span>
                </div>
                <div className="confidence">
                  <span className="label">Confidence:</span>
                  <span className="value">
                    {(result.confidence * 100).toFixed(1)}%
                  </span>
                </div>
              </div>
              <p className="disclaimer">
                * Calorie estimates are based on average portions. Actual values
                may vary.
              </p>
            </div>
          )}
        </div>

        {history.length > 0 && (
          <aside className="history-section">
            <h3>📋 Recent Predictions</h3>
            <div className="history-list">
              {history.map((item) => (
                <div key={item.id} className="history-item">
                  <div className="history-food">{item.food}</div>
                  <div className="history-meta">
                    <span>{item.calories} kcal</span>
                    <span className="history-time">{item.timestamp}</span>
                  </div>
                </div>
              ))}
            </div>
          </aside>
        )}
      </main>
    </div>
  );
}

export default App;
