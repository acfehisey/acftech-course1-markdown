# RHEL 9 LAMP Ansible Lab

Learner-created Course 1 repository. Real inventory, credentials, and protected environment details must remain outside Git and AI tools.

## Initial validation

```bash
git status
ansible --version
ansible-playbook --syntax-check -i inventory/development.ini.example playbooks/deploy_lamp.yml
```
