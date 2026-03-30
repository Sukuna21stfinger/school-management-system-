import React, { useContext } from 'react';
import { Link } from 'react-router-dom';
import { AuthContext } from '../../context/AuthContext';
import './Home.css';

const features = [
  {
    title: 'Student Management',
    description: 'Register students, update profiles, and quickly track academic progress by grade.',
    tone: 'teal'
  },
  {
    title: 'Teacher Management',
    description: 'Maintain teacher details, assign courses, and manage schedules from one workspace.',
    tone: 'amber'
  },
  {
    title: 'Course Management',
    description: 'Create courses, monitor capacity, and keep your class catalog organized.',
    tone: 'sky'
  },
  {
    title: 'Grade Management',
    description: 'Record marks, compare performance trends, and summarize outcomes quickly.',
    tone: 'rose'
  },
  {
    title: 'Attendance Tracking',
    description: 'Capture daily attendance and identify late or absent patterns in seconds.',
    tone: 'violet'
  },
  {
    title: 'Enrollment Management',
    description: 'Track student enrollments, status changes, and course transfers with confidence.',
    tone: 'emerald'
  }
];

const Home = () => {
  const { isAuthenticated } = useContext(AuthContext);

  return (
    <div className="home-container">
      <section className="home-hero">
        <div className="home-hero-content">
          <p className="hero-kicker">Local-First School Operations</p>
          <h1>School Management System</h1>
          <p className="lead">
            A refreshed, clean interface for managing students, teachers, courses, grades, and attendance.
            Everything runs on your machine using local storage.
          </p>

          <div className="hero-actions">
            {!isAuthenticated ? (
              <>
                <Link to="/login" className="btn btn-primary btn-lg mr-3">
                  Login
                </Link>
                <Link to="/register" className="btn btn-secondary btn-lg">
                  Register
                </Link>
              </>
            ) : (
              <Link to="/dashboard" className="btn btn-primary btn-lg">
                Go to Dashboard
              </Link>
            )}
          </div>

          {!isAuthenticated && (
            <p className="hero-note">Tip: You can use the new dummy test account listed in <strong>dummy_test_credentials.txt</strong>.</p>
          )}
        </div>

        <div className="home-hero-panel">
          <h3>Why this version is easy to test</h3>
          <ul className="list-unstyled">
            <li>No external database or server setup required</li>
            <li>Seeded demo data for students, teachers, and courses</li>
            <li>Optimized mobile navigation and improved text contrast</li>
          </ul>
        </div>
      </section>

      <section className="feature-grid" aria-label="Core features">
        {features.map((feature) => (
          <article key={feature.title} className={`feature-card tone-${feature.tone}`}>
            <div className="feature-tag">Feature</div>
            <h5>{feature.title}</h5>
            <p>{feature.description}</p>
          </article>
        ))}
      </section>
    </div>
  );
};

export default Home;
