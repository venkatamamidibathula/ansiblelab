1. What are handlers in ansible and how they can be used "listen" key word?
```yaml


# Handlers in yaml and listen key word
---
- name: Print the list of install software packages you wish to install
  debug:
    msg: "Printing the list of software packages installed by the software loop {{ item }} "
  loop: "{{ softwarepackages }}"

- name: Install the list of software packages only if the ubuntu version is above
  debug:
    msg:
    - " Installing the software packages only if a specified ubuntu version is mentioned"
    - " Output the system information {{ ansible_facts['distribution'] }} : {{ ansible_facts['distribution_version'] }} "

- name: Install the software packages.
  ansible.builtin.apt:
    name: "{{ item }}"
    state: absent
  loop: "{{ softwarepackages }}"
  when:
    - ansible_facts['distribution'].casefold() == 'ubuntu'
    - ansible_facts['distribution_version'] is version('22.04', '<=') 
    - ansible_facts['distribution_version'] is version('20.00', '>=')
  notify: "reporting"

---

---
- name: Reporting packages
  debug:
    msg:
      - "Installed all packages successfully"
  listen: "reporting"

- name: Install mysql
  apt:
    name: mysql-server
    state: present
  listen: "reporting"


```
2. How do you loop through installations , suppose i want to install curl, ca-certificates , openssl how to leverage loops in creating ansible playbook?
```yaml
---
- name: Print the list of install software packages you wish to install
  debug:
    msg: "Printing the list of software packages installed by the software loop {{ item }} "
  loop: "{{ softwarepackages }}"

- name: Install the list of software packages only if the ubuntu version is above
  debug:
    msg:
    - " Installing the software packages only if a specified ubuntu version is mentioned"
    - " Output the system information {{ ansible_facts['distribution'] }} : {{ ansible_facts['distribution_version'] }} "

- name: Install the software packages.
  ansible.builtin.apt:
    name: "{{ item }}"
    state: absent
  loop: "{{ softwarepackages }}"
  when:
    - ansible_facts['distribution'].casefold() == 'ubuntu'
    - ansible_facts['distribution_version'] is version('22.04', '<=') 
    - ansible_facts['distribution_version'] is version('20.00', '>=')
  notify: "reporting"

```
3. How are with_items, loop_control executed in playbooks?
4. How to set custom variables based on output from previous step?
5. How to have conditional statement like install a specific software like splunk agent if only OS is ubuntu 22.04?
```yaml
---
- name: Install the software packages.
  ansible.builtin.apt:
    name: "{{ item }}"
    state: absent
  loop: "{{ softwarepackages }}"
  when:
    - ansible_facts['distribution'].casefold() == 'ubuntu'
    - ansible_facts['distribution_version'] is version('22.04', '<=') 
    - ansible_facts['distribution_version'] is version('20.00', '>=')
  notify: "reporting"

```
