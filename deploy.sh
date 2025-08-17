#!/bin/bash

echo "🚀 Pushing to GitHub and setting up GitHub Pages..."

# Step 1: Push to GitHub
echo "📤 Step 1: Pushing repository to GitHub"
echo "Replace 'yourusername' with your actual GitHub username:"
read -p "Enter your GitHub username: " username

# Add remote origin
git remote add origin https://github.com/$username/urban-walkability-economics.git

# Push to GitHub
git branch -M main
git push -u origin main

echo "✅ Repository pushed to: https://github.com/$username/urban-walkability-economics"

# Step 2: Create index.html for GitHub Pages
echo ""
echo "📄 Step 2: Creating index.html for GitHub Pages"

cat > index.html << 'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>The Economic Paradox of American Urban Living</title>
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Helvetica Neue', Arial, sans-serif;
            line-height: 1.6;
            color: #333;
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            background-color: #f8f9fa;
        }
        .container {
            background-color: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h1 {
            color: #2c3e50;
            border-bottom: 3px solid #3498db;
            padding-bottom: 10px;
        }
        h2 {
            color: #34495e;
            margin-top: 30px;
        }
        h3 {
            color: #2980b9;
        }
        .highlight {
            background-color: #e8f4f8;
            padding: 20px;
            border-left: 5px solid #3498db;
            margin: 20px 0;
        }
        table {
            border-collapse: collapse;
            width: 100%;
            margin: 20px 0;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }
        th {
            background-color: #3498db;
            color: white;
        }
        .btn {
            display: inline-block;
            padding: 12px 24px;
            background-color: #3498db;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin: 10px 5px;
            transition: background-color 0.3s;
        }
        .btn:hover {
            background-color: #2980b9;
        }
        .nav {
            background-color: #2c3e50;
            padding: 15px;
            margin: -40px -40px 40px -40px;
            border-radius: 10px 10px 0 0;
        }
        .nav a {
            color: white;
            text-decoration: none;
            margin-right: 20px;
            font-weight: 500;
        }
        .nav a:hover {
            color: #3498db;
        }
        .footer {
            text-align: center;
            margin-top: 40px;
            padding: 20px;
            border-top: 1px solid #eee;
            color: #666;
        }
        .chart-placeholder {
            background-color: #ecf0f1;
            padding: 40px;
            text-align: center;
            border-radius: 5px;
            margin: 20px 0;
            border: 2px dashed #bdc3c7;
        }
    </style>
</head>
<body>
    <div class="container">
        <nav class="nav">
            <a href="#overview">Overview</a>
            <a href="#data">Data</a>
            <a href="#analysis">Analysis</a>
            <a href="https://github.com/YOURUSERNAME/urban-walkability-economics" target="_blank">GitHub Repo</a>
        </nav>

        <h1>🏙️ The Economic Paradox: Why Americans Can't Afford to Live Car-Free</h1>
        
        <div class="highlight">
            <strong>Key Finding:</strong> European cities demonstrate that dense, walkable neighborhoods can be both economically advantageous and environmentally sustainable, while American urban policy has created the opposite effect.
        </div>

        <section id="overview">
            <h2>📊 Executive Summary</h2>
            <p>The American dream of walkable, urban living has become economically unattainable for most citizens, creating a stark contrast with European cities where dense, transit-oriented neighborhoods offer superior economic value.</p>
            
            <h3>🇪🇺 European Advantages</h3>
            <ul>
                <li><strong>Housing Efficiency:</strong> Urban apartments cost 15-25% less per square meter than suburban homes</li>
                <li><strong>Transportation Savings:</strong> 8-12% of income vs 18-22% for suburban car owners</li>
                <li><strong>Infrastructure Dividend:</strong> Dense areas generate 3-4x more tax revenue per infrastructure dollar</li>
            </ul>

            <h3>🇺🇸 American Inversion</h3>
            <ul>
                <li><strong>Urban Premium:</strong> Manhattan apartments cost 200-300% more than suburban New Jersey</li>
                <li><strong>Double Burden:</strong> High urban housing costs PLUS still needing cars</li>
                <li><strong>Parking Costs:</strong> $100-400/month additional in major cities</li>
            </ul>
        </section>

        <section id="data">
            <h2>📈 Data Comparison</h2>
            
            <table>
                <thead>
                    <tr>
                        <th>Factor</th>
                        <th>European Urban</th>
                        <th>European Suburban</th>
                        <th>US Urban</th>
                        <th>US Suburban</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>Housing (% income)</td>
                        <td>25-30%</td>
                        <td>35-40%</td>
                        <td>40-55%</td>
                        <td>25-30%</td>
                    </tr>
                    <tr>
                        <td>Transportation (% income)</td>
                        <td>10-13%</td>
                        <td>15-18%</td>
                        <td>12-15%</td>
                        <td>18-22%</td>
                    </tr>
                    <tr>
                        <td>Total Core Expenses</td>
                        <td>35-43%</td>
                        <td>50-58%</td>
                        <td>52-70%</td>
                        <td>43-52%</td>
                    </tr>
                    <tr>
                        <td>Walkability Score</td>
                        <td>75-90</td>
                        <td>25-45</td>
                        <td>60-80</td>
                        <td>15-35</td>
                    </tr>
                </tbody>
            </table>

            <div class="chart-placeholder">
                <h3>📊 Data Visualizations</h3>
                <p>Charts will be generated here when you run:</p>
                <code>python scripts/data-visualization.py</code>
                <p><em>Images will appear in the /images folder and can be embedded here</em></p>
            </div>
        </section>

        <section id="analysis">
            <h2>🔍 Key Analysis Points</h2>
            
            <h3>Root Causes of American Urban Premium</h3>
            <ol>
                <li><strong>Regulatory Constraints:</strong> 75% of residential land restricted to single-family homes</li>
                <li><strong>Subsidized Sprawl:</strong> $70B annually in mortgage deductions favoring homeowners</li>
                <li><strong>Market Failures:</strong> Environmental and health costs of sprawl not priced in</li>
            </ol>

            <h3>European Success Stories</h3>
            <div class="highlight">
                <h4>🚲 Copenhagen Model</h4>
                <p><strong>Result:</strong> Urban households save €3,000-5,000 annually vs car-dependent alternatives</p>
                <ul>
                    <li>390km of cycle tracks</li>
                    <li>150% car registration fee</li>
                    <li>Excellent public transit alternatives</li>
                </ul>
            </div>

            <h3>Economic Benefits of Reform</h3>
            <p>If American cities achieved European-style urban affordability:</p>
            <ul>
                <li><strong>Average household savings:</strong> $8,000-15,000 annually</li>
                <li><strong>Reduced transportation burden:</strong> 8-12 percentage points of income</li>
                <li><strong>Health cost savings:</strong> $1,200-2,400 per household annually</li>
            </ul>
        </section>

        <h2>📚 Repository Contents</h2>
        <p>This analysis includes:</p>
        <ul>
            <li>📄 <strong>Complete blog post</strong> with detailed analysis</li>
            <li>📊 <strong>Sample datasets</strong> for 10 major cities (US & Europe)</li>
            <li>🐍 <strong>Python visualization scripts</strong> for generating charts</li>
            <li>📖 <strong>Academic references</strong> and methodology</li>
            <li>🔧 <strong>Setup scripts</strong> for reproduction</li>
        </ul>

        <div style="text-align: center; margin: 30px 0;">
            <a href="blog-post.md" class="btn">📖 Read Full Blog Post</a>
            <a href="https://github.com/YOURUSERNAME/urban-walkability-economics" class="btn" target="_blank">👨‍💻 View on GitHub</a>
            <a href="data/" class="btn">📊 Download Data</a>
        </div>

        <div class="footer">
            <p>📍 <strong>Sources:</strong> Eurostat, US Census Bureau, Walk Score, Academic Urban Planning Journals</p>
            <p>🏛️ <strong>License:</strong> MIT License - Free to use and modify</p>
            <p>📅 <strong>Last Updated:</strong> August 2025</p>
        </div>
    </div>
</body>
</html>
EOF

echo "✅ Created index.html for GitHub Pages"

# Step 3: Commit and push the new index.html
git add index.html
git commit -m "Add GitHub Pages index.html for blog presentation"
git push origin main

echo ""
echo "🎉 Setup Complete!"
echo ""
echo "🌐 Your repository: https://github.com/$username/urban-walkability-economics"
echo ""
echo "📋 Next steps to enable GitHub Pages:"
echo "   1. Go to your repository on GitHub"
echo "   2. Click 'Settings' tab"
echo "   3. Scroll down to 'Pages' in the left sidebar"
echo "   4. Under 'Source', select 'Deploy from a branch'"
echo "   5. Select 'main' branch and '/ (root)'"
echo "   6. Click 'Save'"
echo ""
echo "🚀 Your blog will be live at:"
echo "   https://$username.github.io/urban-walkability-economics"
echo ""
echo "⏰ Note: GitHub Pages may take 5-10 minutes to deploy initially"
echo ""
echo "📤 Share your blog:"
echo "   📧 Email: Send the GitHub Pages URL"
echo "   🔗 Social: Share https://$username.github.io/urban-walkability-economics"
echo "   📱 Short link: Use bit.ly or tinyurl for the GitHub Pages URL"