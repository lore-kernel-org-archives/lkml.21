Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738159;
	b=LAOThlBHhgU+wklYa4Rh31H0a70PhhxySQTQX9hQw0X3C5+LE6DVHqE9KRSTnBOyQEWE
	 0UOi01zISvQdgaGtVjy1tLXWLHdY/MyJ6woOJpZRHOA1wW0ZH/+3qIQR5GyN3Y3SL/lrw
	 ovo+h7YqATB0HY3ugHxF94Imr4ten0Cl+RxObf1e3FnMXLPAkpZ6R39NogU92EQohzsVJ
	 J1eUHVf+HDm2pL5K7bq0r7BO7VVLNvt/yeArhqrQHRde/tHxzlyQ2w/pSkamDH76e9Gq3
	 ozO86OUySejJ/Nyg/Vd3mYdDvM53c5sBZpWV0WdXX6qituAHZ/HgdfcnIFIpU01fsjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=NjINkmy3+C5EV/X+6kaOxu4VRj24xRM/kls+yzkW5g4=;
	b=AXsKL66yWzRyUrnrCfIVgUw4hlGCLeHh1Y+yGPTCoPSy3WjXqJtrMhlAGfkk93U44NzJ
	 101GGg0UDZSrZMBZs1dy1tgFkzqnWSUZJ8fVWXc+u5bwa6mg2I2/f1Qqf54d6dlwdpZ15
	 sqDii+kw4tlLb/piPfF6q28yyiNL6pWA33R3gINVSCB9MAl5LgpzRiPtedUJcXhPMD+fo
	 LAE9zumWmce054skarSUfOh0lxDM3y/5waJwo2Yaq9OwURUxrOkWXKoVQ/qECEgS6UmYx
	 9gfn1jzHyIEPr7LIyYnU/jKC7ooaGwS/X5yRHTIAQSbLWN7lYxklWwzoUjQJN15V6aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgfnCTbA;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C09606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 17:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C09606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgfnCTbA
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso7278000f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738157; x=1799342957; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NjINkmy3+C5EV/X+6kaOxu4VRj24xRM/kls+yzkW5g4=;
        b=DgfnCTbAQuflbew1MRtURtE+b529H6y+amhS7pwJtHksUd474zb+Ct0P0uztOP1Pvn
         wfkfwnYD/emESmHANWjE1nChdOE9wnR+feP0ZrPf+wzxXBemzt1rC6IHPtPohAQGRsbS
         x+hNdwlOf4fyM06g7YR5ML5yoeEwVMwa7HiVgbM1N2JY1Lyi8gphOVW24hFawa0gdVk4
         nEXsOk1ePDllX3sWsIc4vM9Ua635fL37odMHLqiXOApSXnAmkLpN+ocYXESfGvERAJEy
         IxY4WIMZ7ulPSN4d80tmm9rBidum86DIye+03JJRS+pvMyuo3n+xrZYs0oOn8S7XLZI9
         lSrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738157; x=1799342957;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjINkmy3+C5EV/X+6kaOxu4VRj24xRM/kls+yzkW5g4=;
        b=MuFCy432pMd6Y9DxjnkM4OKOjXbOma71zCkaCSw0xDgAVCIoUdPXLAgOpcXRO4vAS/
         mDT4HBzXd3DVJT9fI9xJ0jS0Bt7ZHLb5f/S5sgJ+ZT1S4w5dA2NRNgnn2r2ZlwQ7WrSc
         Png38CisGxKK5psCYRmIoHnOw3TmjCaIwexQe6/QNoAEKqRmMhEW6ZgM0LMvkKcGARE+
         WqNPxzn3l8iTqyrMupkF1mHJtxzfGpfcLfEvSzU8xHgqqi2Jr41y+ZirUtgqplpGQhKo
         mqAhnZkE6zq+FPyiqTpfqlXIxPhxJASkIBXidyJxVuOCtQE087dqTS2AaRvCimEqRUHf
         sWsQ==
X-Forwarded-Encrypted: i=1; AL+hErFEBqDBCvF0tp9AryX8ZS118PADadMMqUJm1fBGQrcwPv9pueqoL6PRteIVfcZZOxHo9FpWTXVH81tlU0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSmqgbnjg/QYUgTMCCaeUkJ4SjuKawzZoqFs34TBRVl+E0g6Ur
	JL4kjVqoAzzWY5tjvwwZXdX7dQJOkl9NvD5zXVeG8qgN2RAQkRIWsYQ=
X-Gm-Gg: AZFdTZcCiqGL5atuwv373A3WRNN433PjcLNZJN0WYUDhL5gGw51PHaL1IekGq5F3dBB
	bgemxDC74gUd7+CIdkhBXhyQBBAIxdeVGb2sBLHRsFrNGM+KkqL0axLjOhCWH7AwxzdCAOA/lJc
	gbW+yoAcQkFI55tPfmGrwu4tih4UuGwfP2jgLOz1tkdPKrUsG9trIRcir+oAe/zEj01ZvuZEBWC
	bJfXVCFKM1QiLh4Dmo3zJIuRPLArmphKZ2/xYB7+S0WrbwDqDYm1mmOdYY1iKpBOfhQ/j99s83N
	wPgwkLsKZwh8ygQAwXQVgrkVKkFz3DHyThnTRHFKd1VUE7LMc2b7At3VFfNR5KBJNDRCnFt7ADZ
	w0xgbEx30dn8nbdcKo4tV1vQldTO8aHnHb8sl96mfJozvXjik1ZM5lUx1YQtEnGOFUBI4absNRJ
	fMSNkaQ5rhOHkVFHWKTL/T0+KDOs8DWoRUPK5kvloSX9qgPIQpiU4au+rg1XU0VbYfxMP/oWfqv
	Tips06nmSWxXWUIaSEiBSamnrM/KrfwER8RjtQGRmATbeBVqXrC1lG1tdZ3tUf15QP2BxSgzhy4
	u1Ufww1yVgT/1E8eGL0MDcikT5eeNfj+bQVkIma+Of45t6TkK4MtrMljIxkeu/RR+zwegR9worl
	bd7vRmudhz0lvhc/d+DXDetreJS5I9JY=
X-Received: by 2002:a05:6000:41d1:b0:4ef:d9c8:f7b2 with SMTP id ffacd0b85a97d-4f00e1d673bmr47348881f8f.49.1798738157230;
        Thu, 31 Dec 2026 09:29:17 -0800 (PST)
Received: from smtpclient.apple ([151.57.14.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm60620856f8f.33.2026.12.31.09.29.14
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:29:15 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] media: rkvdec: Do not keep the clocks enabled from
 probe
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <2AA04ED1-75C6-4187-B18A-AB8F6245384C@gmail.com>
Date: Thu, 31 Dec 2026 18:29:03 +0100
Cc: Jiaxing Hu <gahing@gahingwoo.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 Diederik de Haas <diederik@cknow-tech.com>,
 Jonas Karlman <jonas@kwiboo.se>,
 linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <44C8C556-DFFA-49A1-AA8A-903E732E157E@gmail.com>
References: <20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv>
 <179606297701.348956.13811482124364500509.b4-ty@collabora.com>
 <20261230041724.3140293-1-gahing@gahingwoo.com>
 <20261230-062009-re-ef6aebf6@iav.lv>
 <2AA04ED1-75C6-4187-B18A-AB8F6245384C@gmail.com>
To: Igor Velkov <iav@iav.lv>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Sorry, wrong thread.


> Il giorno 31 dic 2026, alle ore 18:00, Francesco Saverio Pavone =
<pavone.lawyer@gmail.com> ha scritto:
>=20
> You're right, I missed that path. If the committed state has =
scrambling or FRL, the reconnect already does the modeset, so my hunk =
isn't needed for the case I described.
> The only gap I still see is a mode that runs on TMDS at 340 MHz or =
less, without scrambling. drm_connector_hdmi_sync_scdc() returns early =
there. If the new sink supports FRL and its max TMDS clock is below that =
rate, the next commit with the same mode switches the config to FRL =
without a modeset. This is again from reading the code, and I don't know =
of a display like that, so it probably belongs with your theoretical =
cases.
> I can test the next version on my ROCK 5B+ with an LG C1.
>=20
> Happy new year!
>=20
> Sav
>=20
>> Il giorno 30 dic 2026, alle ore 05:26, Igor Velkov <iav@iav.lv> ha =
scritto:
>>=20
>> On Wed, Dec 30, 2026 at 17:17 +1300, Jiaxing Hu wrote:
>>> The patch itself is fine, but it uncovers a missing clock: vdec_mmu =
in
>>> rk3576.dtsi also needs ACLK_RKVDEC_ROOT_BAK.
>>=20
>> Thanks for tracking this down. Please send the DTS and binding =
change, and
>> mark the DTS part for stable too.
>>=20
>>> Since this is marked for stable,
>>> could you hold it until that is in, or keep the clocks on from probe =
for
>>> the RK3576?
>>=20
>> Holding it is fine with me: it should not reach a release or stable =
before
>> the DTS change.
>>=20
>> Igor
>=20

