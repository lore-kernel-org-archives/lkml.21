Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327877;
	b=yNqSbqtLLOPvxdvpVw2FZiMLFgUMOJxRtpUw+FRcPPCtSK95Sx0FR6GWcKm4Jfl3HucG
	 U/xFknRwxy/luUaabs1rqiTEqjVbyotgTKkMrHo7UttwIDtImOM9eAKpnRmbleQzClsxf
	 sm3p/sgdxRbEGkoOYB9zAKXIORnYfGMaEUyN25FUl0VIzX291qhDP3Gyd5m98sGfUhA6Y
	 GxGGUUF9hPW5CczQBQTOuHQfpmoy/vFbfNOYL6BdhUpRjC0xO0rUmp/BCcoh1kuXA/cgn
	 Ec9TtVMhMBx4hIthgxrXQc1XxB2fTiJOalhVHJZwegr3Gv6F8irhqLx3kMncI0H06ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327877;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rgBswhUGHWFmdrEhHfIeLIA0bVZGsEYXevfts7mOJy4=;
	b=yrRz9PbD5zEzd2LZ4nFqkpNKQxA9jMdiZHHd3Hpu1DROh0aM9+Yd13xpCKv200mAsEog
	 9QmvnK+38iposW5CY2F8nTVw1Wjj12J6NUBgSVVu/PG0I85QxVhwH2WEgRPA2ZOfWnbo4
	 PPcGGg4sT06QU+nFKVOON6Qv2Il7SpU2VDmO9Iyd2EOKKd6J2GBkQ36n5Hg/XmWmE9jWo
	 NM+hGXYoNvELd+NvYh8fv9FgT8Oe4gwT/0n3f0FB+z7tqQbsXZbMfJXEVpvQNMARk9P8i
	 n+vxCarka529di33cETWt+i965jAQDOVpBIb7SCz0fIsM5LjdfmNRaeoVP26JfHuZ4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=jL8Vk1zX;
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF50E606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF50E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=jL8Vk1zX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797327874; x=1797587074;
	bh=rgBswhUGHWFmdrEhHfIeLIA0bVZGsEYXevfts7mOJy4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=jL8Vk1zXp4pLftMp6xjET8kO9wxbA3DHZPsOuEoiE3Ir2dtJGWacyWxYfGsACW8t2
	 wlvZRF8srbRr6eykpx5vLWRIh6oF3sKlOPsaM2Ufo0GycSq1e+tTJU7MKBvyfr95J/
	 wwO3kFnBedYblH2k9kTyLpt/JGFYQjrLVu6EFx1CUnBd1Sh430voHRBq4nhsPXp+dY
	 zUKbBhAcxDlkW5SZs+3Dw+EVoijEci1Oz+1S05GSvn7Dopc3CspZmJWSjWG3AfGwrU
	 OwTK3PzIbvn59217zVL63FCMPAs0UWxynbADQ/v3T92f5Je7Od9KLa3kA+XDD65ydj
	 ixshN8VEKsi4Q==
Date: Tue, 15 Dec 2026 09:44:27 +0000
To: karpacho8@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rex-BC Chen <rex-bc.chen@mediatek.com>, dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] drm/mediatek: ovl: Disable the interrupt at probe
Message-ID: <MF4HNqFdVjUmNCCUQjaGHTBHYAKKc9uUCtsjG4mJYQi3Z3TOJPSYm-ldbOnYD6qXNe0RZdGWdN_ntVPfNhI89dPFzze_5rRKatm2GIlpzbA=@protonmail.com>
In-Reply-To: <20261215-mtk-drm-probe-order-v1-1-67d5723e5fba@gmail.com>
References: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com> <20261215-mtk-drm-probe-order-v1-1-67d5723e5fba@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 49de3498788b783bd419242a0e130a8b6aa9288f
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tuesday, December 15th, 2026 at 11:11 AM, Karp Arabachyan via B4 Relay <=
devnull+karpacho8.gmail.com@kernel.org> wrote:

> From: Karp Arabachyan <karpacho8@gmail.com>
>=20
> mtk_crtc_create() registers mtk_crtc_ddp_irq() as the vblank callback
> of its components before it initializes the crtc, and the crtc gets
> its state only later, at the mode config reset. From then on the OVL
> interrupt handler calls the callback whenever the frame done interrupt
> fires, but the OVL driver leaves the interrupt as it found it until
> vblank is first enabled.
>=20
> A bootloader that keeps a splash screen up may leave the interrupt
> enabled, as the one of the Samsung Galaxy A13 (MT6768) does. A frame
> done interrupt during the bind then reaches mtk_crtc_ddp_irq() before
> the crtc is initialized, which dereferences crtc->dev while it is
> still NULL.

This happens *only* because you're using LK and your DT doesn't
have resets property wired up. Consider either using proper
bootloader [1] or at least adding resets to the DT.

>=20
> Disable and clear the interrupt at probe, as the RDMA driver does.
> mtk_ovl_enable_vblank() enables it when DRM turns vblank on.
>=20
> Fixes: b74d921b900b ("drm/mediatek: Add vblank register/unregister callba=
ck functions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Karp Arabachyan <karpacho8@gmail.com>
> ---
>  drivers/gpu/drm/mediatek/mtk_disp_ovl.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/mediatek/mtk_disp_ovl.c b/drivers/gpu/drm/me=
diatek/mtk_disp_ovl.c
> index efa19d02c..eab5013b2 100644
> --- a/drivers/gpu/drm/mediatek/mtk_disp_ovl.c
> +++ b/drivers/gpu/drm/mediatek/mtk_disp_ovl.c
> @@ -637,6 +637,14 @@ static int mtk_disp_ovl_probe(struct platform_device=
 *pdev)
>  =09priv->data =3D of_device_get_match_data(dev);
>  =09platform_set_drvdata(pdev, priv);
>=20
> +=09/*
> +=09 * Disable and clear pending interrupts: the vblank callback is
> +=09 * registered when the crtc is created, before it has a state, and a
> +=09 * bootloader showing a splash screen may have left the interrupt on.
> +=09 */
> +=09writel(0x0, priv->regs + DISP_REG_OVL_INTEN);
> +=09writel(0x0, priv->regs + DISP_REG_OVL_INTSTA);
> +

This assumes the power domain is already on by the bootloader.

[1] https://github.com/mt6768-mainline/u-boot

Best regards,
Roman
