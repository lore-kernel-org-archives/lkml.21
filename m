Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228748;
	b=3X7WBmfc/iJh6A1lEbt6YtA1PNOqQ08WR0L45BFBQphTyS2QGogceZW7e/fSlruClujH
	 9HS+Jy4gE/qiK7iwd0l9L0J9MBnv7uizHUnfsfrJyHSDWKCMIKBQE2Uvzw4plmPBPmhSX
	 tW45+rurNQmif2J47OOKJG5itzC2tU4BjQeE6a9YpkiaQHAZCcjJpKbcVCcLMnGpvMl+k
	 wU1IaeGNqF+uDZjAzmqMbVAT/EcJ2TdIhxBpG1OGhO1nI4ggzXA5zLvUTvb/lD+49ycTS
	 wRi5eUzi0haQjf5ciw6npLIQcNQcG6eLhCZmgHFAfPiA6Dfl+CVO8nNTp8r0hoCUr6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228748;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=EJT4OjJ8uK/ORx+w8wOB49ntPdWO2h5z5xALxTmK4JA=;
	b=yeMwB0PlHEiBU7cLIsq6MLIiZ219LyiYrJADTGw9Ku/jnzBNBQOX8EnPuHw7v4PvD6u+
	 1pBbCqH+IYvnspRKcP/gkyFXSuh12K4uJbkpjm0HrRQyoO04UhvTh4/h/bP2CcZ9I5brV
	 gnapAI42PSrHXd/NySEDMqCWoLcXTy4atNXZXekHePvDHVfGAB3RmzysYzRp/EOaEcXXL
	 EIuS6DKy/1zHZvH8cKhlnuCTHwbnCOGSbb0tFb7HjmSiMSkbwzAoN/nSaUFZMvdoDVCYc
	 GXFP5n+zY1gtaGMjgPhCAVUbwrRFlYXQuxHiMzPJlWs2gbhLAjwp+n8hX+nsjd5D/wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=IiFTa95f;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=0VojUnqH;
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1BD606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E1BD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=IiFTa95f;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=0VojUnqH
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 96157130015E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:25:47 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 11:25:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796228739;
	 x=1796232339; bh=EJT4OjJ8uK/ORx+w8wOB49ntPdWO2h5z5xALxTmK4JA=; b=
	IiFTa95fSg66jF+d02acmycAEjQJ8Y8QrMlUgS/iA/zNZO4YT5j0o2pwKlBIi02z
	bUytkrzC0KMPyH857Lo2ebYFYZE8BE10XDU5bkErejZq9wHDsBTZoosxnVbK4lPj
	iionAdY9wYk/bK2q0NDD2fwsLnTC2g4z+eeTmlmRXcCUA9ww+niQ7BTjgigTdL0w
	sSrgN+R1qScTdNKLlnpSXtKMJ2Y7STz9pIjFzxdNzUBIMSbixYVh1T82I21Aqq6w
	Q2z+kiXlaBrS1/5Wf4vvIVVHqraG4IvQe7g1WDm/Q1cgAdBgMGMjfx+y2VCmawi7
	Wu5s8YIibkldaOOpns2LsQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796228739; x=
	1796232339; bh=EJT4OjJ8uK/ORx+w8wOB49ntPdWO2h5z5xALxTmK4JA=; b=0
	VojUnqHbX0tjncwvsLkFb8uradhOa/P7KgvuqBsslsgKMwuAYCPeJxDF1SkW3IwN
	zuxNkrJA1HBkq0/NJrCbm+Mo3J5zcIqUbde2mKat1B4uSQC7FrGjOGlZNBz9pm2O
	NSSIZYOUg9GB2N+4CqvUBvFyj/p8MpKknvL3leqG7FgRFfyTzOOoBr7c1yCD1kHe
	1oY4LcFcDZe/wQCCUa7rZZaTWdk5cZxHHx8ml6bP70PduE8yRqGZNwiQ+4Q6Ma27
	F0LPvxyYC/s9B5WBIdqDlsWvEStvxETX5mZlblvq/yZpiu4kMRKr4bBR06iIJryT
	ydER+6XGBK/wYcjrz/nfw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796228739; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:gAkhhNjBTWseOAO7J6XsjztaEhYNycKhXQY5FNIH6sFb/+r
	5QnwlsLVb2WymwVc/j8MaUQ9VeZ03l7u0KbTp/UBXsOVnYLwcW1/eebWbRq5h7zx
	Av/JjCEnd1pFGC/qdeBUDqV3ijtO7ACVfjWTHE3FgZZUwBDt9RholhpkyMsZsTOL
	q/F105Q8L9Sc55plZjmbSkPZqemz6s8E3zutrciFw+43kHjRgxKJwm1mhKFLhvUw
	5XZtwyc2vJwsSAEj34Yv7TRsAImgp1oamfiFB3fICFC8MJV0NmY6SOFuZVQBYoCD
	IBRBr03QvLEU5Uql87mmALNkE7n4KAOaipKO/1g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wsreNEERRb40gyKHv+1Azp/3C2MlgOu5igx72LYloCw=:OXeHnHyFOJH4LNuY54jtBk5xy4NeyWLapjkXuDGmBVM=;
X-ME-Sender: <xms:gEYQa6YyDB7qCu3ispVZZAXgLCm5YxRqng7-imdm4T1HSk1092Z7yQ>
    <xme:gEYQa4OISUE_wrpAjtNYj0wL5Lc2050dCJEtnZDR5bho4E3v7s11Sdm8puZMkGWoC
    rG7CKy5sOqR5sDVQQd9oTnVLlfXSdaW0CfIoEs5_fxNKCBt0itz5pkM>
X-ME-Proxy-Cause: dmFkZTGEbHxrH/MQVh/BjaJRJHGz+EKpHC+UqH4J9RaY/Og8dw0TtF6ac1FN572F0ah2+E
    oYsdrPmNX3naix41Ey4Zv7h/Lz3EKXnf/qLJhSTJ+c/L5OV2jva07v63bXG5O6svE06/VN
    h4cdh53wmHsywCVRNQFEDWhSmKjEQ1BSNIf663WaceIYGHmNy4ha3Eo1EPn+lB7m7zOZM1
    Kpfa+sGf1qSzIf7BwdVajCUgEjyTtjbBwuD1sTQZp7Ezdhx4HYJvCYBZr3y4GgIXTie+cM
    8mToT1pPabzvm+TwANfnUn7+/mVhV/JL/eU6jqISTIa0clEcQntz/4PVJaoILQ+H9M+eAJ
    vGVfUbdxcr/eNTN/KvYJaA4b3TIxY//uU/Ussmaf1mTRg2v+QUFM+5m9Uqr1igFGApu/Xz
    lT/ZhCINUe5QpVD/vxBaYJt8A90aOIs1UO0I9x+8C7IrdxNhyp7og5bP+hSFkRjV54tawk
    p15vmb+FuVN8W3zLcMHCiyTUzuVEaM3C1Pb236qMHMYBtuywXj7uakh96FqAiFqLSAZ5Dr
    xcJllnuUYqymqOhqj1N/tyh2G4i0AWvIpxKU6bnnKTiFigeYWVoRbcBFGNgdeBp8SE7wBr
    4Q3PJ+c98xBNofVKRMzyapq7ElI00yIcA/eCp2g6s0YsM5Jis3MmWASK/cWA
X-ME-Proxy: <xmx:gkYQa0w7ToKw_55dxf_eqO1sPn7cDkaSUSjqM-orudOR7WjlW5Ecog>
    <xmx:gkYQa33Gw_SykyY6sYFnBxLFjeNTPNXj_X6_s-JX-HZ7H769rHOMTA>
    <xmx:gkYQa6pkZ1_w3Z0VNsOroRaj49WHxz3AN0LWdOh72f-rHqDRzIyxbw>
    <xmx:gkYQa1AYD_1FtRXmf7UzMDgYLEi8AB3ZanVqCXOH1onlyayAv4mo-A>
    <xmx:g0YQaxLAefJsO3BbdWgQit27rScFLWbkwb6ndmS1WK-paMtxrR4zuWNI>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 867AEF8009C; Wed,  2 Dec 2026 11:25:36 -0500 (EST)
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
X-ThreadId: Ai2Q7LWiwTcZ
Date: Wed, 02 Dec 2026 17:25:16 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: "Magnus Damm" <magnus.damm@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>,
 "Cosmin Tanislav" <cosmin-gabriel.tanislav.xa@renesas.com>,
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Prabhakar <prabhakar.csengg+renesas@gmail.com>,
 "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Fabrizio Castro" <fabrizio.castro.jz@renesas.com>,
 "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>
Message-Id: <d1c52b37-2f04-4031-ba75-42cf9350186a@app.fastmail.com>
In-Reply-To: 
 <CAMuHMdVGrokudqa=xrKH=c8gS-yQ6ZT+M1pL9MpyEtD4Fh4EOg@mail.gmail.com>
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20260929124829.237997-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <CAMuHMdVGrokudqa=xrKH=c8gS-yQ6ZT+M1pL9MpyEtD4Fh4EOg@mail.gmail.com>
Subject: Re: [PATCH 1/4] arm64: dts: renesas: r9a09g057: Add ADC node
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 2, 2026, at 17:19, Geert Uytterhoeven wrote:
> On Tue, 29 Sept 2026 at 14:48, Prabhakar <prabhakar.csengg@gmail.com> wrote:
>> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>>
>> Add the ADC device node to the RZ/V2H(P) SoC DTSI.
>>
>> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> i.e. will queue in renesas-devel for v7.5.

With the sort order fixed, of couse.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
