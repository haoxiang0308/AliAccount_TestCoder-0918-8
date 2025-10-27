using UnityEngine;

public class MoveForward : MonoBehaviour
{
    public float speed = 5.0f; // Speed of movement
    private Rigidbody rb;

    void Start()
    {
        // Get the Rigidbody component attached to the object
        rb = GetComponent<Rigidbody>();
    }

    void Update()
    {
        // Move the object forward along its local Z-axis
        if (rb == null)
        {
            // If no rigidbody, use transform translation
            transform.Translate(Vector3.forward * speed * Time.deltaTime);
        }
        else
        {
            // If rigidbody exists, move using physics
            rb.velocity = transform.forward * speed;
        }
    }
}