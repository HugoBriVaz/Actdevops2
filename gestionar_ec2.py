import boto3
from botocore.exceptions import ClientError

ec2 = boto3.client('ec2', region_name='us-east-1')

def listar_instancias():
    try:
        response = ec2.describe_instances()
        for reservation in response['Reservations']:
            for instance in reservation['Instances']:
                print(f"ID: {instance['InstanceId']} - Estado: {instance['State']['Name']}")
    except Exception as e:
        print(f"Error al listar instancias: {e}")

def iniciar_instancia(instance_id):
    try:
        ec2.start_instances(InstanceIds=[instance_id])
        print(f"Instancia {instance_id} iniciada")
    except Exception as e:
        print(f"Error al iniciar: {e}")

def detener_instancia(instance_id):
    try:
        ec2.stop_instances(InstanceIds=[instance_id])
        print(f"Instancia {instance_id} detenida")
    except Exception as e:
        print(f"Error al detener: {e}")

if __name__ == "__main__":
    listar_instancias()
    
    instance_id = "i-0949a73ad97d87521"
    # iniciar_instancia(instance_id)
    # detener_instancia(instance_id)
