Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655068;
	b=TsRtQoPIcz4cPC8k1bZYlEcgKXJC2W3xyC9zMOCnL8hQSTQw1CyTmW+jE/PRY99tWG/l
	 rLMBDHGz9gnVaphINnzET6Tze4uajAY7YUoWk40lYhypL9A4ZA+OPb5PCIhxKQVh7fJDZ
	 Jt5Yfzv49lZhQmiE6wSnh3Q7SvvuSkqJHTv4vRtdlktE7v7d+F/73OC7+cNbh79xKmnRz
	 PKMkQ1pF+yJcO1gY0F/dCEXSGZlELPsZ8jPdQ4s6aSYaQpL8RF7PXK6a5S5i3WBtDexAB
	 0au7+xCoTsmiWpdcw09fggJoNEYRdUHRAXF8WCnC2UYihB0aSaJnCSPpecGUfSpWTbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655068;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=D4gxc4yCFuJoSd2JqqVZjQFUm0HKQmKdGxN+9ulZ8Mk=;
	b=qLTq4WUGuH0BPMvYaKaa95iHelhV/bJiWpvRtYN2QyRpmmGjjwSVsA7KJUKdQhL3nI8d
	 Ip8zmDNnhhGBDsYtBDYEJqRXomkWJTsW5dBPpamr4IlZSgwJUzy7dEFuJAxq7d42c1ZOk
	 J51qaxPQ8mm3FcFEaKWtGY5De1LDrdW/ItN9r8iWUJ2zupbzsu3aTRRNdSsPwDXhdwdGe
	 FnkpYHplYDBLBaKgpP9z1MdnDiPaEYtqDuxp8a/2q9jBf294QT9VEgAWIP6QI3595bBcj
	 U4/6hjxZx1q4AnAbyuhOzE+50THiuKYx67ajYPMpLhl0sbYq16A18qN3hGHlfQoR4Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyQSofiE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF4C606A33E;
	Mon,  7 Dec 2026 14:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyQSofiE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 203711F00A13;
	Mon,  7 Dec 2026 14:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655068;
	bh=D4gxc4yCFuJoSd2JqqVZjQFUm0HKQmKdGxN+9ulZ8Mk=;
	h=Date:From:To:Cc:Subject;
	b=TyQSofiEmqXMK3qklpbW5CNuKzziWCL8U4irwATGefcDi7EUwBFd+BPTiCTUzUuzA
	 OHhiPusGfont2nxst3FPh7vomFKioWcpNP+dKusTvpk9snz06cmCUbA/QFrdYaDtRi
	 E34LCNdeDjEo3JCXxOtNkXF6RVCZWnnOA3PauGa/7VBM2SbygPUANY87RU+Cxg9FPq
	 WKNGScfOcPmahW+9Amc4cU+GJ0Gk8k/Os4FQ3sEsiSnkGcQWOYLm1RuG0fkNQrIm0j
	 boEdl3T3Ag0D0jc48WtBU18uNRB1E4FV2r8WoI/tp5ouv6QnHh810yoePTF474QTmX
	 70xqtDULjgEvg==
Date: Mon, 7 Dec 2026 14:51:03 +0000
From: Mark Brown <broonie@kernel.org>
To: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Networking <netdev@vger.kernel.org>
Cc: Changyul Lee <lcy8047@gmail.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Willem de Bruijn <willemb@google.com>
Subject: linux-next: manual merge of the net-next tree with the net tree
Message-ID: <axbH17Va-KXaONEb@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ptVi2RUEcguSi4ls"
Content-Disposition: inline


--ptVi2RUEcguSi4ls
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the net-next tree got a conflict in:

  drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c

between commits:

  570fa491b1092 ("net/mlx5e: Create IPsec flow counters once per SA")
  e0fc6ed750039 ("net/mlx5e: Stop counting packets dropped by IPsec RX SA r=
ules")

=66rom the net tree and commits:

  95a4108c07a8b ("net/mlx5e: ipsec: Move RX marker from ft_metadata to flow=
_tag")
  4559350e01867 ("net/mlx5e: ipsec: Block TC offload when IPsec is enabled")
  94000ee4029bb ("net/mlx5e: Generalize TC <-> IPsec mutual exclusion")
  a6e391baedf30 ("net/mlx5e: IPsec, Fix RX mapped ID leak when adding a rul=
e fails")

=66rom the net-next tree.  This is a little nasty, I'm not super confident
in the fixup.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
index df90ae327f23f,f5dd6320fc787..0000000000000
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
@@@ -2094,24 -2100,28 +2096,31 @@@ static int rx_add_rule(struct mlx5e_ips
  	flow_act.crypto.type =3D MLX5_FLOW_CONTEXT_ENCRYPT_DECRYPT_TYPE_IPSEC;
  	flow_act.crypto.obj_id =3D sa_entry->ipsec_obj_id;
  	flow_act.flags |=3D FLOW_ACT_NO_APPEND;
 -	flow_act.action |=3D MLX5_FLOW_CONTEXT_ACTION_CRYPTO_DECRYPT |
 -			   MLX5_FLOW_CONTEXT_ACTION_COUNT;
 -	if (attrs->drop)
 +	/* Keep decrypting packets even when dropped, to allow ESN state
 +	 * updates.
 +	 */
 +	flow_act.action |=3D MLX5_FLOW_CONTEXT_ACTION_CRYPTO_DECRYPT;
 +	if (attrs->drop) {
  		flow_act.action |=3D MLX5_FLOW_CONTEXT_ACTION_DROP;
 -	else
 -		flow_act.action |=3D MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
 -	if (!attrs->drop && rx !=3D ipsec->rx_esw) {
 -		spec->flow_context.flags |=3D FLOW_CONTEXT_HAS_TAG;
 -		spec->flow_context.flow_tag =3D
 -			FIELD_PREP(MLX5E_ACCEL_FLOW_TAG_PROTO_MASK,
 -				   MLX5E_ACCEL_FLOW_TAG_PROTO_IPSEC);
 +		rule =3D mlx5_add_flow_rules(rx->ft.sa, spec, &flow_act, NULL, 0);
 +	} else {
 +		struct mlx5_flow_destination dest[2];
 +
++		if (rx !=3D ipsec->rx_esw) {
++			spec->flow_context.flags |=3D FLOW_CONTEXT_HAS_TAG;
++			spec->flow_context.flow_tag =3D
++				FIELD_PREP(MLX5E_ACCEL_FLOW_TAG_PROTO_MASK,
++					   MLX5E_ACCEL_FLOW_TAG_PROTO_IPSEC);
++		}
++
 +		flow_act.action |=3D MLX5_FLOW_CONTEXT_ACTION_FWD_DEST |
 +				   MLX5_FLOW_CONTEXT_ACTION_COUNT;
 +		dest[0].type =3D MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
 +		dest[0].ft =3D rx->ft.status;
 +		dest[1].type =3D MLX5_FLOW_DESTINATION_TYPE_COUNTER;
 +		dest[1].counter =3D sa_entry->fcs[MLX5_IPSEC_FC_RULE];
 +		rule =3D mlx5_add_flow_rules(rx->ft.sa, spec, &flow_act, dest, 2);
  	}
 -	dest[0].type =3D MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
 -	dest[0].ft =3D rx->ft.status;
 -	dest[1].type =3D MLX5_FLOW_DESTINATION_TYPE_COUNTER;
 -	dest[1].counter =3D counter;
 -	rule =3D mlx5_add_flow_rules(rx->ft.sa, spec, &flow_act, dest, 2);
  	if (IS_ERR(rule)) {
  		err =3D PTR_ERR(rule);
  		mlx5_core_err(mdev, "fail to add RX ipsec rule err=3D%d\n", err);

--ptVi2RUEcguSi4ls
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWx9YACgkQJNaLcl1U
h9DTqgf+MNZ6ywDp00eZ6r0EWmyk5ZZRVaZN2/vP8v4UoBQvtLcXlUSZ9u1xPQ9K
b5yXiCshXPwjpyyKHl8Ux0+yjtddBFIXsn7oqJRCOF+25Kcx2YdcQodMkcBRw1Xl
7wPnIBbY8BulWex3IWvVJqHzmikb9XNezoQVMhYdwvBOt9tYCwW+J0bwlzmjIKFW
0lc1MR8F/0TC474/5QtxmT4Hh+sa180PqVZlgoWyGFsLky62fEXm75QTaSxC0hqz
XD1YbrSTpbIrtSsiYzHDm35Us+aCni2cQPxn/4o4UQli0fA73VD0KBXGOA+VOo0f
4u0RihBbui9P6LQZ/rN0Vg6pcKReAw==
=EMzw
-----END PGP SIGNATURE-----

--ptVi2RUEcguSi4ls--
