Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796932553;
	b=H+oRxdIb+gYt/VmdRgYw8L7xk6H7xG+nsNQslRrTGY9CQvmz+R+UlgEH0+x3ChoA5pXy
	 aXj63Trz4Kvd2L+z98LKjk/lP2P+zAP4VoM/UNy1sv/CY62huGCSPOGCacLVvoLdd0yJR
	 wz3BeAoTdW0kktzSwd3CHZeyjAK3QqYjgxOzAtTOsYUf+nFlO8zHRlLEn1YIlHEL1l0BF
	 WR1ajRmM++Tf58IUsp6O1jpWqZoEDPN/pSl3IHaizewmf9lqa7kaunakgSMI3uNNziPqj
	 hA7/WkzvxEBdudDTbbqEaEGDfofqWA26fRypTCX8aUEnPLfATK7rKyX5sChFwtkSuGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QmPaEJWFHJkchDvi8K269OQsB+SozOBMsEO9cfU0Zsk=;
	b=hRtrkVlu1Dz8WWffVQQZ/QXqcOXvfx00F+tNbAgNaiV9DNr6mYBPLfhztXC/NjBL2G2z
	 VXEYPJj58ZvDBMKy2rt+0KyfaWp4FvXKRFUdjmn2d2oi3DIk6JeBEBexbyOqgcx0Y6twX
	 QzjxfHOeEYXSrptxh6CcfkLMQgTPjrLleZFPTOWbsIF5DsOpgjlRKtQbjnJ9J/VlRjq7N
	 gR7CPH8nNxMKxmnEmFJ14jYOZsh0yCbyPbls4YrAj6XeNzqgtATtzyQOvOfIVg1VDxqMJ
	 SGO6PlfEDjOUDsVK7pnvBkEENJU/qHt4cGKyNdsczLDduT2UA72wTOtPpdpaBsHY1xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+q3EVeh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F01B606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F01B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+q3EVeh
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5ea969fafeeso84989e0c.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:55:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796932552; cv=none;
        d=google.com; s=arc-20260327;
        b=WF+5Cz2fA9PoQJT76MNDM088lm8Vg/8DYosJIxy7aGh0IwczENsAVkpqy+pV4xZTxW
         OjYqEqoLO/+AicHYuJR0LAY9RLGIi35oLjDezUuF43oSXuIIFlkTiHrpGOpdg30b9xbo
         Nw3G4ZuMSwCPoDmBnT9ZzhY1W8aCKS5JSq+d8qHN0Cj+n8wu7T/engxkMzcje+YbVAMZ
         VKnEOTRig3AzCmJgAhPBXdaqqi6zh5xaP8eFEHU4QAXL3BOHsrIyHIsVv/qtxrjZMhUk
         mtZedGvEE4ZbeMXQNa5F5h6JKcJWBt2lfRjB790Ekvl0nTbo97/uPODLWphbz239EvXm
         eMUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QmPaEJWFHJkchDvi8K269OQsB+SozOBMsEO9cfU0Zsk=;
        fh=eKVNQT7BCgUZXuFqpdbRZbRlYjiHIe2z+mvzZl5WHMc=;
        b=YFeRjqMGkyjA032+bnSIGng72KPb97AV5T5NuANvT/8e8O3GYL8v2BNZ0LMi4ZKN7i
         BIK2P6p0j+6B+aR69kohRyIsRWSVUyPo5U7s4A3A8tKElRKUHVQ2Tzs+AKBHADRqdCnQ
         2Hy7KDZudR/txGNG0YOtFaID7TsHf2yAc13hMmIphWBRYcdVt982HF2ANVZ+ipsNU+aY
         pEzYJ6CYQNz4Ykg9nhOtcZkg6fh5QEndsMnmLdVKsjS2b4+uWjQNLTYhXv9kPbDWDj1g
         rg2JiI9on0+3z84wlArbfflDGVq4dpr7YJYwbpA/Ppbfb9ezhB/iih9PEuQBkkWZKUZY
         Mt6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796932552; x=1797537352; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QmPaEJWFHJkchDvi8K269OQsB+SozOBMsEO9cfU0Zsk=;
        b=V+q3EVeh8ZTamPafNVYtnzGeKVEq0u68ldlVjMXgr24u3nH6Xpu9ArccBM6012/VS2
         bPX12Flei9E+LIXO2ITq4q9nYEF+Bx11poAjuW2HGg0cN72+/gupZ0V9xIREy69KtexU
         Soksx7c8iQ+k6OoImzbWQkHEcgjxR9NgcI61OKLAxlSJIBVr5KetnBtR0KT3dJ9b4ttb
         DzjMSE29fyoUSITW0/sSwHvXVLCxBLRjsys/w6jfDrabUdoiZbyYozFAU/1aPgbJeSRs
         5MBGAKVR9R7pBJn56ecju5LAlRZVt+HPk/gBnhApXDzFeEe6CSRQgZ7ZL39HZxAfzHXm
         302Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932552; x=1797537352;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QmPaEJWFHJkchDvi8K269OQsB+SozOBMsEO9cfU0Zsk=;
        b=2DqDQvKtrQxfiGNTqjnLhz5E0UoewNX62xm3e67rY0MTOUpCZqWKAmjXzydjgoYGLu
         R2r4WskDQbrjHiP4kim8BrtWYBp+f25Ldq0I+qANnbG4OdHJ/Hrjer9FuhWiX6dVu6Ze
         mfXzcu5/Y+4hNS3WfwrBZ4bEgq7HZfoKNr9l0RoyvsDvEg0cM+60YyHTfags2H33Ggy1
         SWHNFakJNXfvcoBEfCU0P1D9VyHrkhZAtutk4NsXWegMCGVGz9WRb4Gq4jC6pxDhUGLS
         nCPV0GtZCYHsr026bt89fSPuX7NIG6Hx3OgdwWqlmBJLEPXdIYEEg3wnlFWbszdlpjKx
         zTKA==
X-Forwarded-Encrypted: i=1; AL+hErEeUm7WVuQdbSkoLOpZbWmpZTx+S8mEY6Ri1U/Ou03uX0Xjx9pd7nHE9RtfYtGJHrh+1GHBuLfRAqcSlbs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGChEZ4hbv3WC8cESHA17t+0aZPZs0rQ0lj3hTu881SsXu6J++Z
	vEcRKDMADBeM59cS0NpTjUqo+QmzqLogD8bOOygQZU6Qyb9SrW7CUfCMZ2AyVpYmt2AU4dL/I4h
	PlqhQpvj7Z+ONsyhvaMUlpTf1skrIOSg=
X-Gm-Gg: AZFdTZeU4Yb8FX4SZJyFsc+y4mDp54FlG1csJvVaaoY7srprw2lqu+nv/xx7UjoYx3O
	ihiTdCbQDPkagePm0v6M6TH8ef4zbXdJO+5y82JAx/u/MjItXTXpLyY9pc9vuSJ3uwLe+ytmSDg
	Q9vJbwdztYVVGBRvVHhlhKQ0dvDued4ej24Arg49CVl1Fmob/RETSqB1YWLPTZrkxyz26pFXUnS
	w+9GLQx8MxmLwdv/8PQMzgasMxqcQFQAE0AHtdDBWiZTV+V66hqMffEBvGWTZrDfwPjUzvWC3vU
	/cLrqIUn4/s/dmnC9DAFg3u99akh5nAcu/i3eyZZTO3Snu5JGVL1etyRPGPgXhxmpfojBUtGzML
	t7PTRrzQM2A3z6LjItbkdNcL1ZdlWs4VsuZUY6w4HnaeZ/bCuEH+uvsV7P9iX7GjM//ODRRGUwT
	6b0Fls+LsBnBWhOfHQaGcU4jlilK2Rh7Yg896zBKwoyiLuoiCY3DFlAd8wP+aIfDQcINQTW11Ga
	v/P+Qowb7gK+YZHD7hhcRdenrsxZ1pFbPuxjIiYRFw22eJoxaVe
X-Received: by 2002:a05:6123:45:b0:5f0:48eb:e662 with SMTP id
 71dfb90a1353d-5f06769a349mr383631e0c.16.1796932552338; Thu, 10 Dec 2026
 11:55:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
 <875wx24tc9.fsf@bootlin.com> <CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
 <878q1x1lfe.fsf@bootlin.com> <CADvTj4oAjDujsQOPdudwNpphkFdFrmArsoVvtst12Dz2x=nTOw@mail.gmail.com>
 <87o6atz7it.fsf@bootlin.com>
In-Reply-To: <87o6atz7it.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:55:41 -0700
X-Gm-Features: Aa3M54orDLZxsMsdsPCaXgzf5bV-CNnOw7t-MomNWmF0I8Ic-y1dwk_wvm_vYKI
Message-ID: <CADvTj4q0-eAqYE+DfGgmcX1iGwhHfwejv7kUHE7oCQuNS6WpTg@mail.gmail.com>
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Thomas Gleixner <tglx@kernel.org>, 
	Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:42=E2=80=AFAM Miquel Raynal <miquel.raynal@bootli=
n.com> wrote:
>
> On 10/12/2026 at 03:51:33 -07, James Hilliard <james.hilliard1@gmail.com>=
 wrote:
>
> > On Thu, Dec 10, 2026 at 3:26=E2=80=AFAM Miquel Raynal <miquel.raynal@bo=
otlin.com> wrote:
> >>
> >> On 10/12/2026 at 02:44:47 -07, James Hilliard <james.hilliard1@gmail.c=
om> wrote:
> >>
> >> > On Wed, Dec 9, 2026 at 3:54=E2=80=AFAM Miquel Raynal <miquel.raynal@=
bootlin.com> wrote:
> >> >>
> >> >> On 04/12/2026 at 23:53:32 -07, James Hilliard <james.hilliard1@gmai=
l.com> wrote:
> >> >>
> >> >> > A spare-only read that ends partway through its last page can cop=
y more
> >> >> > bytes than requested. Separately, OneNAND uses low bits of the ma=
in
> >> >> > data address to select spare bytes, so a read or write can start =
at the
> >> >> > wrong position within the spare area.
> >> >> >
> >> >> > Limit the last read to the bytes still requested. Take the spare
> >> >> > offset from the OOB request and have the bad-block marker writer =
pass
> >> >> > its offset there as well.
> >> >> >
> >> >> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> >> >> >
> >> >> > ---
> >> >> > James Hilliard (2):
> >> >> >       mtd: onenand: limit the last spare-area read to the remaini=
ng bytes
> >> >> >       mtd: onenand: take the spare-area column from the OOB reque=
st
> >> >> >
> >> >> >  drivers/mtd/nand/onenand/onenand_base.c | 130 ++++++++++--------=
--------------
> >> >> >  1 file changed, 40 insertions(+), 90 deletions(-)
> >> >> > ---
> >> >> > base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
> >> >> > base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linu=
x.git mtd/next
> >> >> > change-id: 20261204-submit-onenand-oob-fixes-v1-10db347cf4bc
> >> >>
> >> >> Prerequisites are not relevant. The onenand patch set should be
> >> >> independent. Please base all your series on nand/next or mtd/next, =
not
> >> >> on your other series. Otherwise when I apply them it creates an abs=
olute
> >> >> mess and a lot of conflicts. Order and pace the submissions if need=
ed.
> >> >
> >> > I based these two OneNAND patches directly on 4e5457fcbc14, which wa=
s
> >> > the tip of mtd/next when I posted them. Neither patch depends on the
> >> > mtdchar series or any other series.
> >> >
> >> > I rechecked both patches from lore. They apply cleanly, in order, to
> >> > nand/next at 91d67e9cb907 and to mtd/next at 921ae7b784ed, with no
> >> > other patches needed first.
> >>
> >> I don't know, they pulled many of you other patches. The dependencies
> >> need fixing. You can maybe retry since I updated the tip. You probably
> >> don't need deps at all in this case actually.
> >
> > I'm confused, none of the metadata specifies any prerequisites in
> > this series at all. I double checked this applies, the metadata format
> > is slightly different here since I'm using a pre-release b4 but none
> > of what is specified here is a dependency and should work fine in
> > older b4 versions.
> >
> > When specifying a dependency in b4 you would see tags like these:
> > prerequisite-change-id
> > prerequisite-message-id
> > prerequisite-patch-id
>
> I use 0.14.3. No idea why it pulled those other patches.

I reproduced this with b4 0.14.3 using the OneNAND cover letter's
message ID. It's a b4 bug that was fixed in 0.15.0 [0].

When b4 shazam looks for a newer revision, it finds my mtdchar v4
cover letter [1], which lists OneNAND in a prerequisite-change-id
trailer. b4 0.14.3 mistakes that for mtdchar's own change-id and
treats mtdchar v4 as a newer revision of OneNAND. It then applies 16
patches: five DiskOnChip G3, two OneNAND, and nine mtdchar. The
OneNAND series itself has no prerequisites.

I checked the same message ID with b4 0.15.0 and current master.
Plain b4 shazam applied just the two OneNAND patches on both.

On 0.14.3, I verified that pinning v1 also applies just those two:

  b4 shazam -v1 20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmai=
l.com

Alternatively, b4 am skips the newer-revision lookup by default:

  b4 am -o - 20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.c=
om
| git am

[0] https://git.kernel.org/pub/scm/utils/b4/b4.git/commit/?id=3D8a652aeaaa9=
0be4c26d7c2fb5cf899840c737ebd
[1] https://lore.kernel.org/r/20261206-submit-mtdchar-page-chunking-v1-v4-0=
-5b23c7487d38@gmail.com/
