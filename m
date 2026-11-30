Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022462;
	b=VuZs63Js10JbkF1Pm7m/8hnEjk/wm2Yt67sbnfFJcntT67a2BJ7VTwGc3DlA71lu2Nge
	 p4HShI9W7cJdEhz4/HSTNuGa8qKygGmFKUbfbpiTOSC5n/rfr2P+iqJHinqzSdJhsSMec
	 Zy/znfXTnwZvg6SB7XQDl2SARqLJtEapL/vRSJnexpcWuMVzNgaG/ivGZIupOVY8wd7Lv
	 wWjvMHoV2FMBvndft2QRKbd0/lE6u9h6k2Utxtn7wEV1diQOv8PnTwc2mx3xqW1yHtAm6
	 iIVf+cqB6/qMqtS0y6EzpXP8HlTuKeds/xeJTsCYiF/VKBb0hHXrKOyDKrkKBKQ0/rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022462;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=bm6kxFdQY7pXxt2ZtAbN2BRx6SAWjyjsBdwICM9Vgbc=;
	b=bgpm8dnyEIWChd2SrM2IWnFyRc4EuNn2Vc5ToNsOKD5kRotj+jypXuM/2/RZWku8TTpe
	 MjRST2qMDGeNqpLJA4Fi1du2z2iE0AEr73Wu6gNvz2jUkdnnUeGGVjkugkLaAchPg1sVJ
	 AX5daHRB2Y4EvUf1r71Il7d3U8U41Moh85BFu9xOCvBDyjBPR4FVDky5MCWIhsbIB3IWg
	 CzT/Ue57lctIhmWPb3CtbxTGQjLL6Qkj/D3VYox92tjmjbVdPlzJUZd3pyBecFVaY/TzQ
	 js1y0YsDSHULtrKViu82e5Mu6SZdmQoE2fH07V4YpCJ9dqK6c4vW2jx4RXPcv2b3Y1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=goFfSDxm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=TVX1DIuf;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D68A606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D68A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=goFfSDxm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=TVX1DIuf
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 007F9EC3C80
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:07:38 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 02:07:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796022454;
	 x=1796108854; bh=bm6kxFdQY7pXxt2ZtAbN2BRx6SAWjyjsBdwICM9Vgbc=; b=
	goFfSDxmpYtRQ6FtS8rkJLIc7HN06uLmPe8Xb6+jQGorUlRfbFhaSgZzOKAlkNfA
	lxoReQOPNCRTo/35FCrmh2QJK2aG2Bf4h5Skiutgz8SxvGhgdpEqrIc4ymp0G9sY
	EQS0WAOcTOrGwzI6MHgbO2SauIxFn2J5ZznkU1tPJEXo9zBdsC2lUJhLbraRd8H+
	Yi8Z75q8vTonlweoLn8o7PpwmZo6ewD0y+ltboWD7N5eOJ+dXM7/ozZC0IoTGS3G
	NgxGyGBRKB6JFARKXjn/bzFvV+Vdq4SFwSDSkgJ+aYUOizq2cAS2b/k/xuwfXNte
	dPhzEASE/0rcfhTqOIeAaw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796022454; x=
	1796108854; bh=bm6kxFdQY7pXxt2ZtAbN2BRx6SAWjyjsBdwICM9Vgbc=; b=T
	VX1DIuf2JUoHQgENdLHtlES/RAyYxTpqcKTjIvS8fTnKRV7KZsyJeYx0GO54hTNa
	ENnCr8XPf6oPi8Fkx0dCkGANXptApOxEnFnYkzgqwDI8ybVjVFS9n7rL6ckxvd62
	VbS3vDoX57fnFh7lqL7rZ2Iv5abeuk28yPJ8gGkl6AOs0zHswN2RxZyNpBdQCbI5
	TSB4CxO115qvTfTsDgZvy1pia7UxYoeZ8bYMBzfPesVuOY0o6lR24iymqcmZyyeA
	I3yU9MlhIJLJx3jOs0FJ7f9+d0wpozpwI4hpgwd7EVAf6HE7NUoBvlHQR6Eb/Wzj
	96yPvkmNg9MoTz38cXNWw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796022454; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:L6A3HRebZM1GudKTsvUgMdfh1BfQXnNFv+1yZge+o3eu8cP
	1nQRdPY22jxpsjt2PHL9hP4tWwr4UUXSGFOeFfI7cBB14bIxTMCykYWW+vuLwGHw
	/4DR89HU9doT122ehVesw7jqzGAqcnnRs8TveSfV6hcA3D2aIm9sGycnMfzXT4Gh
	Ekb502uyDOrqGCNZZQVv+S0Rj8H0TLfwYFM8ofACxtuZ33Nn45zV7v25arjTlcm9
	Z0deu+s5TnekjwXmxie3M9jFEXKBHamV3H4phluA6OixpflMew4rDQBFpnSIpVSa
	uFBPewDCzN+cWnFl1AGEzDp1o/gu+VtnVkGffOw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CAm+alnlnDKheKnJusQhalGPElcothnmsb2kpjQiMow=:C2XLUW8sS9ks5MUYyTprK6Anetm1NonR7NhboYtUO2w=;
X-ME-Sender: <xms:syANawd6-fEwR7W8u6LS6c8Th1nhT4k2Q0GRJSeu0PT0FXD9w7TIzQ>
    <xme:syANa9AS3pb9k47cFuz45bm57OyrqaOf1MRjmjzuNNh5DUEg9GNmBFaunmBmi42NB
    qfGDcGqfn19xZiXv-o4AjLzoEJiNjepbMp5lgKi9lByUh_Z5d2q6APiOw>
X-ME-Proxy-Cause: dmFkZTFTjwXLYehHN4woois77DKxwLExj29gLo8ISTeejV/dR2OfYJAqMfY7Y119HCZ8oR
    YrppI+0knsCkNDck0orntybmszRjL/9VA/FH4JvcOtr2Ku/glbXVdKokQx4NhDpnEJymxZ
    OR7lWH1gh7jfHp2N/jFDkKJQEKWQbvhnTKmpBr1QBFLHjE9yr3z1hH7tC3JLcVgPVZLKjV
    WnvPeQ19aPFCmrI3gt2piIT+7lXel+wy4ofDnOEXlCJitN/me9rQH5Jm6XH2cDYafPpgXS
    JY6ck1ErLrPDpXQlAy7bBXr6ltquuSOC7N5mzo7AxYb7Q5M+NDzriYWWHWB6iwl8d91KYZ
    Ys8VMcwi34iWiUKXJtTDRuwAEePleDTmPIZAqF5yiKvN6ur+HtXpttbo453Ze/KOxa3eg8
    7kzA+PKKjvhL74UXvqB5uBMntkGMFOorbFoei2XyYkm6KJknD+0Ss/P923cGYvl31DTvLc
    rCT9/RzIyDqJ/vOEJazlpCzkaO3wHQct3kPehHXKsFOSfc/za1qAW6BFzqZEB12xv/OLkJ
    XdS3Lc8Z8bspCuGl+7susj3kUxVmuUyebDpKTkaImT6TofszkBqpk7foM4tPVGaNDo2kjo
    UNmYijKYVj6SzDBLBYG3PcEcxtdOGnaIX0cE1O+6nHkkyIW1TiK6/0O1kT0Q
X-ME-Proxy: <xmx:tCANa9PT3OVRwCTgQ0--g1GZStHJRCR1KHuhcN_po9n6Gvq2j2lBtg>
    <xmx:tCANayijjbi3wa8VEHRZABaoXILNkhcpkxGU4fAGAtmaMOpbwZHpGw>
    <xmx:tCANa_484nSLBglCpwHE-Dw3-1qZUwlYbD0JDdu9IDhqyznd-iRkYA>
    <xmx:tCANa53h1JKahsUFGMvNs83aNoz_cD4URI-CDdxMVa2T4ub9Yr9ixw>
    <xmx:tiANa0mMGVQC2XULJ6HnkR8RFMbtR--wOV44AubHwmZ5TSFaFYygwNrr>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 1E1BF32A0099; Mon, 30 Nov 2026 02:07:31 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AANMShwy9RWs
Date: Mon, 30 Nov 2026 08:07:09 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: =?UTF-8?Q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>,
 "Russell King" <linux@armlinux.org.uk>,
 "Agustin Santiago Isasmendi" <isasmendi.agus@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 "Rob Herring" <robh@kernel.org>,
 "Navid Ghahremani" <ghahramani.navid@gmail.com>,
 "Krzysztof Kozlowski" <krzk@kernel.org>
Message-Id: <d5b589f6-3f2d-4ba4-adf1-e90e3c0e6204@app.fastmail.com>
In-Reply-To: <WL7WQU0STBiX270NzP56bw@gmail.com>
References: <20261119100922.2722103-1-isasmendi.agus@gmail.com>
 <WL7WQU0STBiX270NzP56bw@gmail.com>
Subject: Re: [PATCH v3] ARM: l2c: honour status = "disabled" on the L2 cache node
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026, at 22:55, Stefan D=C3=B6singer wrote:
> Am Donnerstag, 19. November 2026, 13:09:22 Ostafrikanische Zeit schrie=
b=20
> Agustin Santiago Isasmendi:
>> l2x0_of_init() looks the L2 cache node up by compatible and enables t=
he
>> cache whatever its status property says, so a device tree cannot keep
>> the L2 cache off.
>>=20
>> On the ZTE ZX279128S (dual Cortex-A9, L2C-310 r3p3) a PCIe read on one
>> CPU deadlocks against an L2C-310 line operation by physical address o=
r a
>> Cache Sync on the other CPU, and the board hangs within seconds of Wi=
Fi
>> traffic.  Running with the L2 cache off avoids the deadlock, so a boa=
rd
>> needs a way to say so.
>
> To give this patch a nudge, and in case someone was waiting for me:
>
> Acked-by: Stefan D=C3=B6singer <stefandoesinger@gmail.com> # as ZTE ZX=
 maintainer
>
> I can't say too much as my ZTE ZX SoC has no PCI at all, but the expla=
nation=20
> of the hardware problem and choice of workaround makes sense to me.

Agustin, please follow the instructions at
https://www.arm.linux.org.uk/developer/patches/info.php to add your
patch to Russell's patch tracker for 7.5.

      Arnd
