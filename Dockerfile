FROM ubuntu:22.04

# Instalar el servidor SSH y sudo
RUN apt-get update && apt-get install -y openssh-server sudo && rm -rf /var/lib/apt/lists/*

# Configurar el directorio requerido para que SSH funcione correctamente
RUN mkdir /var/run/sshd

# Crear el usuario 'ansible', asignarlo al grupo sudo y configurar su entorno
RUN useradd -rm -d /home/ansible -s /bin/bash -g root -G sudo -u 1000 ansible

# Establecer la contraseña 'ansible' para el usuario
RUN echo 'ansible:ansible' | chpasswd

# Permitir que el usuario use sudo sin que le pida contraseña (esencial para automatizar)
RUN echo 'ansible ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

# Exponer el puerto estándar de SSH
EXPOSE 22

# Iniciar el demonio SSH al arrancar el contenedor
CMD ["/usr/sbin/sshd", "-D"]