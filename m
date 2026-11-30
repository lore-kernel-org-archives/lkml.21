Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796071617;
	b=dOmxFxpoTkof1iRVThbyM1rWPVAJ9FD6K4Qs712ovmAs71haaSOxvvcZ0ebS0C0hcMcb
	 KuptVgoifT1nZEumB/kEpUruQq5RfjqkU9z/oX97QReshAU+sov9q0Hfa22TVdHHd3jiP
	 Z8qvnG4MWZzvCiMvg4SCeDXjbjOqb1tCitdMTA9ogtrM3qLGVC7oYFDjJmnwVIbTNwkEO
	 1f0uGKIdhgZEGQTRsgoNzQL7kZ2QfTsbiFpEqywlW58dDDtSVZASxM9kdQPMAFMFgdD41
	 51uT5N/Nm8S8rSxiW+Lu9Fkeqx9yGE23zEjF6Tev3pdntuxsPue/2idsnjD/tuGPvJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J34UZwSY8MGo6YZvD2+Mi6TCibDeTLDB6hFioApGqT0=;
	b=KZEOHd8DsOpj0W+mGD8wMYfswzvel+s8p2NM7QgZdCLW7QwqBYTWm0ryfYXG7Mb8R76E
	 Gb3rxQO1BjVjLP8NiBYva18+4dqEPTjm8p2cXUNMDRCxMsLZkeAoDS2jenRyj6CF2/rHc
	 aVHiHGaqZ7OOo3QoRJYg66fzRilZSQVjO8OOqqQ1QLiuoy469O32gx3mHwESdvg92PlM+
	 RFN5dyZqAMDvp3jWCL6wN4bw1cSVGtj6/JAGkHwv/tGGPeI0EGFkIhJbYyYLTPzRM+urh
	 YW+qf1EIYaxa4s5LW7faCY4EO0zFw7AzFfDpLy+L9/dkddqkL7J/xNvFPPRP4YHVPOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c4Heqj58;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C520606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C520606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c4Heqj58
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b5981c4834so32039867b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:46:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796071616; cv=none;
        d=google.com; s=arc-20260327;
        b=hGq9EGcz2oIPgAI43iug1Z/KGJ5p8LDPi+DisVTivgnqHb6xXzIlhR7I7sM1snNLmd
         FOZEjL0Gpd7Vy2DLMXpEbHM1f3ILu04VnO/VlJfd4LuR1B1U/XbkT8OWhiq2/Wsfzy4z
         /QO8WBUKCIFQ34RkI189jn901xfVnZHsoIwi6srE6AK9EufeBcQ8ldsHD2jaG7W1TSN4
         i+DzYV9PK35SnZ6bTK0yoJMPXGHzcwvwUE0a7G4hkNkjGhLcde9SyNi6oNkAzG/LQ4Ny
         8USNmD/5sTHbOegJkG5dd+qjFUO6I4w+lb6qcJfgwt0Bs+19gSkEAapyDUjrgoHiBIj4
         ys7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J34UZwSY8MGo6YZvD2+Mi6TCibDeTLDB6hFioApGqT0=;
        fh=k5mLURcJKsGgeV37pjXenIz6Ae9xuROVJPGUyveMkro=;
        b=S9JbBZuenaPiGUbaIRoFcTCnWxrUW5ibjGCnO9KIRE8Efqd0bcvrh4vS4rCLXE+uUu
         0cNG/PfKDr8I9Lg5+uXDWA8gQaanqNr3vvczZKLwaNuofa/RPkkgAgyIkJbF0bX5v1Mg
         Hne6cJzm+xrJB/I4Lkkzwy/HiSlJ9GZQpVbTINpWPXgoEyIOzYR2BfM+4gEnOkcta2Xh
         TMTksBg1o6rhZU6KWwHUa25zfz2Z7KkG5PLvDzaLZZuy0lIRIj8PlPbVyklvCaYW3K+N
         OdRifu3tO7M2KB6WlSE+r8h9P2sHRiJITZDJXvq7lPWDzV2X/WaA0Dc1HjCxvEAgWTnx
         uZYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796071616; x=1796676416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J34UZwSY8MGo6YZvD2+Mi6TCibDeTLDB6hFioApGqT0=;
        b=c4Heqj58OLOWnnWvQLlRVslGPnmbbjyptgbmNHPIACWf5shRJxgw/fToE2TRjLF5My
         n6xafyBSfWJthEjGjtvIT7tGzrc8cPM5/gigUcw+pyh9zDA2MDJvglt4U+JQeL4kdV/w
         6TZPwoi9PZFKa0wVRqAM/vDkSWOyOPwoUKu+5srYFPJ5vqAHXBaDkZQlbUfixUm9p2Hx
         wNB5/7BPomAfIfAPl539w3LccgzPaAx/Tnf0IrglYMW9aRbBVutnsTmsVlZYjL/4X5CG
         7HEOk6e5GVkkFCu3bQNqlOh1KGriSW4vbu5Yet01viu/RiBtbIJuUGxQFgf0+gAWxZSv
         cFZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796071616; x=1796676416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J34UZwSY8MGo6YZvD2+Mi6TCibDeTLDB6hFioApGqT0=;
        b=IOPDtQ3qLRURTvqUsp1hPQUaA4UxPspQQmL3BBUyJ3pydkNl/8tn9xugPH6IGWk+q8
         0Rw6D/RlecNzikat+26yHcfkoQo/HgruHbcrqD8W/jobrofoIoVwAhoTEe5Mn4hEcU5W
         dHxBcBwqSUdag821auxLeA0peFXEzYc6PVIyUMCBzpTMdzq+c/Ch7gpHIG38FUIbg+eM
         fjKFMV8K4dw8c2QB6x3Uca2p35Aj0z8QIoPlEQYb3XoQpTn81FKiJDGnroa7z4YgCncL
         OdNboKcvWzMHYcknsQFRU9EzH/KQBehI1ukaEwhgV/pURM42GOzzBM5HXVdHnBQt+KLI
         QeOA==
X-Forwarded-Encrypted: i=1; AL+hErGIJyhH/TNIFg7xug3mr3UxfeIHjFJ0rzEKh+rLWV8PH1bRGmlX+3VpSLWvhqdbt/M1uztcSQdq9bDRGwA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jiKTG91vPZqHrlcNXuo82xrPgKSA8454IXe/Texza8YsTHfKl
	lQG7DWxgUnFqH6PLjYVGU6fJaLXLmnoChZFQhtoGRv4PDJIN/WHRv5k3I3A5k0bPz2/f/D2sNfn
	rrfKAcnC838hNdoDXeuHHTccQMPMDf14=
X-Gm-Gg: AZFdTZfhf73pDkFX3tzawhndZd3/Tqs26SZ4rGA5TQrIzOwgT1m+0QUP8XzuwPRj0jM
	ZSKm+gWxUG2cfl//R6YvElF5TgXi0eGPZnHtuIT3JFHjktenOiOTYxCcG/hMwUbtXD0vHvbLpri
	qcwJZ5tecqk/0rOoeGXJ+K7YdRqRzTxvzUqZkTlENcXNV779OAyhn/GpjznHRFFBTQyBqjsMVL8
	LHNLx7T4ubYy+hSrNX+P39Ax+9TM2wunDJwU2VH+uxhbO0mExRqJiyfhLRz7YqLki9cWCjsrcXj
	Cul+8K8Uq85ranSOz2glaEZe84Y6miGvuHgOLW+9Zxs80dK7yK4GV3LCmvE4LgauPiIVH76sD56
	XrmDpeiTLNO3gcUGa2EMyyIBXVoQGKXAFkfDYaSp5iGQ9YhN5JD1v6KaNp+ikxa8Nme4dwz6m/w
	mcpKkhC1yQO+Zd
X-Received: by 2002:a05:690e:134b:b0:67d:a6b9:dff with SMTP id
 956f58d0204a3-67df43faa4bmr17312138d50.43.1796071616380; Mon, 30 Nov 2026
 12:46:56 -0800 (PST)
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
 <20261130204048.GA368348@bhelgaas>
In-Reply-To: <20261130204048.GA368348@bhelgaas>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 30 Nov 2026 21:46:45 +0100
X-Gm-Features: Aa3M54quOGZJ4pTcZEy_93GT1JprsJ5PFTwyhNEdnEyKsursgFioMXnmYUBnC9c
Message-ID: <CAGn_itwO87x6L-eQ_9v-1PvXmf9ncQTOB1BJApNqdD1SMJ08pQ@mail.gmail.com>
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

On Mon, Nov 30, 2026 at 9:40=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.org> =
wrote:
>
> [+cc Jonathan for wpcm_fiu_probe()]
>
> On Mon, Nov 30, 2026 at 09:34:00PM +0100, Anton Protopopov wrote:
> > On Mon, Nov 30, 2026 at 8:59=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.o=
rg> wrote:
> > >
> > > [+cc Simon, Ye for possible similar problems in pinctrl-rockchip.c]
> > >
> > > On Fri, Nov 27, 2026 at 10:19:13AM +0000, Anton Protopopov wrote:
> > > > The syscon_regmap_lookup_by_phandle_optional() function returns NUL=
L
> > > > only when the property is missing (-ENODEV). On other errors it ret=
urns
> > > > an error pointer. The j721e_pcie_ctrl_init() function checks only f=
or
> > > > NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
> > > > which uses it as a regmap. Propagate the error instead.
> > >
> > > "Properly" in the subject is a noise word that takes up space without
> > > adding much value.
> >
> > Yes, thanks, not needed.
> >
> > > IIUC this avoids issues like a kernel oops when using an error pointe=
r
> > > (-EINVAL, etc) as a regmap pointer.
> >
> > I will add this to the commit description.
> >
> > > There are only five callers of syscon_regmap_lookup_by_phandle_option=
al()
> > > in the tree.  wpcm_fiu_probe() looks right
> >
> > Actually, I think it also stores an error and later dereferences it in
> > similar way. Probably should be something like
> >
> > fiu->shm_regmap =3D
> > syscon_regmap_lookup_by_phandle_optional(dev->of_node, "nuvoton,shm");
> > +          if (IS_ERR(fiu->shm_regmap))
> > +                  return dev_err_probe(dev, PTR_ERR(fiu->shm_regmap),
> > +                                       "Failed to look up the SHM sysc=
on\n");
>
> Yeah, you're right.  wpcm_fiu at least checks fiu->shm_regmap for NULL
> before using it, but obviously the error pointers are non-NULL, so
> checking for NULL isn't enough.
>
> > > and you're fixing this one.
> > >
> > > The other three are in drivers/pinctrl/pinctrl-rockchip.c, which look=
s
> > > kind of suspicious, or at least too complicated to verify at a glance=
.
> >
> > Yes, 2 of 3 look buggy. Should I send fixes for all of them?
>
> Somebody should :)

Ok, I will send (tomorrow). Thanks for brief replies!

>
> > > These were added by:
> > >
> > >   63113d4fce6c ("pinctrl: rockchip: Add RV1106 pinctrl support")
> > >   dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
> > >
> > > > Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,sysc=
on-acspcie-proxy-ctrl" exists")
> > > > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > > > ---
> > > >
> > > > (Accidentally bumped into this while working on BPF stuff.)
> > > >
> > > >  drivers/pci/controller/cadence/pci-j721e.c | 2 ++
> > > >  1 file changed, 2 insertions(+)
> > > >
> > > > diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/p=
ci/controller/cadence/pci-j721e.c
> > > > index 822602836b12..fdae51e368e0 100644
> > > > --- a/drivers/pci/controller/cadence/pci-j721e.c
> > > > +++ b/drivers/pci/controller/cadence/pci-j721e.c
> > > > @@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pc=
ie *pcie)
> > > >                                               "ti,syscon-acspcie-pr=
oxy-ctrl");
> > > >       if (!syscon)
> > > >               return 0;
> > > > +     if (IS_ERR(syscon))
> > > > +             return PTR_ERR(syscon);
> > > >
> > > >       return j721e_enable_acspcie_refclk(pcie, syscon);
> > > >  }
