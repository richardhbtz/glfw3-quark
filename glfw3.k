module glfw3

extern "C" {
    // GLFW functions
    int glfwInit();
    void glfwWindowHint(int, int);
    int* glfwCreateWindow(int, int, str, int*, int*);
    void glfwMakeContextCurrent(int*);
    int glfwWindowShouldClose(int*);
    void glfwPollEvents();
    void glfwSwapBuffers(int*);
    void glfwTerminate();
    int* glfwGetProcAddress(str);
    
    // GLFW Input functions
    int glfwGetKey(int*, int);
    void glfwSetInputMode(int*, int, int);
    void glfwGetCursorPos(int*, double*, double*);
    void glfwSetCursorPos(int*, double, double);
    double glfwGetTime();

    // GLEW initialization
    int glewInit();
    
    // OpenGL 1.x functions (exported directly from opengl32.lib)
    void glClearColor(float, float, float, float);
    void glClear(int);
    void glViewport(int, int, int, int);
    void glEnable(int);
    void glDisable(int);
    void glPolygonMode(int, int);
    void glLineWidth(float);
    
    // GLEW function pointer variables for OpenGL 2.0+ functions
    // These are extern variables containing function pointers that glewInit() populates
    // Usage: Call them like functions, e.g., __glewCreateShader(0x8B31)
    
    // Shader functions
    void* __glewCreateShader;
    void* __glewShaderSource;
    void* __glewCompileShader;
    void* __glewGetShaderiv;
    void* __glewDeleteShader;
    
    // Program functions
    void* __glewCreateProgram;
    void* __glewAttachShader;
    void* __glewBindAttribLocation;
    void* __glewLinkProgram;
    void* __glewGetProgramiv;
    void* __glewUseProgram;
    void* __glewGetUniformLocation;
    void* __glewUniformMatrix4fv;
    void* __glewUniform3f;
    
    // Vertex Array Object functions
    void* __glewGenVertexArrays;
    void* __glewBindVertexArray;
    void* __glewDeleteVertexArrays;
    
    // Buffer functions
    void* __glewGenBuffers;
    void* __glewBindBuffer;
    void* __glewBufferData;
    void* __glewDeleteBuffers;
    
    // Vertex attribute functions
    void* __glewVertexAttribPointer;
    void* __glewEnableVertexAttribArray;
    void* __glewDisableVertexAttribArray;
    
    // Drawing functions (glDrawArrays is in OpenGL 1.1, but VAO version needs extension)
    void glDrawArrays(int, int, int);
}
