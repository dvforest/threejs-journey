#include <begin_vertex>

// Twist
{
float r = uRotation * max(0.0, transformed.y + uOffset);
float c = cos(r);
float s = sin(r);
float x = transformed.x;
float z = transformed.z;

transformed.x = x * c - z * s;
transformed.z = x * s + z * c; 
}