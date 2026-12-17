Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797508740;
	b=5C26BCAx8TldaZKK8rKKJAkzx5bVHShrchzk0vAr6g5ZU5t6Tm5ZcNp/1w0MjzwVMaPW
	 arXcZz5mlvR3WReFyxW7IDKAJ6LYE7e/beDStZynitik2aa69GpaCz/YKgNTR9S1HG1/Y
	 c8PWHqgPncf3T9/wvC7zZxpdWvo0yBAvb3/iyAkNfGh7qYZ+NO8jehk/KL9zuNLunzGG5
	 O3GAkXISW3BBlf7ypZ5KCzSPx0CE9NItLxVmH+IA953XJ3MKU2aTbdqe3+gqkYgI2+KEn
	 ZD4IdTf1DLaTPGase3WgZo3bOZHM/uqhi0U9zU00+rLS82anl5qOx5fFP4CtoefogMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Exus+yVv2Ka5Pmd0nQLZRYMbBrUBW8tRvWEHT+jdJQo=;
	b=DD1rgJxIubp6ZYypVpKqE9oEhhe/BafuJSrvgCXHMl93I3UY5DEZ93aoQUxf+zMR7uQI
	 aA03eFTkhfbgz/CjO+ozH16U1BMa/EsjrT4aq8IsAYHD+F+Tes/0kTNzeg9gg3xegnRuI
	 0UZbFIYrqnw7zmuqjgQalMNp1YJ6bMxd3OPlIAucXAQHYf9SLH22CLSivyvnVHogzv8V0
	 s7lXup8Tbf+rAVeifjI+/orR5WFaA6OBoyCqhz77xWYe9w2ghUezi2IMhuo3lw4/BxvxY
	 bk2JTWtb/InLxuPwKwnMntMt2gjg/W4qE00ZvPolM4e7LZKe4fXHlH6mP3X3TFLVUTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xj16bIW6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1237B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1237B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xj16bIW6
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55995a9ca3so91573766b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:58:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797508738; cv=none;
        d=google.com; s=arc-20260327;
        b=OCnypss1cwCXNGsGbcqK3gMqdufPTrv6u5lvnTRN2TGT2An1hPZXwQOKOgzJa/QBcn
         2XibflWHVG1uTlc7tz2nkchq6GcerMFMrxa9I/Iuhn9LoyeyImbGdNeOADrqpDvkv9hJ
         ydNS0Y8Qz2IvdRchf2dVtZLugY9CGFuInJUnedVPjWIblNQS0X/2SYz0jslQbsHtGjFc
         R1kZ/1yJjggVGmNU9m5rNh3GsCwdWvZh3ndNA6DPJwwfhqvaC5rdcJDSnuvn3OpzGca3
         shbji9lMMbwumY8nOcNshoDasgUXFRNcocLhSW6EBME91+LVeXglSEZ52J5c/3oMzlFu
         9vgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Exus+yVv2Ka5Pmd0nQLZRYMbBrUBW8tRvWEHT+jdJQo=;
        fh=w8FEvxeBR0CyA3y7uSZoSUcleICWhKu3XNKoIkKP3Lk=;
        b=A8o4EktfJAOIH+Q/EEUDGyCNGpnFeMxIpRYJSEBARlArWJxWw9wl5D8deafWmBScs6
         DRo59WXH3YCgdemaaxt8eh8g86+p2x/5aipULVu/e8wx0m7Hn5BqTuciRFWMGpOH28aX
         VfUbMl0zJXhG8KNYlQmkUnQ3zk5ApnGnju7IvztkHZS5Q1VXgFvXjoxzPCLDEJh0A4i2
         BE2P/2auNlnpUaFZ4uHi8rseHqzPbfh4CarmY0xswxQuyH9Pkpbv5/1N0gzX5LeWbNKR
         Ho5OZYssBZ/H8WXiEKf/M6d5RC9UCC1G1zP1/7n/ibxhB36lQMnPwQ23hS/MVhYxqmJC
         m4SQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508738; x=1798113538; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Exus+yVv2Ka5Pmd0nQLZRYMbBrUBW8tRvWEHT+jdJQo=;
        b=xj16bIW6CTeAHq3AiXzg3XvOZ0q3caFdVjJYXhW1KLEA7GA3B1Fu+3/Kmxl9og3hBE
         pDYS+3lKgwafbMRahAouIzy+gtnAqOEv6qM6zQGbpV8ReCR+QzaR5vQd3cjpoY8jTetd
         FFfE5U2FEiprg85LpLK26D3rTzkVe1HZ2up85gUUHOhgP4THzQP6v5tVb7nd8Z8qWW9n
         yJuNDJqWK1KubiO2WW7OHPr2sfYy+Y9Mzwt1YSvWTlblKLZ2cUlA3BDhiWMTsaYRLU2J
         GuB44YNBjyKKzKjanUBO4v6xuWpd2Hk36yAR5Xo0RCj64kjzjFJX+ES1EKDImNbQ6EAC
         S6gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508738; x=1798113538;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Exus+yVv2Ka5Pmd0nQLZRYMbBrUBW8tRvWEHT+jdJQo=;
        b=ntEQ5rQxe/jg6UeHK6s+ktVyKVz2wM/0FUlMaorsOWkUt/BMVrPbR/t12TJ0jO96X0
         ok0FOdH1/7+cRZGsEK6ConReNbH2ZT18TOKgSqonyUJZcwgVhKb7dyGTnPoAo5YmIn0c
         Q7t+3kkSytkyJCy58ESvvNZUkje3lMxbNsOyAYpCzhAod2nxCBgPkr0SYpZKyMD9qosO
         tROs4oUjBlbjJZ2nEvoCUPIN6WQNEJGDYB4FGpWARTnCsNn6cN7lE1rtdn2QwENHyMyw
         VnFuLetJbNP3n7cdgKpQdsH3VWkUYqNbzF9m1Yzew9aWMhF/XQ7QQKIh9YeCpdP8nRfM
         rRBQ==
X-Forwarded-Encrypted: i=1; AL+hErG5QVkrEjQz6vpuEAy7s+1824UsVYmvqOCvtES/T6vvm3Whee1G3TJw0JyGxZnoJrw/c3NK6qAFP6YyCVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwk0cZcQXHiVNCRWU65ZDxMckUkcn/36JOdxYfYgTBmzXARxmA
	IXt9yvE6b/F0aWCW2sCoSRRbrSQgyWyTjqkvYTXupvdc/aS7FgljcjatTrPSd8wnELRUQonSp1l
	O5HEck88bm3XpUoqLU5ebfgoGf1kVaE0=
X-Gm-Gg: AZFdTZc3uR6/NTbrR6kWirWGBIkQMYv5FmlMTGWRH5FhGRP4Sva6/DPvIpMklf8Il4w
	pHdxrPVW2MHO/xq8Bz57+A3QncW8yr+2Neq9zwPe0PkhLml79qx6Ec8RIQvOgMrmKxG3pEGe06I
	+vNUoSUpeJx11/gOnFdC7DtAbcm1lBGhXsbyBxqA3hZ/VXozIiWgZIDXmdiQFqLyhszxBCwsn2v
	j4zm9fFsPpG16edVgs3yR8/6QsWzSbpaopneR1vzBt/O+/ScWRGri3aJ4+oxpceqwGOvSw9TNGW
	N4plK6L8Kg2WKvitoTfNHosFIfYbxcNhboW8ogtGQtfYeyCVdjjdp53Irg/0r0wrYZXwvSvIp30
	20/dU84as0AGmD916HFi9CqehGaSvcbLqLgfonsPHQnXD9XH8xINlHoqBwfM279NcuFBN8k4yBs
	2cEtt2rb9rpAlHPOSU8Ma4d8hKCKb1eVYtyQ==
X-Received: by 2002:a17:907:fd8a:b0:c50:475d:980e with SMTP id
 a640c23a62f3a-c56a36f77f7mr113981966b.38.1797508738157; Thu, 17 Dec 2026
 03:58:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260514174008.4515-1-ms.bulatov7@gmail.com> <CAEyM3Y1QBGHedKixcW7o+9F=p7wQfDow6p2vzaK3fS4ZWP5Fxg@mail.gmail.com>
 <13c1438d479b292a81db412766a499a771ff7a85.camel@maintainer.cc>
In-Reply-To: <13c1438d479b292a81db412766a499a771ff7a85.camel@maintainer.cc>
From: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
Date: Thu, 17 Dec 2026 14:58:46 +0300
X-Gm-Features: Aa3M54oz-JXXnvYIWdWdmYWoj93piNaWl4cxUMf-9ttSmgOvHTPNJELphsD-VSE
Message-ID: <CAEyM3Y0E4crMfz7BWZwE3bU3TVVbXbeTZ4xuNuKem20fdoztmA@mail.gmail.com>
Subject: Re: [PATCH] drm/nouveau: handle nouveau_hw_get_clock() return value
To: Lyude Paul <lyude.paul@maintainer.cc>
Cc: Danilo Krummrich <dakr@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Ben Skeggs <bskeggs@redhat.com>, 
	Dave Airlie <airlied@redhat.com>, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

No problem, thanks for the feedback.

I=E2=80=99ll look forward to the review, then.

On Sat, 5 Dec 2026 at 00:51, Lyude Paul <lyude.paul@maintainer.cc> wrote:
>
> Sorry about the delay btw! I spent pretty much all of November moving
> into a new house so I'm only just catching up with the huge patch queue
> for nouveau. Will review this in one moment
>
> On Wed, 2026-11-25 at 15:46 +0300, =D0=9C=D0=B0=D1=80=D0=BA =D0=91=D1=83=
=D0=BB=D0=B0=D1=82=D0=BE=D0=B2 wrote:
> > Hi,
> > Gentle ping on this patch. Please let me know if any changes or
> > further
> > information are needed.
> > Thanks,
> > Mark.
> >
> >
> > On Thu, 14 May 2026 at 20:41, Bulatov Mark <ms.bulatov7@gmail.com>
> > wrote:
> > >
> > > From: Mark Bulatov <ms.bulatov7@gmail.com>
> > >
> > > In the nv04_update_arb() function, MClk and NVClk are passed to
> > > nv04_calc_arb() or nv10_calc_arb(), where they are used as
> > > divisors.
> > > MClk and NVClk are calculated using nouveau_hw_get_clock(), which,
> > > via
> > > nouveau_hw_pllvals_to_clk(), can return 0, resulting in division by
> > > 0.
> > >
> > > The result of nouveau_hw_get_pllvals() in the
> > > nouveau_hw_get_clock()
> > > function can also return -ENOENT, which is not checked anywhere.
> > >
> > > Fix all this by adding a check.
> > >
> > > Found by Linux Verification Center (linuxtesting.org) with SVACE.
> > >
> > > Fixes: 6ee738610f41 ("drm/nouveau: Add DRM driver for NVIDIA GPUs")
> > > Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
> > > ---
> > >  drivers/gpu/drm/nouveau/dispnv04/arb.c | 3 +++
> > >  1 file changed, 3 insertions(+)
> > >
> > > diff --git a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > > b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > > index 1d3542d6006b..2f59b8739fc1 100644
> > > --- a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > > +++ b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > > @@ -202,6 +202,9 @@ nv04_update_arb(struct drm_device *dev, int
> > > VClk, int bpp,
> > >         uint32_t cfg1 =3D nvif_rd32(device, NV04_PFB_CFG1);
> > >         struct pci_dev *pdev =3D to_pci_dev(dev->dev);
> > >
> > > +       if (MClk <=3D 0 || NVClk <=3D 0)
> > > +               return;
> > > +
> > >         sim_data.pclk_khz =3D VClk;
> > >         sim_data.mclk_khz =3D MClk;
> > >         sim_data.nvclk_khz =3D NVClk;
> > > --
> > > 2.39.5
> > >
