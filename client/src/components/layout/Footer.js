import React from 'react';
import './Footer.css';

const Footer = () => {
  return (
    <footer className="footer">
      <div className="container footer-inner">
        <div>
          <h5>School Management System</h5>
          <p>Standalone local edition for quick demos and classroom operations.</p>
        </div>
        <div className="footer-meta">
          <p>Copyright {new Date().getFullYear()}</p>
          <p>Data is stored in your browser local storage.</p>
        </div>
      </div>
    </footer>
  );
};

export default Footer;
