Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649774;
	b=S64eIav9cKa1xzQI8KUPB1bI53Vd6ZTOo2RC/X4Z0bdInDHTTK4UT3UwNPmBL8VGYRCS
	 d0V2M4jkY6GPB4WIVphCBqyN8bHfNe4SkIDHbxBZtNLZe6C7S6N1neL7RnLbbPF495vmx
	 MItZ8l99VsPxvTWbeFbNSp4FRL/ULTqn1u0GnooGK4AT+qnLKFmi6+UdJOFi+fovGSqXH
	 ji/+E2Iu7XG82YrSztTS1Q94EAc8T2gQNWDyFirMHEdQliPlX9jri31Qtorpdw1hysEaH
	 aoe0kt5yi650DghI/kkmL8TdfctAYuYyPFN1aVSiGQmeh5hEroDiSUd3aTDWtfoitFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649774;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rcbGhf7crtX/Howq1rrVgd4yC30bTn4t2dtsyCtPKic=;
	b=b4ArHCKCFyfM1jxLqJj0JDUlRF2wpdXYpuYZEtzFSTnmL53i2saEa192v/UTfVGmeUk5
	 lSA1x9oozIV3i1E+xBfVglsLmA+vKQlYlf0m0j7eUdEqacb5NZaItk/Q3Nn+GFY3WpSxM
	 Tt9dkx/cxS3r0ru6Fi9waWm5/nTktFpmEsJUw7Rl2hEwCzZ5pUSRcUUn0SWXv8St7L1yo
	 UiYWgm3kKxdyXLHKJRAiIVtazguZJwKeKRYONKBUlT54kaK4lKJQTlpAqJiUV9PWwxmDo
	 QgkElmblZmkBFRXoYwuBTQpMd5CuYQAXWb2cS6pKjNG0P57DV10qgmo/zOrTUt+WBBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3Rrx+D0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DD9606A695;
	Mon,  7 Dec 2026 13:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3Rrx+D0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 888571F0093B;
	Mon,  7 Dec 2026 13:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649774;
	bh=rcbGhf7crtX/Howq1rrVgd4yC30bTn4t2dtsyCtPKic=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=o3Rrx+D0X93u4cvHcJ+lNulatNUqzGKWOjrs/YcxPaGzvRfwTDAAUJFngZ0zHZIPI
	 N95TIIIWE1iKUjOl6e1toTct8YBPIxH7HWmIdRGhrCWxc7XRLcBIrjr4s9qsAz2AF8
	 7b0pjisSQv97LQLuoGazAZk+RJOlZZwxqFAVn3K3MgVgCEMoH9X8CRefbQwOn9T0XV
	 0BraX4IBtig3dqRRDRfP0jqCFrD75u9ZL5ZyOyi0uusxW6+vcDaR02tOOWuoc3qlnx
	 AWid2J7OjA4zj3D8tiGUfp8m5BVDU/hCMoVZntF8mn/hprCZ3QvCjl3EQqTyy7GPbP
	 H0AUB4arNAiaw==
Date: Mon, 7 Dec 2026 14:22:51 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Chris Scott <gilroyscott1970@gmail.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH net-next 3/3] net: airoha: npu: use coherent memory for
 mailbox messages
Message-ID: <axazK1i6rGKqvSIs@lore-desk>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com>
 <20261207120955.88611-4-gilroyscott1970@gmail.com>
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
	protocol="application/pgp-signature"; boundary="G6e5JVxcjqrH2MyU"
Content-Disposition: inline
In-Reply-To: <20261207120955.88611-4-gilroyscott1970@gmail.com>

--G6e5JVxcjqrH2MyU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> From: Daniel Pawlik <pawlik.dan@gmail.com>
>=20
> airoha_npu_send_msg() maps the caller's kzalloc() buffer with
> DMA_BIDIRECTIONAL. These buffers are small and not cacheline aligned,
> so on arm64 the mapping bounces through swiotlb. On a 2 GiB EN7581
> board the default swiotlb pool sits above 0xc0000000 (0xff6cf000 on
> W1700K), outside the 0x80000000-0xbfffffff window the NPU can address;
> higher addresses alias the lower 1 GiB. On W1700K + MT7996 this makes
> WLAN_FUNC_GET_WAIT_NPU_VERSION read back 0.0 and mt76 does not bind
> NPU offload.
>=20
> Allocate one coherent buffer per NPU core at probe and reuse it under
> the per-core mailbox lock. With the previous patch it comes from the
> NPU DMA pool, inside the window. airoha_npu_send_msg() is also called
> from PPE foe_commit under spin_lock_bh(), which rules out a per-message
> GFP_ATOMIC coherent allocation.
>=20
> Add __airoha_npu_send_msg() with an optional reply buffer so only
> callers that consume the NPU response copy it back: GET callers copy
> the trailing response payload and airoha_npu_ppe_stats_setup() the
> whole message. SET-only callers, including the PPE foe_commit hot
> path, skip the copy.
>=20
> The original version of this patch was written with Cursor (composer-2);
> it was rebased onto net-next and its commit message rewritten with
> Claude (Anthropic).
>=20
> Link: https://lore.kernel.org/r/20260809152813.585797-1-pawlik.dan@gmail.=
com
> Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com
> Signed-off-by: Daniel Pawlik <pawlik.dan@gmail.com>
> [chris: airoha_npu_send_msg() no longer copies the reply back;
>  airoha_npu_ppe_stats_setup() asks for it explicitly]
> Signed-off-by: Chris Scott <gilroyscott1970@gmail.com>

Hi Daniel and Chris,

I guess this patch is fine, just a couple of nits inline. Fixing them:

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/ethernet/airoha/airoha_npu.c  | 70 +++++++++++++++++------
>  include/linux/soc/airoha/airoha_offload.h |  3 +
>  2 files changed, 54 insertions(+), 19 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ether=
net/airoha/airoha_npu.c
> index 00f4e30550..93bd223775 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> @@ -24,6 +24,12 @@
>  #define NPU_EN7581_FIRMWARE_RV32_MAX_SIZE	0x200000
>  #define NPU_EN7581_FIRMWARE_DATA_MAX_SIZE	0x10000
>  #define NPU_DUMP_SIZE				512
> +/*
> + * Mailbox DMA payload size. Covers sizeof(struct ppe_mbox_data) (28) and
> + * WLAN TLV messages (header + payload); largest in-tree WLAN payload to=
day
> + * is 16 bytes (INODE_TXRX_REG_ADDR). Keep headroom for future commands.
> + */
> +#define AIROHA_NPU_MBOX_SIZE			256
> =20
>  #define REG_NPU_LOCAL_SRAM		0x0
> =20
> @@ -161,23 +167,32 @@ struct wlan_mbox_data {
>  	DECLARE_FLEX_ARRAY(u8, d);
>  };
> =20
> -static int airoha_npu_send_msg(struct airoha_npu *npu, int func_id,
> -			       void *p, int size)
> +static int __airoha_npu_send_msg(struct airoha_npu *npu, int func_id,
> +				 const void *data, int len, void *reply,
> +				 u16 reply_len)
>  {
> -	u16 core =3D 0; /* FIXME */
> -	u32 val, offset =3D core << 4;
> -	dma_addr_t dma_addr;
> +	struct airoha_npu_core *core =3D &npu->cores[0]; /* FIXME: core */
> +	u32 val, offset =3D 0;
>  	int ret;
> =20
> -	dma_addr =3D dma_map_single(npu->dev, p, size, DMA_BIDIRECTIONAL);
> -	ret =3D dma_mapping_error(npu->dev, dma_addr);
> -	if (ret)
> -		return ret;
> +	if (len > AIROHA_NPU_MBOX_SIZE)
> +		return -EINVAL;
> =20
> -	spin_lock_bh(&npu->cores[core].lock);
> +	if (reply && reply_len > len)
> +		return -EINVAL;
> +
> +	/*
> +	 * The NPU only reaches DRAM at 0x80000000-0xbfffffff; a streaming
> +	 * mapping of the caller buffer may bounce through swiotlb outside
> +	 * that window. Use the probe-time coherent buffer, which comes from
> +	 * the NPU DMA pool when one is declared.
> +	 */
> +	spin_lock_bh(&core->lock);
> =20
> -	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(0) + offset, dma_addr);
> -	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(1) + offset, size);
> +	memcpy(core->buf, data, len);
> +
> +	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(0) + offset, core->addr);
> +	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(1) + offset, len);
>  	regmap_read(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, &val);
>  	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, val + 1);
>  	val =3D FIELD_PREP(MBOX_MSG_FUNC_ID, func_id) | MBOX_MSG_WAIT_RSP;
> @@ -190,13 +205,21 @@ static int airoha_npu_send_msg(struct airoha_npu *n=
pu, int func_id,
>  	if (!ret && FIELD_GET(MBOX_MSG_STATUS, val) !=3D NPU_MBOX_SUCCESS)
>  		ret =3D -EINVAL;
> =20
> -	spin_unlock_bh(&npu->cores[core].lock);
> +	/* Copy the trailing reply_len bytes of the response. */
> +	if (!ret && reply)
> +		memcpy(reply, core->buf + len - reply_len, reply_len);
> =20
> -	dma_unmap_single(npu->dev, dma_addr, size, DMA_BIDIRECTIONAL);
> +	spin_unlock_bh(&core->lock);
> =20
>  	return ret;
>  }
> =20
> +static int airoha_npu_send_msg(struct airoha_npu *npu, int func_id,
> +			       void *data, int len)
> +{
> +	return __airoha_npu_send_msg(npu, func_id, data, len, NULL, 0);
> +}
> +
>  static int airoha_npu_load_firmware(struct device *dev, void __iomem *ad=
dr,
>  				    const char *fw_name, int fw_max_size)
>  {
> @@ -445,8 +468,9 @@ static int airoha_npu_ppe_stats_setup(struct airoha_n=
pu *npu,
>  	ppe_data->func_id =3D PPE_FUNC_SET_WAIT_FLOW_STATS_SETUP;
>  	ppe_data->stats_info.foe_stats_addr =3D foe_stats_addr;
> =20
> -	err =3D airoha_npu_send_msg(npu, NPU_FUNC_PPE, ppe_data,
> -				  sizeof(*ppe_data));
> +	err =3D __airoha_npu_send_msg(npu, NPU_FUNC_PPE, ppe_data,
> +				    sizeof(*ppe_data), ppe_data,
> +				    sizeof(*ppe_data));

why do you need to use __airoha_npu_send_msg() here? I do not think you are
waiting for a reply. I think you can just use airoha_npu_send_msg(). Am I
missiing something?

>  	if (err)
>  		goto out;
> =20
> @@ -500,9 +524,8 @@ static int airoha_npu_wlan_msg_get(struct airoha_npu =
*npu, int ifindex,
>  	wlan_data->func_type =3D NPU_OP_GET;
>  	wlan_data->func_id =3D func_id;
> =20
> -	err =3D airoha_npu_send_msg(npu, NPU_FUNC_WIFI, wlan_data, len);
> -	if (!err)
> -		memcpy(data, wlan_data->d, data_len);
> +	err =3D __airoha_npu_send_msg(npu, NPU_FUNC_WIFI, wlan_data, len,
> +				    data, data_len);
>  	kfree(wlan_data);
> =20
>  	return err;
> @@ -801,6 +824,15 @@ static int airoha_npu_probe(struct platform_device *=
pdev)
>  	if (err)
>  		return err;
> =20
> +	for (i =3D 0; i < ARRAY_SIZE(npu->cores); i++) {
> +		struct airoha_npu_core *core =3D &npu->cores[i];
> +
> +		core->buf =3D dmam_alloc_coherent(dev, AIROHA_NPU_MBOX_SIZE,
> +						&core->addr, GFP_KERNEL);
> +		if (!core->buf)
> +			return -ENOMEM;

can you just move it in the for loop above? Maybe you need to move even
dma_set_mask_and_coherent() but I guess that's fine.

> +	}
> +
>  	err =3D airoha_npu_run_firmware(dev, base, &res);
>  	if (err)
>  		return err;
> diff --git a/include/linux/soc/airoha/airoha_offload.h b/include/linux/so=
c/airoha/airoha_offload.h
> index 7589fccfee..16a988ad74 100644
> --- a/include/linux/soc/airoha/airoha_offload.h
> +++ b/include/linux/soc/airoha/airoha_offload.h
> @@ -173,6 +173,9 @@ struct airoha_npu {
>  		/* protect concurrent npu memory accesses */
>  		spinlock_t lock;
>  		struct work_struct wdt_work;
> +		/* Coherent bounce buffer for mailbox cmd/rsp */
> +		void *buf;
> +		dma_addr_t addr;
>  	} cores[NPU_NUM_CORES];
> =20
>  	int irqs[NPU_NUM_IRQ];
> --=20
> 2.53.0
>=20

--G6e5JVxcjqrH2MyU
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxazKwAKCRA6cBh0uS2t
rECcAQDYMyIRd1PpphGCD3mK31OTOS1x8ZNDWImtE7w2lG2WaQEAhcF1e3FRK8/g
PHTN8yoB6wOrufGajU4S+fYvYx3rYww=
=QTN3
-----END PGP SIGNATURE-----

--G6e5JVxcjqrH2MyU--
