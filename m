Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797642993;
	b=BUWwbkc5kLuZ6TyxofZI/AnuyRemQRrKBuCDodWd7C86MPPus3Dlhd1Bc7+uXBTWBgjz
	 rXMzyzrEiUBTCyPlI9MWcSMoi41iiuo9JHOM17JXdW8w7IBy132kFsXwj0AoWL/4Sb/z8
	 1VyesgZI3T+CLNH8LQu8YIRWY0CNDstCR0wDFGP2H9l/JXPm0VXgtQP4SAoT+ejbv9nZE
	 rGnRvTC9BSAfYTz0t5F8K6MiCqYWZ2MpM5I4Dqi4hjPftDxuUYck7Jucb9aCCvGW6YY7A
	 CxUe53fMEUcCp/CREU3XLVmxYy5TCDgt1us0ImfmHTI2/hDJmNtfcuJdFW5sUiHVARg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
	b=RffHDve96KhFf/JINTXNNjvPqhEOZzDzYLaxPBHXko0rzS7EPFqo+sKzBB3h3yaldSB0
	 4BkrXe0KgjqYUC/p4cfJ4KLclephumwonfg9QnKXtNXoo5hvGRrtheRmDIDbPfPUq18Vq
	 5FVJ/LyjK6tVBMMzNOUT9Es/cyf6pRQ8DG4qF43JogXy9Mes0UFN615HBceCYVQsj7xUH
	 70aeXfvODFrrFOeeqHPz/5kXNmi48SJIhTGGLIkL9mQG/ko+jJL8o1ZYUyTBuZJPSX2Wr
	 JX4henG7yoxdDYZs9ed7S6u/pNgJQYswMxAe9IAPSddLkvRumSRZ5lV+YZBlKkXc6GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1Iw0Zoo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5F6606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B5F6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1Iw0Zoo
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-680b4095e4bso2280289d50.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797642992; cv=none;
        d=google.com; s=arc-20260327;
        b=PfrDcSEs4J0rti3dkQlFAPH2NccxASidT2tCthk+j5CsElJp/TTqQWt2X+F4prioPp
         GMzbCJzMxOXQp7zAlRJal542w2N35Rq2e+FUwYyRMFU5shVXlpuWhXBWgJsjeWE4+DtE
         pCGkcd6UPkUkRPrX8Du91vwQIf9nHOlK+wiCxEpdS6t3+/72cZJ5rkNIdjOxwzgvs39d
         1VA9A3ryaGV9kASdDTC6sGuGjxjTq4aj7YHPccbtrojY0zQz7MDoTGSh8haIX41CfUK2
         W9/XA+2AEyn+kTIhb9oMMmt16BLxD56ePyRK4lt1G1fVpLUnZl2a+fjIJnfjlT68Hymp
         h+Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
        fh=t1Znk4Y+2gv3fqJ7jh0gCobEWdG0unHYZuqWA8s+vng=;
        b=Uo9XfFfpi/glxUNO50J+4vqUGeUTYl8hUEGTbcvWNk+5S6FXhcjfSHoQ0OqYRdAwH1
         tlaLWn/zNDLNVfaDIlByzVMOfQggSYatRS+Lh7jxYSsDr2gw/nIl3W4NBYMyKM095UDi
         T2mRCKq68G1q/mDvc6QhbGLQ5O8sHr9Yk3A4OmjOFrdOv5MSUl6J/Kr+EbzJq9WHRvne
         tS9rbyLHr64lrJISLbDg1j8krJlJF5HC5jqHm9rpw7qsRTn1+72zABJR4mxTpMoNK7VZ
         Ul40k286KNoUmStmgbArLm45gKYzM6nNIjYjEqPEZSTP1/YUTRnf2Npg+R0TkZww+GFV
         CXHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797642992; x=1798247792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
        b=h1Iw0ZooHLstx4OcXYdR7dgcTPCHtONYtSCjTAPa4YjYBL+7qEIHvdaXaeYu2Zh2r8
         kgx321f4hTZ3VHQJmx+CWOnhwXkHRQxhhtXeJMkJQXVDCbY01/YLnC51SaCa9R8Co3wp
         roy1M0iNSBpKkxY3T6WqHwzpo2i7fK5g8FcaYyRqZLSo1abdwpXTZ9YYG98RtSmdSesE
         Km4mONmewcT6xvIuI6nuSTeejJn1JoANh7rEx82cPkE3nhhhz4IzBPW/15qiB1DMqXPz
         PUKSbZgq2RFA5AsGKZQfwzpIMiW3f1uM0uV170UpUlaQkgTt9mXZ3O4KCkBMocGrLIyU
         8Mdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642992; x=1798247792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
        b=secG3KK76/rq0+Wy+TI77AOcMJbTnDhtzjff7JrQhwks7/s7IEVpiAdoxUOQ57Y/XU
         a5pfY+HXo96Lr7nrDNHXL/+eWzvxmDlaRp3Y0eRLMx22D5xBmcplFJGhKZH/h1RzfzPE
         CD3aI+Ji4K64lCVd1qZLB9kRNOFz8tiZt74j9hoUfwHLiN2ItIRqE4mHvBm+H7xn1FOl
         n/Qlz+pu9MHjJIuONW0eg/EBgLfPIN1UI7wBJcbq4ieAfx53rtUC1sCtPLNlVh348q61
         fN6B2l+KBGTNdpcet/OuGvVdM2wsPRhGWspTn6XUb8r/SF7xtssFHnvc26fh9NTorCFp
         mlEA==
X-Forwarded-Encrypted: i=1; AL+hErFbbRWoez4DqFs5rSYJ5/vTJ7iFaQvSNq+P2+VtJcsonDTgvqcE0Vaa5mG/ikH5+ZPq1raTNNkKWPG2qbw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEu0dyeY0ILfIG2sLWvuIfyGPFH4IVe1lV0lRd9STAtMgerNZf4
	XoDPZg1hUMddf0zZv1nCosalrY+BMEaoNvd7nu6QtA42oPZPWbRaLCSbasTaa+Zlrm8w+q0dIrf
	Lt5juE1LPKjXIiTH1vjMRbAUXHmji4Fs=
X-Gm-Gg: AZFdTZcdzAD+qhqHSmayAGPAm464IV0bB5SfWn4dMewclD7u3/fOmVOF63kO2tt7XMq
	v+bpR0RzD4XcMJ/WxodNR+AF2blft10cXSlli1Gfdze/t0WVpWgYXPpYlQczS7972zMkIF/zH4B
	98WJFv/sDseX8DqAz3Nu2DsyzjtzAtIHma6/uO8G8xUfOr4cmgRmlOwiqXkAhdT5f25/s+ePggm
	YdcJCo3d1Yhs4JvKj4PTGas5YsrqVQaetAOYWxrIkgyQGKnApEL5gra1mFLOGr/+sEmqOTr4/GD
	iw/xVH0SF/ZzcQd60LaYeDMX7s0iq92Tw67oDd5A0nGXUN5e+l52EjUk0nynkX4o00oWyvxe193
	pgx21a/NsSzDxgT7nafA4z4x36ZtL2zy4+yew4tBzJ5S3nS9P5f05gle96DqLIBnnn23bXNglKf
	sIDbTt3G989UcIwAqd4Gh7qik0nglWQGGksYJGloIHrWWM01Q=
X-Received: by 2002:a53:be50:0:b0:67c:1557:7b48 with SMTP id
 956f58d0204a3-681d9e38b40mr31648d50.64.1797642992345; Fri, 18 Dec 2026
 17:16:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-aries-mfg-nvmem-v1-1-9d0f6072312f@yahoo.com> <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
In-Reply-To: <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Fri, 18 Dec 2026 17:16:20 -0800
X-Gm-Features: Aa3M54puTUK06JHQYZI8A2O1sXpWeXVClxGwZUn8BsV45XuCL5439iwSTuXzrts
Message-ID: <CAPaKu7T_s_pwgkMfbcs-r7xM4BEmR2MPqC+iZD40nwywX=QXuA@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: mediatek: mtk-mfg: Fix the size of the nvmem device
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, venkat.yadlapati@yahoo.com, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:31=E2=80=AFAM Nicolas Frattaroli
<nicolas.frattaroli@collabora.com> wrote:
>
> On Sunday, 13 December 2026 09:32:48 Central European Standard Time Venka=
t Yadlapati via B4 Relay wrote:
> > From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> >
> > The nvmem device is registered with a size of 4 bytes, but its only cel=
l,
> > the shader present mask, is at offset 0xd8 of the shared memory. The
> > nvmem core then refuses to read the cell with -ERANGE.
>
> I don't see how this worked for me but wouldn't work for you, so
> I'm pretty sure the difference here is that your DT is doing
> something differently.
>
> Plus, I don't see how you can get -ERANGE from a read from the
> nvmem cell. nvmem_reg_read and its children don't have it,
> and I don't see it in its parents either, e.g. nvmem_device_read.
>
> So please elaborate what's going on here, because currently this
> looks like a sensible-sounding but incorrect change.
I am seeing the same issue on v7.4-rc7. I think this is caused by

commit ae35ac13e1a527e9daae791598cbb1c11e0026f9
Author: Sanman Pradhan <psanman@juniper.net>
Date:   Tue Dec 1 23:26:56 2026 +0000

    nvmem: core: reject reads and writes beyond the device size


>
> >
> > Make the nvmem device cover the shared memory, as its read callback
> > already expects.
> >
> > Fixes: aeb6d7c676f9 ("pmdomain: mediatek: mtk-mfg: Expose shader_presen=
t as nvmem cell")
> > Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> > ---
> > The shader-present nvmem cell is at offset 0xd8 of a 4 byte nvmem devic=
e,
> > so panthor's read of it fails with -ERANGE.
> >
> > Found while adding the MT6983 (Dimensity 9000) GPU of the OnePlus Pad.
> >
> > I used an LLM-based coding assistant to help write and split this patch=
.
> > I reviewed every change and tested it on the OnePlus Pad.
> > ---
> >  drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmd=
omain/mediatek/mtk-mfg-pmdomain.c
> > index a52e71b3912a..e6e4be81016c 100644
> > --- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> > +++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> > @@ -888,7 +888,7 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_m=
fg *mfg)
> >       config.dev =3D dev;
> >       config.read_only =3D true;
> >       config.priv =3D mfg;
> > -     config.size =3D 4;
> > +     config.size =3D mfg->shared_mem_size;
> >       config.word_size =3D 4;
> >
> >       nvdev =3D devm_nvmem_register(dev, &config);
> >
> > ---
> > base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> > change-id: 20261213-aries-mfg-nvmem-b155050b80d4
> >
> > Best regards,
> > --
> > Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> >
> >
> >
>
>
>
>
>
