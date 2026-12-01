Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796122979;
	b=bnFfCMK72+qtgxioJlqN0/NM9jMLZcEl2tAtfpQrMX1gQYfx5n41lrgMr1i7qBGbH4oh
	 N2iB4Zc37fiwWj97NRz8495N/RDIeAsP13jy1c4vS0CPfKRVOH5UF3BGLizWP7C5QiSn2
	 cGDP6iDiLYgEj5DecEj+39/qDlmRwlvnDTV4wscHgnH+Sy9NcrMF8ufl6ckAdjkN8+C0D
	 iw4qqNwzdQx4E9yKqHGrogmjWSN0XXU1NRvcz0orp/KC0odj2xy2Q/r3s9DjIc7QRQJEQ
	 gDNm/XQJR3UTEIQjqUbqWN014lSsp2imeFB08teCLQvu1DaCLJgWLxsFnBds4oDuz9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gp+U2Ox/oWZ/SmnA5uSwtvCCEIuG8XepVNUAdGCwxvI=;
	b=qX6wW/EOkdnMbAPne6g+XA3/OWKS1R4cn/UTgvUZH7rlbWaZTT5V3cvV+TLiPhs5jxuD
	 7HlSz7ZsKMm5+6JB2wy8JDfapCL22EmnKEUSeNK2PjsggRjMk6Qg8qIRNRNYTfXh/OqLa
	 jNOKDsx4gNEZ/TBlJ1xJ5+UJTdZSnmpjpjG7Da+MmcQBfQduA9CJx+no3bMKvHOxxltGf
	 FOzVSMpnfVgUu4QgRJUjrWsRzLx/bYm/cXI89jRUgKQBbIShMm7LDWmTrz6MJygr49eHx
	 COAvV5UvfB4cjsSwKHL1gjPamja7ySnEPu5aez//0rW4zqiy84pcw+VQjy8mKZ0n4ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbA0EmJ6;
	arc=fail smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF06F606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF06F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbA0EmJ6
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db35e7953so11566316d50.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:02:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122978; cv=none;
        d=google.com; s=arc-20260327;
        b=SAUgVXa+onkIrrBIfAlclzKxVa7pPM++eOKvt0x2gLrmCQ2p8rWCQfCgqJ463Rzuzx
         NdXaF1XehAH8aQzSzOklU/CvDALqfIfVsDLDNaAAofJM/zc8aMNJBruVxmVmavkrj1t8
         XywHbjvIWY/vilCMcDQIx7mIfdZyI/7cgA1aXTK1qbPqxu+4UtdWMocwtWEFxVCxmZGo
         EDMCVLQCaOtqS62YoqKg8QxOndozX5gX4c10whtpPnIZzcz+g/RugNyX2FbqCrlgMtxP
         PPgDsoaUL+bQCSYFK8XQEW0kSy0z2QvrBVFM3w2CqMF8hOPVvhq/w31RLL09AcMgIph2
         BDIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gp+U2Ox/oWZ/SmnA5uSwtvCCEIuG8XepVNUAdGCwxvI=;
        fh=Jsx0/Ur2FPvM8ko9N7kI9Lo9F2v9G/h3o46EPRr67kE=;
        b=RgUTlofUN71tuFfDFWppP9P4TS7ABz6SoIkEAa+GGhxQ8nj3DoP6X1dpZyaMbjp6BB
         dv6Poqw8WlObT/e9UTMsGx0cshqhSd0K6GqI1y+vYNJ5pnxOAY6/1/58JdxdXykULm7T
         xuC9UfvTKh80aWcpepOSnPhAQKuTS3wf/4B5oPVPnwnOJ9TyONsUt+9WK7cjRKBQLVu8
         r9M5s8IVd78xKzbVNW2CLcZmGOuuoBT5vw9oiC2+cf3JijKmd/3O+xev1sCMJMyyExtV
         0xjaRobT7Ajx4Qr6MC9nd+PkA062yR82/SaTj8JWpAQHgYWpRozHjnLFg54lVsEf/PoA
         S9Iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122978; x=1796727778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gp+U2Ox/oWZ/SmnA5uSwtvCCEIuG8XepVNUAdGCwxvI=;
        b=MbA0EmJ6SqlAY9Sz/XKzDJdANYdPLOOkzA6EbEJ/V9P2xA3OmdLCQDv3RdUwcJpcSS
         Ofh9Who8lwazBtwYwl3p6QGHjLAvANVOxdT0i6MQX/h29ms5mm89/GNVB2ljRC9xtI5q
         0CdBXUJ5rvkvlWsGm0genyeubL/8ilTEHH9C4P8zZqVtYo20/ZoT37G0P2zNvXsFvOj0
         p5sE0eA23mQ/qa9sHMbp8QRWzLsZGqvzEh7bkawzbUewPuxXm6vbTRQpV4N6p0h4+apY
         4OO1ZzOwGB8asHCGkXm1mj6ldlFUJxZ/LcPoW4/tn18GFSiS4VVnX6GFn4qcdDcCVRnH
         dvZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122978; x=1796727778;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gp+U2Ox/oWZ/SmnA5uSwtvCCEIuG8XepVNUAdGCwxvI=;
        b=egqazGFGiCV//c2qDDPpQjR9cP3OUPsGKs95LT7O/NK8JoGu9w/zJfpYrgcdxB9iBv
         COJw+t9JwLQEPdDe4/jdS1ojfg4nPjEXKcNICFKElJUimiQoAuLhKy2MUgc0+xhPOcOf
         i7yakeoSHguvChTn11049JQdhqsKQkRURlA8xt3Tq77m+kFKNMjfhBfV5iyyo41wxOBT
         YnUW2Wi8L4F46R1+4QTIviYLD4yvQFodux/iuSwO+DP2R/ORnZJmWDMoHAahCcqzXEiw
         cDlhE1TnPMeettOrKz1EGHt2rEK0u7xxth7jkvMPpfg6O1gvjXzSKB4TAW70zhy8fiN0
         BYQg==
X-Forwarded-Encrypted: i=1; AL+hErEA6TQh0FnSGNaC9QUkxwSEE6R/d7MPzPKVUmXyXMDMf5axXKUlhuuARgEFabWG1MoGuzbsC7nQS3N1aHw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MRwCJ+mDbpwKBLMxXEoIJfM7f1oSzibcnt/ImtBHDJ3I5jews
	+eSZqIehpO9Pt8rc1DFTCajhZHN/vYIDr5QBabKQ84SOxEA4N+ujQ+tdEZobdorLSKDZP5BxJaV
	jZBLkqR3MvvMovKBofHb2KWvMDWsnY+M=
X-Gm-Gg: AZFdTZet73I3wZL6waVFSPE19+pM36kc9BNiEaWQ7k/DfugZd9S2x+wgQSQXVMMqvFf
	TtF4hO2qNYTxE75oZqQfOBSnL57MKB1+2V1Zdp5E+YIoIpjEI0zxYegrew3vHSucv8Pqrc0bB3j
	QDe+HMsNvMfM3ys4nrwmrJI5vEKp5Zq5eOgMbXIMYuFws9ScO88WI0R5AvBFOXwDUBIFolz9yJh
	+2VNB88+URj5zlMz/xNfQrQ4I/ZH/fLOQP57XIeo3rwi2C8VuHGUANZRd8oMoht/ScPJxrAYf89
	VfuCRo1ny/F0o3HdFTVJveGmTtmWtl6WF5L0q6Kze2RZwdqtRbm5SBebQhKp+oOkbpz/HVbgrEJ
	K9M/+MfVs+qBd9lxZHPPnojCI/iEQx9ksiI7dZBgNXaR269Usn8RH2MubaJBcsEFvgn0k5EiFgz
	SR+IkaEpdQGbZuFLgXta5FJKEUX7qeKfW0DSM2CmS2hbvrr6oChuaaf1Bm5FbS1+0th4701lcxi
	iTO4brcBH0KsRjWDnznyeto44QzjAGgHxJZJgeE++wbBk9n3Bb1ytEG74fmXg==
X-Received: by 2002:a05:690e:47c8:10b0:67c:3a93:628d with SMTP id
 956f58d0204a3-67df442315fmr8213298d50.26.1796122977886; Tue, 01 Dec 2026
 03:02:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120165908.3204369-1-shubham.paralikar@mediatek.com>
 <CAD++jLn2znz5gRT9DENbzrnwD9ZaB6QaKAH0Zeao7Oe_uSrrJQ@mail.gmail.com> <20261201104214.GX953667@black.igk.intel.com>
In-Reply-To: <20261201104214.GX953667@black.igk.intel.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Tue, 1 Dec 2026 13:02:20 +0200
X-Gm-Features: Aa3M54rxH9-yr4vow5s0f03sKz-EcMdlpr6lbnWpUZKs-GT-7K5lK-ZANPwwmF0
Message-ID: <CAHp75VcuZwh9_VGbX5vaDDARPS+Uwuy3C79PtN9qtW2J5mTYXg@mail.gmail.com>
Subject: Re: [PATCH v4 0/1] pinctrl: mediatek: Add MT8901/MT8971 ACPI driver
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Shubham Paralikar <shubham.paralikar@mediatek.com>, 
	Andy Shevchenko <andy@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Sean Wang <sean.wang@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Arnab.Layek@mediatek.com, 
	Fred-WY.Chen@mediatek.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:42=E2=80=AFPM Mika Westerberg
<mika.westerberg@linux.intel.com> wrote:
> On Mon, Nov 30, 2026 at 10:52:11PM +0100, Linus Walleij wrote:
> > On Fri, Nov 20, 2026 at 5:59=E2=80=AFPM Shubham Paralikar
> > <shubham.paralikar@mediatek.com> wrote:
> >
> > > MT8901 and MT8971 boot with ACPI firmware and both describe their
> > > GPIO/pinctrl controller with the same _HID, NVDA9221. The existing
> > > MediaTek Paris pinctrl drivers only probe from devicetree, so neither
> > > SoC gets pin control, GPIOs or EINT interrupts.
> > >
> > > This patch adds pinctrl-mtk-acpi, a small ACPI probe helper for Paris
> > > pin controllers, and two SoC drivers on top of it, pinctrl-mt8901 and
> > > pinctrl-mt8971. Each driver matches NVDA9221 and passes its own SoC
> > > data to the helper, which reads the "ChipId" from the controller's
> > > vendor _DSD and returns -ENODEV when the device belongs to the other
> > > SoC, so the matching driver binds.
> > >
> > > It also extends the shared Paris, common-v2 and EINT code for ACPI an=
d
> > > for these SoCs: resources mapped by index, ACPI _AEI event interrupts=
,
> > > fixed-stride pin register layouts (MT8971), skip-listed EINTs (MT8971
> > > PROCHOT), wake-event EINTs, EINT-only virtual GPIOs and bus-hold bias=
.
> > >
> > > v4 reworks the driver structure following AngeloGioacchino's review o=
f
> > > v3 and fixes the problems reported by the Sashiko AI review of v3. Th=
e
> > > full changelog is in the patch.
> > >
> > > Known issue: MT8971 suspend behaviour of EINT215 (PROCHOT, owned by
> > > firmware) is still under investigation.
> >
> > Interesting. It would be great if the ACPI experts (Andy, Mika) could
> > have a quick look at it at least.
>
> I looked at the pinctrl-mtk-acpi.c parts and one thing that stands out is
> the custom _DSD parsing. MediaTek really should be using the device
> property UUID but if that's not possible (e.g the systems are shipped out
> there already to customers) then you should add them to
> drivers/acpi/property.c::prp_guids[] table (as a separate patch) and then
> use the regular device property functions to parse it. Then you may
> possibly get rid of the pinctrl-mtk-acpi.c completely.

Thanks, Mika!
I would urge MediaTek to admit that they made a mistake with that and
they have to fix it in the next version of firmware / platform.


--=20
With Best Regards,
Andy Shevchenko
