Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797170522;
	b=yJRjQs8YJsFYN/SET7nEAttCO3oCBQqmDzV0GMEe/QSnx1t8d3GvcKNLlTnPJ6+nBPV8
	 V5b59q0/tVDUUBvL7D+bE1OuTg/6IkdPE2VwWKkSOXQSKFenXVgwW6Elz82eIW8GwF7+I
	 mLO1r1/eJ/oMl/XaONxb83lGUPfhijLpQSU76n/ibGUscaoiUqZeMZeABlOl7YnL42phF
	 cg+H4p3yWLQJiEIgeX79YdVS0rfor0YvLnIr7zBqnrpMaxFaFIMfzrlb5J6GodFw3Cedp
	 h54HTZ4qXs//3csNxluvHl/sxsCS/jLmOkOu5Da1z2abxnytMlL1yt4zBSw9TEzsrzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
	b=vTwxr/0mOmBaeyuXynFYBmuZIQzdwCEV0Ftnr3fC3JLeelPeXW3L/4kR5NUSju4ukAyX
	 Q23TPpMV4udPJf3cw8TjGTd1lSS6KvDWaMkSKzBTlCq3TvOQQLfi1DWVpQ0NMm1IyHu6a
	 Bifufn1MCsggZ+AT27iM5pQwjzB+/08Oc7V1msczeDvRJYYm6j9ayOJoOIwqoI+5gAZ/F
	 aAUab9sjsXuGoMHq93Crjt1H/1y/X9LHIrhwidKHRCe/IMI4/4Dh2o4WKSF685WBF9j2A
	 GlFJ8blUVu3u5prHNKDCyx/eXShHuO8pwfrOjfYGV29YCmQC9si40FWys59u5eWHyJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTSuHnUF;
	arc=fail smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53518606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53518606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTSuHnUF
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5198302d38so351845666b.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:02:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797170521; cv=none;
        d=google.com; s=arc-20260327;
        b=fId9ticrzgqTDBG0P8t1z44pvrOPOJ0LUpD90JRSl7RKdhCfh72Wl3kh/l69w7d1z4
         ciqhtbmx+Wa+CV/p2el1vNS/oUnCWeV5OHanR8b7L9bOrn210OV43DN2oDaKM4DN1N6c
         tf0hZNJM+JgUW5ayBisMhuE8V1c8Omdva62DNiTkPmpJhPwVwNFpD7exGQ/PQ8N43AEZ
         taur+1BRXTy2jOFd1mjhvvgTLhlbieBBCHas2IBVyK2fBobnP/gBh3y5vDuygsKiMnFx
         9UKyn5YBd6qeyTKpGc+B0aojKS4NyMIXlofKqlKVWbe2Y/wYC+k8QmEeo9lWcFkclUjA
         KYYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
        fh=FX/GglhTAmzPTJTe+uNBdvI8a2YOLT1RvivHYVbbSMk=;
        b=HrxgWfVkwtpD7TkEz9hD9ZZwewm4foAxTB2IDOJeWq4l6S2r3WXhc5ADX0q/hkwP5y
         x+jdsXNXWwGaZnwEkVwFXJ3EH+pyRJ67XsBHlB/0kqvCtbnx/wlkCGAG0lMhntaHMn5i
         umhQS18dLG+jzsfMZtfYpONLr/Gfziynow6t7RUvLemSHWacUNSaN4I/WzONsC0O/96l
         /RRgCTsFj7s6ZNVZbUpb7qeA4UaU2ZECdjdm+jTnNdxADUls5hJq128gAqg+/YJIKvxZ
         YTvJ3QU0s7DifK0mxVKd/xUmYPRQBr0yqPM1SWAdT+NKK/bNxK0YTe0zyI83/kHmEafC
         wflg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170521; x=1797775321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
        b=bTSuHnUFL2Y8Np1BlB2i6940YZZl/Q+VzRRfbxlDXrx5djfB5Rm/0VwVM27745rCe4
         90Qq0TwCnjt/2P8zL2FsY5cuPFddEk2cckdfQ4cv2cyNlI8YeqxqUIynj9niPh+QnYnu
         PZFV+Tb95+C+k3DyvUn7oQwTd150/4Hr0d69QrJWvRhC2NhNs2kZ7DogY/ONbFStj13N
         E+DiiOmGo/88N1Ng+x6Ru8wXyPMjWurcfZ34DdZlIKWvBFu4geC7nd2ydPfPt9xiIJaq
         Ump/P+/HGF6kseE+lGw4knOX9QhFpMWIgdoxt7nUZUF7r74CZkLC5eAclaYD7XTNT2zK
         a3Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170521; x=1797775321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
        b=RaBPLjHZhr1l+wonAgDyZy+CAjhj6UxQBjyjokeE5aNLdB9x4LCP9MDeUI5msVE6XC
         4/mYA2mFpQAc/NIrO23O+KoeQLzkiBUL+2E9N3eW+bYHrdcQQQOlU0yu5myOSzWxspdz
         jPTTT5Jp13xA4g8EwPDlh52qpuEQMxkxQ9FRONEBK5X3OKhqftcu4D+Z9IkNd4Ygq3yT
         jo60EbwERMMPd4wneFoTjlg95WgFRti5Rlm+DdfKMgLOXrMcpEMxLBHr8o2UAyjh5/pL
         LUBgzno4r5viJkhGkjpLFX5vmmi2OcaQLGnkx960STDgRDaEdMVx+AVqMQgbQGm4zlT7
         atEQ==
X-Forwarded-Encrypted: i=1; AL+hErElBsxmirReSGcKyHGvQ5FaJy5s2eeV/RZjYrTFOugFF745pOECWzEv19Y+Q9SmLgtiBDfDngnOhO/2qpo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0Vmq0Y//7L04kNL9dZDLExYBitEGdqHoqrCdSLNS0/mgdfMQn
	tZ5WRwxui6beDrf/RiudXIdPvpaivJcCj2Q+NvoZHfRZomSutU+MRa2g6Va2S2AJduZAwZG2EnA
	zvU8pVJXX0R1au5S3yXWfSo8ZaFm92FA=
X-Gm-Gg: AZFdTZcUUj/bz4JiNewPslrOIrdr6N6g1A8LYmjsvXwB4fz+xuProBi+lN2AD/+r2v3
	2rWbo4MYjVcCCFfWyK2+lC2Pe0TZaoljQjPkJhejhGzYfy95Ho+Xu4PS62LwPMQrkjEc0fNWcSx
	Wv0gb7zd2sDvxFy5B66fO3EXod8nYu5WDtnKFPyXwZYCnOVAx1VrdR67pXGniAm6JD64sIj6fgE
	enrEghLpS01iCmLhxM78xADs8V1H+U8nOYJAcxA6ReNGXnYg/K4PWnGZ6q8FpRSoWpJ0mBGKDRt
	evOgdYFvhE2jVI03SerN70fmXiGjWBTCE7+0K7N+ZDNxVArr32nZd9Eue7F3p+bEa1cPO/lpsuZ
	dTFPOKtOPU1vmNPxwaaBAnIyonXD0v9mmVnkHciieGkBEvjuEUkgTSycj5EO0xMa2zOzWZORFIc
	7ZAaGA1Rbh/v/A5ZE=
X-Received: by 2002:a17:907:96a7:b0:c40:231:6eab with SMTP id
 a640c23a62f3a-c55ed9e576cmr225699066b.16.1797170520389; Sun, 13 Dec 2026
 06:02:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213133433.19460-1-dracen1111@gmail.com> <IaRGx4JbHFzzc-YZXGghiUhxxDQRcHKL-l3be51AZ8JQFEM59WAOoF0tmFKodGvYwPRxzd7kRlNPM-vybm8Lz_TdEdfI6HwFkbm1HQAJ9cg=@protonmail.com>
In-Reply-To: <IaRGx4JbHFzzc-YZXGghiUhxxDQRcHKL-l3be51AZ8JQFEM59WAOoF0tmFKodGvYwPRxzd7kRlNPM-vybm8Lz_TdEdfI6HwFkbm1HQAJ9cg=@protonmail.com>
From: Dracen <dracen1111@gmail.com>
Date: Sun, 13 Dec 2026 22:01:47 +0800
X-Gm-Features: Aa3M54o22Ruaf6SP-HV8wEPCabKnTkdU48UqV5KB_mCF2FM1b5_yv7wZ9MhLMqA
Message-ID: <CABZ_COkLx73YuRe0hqfkbGxj4vGSA2VEZZ6C5HN-QRdV0+a+1g@mail.gmail.com>
Subject: Re: [PATCH] Input: mtk-pmic-keys - fix MT6358 TOP_RST_MISC bit definitions
To: Roman Vivchar <rva333@protonmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Mattijs Korpershoek <mkorpershoek@baylibre.com>, linux-input@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Roman,

On Sun, Dec 13, 2026 at 9:39 PM, Roman Vivchar wrote:
> The same patch already exists [1] (correct me if I'm wrong). Please
> make sure to check mailing list before sending patches.
>
> [1] https://lore.kernel.org/linux-input/20261126000706.15649-2-iasnezhkov=
@gmail.com/

Good catch=E2=80=94sorry for the duplicate, I'll make sure to check lore.ke=
rnel.org
more carefully next time. Dropping this patch and I'll add my Tested-by on
the earlier thread instead.

Best regards,
Dracen


On Sun, Dec 13, 2026 at 9:39=E2=80=AFPM Roman Vivchar <rva333@protonmail.co=
m> wrote:
>
> Hi,
>
> On Sunday, December 13th, 2026 at 3:34 PM, Dracen W <dracen1111@gmail.com=
> wrote:
>
> > On MT6358, the long-press reset control bits in MT6358_TOP_RST_MISC (0x=
14c)
> > differ from MT6397:
> >   - RG_HOMEKEY_RST_EN is BIT(8)
> >   - RG_PWRKEY_RST_EN  is BIT(9)
> >   - RG_PWRKEY_RST_TD  is GENMASK(13, 12)
> >
> > mt6358_regs mistakenly reused the MT6397 bit definitions (BIT(5), BIT(6=
),
> > GENMASK(9, 8)). As a result, programming the default timeout (0) into
> > GENMASK(9, 8) inadvertently cleared the real RG_PWRKEY_RST_EN (BIT(9))
> > and RG_HOMEKEY_RST_EN (BIT(8)) bits on every boot, disabling hardware
> > long-press reset even when mediatek,long-press-mode was enabled.
> >
> > Define and use the proper MT6358 TOP_RST_MISC bitmasks in mt6358_regs.
> >
> > Fixes: 994673dc6657 ("Input: mtk-pmic-keys - add support for MT6358")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Dracen W <dracen1111@gmail.com>
>
> The same patch already exists [1] (correct me if I'm wrong). Please
> make sure to check mailing list before sending patches.
>
> [1] https://lore.kernel.org/linux-input/20261126000706.15649-2-iasnezhkov=
@gmail.com/
>
> Best regards,
> Roman
