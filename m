Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752198;
	b=AC/YZx9AoGA5Pu9KOFDEWaO32jiYIcJT3WZFdjQ30H4dnJOvmOCn4Gt6MtoAHJbvA06w
	 gpbXAHPlyCQE7pNXj5wIWnsez8OLpNSirgXpmFt0JlLoIXwkELYaVZcnAH+kErEOW45us
	 10SGYO8toBLBZ/gekMTGME/KVr/MQSOZJ8f9+QHaSe13d/KUxeBYCQtqsxT4AY07+WQI/
	 t/F8WVtUIJWbD3n3T3noREA3PNPwRuwzPnOOpvWrgskC0jabn/9wYlyyt878QCwLcYP9L
	 L1MjJQ/JQaOuKIegC7/Uc9QO4F7yuJGRYVnm5KBW/sEf3ZEJaKhf3Gn2rTQO1a+co2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sv5kKevj5Jn0ASasX4mpCA1GDy0JpnX+mbDw97UY5aE=;
	b=Nu17IxG371HxESSf+9XWImTZvcayPJgB+Gf9puyEoLSillIv3BPs9H611CQMnzBdyem1
	 UiJ2W3BLHQy8karQVGqB7QhhmEgliouziyFATqF6kQh/uKb3vIaf4smVWbKNqCuF53/u1
	 DIt45WGvab9Jt3V8AFnMAFLF1yehwhB7GSFECCaQUTCwnVAs1m7AIFf1dY+VU0gL1Rd+q
	 d2CEesWpCdjaa2aZJ5QgWbcicJOmpxgv99+C2uAVe1pTVUDsnBOVFddVQVVNAeZjQYczK
	 tTzPynTUqwCdq4XV7FJA8xPRG/jeYALxLeLscSiT1cb5LZHq4nLQnpCgyj4OUDcA1dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHFUjxXb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2244606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2244606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHFUjxXb
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8629ef48703so55593a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:49:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752197; cv=none;
        d=google.com; s=arc-20260327;
        b=VLLa8+8FulfeQ3iEsvOUK7CCuwdImknCSAuKCOVBysJpKS6B/LS4RYR3J+hB7H2Hh8
         JfVLH5jcuOhepm1FcwQRL809m1c1kztPwPpClSk7GQmJsJ/q6B6upGXejwVv7mSVp0+w
         Pin5P3LXlrqwdkIwMjWD2yeBVxiEGec9i6mZEMs/DIpkQBW5EJEGt9X2kbDnBX2nyHj7
         RIhgiI7KxC2UoAOD1iHGduNLH2xSh7BM5dQ/FqIQiYT+QKYc5NJq3sw8JE+slnfOwMWB
         9QdAgSIk7BHHTQgMKfYXIsgCzB3Qu2onZB2XTHm1NjdAGOqk4/iDBQulDoaVYjEomBvq
         6xdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sv5kKevj5Jn0ASasX4mpCA1GDy0JpnX+mbDw97UY5aE=;
        fh=reiQq1bKEq1C34IWS4ebzUYEuFwjHZiU7M84NsgtOS4=;
        b=jeQ9IPSoaEGUCns0FUiayNCYh45vCyAEz/zRa+CCEBzIYjr3Pywa53AHbdHORpYXf2
         +xsU9bSYW0UKM06VhzCh2rat50G11PsNbGGK6INbCVje7tThnvFGUc+t+yqcFwnYQLUp
         OBJDeHqCyrzNolIt1ImW7cuXOujRiBmaVkrCxvdkvOHaCfJyQXplhSY2Nc8q9aBS2yTp
         sAGq0VZI6HaLKwLydoCm93GXJETwqYOLwTtp1XIMqZZAFoADIgHi+uU4dCjCPMXTp5mS
         gindY1Hq77vp/fh1HVMtirS2ZzHtsBb2YqWE+AGtc6IRqV6/htpzqHEhNTQolBTGzO/x
         HHHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752197; x=1797356997; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sv5kKevj5Jn0ASasX4mpCA1GDy0JpnX+mbDw97UY5aE=;
        b=uHFUjxXbbMqQK2oG2dVFuUwr13zXtLZT7KNWCbH339dpXDpSknrqO3SxcsdtLhL54c
         RJsNkvJGl3k5pgkTJRg4D6BYFjCSYQWx51atOB4xPbkytiXJgFo7BCmp4nMJGBXSh3DK
         gUuFxXPJoFmtKSGJqh4MwbG9foihKGrbnpWsGDQNkWN7rMT4xpdgxa1D0JeARDpoJD+N
         zlkCdc/lJQjx6Zz0zpIYkyUnGePGcZ8hdxJbf6MiAT2KvQ6vQXUZlEt6H8u1ufwFXytR
         vqrQx8pqzGTgDiKcGe5EXsP4hmLEu06qpspLtImKLaa4GdFOuDmJupuPCCX/W19vkwch
         7EQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752197; x=1797356997;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sv5kKevj5Jn0ASasX4mpCA1GDy0JpnX+mbDw97UY5aE=;
        b=wrkGQ9E77R3SN47UON1FR0gy4T2Iesse4Uznv2MssqdvdvS9Xrhfb0odmkGV2RTYzx
         4AjI3AWACdfu4PgiqyKTPVs1kb/SKUIIfUUknlZhcdHUXrPW/XlGJo+fr/xAeqDaJ05p
         T5PYOc1UoNINXG/xMu+rLBY8ctvVtf2votRL/4La/ll4EER/Bjixr4lWmHq0WM1hNLOp
         YdIM7ZOQ/XQmNjMgoADInlDJUmUudULjuirbPoip614uApx2wewRlJ0q+76TJH8/WUW8
         lxi9vmm4PBzaojkm2Hn0MCrraN3bOdL5uz6I2K50Vc7HJoCUZehvB3eg4kdmU0Gw+WSN
         g5DA==
X-Forwarded-Encrypted: i=1; AL+hErEfYW97Wz5g+v+aaudzbiMl1gt0/M5ZUFRcws1V9g1Udx4zTEWQnLOxKEPyGfVpZmTtTIsGY6knE/Ksd70=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UWZ7iD2AXcE9q9wAfRlJZ4nIOjoCZ5X2NUt+aINZxDGaoo9R1
	epSIwx5KC1COvH/nKhwrr9eqiIThPdE1nC4WDoct0SC6JG+iYLQZpWHs6ndNokCqPAQzPAH7Iqe
	DhIPyHAhXu4hCSb2U2tY2zWSd3o+NuHY=
X-Gm-Gg: AZFdTZcq9tp2iLK85rnaGQE/QNRRCi/5A2fcOkIuBd7khjBGMj7LI+kBuRxQUESDneq
	5x8JKbTIZ6dzgFHPYHkzV8pCZ3vkudEQl15BeDNWr4TAGJVnwS7XPOh625Ci3OT7+am8q/plF/0
	fh/TrZflk9SP5bC1eL5/ZETbEkua4KxZnEnlus2HlLfmjJPm+7efU9qhxIoNMbMCr/y+U/2okQB
	nZLVO7V9hU0bWLeIoskrvGqz6B7vF9BopCdQwws5tEO+KFaeq00BXxoSsmPWiH9Zr/RENTVCXku
	2ZSxgKWWxxC8kBsfPs20pbWvX1pSqW/tvgI4aErlsgDLfh7+/VTTeD1wg7icRSdPYbf24Ws5uyp
	R7EXwMvdmI1XaP/VaZvaOoCcUmd4hl7nSC1eLTRXcrbPK1NUBKZic3V/rs4Boff3jHsuQkacolz
	SfAzpiMa/eaiGPt6VvEInN5nohF+U8uS3K+3VEEWD6iRmQ9Cqy1HlcrOb0J2VPIFU=
X-Received: by 2002:a05:6830:4491:b0:844:4959:e840 with SMTP id
 46e09a7af769-8643c43d5e3mr33381a34.21.1796752196738; Tue, 08 Dec 2026
 09:49:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com>
In-Reply-To: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 8 Dec 2026 09:49:20 -0800
X-Gm-Features: Aa3M54q8QQ19Cwa4OpScCCnnIO3ucniArC6-wUKb_gEQbSyNt9cV7Un1Q2_LyPQ
Message-ID: <CABOQOSUJSJHMUfSDo1nKGVfmY-x+d0bE1DdcOHMxFbgXAZOtKA@mail.gmail.com>
Subject: Re: [PATCH net 0/2] net: ethernet: mtk_eth_soc: fix PDMA transmit DMA bookkeeping
To: dormancygrace@gmail.com
Cc: netdev@vger.kernel.org, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stefan Roese <sr@denx.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 09:46, Gleb Pesin via B4 Relay
<devnull+dormancygrace.gmail.com@kernel.org> wrote:
>
> PDMA packs two buffers in one TX descriptor. Keep the skb until its
> last descriptor completes, match each DMA mapping with its unmap call,
> and clear the saved lengths so ring teardown skips completed mappings.
> The first patch also corrects the shared mapping-error unwind, which is
> used by QDMA as well.
>
> These issues were identified by code inspection while developing the
> MT7620 port. With these two patches applied to net at 06fe740f7bec,
> mtk_eth_soc.o builds with W=1 and KCFLAGS=-Werror on little-endian MIPS
> and arm64. The standalone pair has not been run on hardware. Earlier
> WE826 tests covered a larger MT7620 integration tree, including active
> teardown with DMA API debugging. No MT7628 or QDMA hardware reproduction
> or DMA mapping failure injection is claimed here.
>
> Codex assisted with analysis, preparation and validation.
>
> ---
> Gleb Pesin (2):
>       net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
>       net: ethernet: mtk_eth_soc: do not unmap completed PDMA TX buffers twice

You might want to send this in too:
https://github.com/dormancygrace/net-next/commit/c865cc487e7008aabd7a6616be5515b7541a657d

I can drop this from my patch series in v2.

>  drivers/net/ethernet/mediatek/mtk_eth_soc.c | 32 ++++++++++++++++++++++-------
>  1 file changed, 25 insertions(+), 7 deletions(-)
> ---
> base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
> change-id: 20261208-mt7620-pdma-net-20261208-71a1a9b539b7
>
> Best regards,
> --
> Gleb Pesin <dormancygrace@gmail.com>
>
>
