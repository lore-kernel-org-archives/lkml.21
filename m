Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848243;
	b=ks/J61xEnZX3cvkEQaB6DiwnNwJ71mgAzHTro7pXN5r7hjyK2GqmnPYpH5b+xEJ8cAgo
	 h+hmW5OmnolD5FOMdkOn8VgWmzh2NdMWm6BIJ3xdmMDQw8jcN7YRHxqMMZ2rcneSLFfT9
	 fET/9RZdu/JCB1XyY2qHAI4Foaklm+M3JpQyvBKxdCYHDVEI7/wJEO0r/fHCb5hOj+w/R
	 grVPW4kzyMNK9ywufTPcY+c5R1B8Sv5selnIOSQQt90/3hajcdtPXJAFKeKvFZKNPX4ey
	 tKLd7EpPXUEVJyyMJTNx4cU9c0TsM8SYIB7H47maH1FFeKWf9SGh9f20jj/qoaqFzpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=etj8v7sZaJdL4CauGa5L87myHyeSbToB3Xm1Nv8rsFE=;
	b=iLyyhBzK6XXfYQ4qMUrVYFMlMzK2LTzDP6mAA/nLZRjLJb4blSpVN9mA2IIIy3XvaT8K
	 +79Yj0pKIMIH1/EZUbQS7cUQnbsAlZFamelKcIhsl5BDY8+uQNe1roP4S9ofthvQ/gndi
	 yGdo+MKM4WI9ygbPcanNSBoTDUhqrIXsuIMmb8qjKKaYmkJ3bg+8o3NQeuWkqhC0muR+i
	 JhsMHscoeRwUY6wL5PcAui+V2R2B/QZv4qy82//DQ4JOHktSAhhqJVmlAKJC/0urlMlAk
	 HoKn8z5QdlnqnpQJd7UEnJBcZOCp3dBNIOnkxbXMEJmpyHvao89Bdpb/3sisMH5foyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfMtUO6d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE980606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE980606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfMtUO6d
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-681fc99628bso394365d50.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:17:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797848242; cv=none;
        d=google.com; s=arc-20260327;
        b=bPf14hKQGRYmd9XVH/cLPgRG3c+sk3Fyp90ZOxMkj1PrLUdvDDwv1sXS2myUZU5YSH
         0RC33BStvtxU6e6+k6BrArmBGvXOyI2pcpCABF93kXH6CeEXIRyHY9ZUifvvLD1nH/pE
         T+JOyU8EA+KzqWwbZpZJDHdACc4vG/0hIdLoYb0DwFzYQWUT4p8Nv36y67j0wXUG6wDR
         UAKAiPBtbV0msWW7syVXkT3WGth7Xk3RMslOEcCp6R7wZSJStoaxEJXycKdogZXY3ZVA
         ppL/8ci9Q4EhLN8hDUdbjRV8sbHn0XijYnUZvdIhndJGv1U5gMziimHJ70g9BA5omLka
         Kmow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=etj8v7sZaJdL4CauGa5L87myHyeSbToB3Xm1Nv8rsFE=;
        fh=+vDB4qaDVEa8Qnyok9VNQIWMRZOR9u8Bz/yUELfq1mA=;
        b=MufT+HwE+jgvd7G21O8XgXCveiNwoXyIdCiGDKDqklhASsYMJobNIlguz4uetGfbTx
         9TF1YddnKbgmHm1jbHpD6ImBDC5tl86g2fJL3dFNXZhTCQjGgdd+KvPYkfqBMHerM+cM
         eB0hj76ieLOTMuVdrEU+I1CCSHfw1btmUc/8bY4yBFX/o8ZgpJg5bM2QB0c/t932/JZS
         np0z8xeeNvw1v8QbnPuwCwiFOgMpje4DzkqPJkGHgyKZE53giiQhh3fLWmMIF8v0JUKF
         VLJUlj8/kt0x2l8QeIBnelA1281KEazJ5g/JOFe5NOOQYTt4i//nf8Ehdmzm49OcmM5g
         dmuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848242; x=1798453042; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=etj8v7sZaJdL4CauGa5L87myHyeSbToB3Xm1Nv8rsFE=;
        b=wfMtUO6dYDVAnuyOobcjGfUOS0nBMNNiuGYIr/P/1q1oTSgVcEK9/XEyHRKKKZW7bi
         +ckNIyv6DZgx8vnpAcd1kwqxWlr8yPJiwj5EjZcZIMZTbXNUi5plpTgMG+s8H2Zhfk9S
         dQB5PUA5BrbQNm2O5gSmFc7Q1/tKe6VmQ0mMtp/KbuNLaYGkwphuqT8vJ0RYoqCN/XIX
         hsGnWW3/oU/UjjwhGamYQ6QqomaJmJOnK0Sv1JhFb0AdA4NbHyJLlHL0aHdCgfp6QoJW
         LRbteCVG3O2KyGmae8tNHBuiwprqtOuprUzXBhSQqaTd/uXzL3NjjSQT9gH8CGU4HrVC
         7bnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848242; x=1798453042;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=etj8v7sZaJdL4CauGa5L87myHyeSbToB3Xm1Nv8rsFE=;
        b=aUVDk/tRlBoShOGwt10IWnF2mfpAXym0ppzK1Q1RXgFYZGq4By6i33sVkJlTmXy5Gw
         zQGua89OKhoquBsZjfFe1WwxluilUv3F9z1pshR6lFZTAw36zBPBRgtP2HoULsIyefiw
         xmwFvoSmtsVt4unTCPBrXo3edJoiY0gD9hh3TQNPfBDVe0rTUvyWD59zMG/PkEaWRxa6
         PZJpiOVn9kGjzDddaZ+N1Eh4w4Qe+HXyMrS76bC+28+k0/2aS+7eGBp7O5q4YQKNr0ua
         XsGqcazc/ZGlPHpcNPq8DzJKGJl3ZQ0alK13eczysESmiC9Xbx+BEKxfaD3hw9+2+vSk
         KZNg==
X-Forwarded-Encrypted: i=1; AL+hErEP3uS3cwMRZd62Ac5rFQB7zVv0AyaZtmYVR2xhuycHgXnvBqZeJh3gVmFpToI1kDsU/uGlyQnvMU+up/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3P2qjCOEgoHxgwPDvSY3mnBnEuYrkqHohW8TcQ32543whb2B7
	y6tqf66rJhc+SlAgBpbLoAkqmA3JoRQ9LwFcbGylQATds5/aQMg9NFwuPBDmbst4ykPfjNJXa+Y
	GFcgz8lL1YKwEMHaeehIP/PrXHA9SpENa8IMJzllBBA==
X-Gm-Gg: AZFdTZddP40N0/TQY3UZRXs1zgv2vnxBvadXN91a1tRkfc2Uy94fQ9yEZzxBeApkfju
	fkr/yG3Iqd00oCJtNXnDXCeX4AVwsRDXedfLsRnYvjSLSrpP1K6jutrnVwjxjHlJ7hwtUKH/6gN
	GW6zs/+16t0qmcHSiQZLTldQ0EATG1sfhs9aSW+b/6d7hibCEJhwYLLSQV9LKJxJ9PpkXVSxbR5
	dXHUwsbkUuYqZKozDk60JswPn7p37yxbRU4TzFK1x2eFiX+0InC4y9/rJBThyJrmn7F4jBCuom3
	I4YzFoX8tzKRfJJocnWVTHb87SWrx7UQDjOQMwz4Pry7ax8dq9pLx02dsje4NWP6PAI3lL12XAX
	F8DFpQAnYqGavmVghmXL8AlkZYKQcog+H3KJqYg+Wx/dZlfcXj/o6zoXQ
X-Received: by 2002:a05:690e:108e:20b0:681:d869:da0 with SMTP id
 956f58d0204a3-681d952331emr1476079d50.0.1797848241839; Mon, 21 Dec 2026
 02:17:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220122132.4030-1-davemadmaxxx@gmail.com> <20261220195507.GL21659@unreal>
 <0f950fcb-8b1c-416e-8e63-d50b3c066e39@linux.alibaba.com> <20261221074926.GC15982@unreal>
In-Reply-To: <20261221074926.GC15982@unreal>
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Mon, 21 Dec 2026 07:18:30 -0300
X-Gm-Features: Aa3M54rTFa9ecvxWSPAuA7GbNjz6cI-VbEmgxPQyqkqAESQowVghMtoRbq837dU
Message-ID: <CADy8qZiPqjAnUUPfCRU7ApV_rAf7Lmze_BEOtgBbvRHwdXk6bA@mail.gmail.com>
Subject: Re: [PATCH v2] RDMA/erdma: fix PCI region leak on BAR mask mismatch
 in erdma_probe_dev()
To: leonro@nvidia.com
Cc: chengyou@linux.alibaba.com, kaishen@linux.alibaba.com, jgg@nvidia.com, 
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> The Linux kernel does not follow a defensive programming model. If a cond=
ition
> should never occur, add a WARN_ON() check or delete it.

One concern about using WARN_ON() here is that, with panic_on_warn
enabled, a potentially recoverable backend configuration error could
trigger a kernel panic.

Would it be preferable to retain the existing validation and simply
move it before the PCI resource reservation, as proposed in the patch?

Thanks,
David


On Mon, 21 Dec 2026 09:49:26 +0200, Leon Romanovsky <leonro@nvidia.com> wro=
te:
> On Mon, Dec 21, 2026 at 10:37:16AM +0800, Cheng Xu wrote:
> >
> >
> > =E5=9C=A8 12/21/26 3:55 AM, Leon Romanovsky =E5=86=99=E9=81=93:
> > > On Sun, Dec 20, 2026 at 12:21:32PM +0000, David Maximiliano Hermitte =
wrote:
> > >> In erdma_probe_dev(), pci_request_selected_regions() is called befor=
e
> > >> validating that bars =3D=3D ERDMA_BAR_MASK. If pci_request_selected_=
regions()
> > >> succeeds (err =3D=3D 0) while bars !=3D ERDMA_BAR_MASK, the function=
 jumps to
> > >> err_ib_device_release, bypassing pci_release_selected_regions() and
> > >> leaking the requested PCI memory regions.
> > >>
> > >> Check bars !=3D ERDMA_BAR_MASK before calling pci_request_selected_r=
egions().
> > >>
> > >> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
> > >> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> > >> ---
> > >> Changes in v2:
> > >> - Add Fixes tag (suggested by Sashiko AI review).
> > >>
> > >> Found by static analysis; compile-tested only.
> > >>
> > >> drivers/infiniband/hw/erdma/erdma_main.c | 9 ++++++---
> > >> 1 file changed, 6 insertions(+), 3 deletions(-)
> > >>
> > >> diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/infi=
niband/hw/erdma/erdma_main.c
> > >> --- a/drivers/infiniband/hw/erdma/erdma_main.c
> > >> +++ b/drivers/infiniband/hw/erdma/erdma_main.c
> > >> @@ -263,11 +263,14 @@
> > >> dev->pdev =3D pdev;
> > >>
> > >> bars =3D pci_select_bars(pdev, IORESOURCE_MEM);
> > >> + if (bars !=3D ERDMA_BAR_MASK) {
> > >
> > > I'm curious: what are we checking here? Is it possible to get a BAR t=
hat
> > > doesn't exist in the hardware? How can these BARs differ from
> > > ERDMA_BAR_MASK?
> > >
> >
> > Hi Leon,
> >
> > The erdma PCI function is implemented by software in our backend.
> > The check is defensive: it verifies that the exposed memory BAR layout
> > matches what the driver expects, in case the backend gets it wrong.
>
> The Linux kernel does not follow a defensive programming model. If a cond=
ition
> should never occur, add a WARN_ON() check or delete it.
>
> Thanks
>
> >
> > Thanks,
> > Cheng Xu
> >
> > > Thanks
> >
> >
