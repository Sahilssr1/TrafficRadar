<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TrafficRadar.aspx.cs" Inherits="TrafficRadar.TrafficRadar.TrafficRadar" Async="true" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>TrafficRadar - Website Traffic Analytics</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #2563eb;
            --primary-dark: #1d4ed8;
            --secondary: #64748b;
            --light: #f8fafc;
            --dark: #1e293b;
            --success: #10b981;
            --border: #e2e8f0;
            --card-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            --hover-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
        }
        
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f9fafb;
            color: var(--dark);
            line-height: 1.6;
        }
        
        .navbar {
            background-color: white;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
            padding: 1rem 0;
        }
        
        .logo {
            display: flex;
            align-items: center;
            text-decoration: none;
            font-weight: 700;
            font-size: 1.5rem;
            color: var(--primary);
        }
        
        .logo-icon {
            background: var(--primary);
            color: white;
            width: 36px;
            height: 36px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 10px;
        }
        
        .hero {
            padding: 3rem 0 2rem;
            text-align: center;
        }
        
        .hero-title {
            font-weight: 700;
            font-size: 2.5rem;
            margin-bottom: 1rem;
            color: var(--dark);
        }
        
        .hero-subtitle {
            font-size: 1.2rem;
            color: var(--secondary);
            max-width: 600px;
            margin: 0 auto 2rem;
        }
        
        .card {
            border: none;
            border-radius: 12px;
            box-shadow: var(--card-shadow);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        
        .card:hover {
            transform: translateY(-2px);
            box-shadow: var(--hover-shadow);
        }
        
        .input-card {
            padding: 2rem;
            margin-bottom: 2rem;
        }
        
        .form-control {
            padding: 0.75rem 1rem;
            border-radius: 8px;
            border: 1px solid var(--border);
            font-size: 1rem;
        }
        
        .form-control:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }
        
        .btn-primary {
            background-color: var(--primary);
            border-color: var(--primary);
            padding: 0.75rem 1.5rem;
            border-radius: 8px;
            font-weight: 500;
            transition: all 0.2s ease;
        }
        
        .btn-primary:hover {
            background-color: var(--primary-dark);
            border-color: var(--primary-dark);
            transform: translateY(-1px);
        }
        
        .result-card {
            padding: 2rem;
            min-height: 120px;
            display: flex;
            align-items: center;
        }
        
        .result-label {
            font-size: 1.1rem;
            color: var(--dark);
            margin: 0;
        }
        
        .features {
            padding: 4rem 0;
            background-color: white;
        }
        
        .feature-icon {
            width: 60px;
            height: 60px;
            border-radius: 12px;
            background-color: rgba(37, 99, 235, 0.1);
            color: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            margin-bottom: 1.5rem;
        }
        
        .feature-title {
            font-weight: 600;
            margin-bottom: 0.75rem;
            color: var(--dark);
        }
        
        .feature-text {
            color: var(--secondary);
        }
        
        footer {
            background-color: white;
            padding: 2rem 0;
            margin-top: 3rem;
            border-top: 1px solid var(--border);
        }
        
        @media (max-width: 768px) {
            .hero-title {
                font-size: 2rem;
            }
            
            .hero-subtitle {
                font-size: 1.1rem;
            }
            
            .input-card, .result-card {
                padding: 1.5rem;
            }
        }
        
        @media (max-width: 576px) {
            .hero {
                padding: 2rem 0 1rem;
            }
            
            .hero-title {
                font-size: 1.75rem;
            }
            
            .d-flex {
                flex-direction: column;
            }
            
            .form-control {
                width: 100% !important;
                margin-bottom: 1rem;
            }
            
            .btn-primary {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navigation -->
        <nav class="navbar navbar-expand-lg">
            <div class="container">
                <a class="navbar-brand logo" href="#">
                    <span class="logo-icon">
                        <i class="fas fa-chart-line"></i>
                    </span>
                    TrafficRadar
                </a>
            </div>
        </nav>

        <!-- Hero Section -->
        <section class="hero">
            <div class="container">
                <h1 class="hero-title">Website Traffic Analytics</h1>
                <p class="hero-subtitle">Get instant website traffic data using powerful analytics to make informed decisions about your online presence.</p>
                
                <!-- Input Card -->
                <div class="card input-card">
                    <div class="card-body">
                        <div class="d-flex justify-content-center">
                            <input type="text" id="txtDomain" runat="server" class="form-control w-50 me-2" placeholder="Enter domain (e.g., google.com)" aria-label="Domain name" />
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-search me-2"></i>Check Traffic
                            </button>
                        </div>
                    </div>
                </div>
                
                <!-- Result Card -->
                <div class="card result-card">
                    <div class="card-body w-100">
                        <asp:Label ID="lblVisits" runat="server" CssClass="result-label"></asp:Label>
                    </div>
                </div>
            </div>
        </section>

        <!-- Features Section -->
        <section class="features">
            <div class="container">
                <div class="row">
                    <div class="col-md-4 mb-4">
                        <div class="text-center">
                            <div class="feature-icon mx-auto">
                                <i class="fas fa-bolt"></i>
                            </div>
                            <h3 class="feature-title">Instant Results</h3>
                            <p class="feature-text">Get immediate access to comprehensive traffic data for any website with our powerful analytics engine.</p>
                        </div>
                    </div>
                    <div class="col-md-4 mb-4">
                        <div class="text-center">
                            <div class="feature-icon mx-auto">
                                <i class="fas fa-chart-pie"></i>
                            </div>
                            <h3 class="feature-title">Detailed Analytics</h3>
                            <p class="feature-text">Dive deep into visitor metrics, engagement statistics, and traffic sources for complete insights.</p>
                        </div>
                    </div>
                    <div class="col-md-4 mb-4">
                        <div class="text-center">
                            <div class="feature-icon mx-auto">
                                <i class="fas fa-shield-alt"></i>
                            </div>
                            <h3 class="feature-title">Secure & Private</h3>
                            <p class="feature-text">Your queries are processed securely with strict adherence to data privacy regulations and standards.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Footer -->
        <footer>
            <div class="container text-center">
                <p class="mb-0 text-secondary">© 2023 TrafficRadar. All rights reserved.</p>
            </div>
        </footer>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>