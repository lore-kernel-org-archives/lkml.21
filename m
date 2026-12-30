Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643979;
	b=GnSFDbI7GM27Pl59sbVT3Jf066wQFzCtuDubavwC1z2ViakCyPxatWdEMQBQ26F8emOQ
	 buS3xoZK/kj/tPX5QzaEDegkPeiE583Q1+9bkytY3yk4OFrl270POAX9NJRR6XzllMNbP
	 kDg8fCP+zNwrXMUkQkk2E9iLJz2JH1tAsiBRoSrYscBpQF6sEwUohf9NKyBfhW2c3QxKZ
	 /WSUf5HV1jeehDMnHcpJIsFt7EhYIgPHhIjnObzlVMmdQAJuNPK2vvmmQv6h/uZgnsLbq
	 8R9IFdeJX+CWXOJD9CEFM+gbDlQX0Zbs/TozLjzTtp/s+hhgDyIGRgaO1bpoza44ReQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643979;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:In-Reply-To:References:Subject:From:Cc:To:
	 Date:Message-ID:User-Agent;
	bh=D5gxmxv78LMqoDHF5Tes18rIAJkO7vvn9AtU9yHoeWI=;
	b=4oxpJBPCdvxnrbMbm9fxYvr56KWQvbL4cCiLFPHEE/lRP66wfW8TOBOCf4bmPFG4T0DD
	 yubTa9GF7LbnU51WLrU8q39UzV5yYZEcq0YMYCdC4kzvgr58VrmCTvLrKoMvkcuHmxMTk
	 /MqxE495C+FC7u/l3qAk7PMsTpD9jtYf/5qCYLbCBx0Cr4pG8fUm6W91W4eQ0OLpzK/Av
	 6Qz2AZdADpbVWp9iCjpg1zi6P+o03evWtGICXKSCCZ2FByVWyDg6Gg1zBkk3IUCuK6Ouc
	 TqKR5nNzktsi5ABkxjEvN3De7+hHkhyLEoCEA4BMYoTjHGiYTMoBpNTiRteT18L09kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=midY30Sf;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (unknown [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5467606A690
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5467606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=midY30Sf
Received: from monstersaurus.ideasonboard.com (cpc89244-aztw30-2-0-cust6594.18-1.cable.virginm.net [86.31.185.195])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 8714BC0F;
	Wed, 30 Dec 2026 16:16:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798643795;
	bh=BicLxW1HYURkBe4yUT3VLJPRQzTMZFBebUQTjeAsjvA=;
	h=In-Reply-To:References:Subject:From:Cc:To:Date:From;
	b=midY30Sf0PHsjnfVD5sVYnYDx2SdLnFTCxtQjecEbRRfKoM/Qcsu+mzGe7aUS/SJe
	 TsQLLTbghCuFpbljhtQHzdEg4lVoWPKfBirJBlXzv8qaJVuIdafTPY9zXMJcG+Jgh2
	 GSPApSCwY4n20QQJG289gOoGQvBstyUsNh+XwjSs=
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <azT-F0J711lSrwJt@stanley.mountain>
References: <azT-F0J711lSrwJt@stanley.mountain>
Subject: Re: [PATCH] platform/raspberrypi: vc-sm-cma: fix error pointer dereferences in error path
From: Kieran Bingham <kieran.bingham@ideasonboard.com>
Cc: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Florian Fainelli <florian.fainelli@broadcom.com>, Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Alexander Winkowski <dereference23@outlook.com>, Juerg Haefliger <juerg.haefliger@canonical.com>, Phil Elwell <phil@raspberrypi.com>, Jai Luthra <jai.luthra@ideasonboard.com>, linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, Dom Cobley <popcornmix@gmail.com>
To: Dan Carpenter <dan@pereq.eu>, Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Wed, 30 Dec 2026 15:19:32 +0000
Message-ID: <179864397207.2788969.9900817273668076980@ping.linuxembedded.co.uk>
User-Agent: alot/0.9.1

Quoting Dan Carpenter (2026-12-30 12:50:31)
> If dma_buf_attach() or dma_buf_map_sgt_unlocked() fail, then the error
> handling checks "attach" and "sgt" for NULL and passes the error
> pointers to dma_buf_detach() and dma_buf_unmap_sgt_unlocked().  Set
> them to NULL before the goto.


Aha yes I see that now. I was confused at first, but indeed.

>=20
> Fixes: b67867ec7ed5 ("platform/raspberrypi: Add VideoCore shared memory s=
upport")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
>  drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c b/drivers/pla=
tform/raspberrypi/vc-sm-cma/vc_sm.c
> index 7ba6e1f2aa6aa..d9535b88f936e 100644
> --- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
> +++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
> @@ -431,12 +431,14 @@ vc_sm_cma_import_dmabuf_internal(struct dma_buf *dm=
a_buf,
>         attach =3D dma_buf_attach(dma_buf, &sm_state->device->dev);
>         if (IS_ERR(attach)) {
>                 ret =3D PTR_ERR(attach);
> +               attach =3D NULL;
>                 goto error;
>         }
> =20
>         sgt =3D dma_buf_map_sgt_unlocked(attach, DMA_BIDIRECTIONAL);
>         if (IS_ERR(sgt)) {
>                 ret =3D PTR_ERR(sgt);
> +               sgt =3D NULL;

Agreed on both.

Reviewed-by: Kieran Bingham <kieran.bingham@ideasonboard.com>

>                 goto error;
>         }
> =20
> --=20
> 2.55.0
>
