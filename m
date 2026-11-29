Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795938530;
	b=imN9JmklomrKDMfrJOxrTZAfze5+mGuozmJNPCOCy/Oh53d2UIg+8p5tphffHCnKE+YK
	 hufeYb25P2aRbLLrZgaEaSbJlB49ztZNOt6+MG1hib6v4eKcaxloOtCKnMifldGtftGek
	 AiJ2wA0nU3Md86js3s4KsrV4rz89ok1Vdbuh2rDmC/75OHLatxnCCxp8VNF2Q0g1HknuE
	 WMSsep0rw2K3U61yLQJwtYdMsLwW1X3mHAAOirEGz6RCH06Vy+vm8o+ZZ2+OMEIjlcb/P
	 QXrhikFBm+6mjxt62I/xz8OA4WSYgyxM0yOhqPSxGP9GT6bKQ8zqHw/vM4XX2XKMWcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TJBejYvyryUEAiGHPouHzK5NjGZWtDbQ+hmIxXeWNv4=;
	b=3QlrswjdNo1kt+lELvi4/mXYaBSw2v2MuBrbWFQfm6stEBTc/Q/7NvpcRdffLijdBePU
	 t9yt43iH0SF+8MlWvbXVM24ZHY96qPNbb7XlkQ69Xj6sbSUj6n/DK5gI4c869H7cGBA64
	 KuEHSUbIn+sDd6OG7qTr6+heG954Fb6ztAHVYLpgTCbaYbMWHBr7taqPPGxPX3ne9gtM+
	 L4PaXmh11G4tLQF9b5qrpOzdGIB6yWXkTq/N+VBQ8XnQC0JcFNV0RiNzU++f5fg9d4wY+
	 rcVxakX0ubOMgTtNO869gK4J2Sl1WlYN2u9MseiYdhoeirE2E7G4MPubcah0IK0xPfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNoo6naY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954B8606A326
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 954B8606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cNoo6naY
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3adfc004920so90678101fa.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:48:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795938528; cv=none;
        d=google.com; s=arc-20260327;
        b=Baejts603BmjPxg25KY/YXGk4xgC2Pd56HJ9krEhVaVfXv5UYmzqh3YOCFKFLc692x
         2EH1KLS09LweBrLZXzzFsLephd8TpDp9Vqh0hTrgQdPP8zAc68+hgO7pU0DRtOb4EwBJ
         /XIQ4kDStTuL3tG2XVVkNHRRtNwlBHXCMAnk/w6iaMLAqSZbLtHFu/TZ1251R+pA6mlH
         ws3r2icD9S7vTbdlA3oNt83B7BCjcOTdmP/MfT3FuhgREA7YEXvq2mMsCcqTt1NWQaSD
         6nQPl1a3MrGl6biUn3/HibmioEuuQVDOp2gMeHdu9LNUnTUs/u0q5ZNe6GvyYxpWsc1e
         e+zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TJBejYvyryUEAiGHPouHzK5NjGZWtDbQ+hmIxXeWNv4=;
        fh=dhw03nGVX1Gjt4vZEHJiM8+gMjCCWX3tdYdUC56O20o=;
        b=k2txQj/z2BN9seC1wPkEPLtac4wtVkG2hJSv5lFW5JBne5z1ACXvr7BFe63bwPPkj5
         pv/sqpL4ZmxnNO93NsU1G1MBgDTJ2KXwTW8tlashMsvN+AFle9EQf7Dyej7F5L7pbOMt
         9eDmWOg9OdSLlvHobVqVjDWGreF7UZlzEpPxL1Jq659w/70zLb5gQhczO4SOKRElTnKQ
         9XBA1pG51xZbYodEC/sELRF0rO6NWgKddCmaFlVQWUqiImVU5nCT66leYw1Nw/zSqT/u
         3KbYeJbm1aaHKmZqTD+wWRlhIV/vIXEKHA1QeTFu4K5JwotDjMd9wD3g/6isichWR15r
         yecQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795938528; x=1796543328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TJBejYvyryUEAiGHPouHzK5NjGZWtDbQ+hmIxXeWNv4=;
        b=cNoo6naYfg1hk4XarwLMFXXKzDn/fKV5cLVBVHGB9D3ZMHRQva0n+iya7K8F3fMVCM
         eCdl65IVTFzWM5CzrrRAV2nl4b+FnGmz8OhaMz4V2t+mbhyt1m8CnLgsx9FcMa3S485P
         PJ1BgsFm5B6vuvq9iqjUIQtLzbElyCEUelLPTpmfR3oGpxGSwUXGUk9nqESPljZkBZo1
         lraMBM5Wbhu7AKth7hH/0lWBc/Dx6wuoFqkEv1uMnMyTfu7FNLyiURbV0d4CT2qaeN2j
         DvPQwWaKuF2JnGr/GGfo0gIbwCJ51VolarUwpewnN8+6QGGNAhmBzh2x336NLv1uR4e7
         wWIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795938528; x=1796543328;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJBejYvyryUEAiGHPouHzK5NjGZWtDbQ+hmIxXeWNv4=;
        b=FPSnhm8r+XO01Z6gGYgpzYAmrZG5La0tqZsuJTlH7mDvbiikqL5UL8GuZiS7dM2kBG
         hHTbxD2hHrLEbJlC3TLukU99kcNGoufgr+j3XisavXPq+o7ji6d6eHneBoLoIAM1380t
         kvDKIQk3+1yd2E69x+1NzTjy1Ei+4N0zG+IVhlEcQhKY0+g8NDRNlRH5aW3FT+HA5WhY
         Vdv0VgGksJq31DUssGQVughZAtj0IGuX2Ryt6gpRg2o6I0/5l1DrUCCxtQEpW1tXbbIN
         lHtiOnAmdTY0umjbfwd2DBm/U7ucnSDCcZDzUywIPt4Ct8Pt+YEUg3DPUB2hUco05yKI
         W40w==
X-Forwarded-Encrypted: i=1; AL+hErFOD+0eOJHpZZMTEbubOdoeCmzTIY6I8ZKff6cCW8PkJjznHTV3txntfbnGTPKbwvmpjyH2HuEN5O5jEgY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/v+M2LbBBTEmQXLhLoAJfMAxHBha6eIuFoqiRd0in83tHGbm0+
	Dk31xrseMrAYX1c2d0C6ljetIRrJ5s569zeKwAGGiNU0BulabLN68VV+w1Y2EQXPARP6VTy/huT
	WvhsW8qSLIl/3pVS0ojScUSY3pKRjPII=
X-Gm-Gg: AZFdTZdr/eWypH18zxaH0oPJjChdc1FzY7OQWKbg3V7c897Y/xVGzMkK18HygbQhtcR
	BNDNgUKlKVAVXmB+VAChMTT9Jj0xOTmzPBQzIGqAP08+E6nrPQwb1kxMkYNvZGsExBU7ZW4/2fZ
	RXNbCLeRZMzymr85TaSKn94qmP5ephTuyU4eKk2bQqhMNS1jkZyYposCgyVRjDhDXBmZlOldnr8
	LK00WPPOjGl9coG8M343vr63h5D+ex4/L+31ZBg9GVPCsUXWzr4sVX/wwNDhW/grfjBnyptVeec
	wCRZcH2QCVzOryZ4VrBGlCR04Yjj/KdhKKo8UaADeRy2LyXy1eqoHM4UNoSofqpLbjVEp+lIFpt
	/vafCfJnexqyfcy/kQBaGlYyFbvHHphOZA4LFxM4CNLji/FV5MU9hP2eJVi0etxRYNgjWYt/3eG
	kP9rcTvbWed0FhIIjfsfSM2wAq1tCb0pTuUoz7q0m+0ual8vnaiiQI
X-Received: by 2002:a05:6512:1282:b0:5c3:3e1f:54a4 with SMTP id
 2adb3069b0e04-5c33e1f5582mr2721667e87.27.1795938527546; Sat, 28 Nov 2026
 23:48:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126145711.70868-1-tianx@yunsilicon.com> <20261126145721.70868-5-tianx@yunsilicon.com>
In-Reply-To: <20261126145721.70868-5-tianx@yunsilicon.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sun, 29 Nov 2026 15:48:09 +0800
X-Gm-Features: Aa3M54rD4o7CTbEBrj3m1yTyoyxz7ZtryOgpbGJpkO5AHRrBDGdTQ5jSyRQJnYU
Message-ID: <CAL+tcoAZrQsDOtDwb7LT6jBi8-ZeMM+5Fr8qhw5+j9QE4cwN3w@mail.gmail.com>
Subject: Re: [PATCH v2 04/11] net/xsc: query HCA capabilities and reset function
To: Xin Tian <tianx@yunsilicon.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
	Junxian Huang <huangjunxian6@hisilicon.com>, weihg@yunsilicon.com, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 10:57=E2=80=AFPM Xin Tian <tianx@yunsilicon.com> wr=
ote:
>
> resources

Please say more than one word :)

I just saw you CC'd the kernel mailing list. Please trim it in the
next revision.

>
> Query the firmware HCA capabilities needed by the ethernet driver and
> reset the function resources during probe.
>
> Signed-off-by: Xin Tian <tianx@yunsilicon.com>
> ---
>  .../ethernet/yunsilicon/xsc/common/xsc_core.h | 18 +++++
>  .../net/ethernet/yunsilicon/xsc/pci/main.c    | 70 +++++++++++++++++++
>  2 files changed, 88 insertions(+)
>
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h b/driv=
ers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> index a6f0149ed..1ffbc2daa 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> +++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> @@ -24,6 +24,18 @@
>  #define XSC_PAGE_SHIFT_4K              12
>  #define XSC_PAGE_SIZE_4K               (_AC(1, UL) << XSC_PAGE_SHIFT_4K)
>
> +struct xsc_caps {
> +       u32             max_cqes;
> +       u32             send_ds_num;
> +       u32             recv_ds_num;
> +       u8              log_max_qp_depth;
> +       u16             msix_base;
> +       u16             msix_num;
> +       u32             nic_caps;
> +};
> +
> +#define XSC_CAP_MAC_PORT_MASK                  GENMASK(15, 8)
> +
>  struct xsc_cmd;
>
>  struct xsc_core_device {
> @@ -33,6 +45,12 @@ struct xsc_core_device {
>         void __iomem            *bar;
>         int                     bar_num;
>
> +       u8                      mac_port;
> +       u8                      pcie_no;
> +       u8                      pf_id;
> +       u16                     glb_func_id;
> +
> +       struct xsc_caps         caps;
>         struct xsc_cmd          *cmd;
>  };
>
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c b/drivers/net=
/ethernet/yunsilicon/xsc/pci/main.c
> index 9b08580f5..42c5a1bae 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/main.c
> @@ -29,6 +29,63 @@ static int xsc_set_dma_caps(struct pci_dev *pdev)
>         return err;
>  }
>
> +static int xsc_cmd_query_hca_cap(struct xsc_core_device *xdev,
> +                                struct xsc_caps *caps)
> +{
> +       struct xsc_cmd_query_hca_cap_mbox_out *out;
> +       struct xsc_cmd_query_hca_cap_mbox_in in;
> +       int err;
> +
> +       out =3D kzalloc_obj(*out, GFP_KERNEL);
> +       if (!out)
> +               return -ENOMEM;
> +
> +       memset(&in, 0, sizeof(in));
> +       in.hdr.opcode =3D cpu_to_be16(XSC_CMD_OP_QUERY_HCA_CAP);
> +       in.cpu_num =3D cpu_to_be16(num_online_cpus());
> +
> +       err =3D xsc_cmd_exec(xdev, &in, sizeof(in), out, sizeof(*out));
> +       if (err)
> +               goto err_free;
> +
> +       xdev->glb_func_id =3D be32_to_cpu(out->hca_cap.glb_func_id);
> +
> +       caps->max_cqes =3D 1 << out->hca_cap.log_max_cq_sz;
> +       caps->send_ds_num =3D out->hca_cap.send_seg_num;
> +       caps->recv_ds_num =3D out->hca_cap.recv_seg_num;
> +
> +       caps->nic_caps =3D (caps->nic_caps & ~XSC_CAP_MAC_PORT_MASK) |

xdev/caps is allocated via kzalloc, so caps is already zeroed.

> +                        FIELD_PREP(XSC_CAP_MAC_PORT_MASK,
> +                                   out->hca_cap.mac_port & 0xff);

mac_port is an u8 field. 0xff should be dead code here?

Then 'xdev->mac_port =3D out->hca_cap.mac_port;' is fine.

Thanks,
Jason
