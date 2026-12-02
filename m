Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796207855;
	b=uU3uEJg9FlfqCIJsZ8h34F3GvSX2MKKmslg9N7AEWHEsJT/rh8M4vJ5Moe2EphseCp8I
	 tJcuxhDZ+48x7jA6FtNzv0GnSz2M7HqsKUMucX9oIepIEDYKTYI1/5c8Y7vS5hjbQUGk1
	 2veRoY+w0aXS1nXEMJOOjjT0pE0+q2/HStQvimtlyMhhJCip7BKcMKEzMwh9WDkz7a3eN
	 ielSAXxm6xSua2Sf783ktsnM6iugS+6DzC5VZsEq3pu/1E3S04wV+aaWjriHnJx9aaZHR
	 GAvpFOio4qYF9EzWJjKlL5mL28OmWtBRJWhlN2ULi720bKJn+GFejZplFnNtrF690pA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rPkTslbPEut9gYoSIRiuijxOfks659bGoXSdMBvEut0=;
	b=Qc86RLUm8bUZb3mZyaAjGHqmvjXO0w/Mz92L0ZV1FO7PI0QJGOggqhuPcY4h2WtoZRZr
	 AHctUIY9dpy75sqLXTabxXPv0GfTobsPCsqMiPth8tuMYVW+wV7pl7drgLc8YHiZEBFoo
	 nhlhMJTOM0UjFwX7tK+uFT+yRcnJXrjTxKqHEUiV+hp4cNc+CjrC1M4GrLj/61J5V17ji
	 nXLC2Q6gQI3LxyS/bEniKxGPf5AgirEhTpqJ90gZxOE8VxVpGEQ3CwU+7Oqt4omceiCwe
	 gAnFHZlHSbkyOrQwA05y3Tgho28KARBUQDXuwczHEYFsQxFXyB6nVQ/nlJAVVG01i4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=bMMDAiBg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206B6606A688
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 206B6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=bMMDAiBg
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so9059783f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:37:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796207851; cv=none;
        d=google.com; s=arc-20260327;
        b=pSHeeFF2Eu+X7lhXYbunPJYGY23geL/rWXWlP9OcUh0/Fm0trtE4EYmbC2FBqudsOX
         E/yySJ0C9iNbUb8W43YayFE4TOyZEB7JEa5DP6xFVFwPolAW1nhVc6SBdb0pWVt5U4Kh
         vuRe0nAuys0yzSjECVb6C2XrPvIcR0wv5FqDv1h8ayNi2iMuhoNSVS1CvOb6rSBqM11i
         kgsnxpZNMNsJSAp5y2lgEsh5rD7JNpkKFvZEZBxD+8EwgeQGxxxCu1s4webTT/e+5GaA
         d8fnLQFXNuVwgyV+9yqRr2jfjyXMblzM1EDv/mKmH7Qu+Mf/PpXITu24LHtt0bDI+4GY
         0XbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rPkTslbPEut9gYoSIRiuijxOfks659bGoXSdMBvEut0=;
        fh=JULZO76OFOC2FgIfTrnznGQhmXnYdjXbwtsoaha6Zfo=;
        b=p2s0qCpDPpghMh2cDrkMK70adrEDztMVgmIzb4lETin/jIY2Wqx27H9fcnF0VGFCnn
         ceGo7r2Z1L4sa92DfpTtpz2ELMZhYFYQYv4qA3qU39RNrrwC0BIt7ApUFb2X40RKAmQ4
         m1x8WxklkI7QIOFkRIkpOb7n44rjPnzNpRxzrOys8NLVGVo14iZONT9Wbl2+UPx563fz
         8HU2643+tPsLo3jn/snkCxNlgthA6U3cTlWYswqwENCG1nCmYPivUGVfDRmnNypikdJc
         8Xg38SxAkXuoLWXytH8RTePE2k/3JVvI297ogqVBQfFSi+QCC50Nrevo9lgRsCSCnMOH
         Qd1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796207851; x=1796812651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rPkTslbPEut9gYoSIRiuijxOfks659bGoXSdMBvEut0=;
        b=bMMDAiBgEfa9EtU+gwP54KUkeCGhK5r2YI5dxhxZJir5o7Rrezy685lvYTBd4WeXXQ
         F0pU5EHPAO2PLVlgryhRixIKYukdjdXMfMdvEMeJKFCojQGWoUH9k14xd6eSTNhKa1V+
         hltvkTiCAvtGCEkmKXzGI/iNAk9EfnFOtG9n1blW0CWOoyjLNUqQaLbua+u4h9MzYs31
         cqcA7/Gno33e3kfciOCiofBpYvs7ye/Cb75YGW86T5ommbx7U6qNK6bZ8lM3EU8h9H4n
         9pgLykLav5JzwIhKfiXBpD+ZUF9CemrHnTq+5jnyeyFnUsZf0cY65MQ6HQMMrGBWh6jr
         otAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207851; x=1796812651;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rPkTslbPEut9gYoSIRiuijxOfks659bGoXSdMBvEut0=;
        b=QedFIsxnUFWDhC03Nc78WwzVapR6pf5GpYmQHYqV2fcbTaA4X7skvlhbg2Iv8ZTCIt
         51z9GHeMIeDaqh5VCCMRKURtTUu9tqpqjXWHCq/u0Nd9Sb407TR9w5AjtZnnnsf/dc4S
         j3VgW7TNkvg4i2hPwnXhRkn2AgP5wbj9RwdZoOtXLkKbKx/735zWjqf1XyTiJxU3Cvr3
         QRXxznODmTJKLNpJvRyIcb5fVPAq2FSOPo/hlGRkWDzqq34ucctCxUHn7DCdYRELBndx
         a72tylypgmcx+najfUFBXH6NWdrhp83PrTXAf5FSLkGGBnl1QKevQY9Mi5Dl9B1MmHy7
         1Zag==
X-Forwarded-Encrypted: i=1; AL+hErFCLMWj6n6lRpWETDlarHla9ZGIhrGFtuPv75H6yVInahwTzzS234FgjXFqTZ5Z8xGTo36/3xl2YnHwpNM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yDt8Xlw/rpsEYiuU7cgUpxND+q+/LMP/hhFI+12ME5gtqfzgL
	DMGqIipRH0wF6qXFBLByFeXZUQcvpGen844RuKA6TRkC4NONPSE82VCqhd51ps7s4miG0iW229l
	5XbShwA6i7htah0pRnEZs34cOGUFzffEu200GCKSAFQ==
X-Gm-Gg: AZFdTZfRbVLzyxyX3b2GLBXF+eI0b7kGGYsSpsQOLSIkPb0e/w/6MFwtnXFxSK2kbDy
	vA9uWTi3nZkOZ6A/2Kda67vfvzaIPsUm/WU+D5Dy817hJ41v+LoqFtR0dWy6o6jCfTnlNdjc8Lm
	xqznjE0oy8FMMzt75ayEDUxMJ+bi8sJ1G5nxqCnG3dIOnfZ6h3lMo97zOlQu+xG8LyffS+5mR/S
	C0aKwUTY1O1ZNnPaOc03RNL+z/Ap3alnlsv6veTnLrcJDNE85lVVfQOPD5INEr+9ecBJ9LcugZL
	ZkTJUtXCKcVjNZsBNubCVgAjFxh+usprda0dL9F+2bKNLRfKGkVjmxY3Szg130UmhKewBo5p75H
	+O6iGTIkKtzltvjt8EQ4RwM7PPY1K0kusCcI1CkjosUdHEbzSPTJG8qEagbUws6os1nnYgpEfPz
	h2PlbFb9QqQ5j0bnYysSmbeHFURY6vgzGInjG7Iky2o/2OGlq0sCI6
X-Received: by 2002:a05:600c:5487:b0:4bb:5de1:e92c with SMTP id
 5b1f17b1804b1-4bb88813157mr787375265e9.26.1796207851307; Wed, 02 Dec 2026
 02:37:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130094214.263404-1-shankar.c@oss.qualcomm.com>
In-Reply-To: <20261130094214.263404-1-shankar.c@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 16:07:19 +0530
X-Gm-Features: Aa3M54pH2aVrANcADaFgyvL2CmwSRn6Us2DSU4lCnqbc26cpMKbcXttodZDxqDQ
Message-ID: <CAAhSdy0WQpAYHAhQN7NcaqOtx8Juvfs+x+GHZAL7wuqRiA-QZg@mail.gmail.com>
Subject: Re: [PATCH v2] irqchip/riscv-imsic: Use the global config for ACPI
 fwnode lookup
To: Shankar C <shankar.c@oss.qualcomm.com>
Cc: tglx@kernel.org, radu@rendec.net, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, sunilvl@oss.qualcomm.com, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	shankar@fw64.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 3:12=E2=80=AFPM Shankar C <shankar.c@oss.qualcomm.c=
om> wrote:
>
> The IMSIC firmware node is already available through the global
> configuration, so the separate ACPI fwnode pointer duplicates that
> state.
>
> Signed-off-by: Shankar C <shankar.c@oss.qualcomm.com>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
> Changes in v2:
> - Store the global configuration pointer locally to avoid calling
>   imsic_get_global_config() twice in imsic_acpi_get_fwnode().
>
>  drivers/irqchip/irq-riscv-imsic-early.c | 9 +--------
>  include/linux/irqchip/riscv-imsic.h     | 8 +++++++-
>  2 files changed, 8 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/irqchip/irq-riscv-imsic-early.c b/drivers/irqchip/ir=
q-riscv-imsic-early.c
> index 06726a062b75..0fb5484d0cd7 100644
> --- a/drivers/irqchip/irq-riscv-imsic-early.c
> +++ b/drivers/irqchip/irq-riscv-imsic-early.c
> @@ -248,17 +248,10 @@ IRQCHIP_DECLARE(riscv_imsic, "riscv,imsics", imsic_=
early_dt_init);
>
>  #ifdef CONFIG_ACPI
>
> -static struct fwnode_handle *imsic_acpi_fwnode;
> -
> -struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev)
> -{
> -       return imsic_acpi_fwnode;
> -}
> -EXPORT_SYMBOL_GPL(imsic_acpi_get_fwnode);
> -
>  static int __init imsic_early_acpi_init(union acpi_subtable_headers *hea=
der,
>                                         const unsigned long end)
>  {
> +       struct fwnode_handle *imsic_acpi_fwnode;
>         struct acpi_madt_imsic *imsic =3D (struct acpi_madt_imsic *)heade=
r;
>         int rc;
>
> diff --git a/include/linux/irqchip/riscv-imsic.h b/include/linux/irqchip/=
riscv-imsic.h
> index b7be1aad7774..886f82e52546 100644
> --- a/include/linux/irqchip/riscv-imsic.h
> +++ b/include/linux/irqchip/riscv-imsic.h
> @@ -96,7 +96,13 @@ static inline const struct imsic_global_config *imsic_=
get_global_config(void)
>
>  #if IS_ENABLED(CONFIG_ACPI) && IS_ENABLED(CONFIG_RISCV_IMSIC)
>  int imsic_platform_acpi_probe(struct fwnode_handle *fwnode);
> -struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev);
> +
> +static inline struct fwnode_handle *imsic_acpi_get_fwnode(struct device =
*dev)
> +{
> +       const struct imsic_global_config *global =3D imsic_get_global_con=
fig();
> +
> +       return global ? global->fwnode : NULL;
> +}
>  #else
>  static inline struct fwnode_handle *imsic_acpi_get_fwnode(struct device =
*dev) { return NULL; }
>  #endif
> --
> 2.47.3
>
