# Portfolio Website Deployment on AWS EC2 with Nginx

This Project contains the source code for my personal portfolio website. The project was developed locally and then deployed to an Amazon Linux EC2 instance using the Nginx web server.

---

## 🚀 Project Overview

This project demonstrates how I created a personal portfolio website on my local machine, copied it to an Amazon Linux EC2 instance, and successfully deployed it using the Nginx web server. The website is responsive and showcases my projects, skills, and experience.


---

## 🛠️ Technologies Used

- **Frontend**: HTML, CSS, JavaScript
- **Web Server**: Nginx
- **Hosting**: Amazon EC2 (Amazon Linux 2)
- **SSH**: Secure connection to remote server
- **SCP**: For transferring files

---

## 📦 Development Setup & Deployment Steps

### Local Development

1. Clone the repository:

    ```bash
    git clone https://github.com/kshedale/portfolio-website.git
    cd portfolio-website
    
Open index.html in your browser or use a local server like Live Server in VSCode.

☁️ Deployment Steps on AWS EC2

1. Launch EC2 Instance
    AMI: Amazon Linux 2

    Instance type: t2.micro (Free tier)

    Configure security group to allow:

    SSH (port 22)

    HTTP (port 80)

2. Connect to EC2 via SSH
    ```bash
    
    ssh -i your-key.pem ec2-user@your-ec2-public-ip

3. Install Nginx

    ```bash
    
    sudo yum update -y
    sudo amazon-linux-extras enable nginx1
    sudo yum install nginx -y

4. Start and Enable Nginx Service

    ```bash
    Copy code
    sudo systemctl start nginx
    sudo systemctl enable nginx

5. Copy Files to EC2 From your local machine, use scp:
    ```bash
    
    scp -i your-key.pem -r * ec2-user@your-ec2-public-ip:/home/ec2-user/

6. Move Files to Nginx Web Root Directory

    ```bash
    
    sudo mv /home/ec2-user/* /usr/share/nginx/html/

7. Restart Nginx
    ```bash
    
    sudo systemctl restart nginx

8. Verify Deployment

    ```bash
    Copy code
    ## Check nginx status

    systemctl status nginx

    ## Test locally on the EC2 instance:

    curl localhost


🌐 Access Your Portfolio
Open a web browser and navigate to:
    ```bash
    
    http://your-ec2-public-ip

You should see your portfolio website live!

🔐 Important Notes

Make sure your EC2 security group allows inbound traffic on port 80.

If you have a domain, you can update DNS settings (e.g., via AWS Route 53) to point to your EC2 public IP.

-------

📸 Screenshots :


![Portfolio Screenshot](images/Screenshot-4.png)



![Portfolio Screenshot](images/Screenshot-1.png)


![Portfolio Screenshot](images/Screenshot-2.png)

    It should load successfully.

## 🎉 Result

My personal portfolio is now live on an Amazon Linux EC2 instance with Nginx serving as the web server.
Let me know

