#!/bin/bash

echo "Criando diretorios..."

REPOS="publico adm ven sec"

for k in $REPOS; do mkdir /$k; done

echo ""
echo "Criando grupos de usuarios..."

GROUP="ADM VEN SEC"

for group in $GROUP; do groupadd GRP_$group; done

echo ""
echo "Criando usuarios..."

USERS="carlos maria joao debora sebastiana roberto josefina amanda rogerio"
temp=0
read -a USERS <<< "$USERS"
for group in $GROUP; do
	for user in {0..2};
		do useradd ${USERS[$user+$temp]} -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_$group;
	done
	temp=$(($temp+3))
done
echo ""
echo "Especificando permissoes dos diretorios..."

for group in $GROUP; do
	chown root:GRP_$group /${group,,};
	chmod 770 /${group,,}
done
chmod 777 /publico

echo "Fim..."
