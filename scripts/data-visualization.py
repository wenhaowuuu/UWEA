#!/usr/bin/env python3
"""
Urban Walkability Economics Data Visualization
Generates charts and graphs for the analysis
"""

import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
import json
import numpy as np
from pathlib import Path

def setup_plot_style():
    """Configure matplotlib for publication-ready plots"""
    plt.style.use('default')
    sns.set_palette("husl")
    plt.rcParams['figure.facecolor'] = 'white'
    plt.rcParams['axes.facecolor'] = 'white'
    
def load_data():
    """Load all data files"""
    cost_df = pd.read_csv('data/cost-of-living-comparison.csv')
    
    with open('data/walkability-scores.json', 'r') as f:
        walkability_data = json.load(f)
    
    transport_df = pd.read_csv('data/transport-costs.csv')
    
    return cost_df, walkability_data, transport_df

def create_cost_comparison_chart(cost_df):
    """Create US vs Europe cost comparison visualization"""
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(15, 6))
    
    european_cities = cost_df[cost_df['Region'] == 'Europe']
    us_cities = cost_df[cost_df['Region'] == 'North America']
    
    x = np.arange(len(european_cities))
    width = 0.35
    
    ax1.bar(x - width/2, european_cities['Urban_Housing_Index'], width, 
            label='Urban', alpha=0.8, color='#2E86AB')
    ax1.bar(x + width/2, european_cities['Suburban_Housing_Index'], width,
            label='Suburban', alpha=0.8, color='#A23B72')
    
    ax1.set_title('Europe: Urban vs Suburban Housing Costs\n(Index: 100 = Average European City)', 
                  fontsize=12, fontweight='bold')
    ax1.set_xlabel('City')
    ax1.set_ylabel('Housing Cost Index')
    ax1.set_xticks(x)
    ax1.set_xticklabels(european_cities['City'], rotation=45)
    ax1.legend()
    ax1.grid(axis='y', alpha=0.3)
    
    x2 = np.arange(len(us_cities))
    ax2.bar(x2 - width/2, us_cities['Urban_Housing_Index'], width,
            label='Urban', alpha=0.8, color='#F18F01')
    ax2.bar(x2 + width/2, us_cities['Suburban_Housing_Index'], width,
            label='Suburban', alpha=0.8, color='#C73E1D')
    
    ax2.set_title('USA: Urban vs Suburban Housing Costs\n(Index: 100 = Average European City)', 
                  fontsize=12, fontweight='bold')
    ax2.set_xlabel('City')
    ax2.set_ylabel('Housing Cost Index')
    ax2.set_xticks(x2)
    ax2.set_xticklabels(us_cities['City'], rotation=45)
    ax2.legend()
    ax2.grid(axis='y', alpha=0.3)
    
    plt.tight_layout()
    plt.savefig('images/us-vs-europe-costs.png', dpi=300, bbox_inches='tight')
    plt.close()

def create_walkability_transport_scatter(cost_df):
    """Create scatter plot of walkability vs transport costs"""
    fig, ax = plt.subplots(figsize=(12, 8))
    
    european_data = cost_df[cost_df['Region'] == 'Europe']
    us_data = cost_df[cost_df['Region'] == 'North America']
    
    scatter_eu = ax.scatter(european_data['Walkability_Score'], 
                          european_data['Transport_Cost_Percent'],
                          s=100, alpha=0.7, c='#2E86AB', label='European Cities',
                          edgecolors='black', linewidth=1)
    
    scatter_us = ax.scatter(us_data['Walkability_Score'], 
                           us_data['Transport_Cost_Percent'],
                           s=100, alpha=0.7, c='#F18F01', label='US Cities',
                           edgecolors='black', linewidth=1)
    
    for idx, row in european_data.iterrows():
        ax.annotate(row['City'], (row['Walkability_Score'], row['Transport_Cost_Percent']),
                   xytext=(5, 5), textcoords='offset points', fontsize=9)
    
    for idx, row in us_data.iterrows():
        ax.annotate(row['City'], (row['Walkability_Score'], row['Transport_Cost_Percent']),
                   xytext=(5, 5), textcoords='offset points', fontsize=9)
    
    ax.set_xlabel('Walkability Score', fontsize=12, fontweight='bold')
    ax.set_ylabel('Transportation Costs (% of Income)', fontsize=12, fontweight='bold')
    ax.set_title('Walkability vs Transportation Costs\nHigher Walkability = Lower Transport Costs', 
                fontsize=14, fontweight='bold')
    ax.legend(fontsize=12)
    ax.grid(alpha=0.3)
    
    all_walk = cost_df['Walkability_Score']
    all_transport = cost_df['Transport_Cost_Percent']
    z = np.polyfit(all_walk, all_transport, 1)
    p = np.poly1d(z)
    ax.plot(all_walk, p(all_walk), "r--", alpha=0.8, linewidth=2)
    
    plt.tight_layout()
    plt.savefig('images/walkability-transport-correlation.png', dpi=300, bbox_inches='tight')
    plt.close()

def main():
    """Main function to generate all visualizations"""
    print("🎨 Generating data visualizations...")
    
    Path('images').mkdir(exist_ok=True)
    setup_plot_style()
    cost_df, walkability_data, transport_df = load_data()
    
    create_cost_comparison_chart(cost_df)
    print("✅ Created housing cost comparison chart")
    
    create_walkability_transport_scatter(cost_df)
    print("✅ Created walkability vs transport cost scatter plot")
    
    print("🎉 All visualizations generated successfully!")
    print("📁 Charts saved in ./images/ directory")

if __name__ == "__main__":
    main()
