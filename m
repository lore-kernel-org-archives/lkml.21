Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796984969;
	b=d4NtcXb+b/nF8OU5kndmUVeEI+rpsGYy8o9XyIMzLJBfV3nFBKZLry7UIZ1c1i44ur5X
	 UqoekynV3Pats/Qj2StosNKjDx7c3NHRe44f8taIse9WPZSnXOxp8wpJM8HczwXkGe5jF
	 m0qEHwM7tmYhWUqCa+fQPBK6K4aznwLwyBd9s6dFL926FkAtrX1HaCiBs1ao4JhtxmSnj
	 wj2U+d7XD1JB1VJ2mWlcu1cJsRnIwHrHsaRSdgdthU9Q3Gt9geCmSNGSaLkqFUMfrlQsp
	 9I+u/S8gBrzc3nxc0I+mzg0V83jV4NG9WjXhBKp7cav9NuNiV/CD40z7kDN3Rr4RA8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k5b1GcGwGvdAwJ3UszNrhhv/QY6qaYoEGS7ze7kBaZs=;
	b=mlDiDS95XYl/B8s6/wRUp2tYR0qHsgMjWHNazet8f4/8m5Ee/Ja2cG43n+tXHBsEpviY
	 XKKnEUARJaIjGzRRYMrkXeYrZUyuujr4Pj8QcQpvKHmVuIDSxMXspJWBw65ZrBsXp2y5O
	 4aWIgXNZV8dBxZNQDFeIPGrgMQ3Ij0joLPNJV8wGFkpbkE9A2nJ5yQckkfSqIL635pajW
	 xtVKJYwbjfP/34OM4jKCFksmQA/Wvilp8tLMTOE93YZSbHaideXb7aXNS4MNSaZY5IZFP
	 W6UqD2a240l+YixnbwmXRhJU3RbP8r4KLiouy0KWFXda5wmX++PIubmJvM7sxLRVxEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c97ok6wW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C413C606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C413C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c97ok6wW
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0414c1062so3372945ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:29:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796984968; cv=none;
        d=google.com; s=arc-20260327;
        b=fKlpJZ/O/TGOXdk5JA9psakhgnqh+825a9ojv4CEibp087AJulq6+PeYeg1aXuE8/q
         2c99LVoFhuDvVp+Vcp/i6QkPESB7Hi6zmL9mn578o/y7WxvHKgdkKAxXoCAPl6aypUFg
         oBH7xAebRlBlT1+2yg/+J1dM/n/wsQZOZfD/8EtpsIXkewFvVL0msLSXE23JHWdb804v
         UGE+kpiUa+sAN4pq9zgzrW+dn+mgCrzxe+nbXxdn6EL7FxWS+kHGUCT8MMpsU1HFmzoY
         oieE2+Z3HgTbI7tXmFR6nGBEdJ6+PTxIV8rMc0i9JRHGNIVMBLupwRc5YISs9rw1ip87
         GzWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k5b1GcGwGvdAwJ3UszNrhhv/QY6qaYoEGS7ze7kBaZs=;
        fh=ZqAQ80+MYo5VKTWxMQlC/KrRRyT0yslJpmuCzU3g4y8=;
        b=JPGffZ9y+02Y6pwnt/lyUGhP+/lpOn+Ai4SxHejHAJqGzEmvQTVhaLgYzDcHjFmldP
         YaHpv2C9DG8YNIgu0XuY7g2pPlu3oTv6BqCn/WITL2+1VP3h8Ess13xBVlGMxUymtNK9
         xUN+ogNANW037u5KLzqmWCvBXuThnfVkb9M15uTUrfXdYZrh5axt0MNxs316vm7r9k7v
         FjkKuijfIdFHKgb3zf2fLTKPsYPyiREox1lMx3KsK64AK/Txwqc6pkbCr8uTWO4aaZ8R
         GoFFxJ+oOy+B7ckxPCITwv2jCqbp5inzzHaDXuZk4RDeOyvjrpWr19M9ZoRtdu+8D9Kf
         qn9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796984968; x=1797589768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k5b1GcGwGvdAwJ3UszNrhhv/QY6qaYoEGS7ze7kBaZs=;
        b=c97ok6wWn39gSXC0NpjsL3DNrrLcOs6jAQbNM/aNPb3vgXChccDLLyQxARrwUfo8Pu
         mEUcRkD8d1HO2H+NY9AcRpGsMVxz6FTzIWKY7G/QUV9E+zWi7TH7bgaS6Lg5lUTy864l
         6Ze5j4Dhu2LzT8kLfbi86kqWh6lTTeq9xypPlgdKHXDmKyyIas2gM+DCfIzaH1oRzO8y
         uTgp74Xc5RvTQUMWf+mBLcZnrWrxiKOw+paAQHxRJK6L9Kdoke49vqYQhIx2s0QKUbcW
         Scle2eV7x7zGZz58uaxN3UIjg+nWjWt163xWKfsOH2Yld89aOWXWpfBtqWIxp1ASZR3h
         T/OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984968; x=1797589768;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5b1GcGwGvdAwJ3UszNrhhv/QY6qaYoEGS7ze7kBaZs=;
        b=WYz9Req0t/McIHWnY0GS/7j/PddCEPF3vUL8+QrwsLK5kyfm8gjiLG9erqVKTZICDU
         OmwQHNy5wh83BZOXWnZzuK5eivrJHZ2gHQ/QjfTDXzT94PGdeeJ7YB6/1w+D1moOWe65
         EInbom7sFoH7EFMKqA8O1QddjGdGB956LYH+5wrrXu9G4Lcdc3aCAsi1GZ3QCeGl4hBl
         HXVV51xol5TnhLUFhKCfUpJasf8MisakLwz68nHF9EqPd/NZ+1OmiDRj+HIgEDErxqTf
         +lZzaUhdEB2BLv8B0Enc8MxBtR74W5nU+IoPoIJtlrB13Wre2k8pB+axeQ9E+Uwsb9BJ
         rRrw==
X-Forwarded-Encrypted: i=1; AL+hErH2vnUp7NXhvLvZZYZtmHKfOsmeN8yn7Rb9hvbUdC2GERz/66TeLcQ2yK6eimQQhW14GC8z+RF07OI/TiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgH1S1Ale2Pxc1qlmB44FJBoNoFEXMIreQ4X4O8r765iPH2c05
	VysQMaBde3m2ctY/gkzU8+A2cCkGKQgnURaJp9VqCnvp/eTpgBR/K51/6P50geqHG489IOVwZxU
	aQMuCyhqT+jSdGWPwgegG8oSYknpKO1Y=
X-Gm-Gg: AZFdTZemHYil8kAUE+4B9+0hGjVFQVhWfzdMg14Yzi+TWMaiQsop6VroxVSDTOtxXpL
	Wjl6hyESOx8TaFtDFHXOtWAuXQJjCg/BYIH622zrTyiChVpbZBVRsHgFIqnDTfzg7dD6jn3xycM
	rP8CBJkxbe+lwTuq6N9cRPQU/kkhSArzRnhj2qTpyjH6YkpGPHnQm5jls/X9WFJyfmavzIR0DLK
	HzQL9g4cLhCsk3+UHwJzwjbbg4487BKO1jBkVz+H1pa03JslfclT1L766uZo6t3AZ64GlU2mqg9
	EM3e8rxWCZ+Fn2LGDVIY9hsEZUeTLEiy8ObaVI6yxHD2iXH7nyeGmlv0G0E7rtKUTbkT265xD30
	f3E6scLNbPj+e0Ms7Ah+a38+T4BjFH9DlOqFZ2kcacbJv4NvNGROy5RrLu304yIIoaT/V0twrv9
	zTZ18/IwFqyydR
X-Received: by 2002:a17:902:e546:b0:2f1:8f60:3b7f with SMTP id
 d9443c01a7336-2f47b585027mr20417225ad.7.1796984968032; Fri, 11 Dec 2026
 02:29:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129234207.138115-1-pmazzini@gmail.com> <20261129234207.138115-3-pmazzini@gmail.com>
 <20261205014712.44844-1-pmazzini@gmail.com> <axbUCFv0t5ZMbYgb@SMW015318>
In-Reply-To: <axbUCFv0t5ZMbYgb@SMW015318>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Fri, 11 Dec 2026 10:29:19 +0000
X-Gm-Features: Aa3M54qAH1Hf4mwCmVC9qh-o6NPkBJRoilzyV3XWODu27TBN2wH1lLwDr3er6Rk
Message-ID: <CAAxh=jsHongg21DzdZ=7w2QzUwvzRvb52p6=dPeS_kMGUk_exg@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] ARM: imx_v6_v7_defconfig: drop the SY7636A MFD option
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, Mark Brown <broonie@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Alistair Francis <alistair@alistair23.me>, 
	Andreas Kemnade <andreas@kemnade.info>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 03:43:00PM +0000, Frank Li wrote:
> supposed imx_v6_v7_defconfig have not dependence with other patches. afte=
r
> other patch picked by maintainer, I can pick config one.

Both are now in the regulator tree for 7.5: 5f828ac25ef9 and
2be9dd043c0f.

Thanks,
Pablo

On Mon, Dec 7, 2026 at 3:43=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wrot=
e:
>
> On Sat, Dec 05, 2026 at 01:47:12AM +0000, Pablo Mazzini wrote:
> > On Sun, Nov 29, 2026 at 11:42:07PM +0000, Pablo Mazzini wrote:
> > > The SY7636A is no longer bound through an MFD.
> >
> > Hi Frank,
> >
> > Could you ack this, so Mark can take both patches? 1/2 is acked by
> > Guenter, and both depend on 5f828ac25ef9 in regulator for-7.5.
>
> supposed imx_v6_v7_defconfig have not dependence with other patches. afte=
r
> other patch picked by maintainer, I can pick config one.
>
> Frank
>
> >
> > Thanks,
> > Pablo
> >
