Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798281002;
	b=DxzcRaFqrFbVioUYCAsAMvBDBsZT63ZgWlAJWPuUHXNQgqranziBYaR6bHvFsJB9iHqz
	 BZg1EVWMcx91ZNfBQ7QykH5fp5XwjNydaygbvX8Jh4EcnTqnMmAqSgeVTtz9FP+ciSIRK
	 z0UBgxmZoHYaxN1+nnWa5p8Rz3TCZP+kbFtD2380mTaE+SIbNOWdmCFbf5wL6y7wJ1jZ/
	 KJKBg/i+PGsRdIA8dduSRkLhCprgBJ2NGyHVjZ5d6ESTTIeuGc2OY8Tpfq9yRhgh1mvEI
	 M6mW0/6Cyt91xa2mHaxp2tAdIA0s44HNAFvbldN0KWGKIUYnRe8gBjHme7R9PXmAQkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281002;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ncGk7OqH0TokN5EomyWA5S1NE4yiGThaA9ST4GH0CX0=;
	b=oofNduTbjrJagnglhkPD+R4hsccbqT0JI3Kqg5FRJ5APTgTUxPEK0Cu3Yk6FtXkfCgiU
	 seTRyLNfrCkdfDE5nGeXrud1dCe2mvSB2PrgDrDBiaNsOw/j34GoRRIF7ONHCZoCl8YHV
	 lI5qW7TzgpcMFH6YFJmBPy6uBRdfbgseC9LS24ikqUI4UCXbKoefYu4q/bp3WveY4IzkI
	 Tc4oy8VYkMZwa7mP3XwRWZZAJN/gXT+mkmyN4aKQNWZ+CO1yswmoNc3ZxSq1eOUZ+SlVA
	 D9MFdqbqCsO1/rhieDA32TNpqiEoJo0D262A6zHy+oNhj4AFLvFVsc/3Q6JgqrFcYKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEMOAFvj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B99606A31A;
	Sat, 26 Dec 2026 10:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEMOAFvj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68CCF1F000DA;
	Sat, 26 Dec 2026 10:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798281002;
	bh=ncGk7OqH0TokN5EomyWA5S1NE4yiGThaA9ST4GH0CX0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YEMOAFvjXE2jKWE7DhmVGoZ8H3Sc1N35CbUNf1qTi7Z0RbFzG+lDlGVwYEgM7aFny
	 VKXfHNCM3t8OMvVGpc/T4p5rqCkHCNsvICcmjWwGasUyDcgR8JrEjFNQfVE1QW44s+
	 kofIHhn+YYSRGuZF+6xwj7pjvSzn7Lqx5WSz+lDkZLFR84gN+6cCa1qfQzBGok252s
	 oQDvAaHZk4aJMoh7iNyz0gecT7fLkqIyYN9fzluMrF1ygHazQ0NBXaBovz8y8jyhU3
	 t228y7mrR9H+/inTPdi75Iy0tfHSfSxD2Ubr3LGvbnRwxy84n7a2iIbT7/6Tnaf/h8
	 vCTrbOL9qDp0A==
Date: Sat, 26 Dec 2026 11:29:58 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: airoha: ppe: filter shared GDM port MTU by PPE
Message-ID: <ay-XJTb4RemM6ZyM@lore-qca>
References: <20261225025717.103336-1-yyh94306@gmail.com>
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
	protocol="application/pgp-signature"; boundary="GZjdeNj6CUxgZFVX"
Content-Disposition: inline
In-Reply-To: <20261225025717.103336-1-yyh94306@gmail.com>

--GZjdeNj6CUxgZFVX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> airoha_ppe_set_xmit_frame_size() aggregates the maximum MTU across all
> running net_devices attached to a GDM port and writes the result only
> to the calling device's REG_PPE_MTU(ppe_id, index). When a single GDM
> port hosts both LAN and WAN net_devices and PPE1 is enabled, LAN
> devices use PPE0 while WAN devices use PPE1, so aggregating across all
> port->devs[] leaks a WAN interface's MTU into PPE0 (or vice versa), and
> a WAN/LAN role swap (via airoha_enable_qos_for_gdm34() /
> airoha_disable_qos_for_gdm34()) leaves the vacated PPE instance stale.
>=20
> Snapshot airoha_ppe_is_enabled(eth, 1) once, track the maximum running
> MTU per mapped PPE instance across port->devs[], and update every
> enabled PPE instance's MTU register for that port. When PPE1 is
> disabled, all running devices still map to and update PPE0 together.
>=20
> Spotted by code inspection while auditing Airoha AN7581 PPE offload;
> compile-tested against net with aarch64 GCC 15.3.0 -Werror and
> hardware-verified on an Airoha AN7581 board (Gemtek XR1710G, Linux
> 6.18.68) by reading REG_PPE_MTU(0/1, index) across GDM1/GDM2/GDM4 MTU
> updates, confirming both PPE0 and PPE1 registers stay initialized and
> isolated.
>=20
> Fixes: a7c6debfec17 ("net: airoha: fix max receive size configuration")
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>

I think the fundamental issue here is FP_EGRESS_MTU_MASK() subfield is used=
 to
configure egress maximum transmission size while airoha_is_lan_gdm_dev() re=
fers
to ingress configuration. What about the following patch instead? Please no=
te I
have not tested it ;)

Regards,
Lorenzo

diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/etherne=
t/airoha/airoha_ppe.c
index e1f7a90ec560..8b53d72da772 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -104,7 +104,7 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_d=
ev *dev)
 {
 	struct airoha_gdm_port *port =3D dev->port;
 	struct airoha_eth *eth =3D dev->eth;
-	int i, ppe_id, index;
+	int i, index;
 	u32 len =3D 0;
=20
 	for (i =3D 0; i < ARRAY_SIZE(port->devs); i++) {
@@ -120,11 +120,15 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm=
_dev *dev)
 	}
 	len +=3D VLAN_ETH_HLEN;
=20
-	ppe_id =3D !airoha_is_lan_gdm_dev(dev) && airoha_ppe_is_enabled(eth, 1);
+	/* The PPE egress MTU is configured per destination port and the PPE
+	 * instance processing the flow depends on the ingress port, so
+	 * configure the same value on all the available PPE instances.
+	 */
 	index =3D port->id =3D=3D AIROHA_GDM4_IDX ? 7 : port->id;
-	airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
-		      FP_EGRESS_MTU_MASK(index),
-		      __field_prep(FP_EGRESS_MTU_MASK(index), len));
+	for (i =3D 0; i < eth->soc->num_ppe; i++)
+		airoha_fe_rmw(eth, REG_PPE_MTU(i, index),
+			      FP_EGRESS_MTU_MASK(index),
+			      __field_prep(FP_EGRESS_MTU_MASK(index), len));
 }
=20
 static void airoha_ppe_hw_init(struct airoha_ppe *ppe)

> ---
>  drivers/net/ethernet/airoha/airoha_ppe.c | 24 ++++++++++++++----------
>  1 file changed, 14 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ether=
net/airoha/airoha_ppe.c
> index e1f7a90..f055df7 100644
> --- a/drivers/net/ethernet/airoha/airoha_ppe.c
> +++ b/drivers/net/ethernet/airoha/airoha_ppe.c
> @@ -104,8 +104,10 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gd=
m_dev *dev)
>  {
>  	struct airoha_gdm_port *port =3D dev->port;
>  	struct airoha_eth *eth =3D dev->eth;
> -	int i, ppe_id, index;
> -	u32 len =3D 0;
> +	bool ppe1_en =3D airoha_ppe_is_enabled(eth, 1);
> +	int index =3D port->id =3D=3D AIROHA_GDM4_IDX ? 7 : port->id;
> +	u32 len[2] =3D {};
> +	int i, ppe_id;
> =20
>  	for (i =3D 0; i < ARRAY_SIZE(port->devs); i++) {
>  		struct airoha_gdm_dev *d =3D port->devs[i];
> @@ -115,16 +117,18 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_g=
dm_dev *dev)
>  			continue;
> =20
>  		netdev =3D netdev_from_priv(d);
> -		if (netif_running(netdev))
> -			len =3D max_t(u32, len, netdev->mtu);
> +		if (!netif_running(netdev))
> +			continue;
> +
> +		ppe_id =3D !airoha_is_lan_gdm_dev(d) && ppe1_en;
> +		len[ppe_id] =3D max_t(u32, len[ppe_id], netdev->mtu);
>  	}
> -	len +=3D VLAN_ETH_HLEN;
> =20
> -	ppe_id =3D !airoha_is_lan_gdm_dev(dev) && airoha_ppe_is_enabled(eth, 1);
> -	index =3D port->id =3D=3D AIROHA_GDM4_IDX ? 7 : port->id;
> -	airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
> -		      FP_EGRESS_MTU_MASK(index),
> -		      __field_prep(FP_EGRESS_MTU_MASK(index), len));
> +	for (ppe_id =3D 0; ppe_id <=3D ppe1_en; ppe_id++)
> +		airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
> +			      FP_EGRESS_MTU_MASK(index),
> +			      __field_prep(FP_EGRESS_MTU_MASK(index),
> +					   len[ppe_id] + VLAN_ETH_HLEN));
>  }
> =20
>  static void airoha_ppe_hw_init(struct airoha_ppe *ppe)
> --=20
> 2.43.0
>=20

--GZjdeNj6CUxgZFVX
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCay+XJQAKCRA6cBh0uS2t
rOpsAQCqudICBhNyMP2Cb1MXG65Wrwcxc5P6PhM6piTC9eeDlwEA1VkTLQEXYKSb
3Ww6sxHlFoNGuL7RY/8Y3YZt0DlLpww=
=+Z/Q
-----END PGP SIGNATURE-----

--GZjdeNj6CUxgZFVX--
