using UnityEngine;

public class MoveForward : MonoBehaviour
{
    [SerializeField] private float speed = 5.0f;  // Speed of movement
    [SerializeField] private Vector3 direction = Vector3.forward;  // Direction to move

    void Update()
    {
        // Move the object forward in its local space
        transform.Translate(direction * speed * Time.deltaTime);
    }
}