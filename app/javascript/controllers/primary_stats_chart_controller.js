import { Controller } from "@hotwired/stimulus"
import Chart from "chart.js/auto"

// Register all built-in elements/controls so Chart works when loaded via importmap
Chart.register(...registerables)

export default class extends Controller {
  static values = {
    labels: Array,
    data: Array
  }
  
  connect() {
    console.log("Primary stats connected!")
    console.log("Chart.js available?", typeof Chart !== "undefined")

    // Get the 2D drawing context from the canvas
    const ctx = this.element.querySelector('canvas').getContext('2d')

    // Use labels from Rails, or fallback to defaults
    const labels = this.hasLabelsValue 
      ? this.labelsValue 
      : ['Strength', 'Coordination', 'Health', 'Intellect', 'Reason', 'Creativity', 'Beauty', 'Influence']
    
    const data = {
      labels: labels,
      datasets: [{
        axis: 'y',
        label: 'Stats',
        data: this.hasDataValue ? this.dataValue : [10, 10, 10, 10, 10, 10, 10, 10],
        fill: false,
        backgroundColor: [
          'rgba(255, 99, 132, 0.2)',
          'rgba(255, 99, 132, 0.2)',
          'rgba(255, 99, 132, 0.2)',
          'rgba(54, 162, 235, 0.2)',
          'rgba(54, 162, 235, 0.2)',
          'rgba(54, 162, 235, 0.2)',
          'rgba(75, 192, 192, 0.2)',
          'rgba(75, 192, 192, 0.2)'
        ],
        borderColor: [
          'rgb(255, 99, 132)',
          'rgb(255, 99, 132)',
          'rgb(255, 99, 132)',
          'rgb(54, 162, 235)',
          'rgb(54, 162, 235)',
          'rgb(54, 162, 235)',
          'rgb(75, 192, 192)',
          'rgb(75, 192, 192)'
        ],
        borderWidth: 2
      }]
    }

    const config = {
      type: 'bar',
      data: data,
      options: {
        indexAxis: 'y',
        scales: {
          x: { 
            beginAtZero: true,
            max: 20 // todo: Check with Khat to make sure that max is 20 for PCs
          }
        },
        plugins: {
          legend: {
            display: false
          },
          tooltip: {
            enabled: false
          }
        }
      }
    }

    // Create the chart instance
    new Chart(ctx, config)
    
    console.log("Chart created!")
  }
}