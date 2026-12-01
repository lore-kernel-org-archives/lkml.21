Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796124311;
	b=Z2Dh7li+WqmQkr4kXt/U6EC94fozrehV2lxPQWDVIhQMgsWOueQafnpvupqDT/+TVvHT
	 q+XyYoVs5wgfZnBKuHDn7aRYq8X72ueZd1EbjK+MPFcRwSS9nAP4pfcMu9bEvU+B7tTb5
	 Vq2TroouagQIMsGLnXIb5Dae0VrK+BJecVJTDyajWmHkv3eGl+5mbp1+c/WSecc0p43YB
	 9HvkLId8SFAN3Gw6GoqakfFArOPMZvcVZcBIX80XtEpJl5pCIXbJoCb09gw6N1POsbSVT
	 Vz8sHApQrTq8jTjulHcF8Y97wkKhhqOk4gN222Bn2SKPpjywINjXWUfzggaX7Us7Tkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=INmvP/zcfJmj5hsLZ/0Rwk+18fvRRlTNGyJAbGMavCs=;
	b=qniCGLm8avhbKk5GmEV55SJJOkhncRNWDIvGX4y4hxJRcQdnCCOkb4z0IL7GtvpT+G3j
	 5RSrqTIUVn0KqSV/x8v5RGwaL3FIgLIffRSFX+5kmWawF+KK6nQeefdjv5c2rvIEyrdQf
	 A2v+kRYfjLjDTeZ+f3X9z6nWgfD9Fi0SgoIjuB/1CWneItvsPzLUFJVZI1XX6Rih5yuod
	 FE3osYfs/i83jb1JpF+RGXwYIRWzizBf+GPUvkd62YmoUrgAIZYbGihyJgbAAzE+GYKsW
	 PgoUwqap7Z+ewg2QE9Vm2sUUd1r2TRdWSxwHRF04H2ff/SGo6trOIOxdOcs27zad7oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWyj50Ls;
	arc=fail smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911A4606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 911A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWyj50Ls
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67da7d18f2fso13130848d50.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:25:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796124310; cv=none;
        d=google.com; s=arc-20260327;
        b=aqbrL231LtFTjH8znduK14HZmJySiNGOOAXX6YwRJlVyYeOnrOdbXWHvBzpS6Zr4MS
         hZz+ralJr1yqXhSH40d6znCjX0k3/4vXT0k3sMJ3zAfNdC/0ikx41GaAlZAW6AUVUBf2
         pH7X/mXmlOK9VgbzkRKSTKEbBG/jNsu8ZROcHOVjWQILUfF16o4Yb9VI1b5/vw7Pjk82
         mSQkBYYABcVXey9PBLx8os8sT2CAu6su5rygo3VkJzfDy7ubQG3EHwx1EDRaObszALpI
         Uk9y2WWJv6XQeqv372T6XMqObnohxNQrDVkF2dmdDAV+NBB1i9GTIyozyXK1VP1H3KcH
         dbsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=INmvP/zcfJmj5hsLZ/0Rwk+18fvRRlTNGyJAbGMavCs=;
        fh=KW8U0bv+B7UWOPKlhQ+gPubMn4Xa/AhO9zTvQhlGJBg=;
        b=i58aedkEFiKfC8YkFVtQTSn1INZW7lTWM6FGR5JQ2hA80ljHA2etQyXG5o8R5+lFPq
         A0BBihCnsQUPDT/zSJRCgIylsOPOokCXOlTxEuzxT+IrOhpE2cyqaxPZCusJKfhlFtSq
         GYlpAhgjj5wNIzZBLaG8DvdEbDjkWpjy9s/Ug4Lyc19NWe83jeQy7/2D3uAfaw2OVKr2
         jxIARrrC24UPaMbxY96Vx+HVYwhSZKDt5NvIqwAXXn9upnSuEK1a3/d0fvg/Zd5mq7zG
         wvSoD6BFUTq4PHKtKFhs8IRAdm73FsQSF9L0fcCvs48Ps77fsyVRTy7d1QGJu+sAXgN8
         627A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124310; x=1796729110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=INmvP/zcfJmj5hsLZ/0Rwk+18fvRRlTNGyJAbGMavCs=;
        b=NWyj50LspuDosWdz/ye18nzcGR6TKqV0NlOTZ4zvPCFuv2btzUizPgGcy0oTIPsWHm
         t1MMOhK8bu5++61Y/3W9v7bv0/WfkBrBOhxQMJPgudGGJCjlrfkyH+zABl9cxMTsCdNZ
         p34oGmwuJiKvN3vmv5ydaoah7ZWcfJl08GmpxWaS4qLjID4HD417/8vJfJcP55+PFh0U
         WG2UAsDVolqzTgZw8CJ/yl6KmjdyWnsVmMTc4Z3ML1hdbVB0eqa8E/eS5AqPzwr37Zch
         yNaIl9dUqAK7zSasqPZZuQgI6LIaEyzJyU9z1s7OvU5igfGdCgLylT5V9YMOZoCLlxN8
         bC8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124310; x=1796729110;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INmvP/zcfJmj5hsLZ/0Rwk+18fvRRlTNGyJAbGMavCs=;
        b=Yg8UZUZ/qlf61/tL3LQ5CW/SNl0AWOfB1DrKXgBr/zDP6PkMw7IzFD8eQAxmKibJoG
         5Clp9zW/7PMewUja8yl2cpLKddZ360SUqzjYSKTkO2AwGWQGlK9Jm8mfwrRArFprfpr/
         be4bCS2WqHxgyKw7zTYFwO9QymnFJ6SJkQesSld6kE2OZuM51NDOuQAkKqEMcD4t7bTz
         s/HNemA45ui6/Z+cC11A1qo35q0MhWDycp9l48YI6tR7XxRE3ZEZuovgB6OgkTJqH7Ub
         xCvca/aI+zm9qBs0lz3DOS/63me/PG2L9gxjqbyMtq+B0x5PZTq3bU5eTdA1qkvU5WPo
         61bQ==
X-Forwarded-Encrypted: i=1; AL+hErHlC4A8NMky8UY6al3IXS9/EuBvp/8/R/9vR6eTth6PaZPQBDg9C9ssRVHBZUX694/B/Q9ApTYNVYeaGVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Z9v19HeR5N4uCPPg4pajpm1W0gsiHYW/wVYxyi1XtuZBMtQan
	3o8UwlFAR7++6AKh/cSSksA6YfPj1sYNh2wXtmmHIr/nxYnGXTvvO+/WbNLqVD20CE6t5mUEv+G
	2Cc53Nrn1xfk4zZqjw64FJs6mQ2y2JZ0=
X-Gm-Gg: AZFdTZenXswNW7Ktcrx6gcsEzon2n+fk5hOwjg/8PFKh3P/DfqLHgOJQBcWjGsAs4N+
	AjifW63h+/BQpfXiojj19AK05Q68mHXU69EoNYRb2Rm/1Mjo92k5oDxZSCXZXb7wtN23oRcF/72
	oXI7LlKxQcxYhcX0Zi2CVygmzU1+0JnMd4SDj4CSMC5kLzUQhncAt5QwSbHYXVc+DrAepXyBEEM
	a1oKHxE0lu3/8j9aPhfZTzyTDnMHoo6AOmD4/uh5ewrADPimWnKnrxq4Te9gyFFHFpqlIeHtREH
	88CbPAvUlAytIK3S5+oN0+tur9Ffb2CN8mjsj5JnFW7gZfapN300kkyoPAFeLeM8exiISglSfMp
	1pSI+ARFDH6LgUnHNXUP+dnbroYx7L2+0k+St0v9eSFeABIdMSFmuBBNJPBExIHwM2v5g
X-Received: by 2002:a05:690e:d86:b0:67d:a565:a57f with SMTP id
 956f58d0204a3-67dec2bc8b0mr14227070d50.6.1796124309668; Tue, 01 Dec 2026
 03:25:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAGn_itz0tqcGeSwLE_4QnH1WcgPwXACzjucSG774j9p+tpZ0mA@mail.gmail.com>
 <20261130204048.GA368348@bhelgaas> <CAGn_itwO87x6L-eQ_9v-1PvXmf9ncQTOB1BJApNqdD1SMJ08pQ@mail.gmail.com>
In-Reply-To: <CAGn_itwO87x6L-eQ_9v-1PvXmf9ncQTOB1BJApNqdD1SMJ08pQ@mail.gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Tue, 1 Dec 2026 12:24:58 +0100
X-Gm-Features: Aa3M54r3IRX50FyYHpMyYJTcqSR14EzI3w4tzhP3ENPqaqgoBuW9a12fR17XuIs
Message-ID: <CAGn_itwuYHvbM3WsrEnams8jpkHwnPveBbrDLYguKA1MKSi68A@mail.gmail.com>
Subject: Re: [PATCH] PCI: j721e: Properly check the error of a syscon lookup
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Siddharth Vadapalli <s-vadapalli@ti.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Rob Herring <robh@kernel.org>, Aksh Garg <a-garg7@ti.com>, linux-pci@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Simon Glass <sjg@chromium.org>, 
	Ye Zhang <ye.zhang@rock-chips.com>, =?UTF-8?Q?Jonathan_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:46=E2=80=AFPM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> On Mon, Nov 30, 2026 at 9:40=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.org=
> wrote:
> >
> > [+cc Jonathan for wpcm_fiu_probe()]
> >
> > On Mon, Nov 30, 2026 at 09:34:00PM +0100, Anton Protopopov wrote:
> > > On Mon, Nov 30, 2026 at 8:59=E2=80=AFPM Bjorn Helgaas <helgaas@kernel=
.org> wrote:
> > > >
> > > > [+cc Simon, Ye for possible similar problems in pinctrl-rockchip.c]
> > > >
> > > > On Fri, Nov 27, 2026 at 10:19:13AM +0000, Anton Protopopov wrote:
> > > > > The syscon_regmap_lookup_by_phandle_optional() function returns N=
ULL
> > > > > only when the property is missing (-ENODEV). On other errors it r=
eturns
> > > > > an error pointer. The j721e_pcie_ctrl_init() function checks only=
 for
> > > > > NULL and passes an error pointer to j721e_enable_acspcie_refclk()=
,
> > > > > which uses it as a regmap. Propagate the error instead.
> > > >
> > > > "Properly" in the subject is a noise word that takes up space witho=
ut
> > > > adding much value.
> > >
> > > Yes, thanks, not needed.
> > >
> > > > IIUC this avoids issues like a kernel oops when using an error poin=
ter
> > > > (-EINVAL, etc) as a regmap pointer.
> > >
> > > I will add this to the commit description.
> > >
> > > > There are only five callers of syscon_regmap_lookup_by_phandle_opti=
onal()
> > > > in the tree.  wpcm_fiu_probe() looks right
> > >
> > > Actually, I think it also stores an error and later dereferences it i=
n
> > > similar way. Probably should be something like
> > >
> > > fiu->shm_regmap =3D
> > > syscon_regmap_lookup_by_phandle_optional(dev->of_node, "nuvoton,shm")=
;
> > > +          if (IS_ERR(fiu->shm_regmap))
> > > +                  return dev_err_probe(dev, PTR_ERR(fiu->shm_regmap)=
,
> > > +                                       "Failed to look up the SHM sy=
scon\n");
> >
> > Yeah, you're right.  wpcm_fiu at least checks fiu->shm_regmap for NULL
> > before using it, but obviously the error pointers are non-NULL, so
> > checking for NULL isn't enough.
> >
> > > > and you're fixing this one.
> > > >
> > > > The other three are in drivers/pinctrl/pinctrl-rockchip.c, which lo=
oks
> > > > kind of suspicious, or at least too complicated to verify at a glan=
ce.
> > >
> > > Yes, 2 of 3 look buggy. Should I send fixes for all of them?
> >
> > Somebody should :)
>
> Ok, I will send (tomorrow). Thanks for brief replies!

Sent. This patch grew into two patches (the second is not related, but
fixes the same functions and sashiko was blaming my patch on this
pre-existing bug).

> [...]
