import React, { useEffect, useState } from 'react';
import {
  Chart as ChartJS,
  ArcElement,
  Tooltip,
  Legend,
  BarElement,
  CategoryScale,
  LinearScale,
} from 'chart.js';
import { Doughnut, Bar } from 'react-chartjs-2';

ChartJS.register(ArcElement, Tooltip, Legend, BarElement, CategoryScale, LinearScale);

export default function StoreCatsOutput() {
  const [chartData, setChartData] = useState(null);
  const [isLoading, setIsLoading] = useState(true);

  useEffect(() => {
    fetch('http://127.0.0.1:3001/api/getTPC')
      .then((res) => res.json())
      .then((data) => {
        setChartData(data);
        setIsLoading(false);
      });
  }, []);

  if (isLoading) return <p>Chargement...</p>;

  return (
    <div style={{ display: 'flex', justifyContent: 'space-between' }}>
      <div style={{ width: '48%' }}>
        <h4>Transactions par catégorie (camembert)</h4>
        <Doughnut
          data={chartData}
          options={{
            plugins: {
              legend: {
                position: 'bottom',
                labels: {
                  color: '#000',
                },
              },
              tooltip: {
                callbacks: {
                  label: function (tooltipItem) {
                    const value = tooltipItem.raw;
                    const total = tooltipItem.chart._metasets[tooltipItem.datasetIndex].total;
                    const percent = ((value / total) * 100).toFixed(2) + '%';
                    return `${tooltipItem.label}: ${value} (${percent})`;
                  },
                },
              },
            },
          }}
        />
      </div>

      <div style={{ width: '48%' }}>
        <h4>Transactions par catégorie (barres)</h4>
        <Bar
          data={chartData}
          options={{
            responsive: true,
            plugins: {
              legend: { display: false },
              tooltip: {
                callbacks: {
                  label: function (tooltipItem) {
                    return `${tooltipItem.dataset.label}: ${tooltipItem.raw}`;
                  },
                },
              },
            },
            scales: {
              y: {
                beginAtZero: true,
              },
            },
          }}
        />
      </div>
    </div>
  );
}
