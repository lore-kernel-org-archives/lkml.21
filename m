Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930372;
	b=mUTpFLNfUV0xcywpgq6EG7GsY3iBzpPOx984hV3hGPCKWBAlHskJqd8FGcnOeQM7nhFq
	 fjzCnj5HzJmjOpG+RlhSbHmLTj60AUByjvUz9E0KAXY29oEr+euMZmpCO0hRZi16/fQWU
	 2etn3EaNavubEX7AVQNDQe61m8fP9FoNmfn+qtGOh8Hz74VVFD5up9W4r/ND0uwOmVo/X
	 94KQSsyzZVfGbJ04Cd29AvMljIGrW0lkjxL4rYhpJV2qkIboA8ID44hmEyl6Hv0aaYy8i
	 xH7X3KTUPZBgTeRdh5vIi4RYLf4bVkiZz9yKPaAkoZ/NyDxc9SWZg+yH2l+gh/rye6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930372;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=vF1Za2Yaikx72BbfVyOCzgQjcsqtgCR1VvU7+LTqEHU=;
	b=ESJ56MkaXp+psdo/FwR8x1hI+HgN+6V2WIVILCTYopzP0LFgdVdE7gUcYPVZDz6BP5Iw
	 5VTjiauQ4o/BAV3HzxSChU+UztnapN/OPRzAd8xi4wC59oPb6lQLRqxaOz4rxuOCICVy2
	 tmojMD2Cm29pD1aUMeKBjHUYHtuGgQzz+vfJvghEC/ZkVatdo+aXro5uKdDDGMs0GZynM
	 /9tgqi8s8GvPD+dzJ1cA5yfrltHvf7yUNlZIQRNM2cWB04baPn5Vf0BIQ075S6v3cIRwB
	 DI/TeGuGnQ5EZ5AzxJVHogvOdYFYn0FP17mAhJHJKBrKP/6o/xp4bGBRk86wlR1AF1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=HiWmdBg0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UYy8R0fl;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC3AE606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC3AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=HiWmdBg0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UYy8R0fl
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id C03E77A01B2
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:06:10 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 22 Dec 2026 04:06:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797930361;
	 x=1798016761; bh=vF1Za2Yaikx72BbfVyOCzgQjcsqtgCR1VvU7+LTqEHU=; b=
	HiWmdBg0R8uykwNEJKwkpmWXmRahfKN/quDSiR5KA5w0esiYrH50cU0TY1jedouv
	TdpwnA5qf9+su+nF3k7uuLGf7RZ10oA9DVSIn2pN1g50wFFXWPVWeXVGYLMPtt0/
	YG6Q5j7vLFetxE4pcHVSRpIdOLm+IfFjsWWVKdLsKrsufa5s7qvJ1KxXE+Mq5+fq
	vflnMQPHHhNmXN8ztvI6cTGGsGdIkJsBEVcmJ+3WbknBsd86rm8uEY/tR0Dd7Y+x
	mWzJI/0+sh/xdBUp+YMvwqiN3YcVfRhqDp4Abn5FhSZbEdWxXSLsG6SbAz3lZ6jm
	+aD7eAMad18YNJ4LNKVNxg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797930361; x=
	1798016761; bh=vF1Za2Yaikx72BbfVyOCzgQjcsqtgCR1VvU7+LTqEHU=; b=U
	Yy8R0flzCxJV5N02pmEpRVorNhX2xQO76cWGdH2YEhRcv/xMR7EcxwKFtAs4DuIK
	i9OAt+dHXkC2CUlO4z9scFrkNLuGmJ4OriRpAbY1k5vVWEISXpbT3jIbXq5XEtLW
	/mmJmvVuApc6Ezy998fo9uGSomgZWhA3JAqfl97nWVl+AIW0S1aBghlEkov/teCE
	C0iz6W9DdRTAmGwOhn8dWpspvgVb9qtAbQS41TC1T8KC58/LO9CZiRaa8GJi36LE
	kK0GCYvsY8vyqdBooIS+E5eV+I/3aoPK6SdczQeZSpSddZ9P+Rwx0hW3DS7DdAIo
	4je2QUHiSCk1/B786/Btg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797930361; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:sJxkYVAACQuDY+ko/NVcozbUUg3XZm6nPPw+tDT51FNauHR
	qHW+5kWzxbDlaIZkwMcHpPOhlvHmZ4p++xAccRUwAG6lXu1uJ5ul3e6csJ8ny0Iq
	iMRlybhjW4n0DywAPTlp/aua6hdDE6a/F4lQzF1ltVlCIoJ4FyD/sqHM2szqYAcT
	KH0hGTHLbKWpeVEpEvVW+hWXGwwxvjp0dF5f/HSF3SCAHXrj3+eh9ZTfGXTs03FW
	CI5dez9+5u2/WeHg0A/+FLbeyyJRKcmozacCyqFvJRBhArUQ2Vs8ppBUlgcKTRch
	t6x0sN2Xic6kipJ4IqZS8eI9NvnX/BYr9wwo7pw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wBFNmxX7mMxagNznbxAsA0NwzdPADWNnXZtLhsryT0s=:PUYr/thZm6mcF84bmAXwrHeOe7p6NFi8k4zQw6s+gu4=;
X-ME-Sender: <xms:cT0qa9D8xNG5MEdq6NhnAvjkIE4ta4Zfpdw8n3ZFj-WKVlXXvEgWlQ>
    <xme:cT0qa2VYUZcOsIj4ga9PxorD3j2ya5etWvDA-FweJmibCxvzmeZewqnwv2B4G5f_4
    ZUI74zxiE-h9e3pZlCWFm2VXPqwI6YJBpbEHyCkYT-1r0e_YVr3DG4>
X-ME-Proxy-Cause: dmFkZTG3e/ZlTdHQyZS+9QW9tCfmVthyjBjwmLlCUtWtOZVBm78weZMg/wT3Xxs9Blg17s
    LymOjD+YMN8mQXsnoWPoQbQTdt6ZwRK4ovE9kbYWLNj8tTBgQyaRbwXux3mo3dJj58s5d2
    lcxWZ6AyvPml5WOcSdyHc3CwmdV7hz3rfEytnIcp0xCAHvlAvejpZKDqPBjzLKuKSAR0Dz
    7MswSzNrcmOXk4T2yDz6Jr8ZQVEOB8dpoVJFO5TIowSRtI9V9Mw60mhhuMRFXnlhANOx2s
    MszIwboYmz6t9uts7X4c48bhJokUPh69TCHxJN6vb8tZWBpy/rggaoc/rnoSaFLB7hhNAW
    qPSXty75fXCf4Sf2WlSjSoyzCoHcGvegq16VJUnJX+XDS3u8+qEz7/LzpuwhIhFF/w8huP
    m0+Ws/Q7prm85tk4uJdUZCArMm9eoOLwbnFkrsoh5nyXGmlE21s4EPex1/Crx0L4uFQ5p7
    DKwQuhQjlYWi+2YZx821jsg7uQ74Y8+tNZ79ALMv5GTLW0D8AzWsD9nnwLT8fPwulRHNfu
    A69MZVC6YIZblCIAQY7omfm/s8OS5FGsgRtielG4CYBYzVcbWb/B+vV3+H6zXaCVdfduAC
    zTS0hIjTmmnr5GL6ixL+TpBP/kpnMX+CL6sbXdQr/NCbotXgiGXh7U3cvIFw
X-ME-Proxy: <xmx:dD0qa_EiTS4J0orjsEgeWLXNR1b0V1FAGYp1p5Dpbssyc8MX0jq34w>
    <xmx:dD0qax7GG-xR1Nttn4HZanmG2A6P_hfjCJjtKItk3_CGMrP_Ly2Xzg>
    <xmx:dD0qa6vWyzdfAQkbTYawG3Y4CDJjBRo2032882zmUCNuQ4QR2IQsFA>
    <xmx:dD0qa99G0vMzilF4DZ5Y1AgXEYnk_5RZ3wuUAvCNl8D_qFDund0dKw>
    <xmx:eT0qa4MD7TI57llgqnMtLuB9mWKIdRpjimY7snosVmVLwTN3g17O4-gl>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 5299632A009C; Tue, 22 Dec 2026 04:05:53 -0500 (EST)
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
X-ThreadId: AH7sH3nyAnZF
Date: Tue, 22 Dec 2026 10:05:12 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: =?UTF-8?Q?Trung_L=C3=AA?= <8@tle.id.au>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>,
 "Michael Ellerman" <mpe@ellerman.id.au>,
 "Nicholas Piggin" <npiggin@gmail.com>,
 "Christophe Leroy" <chleroy@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 "Shrikanth Hegde" <sshegde@linux.ibm.com>,
 "Segher Boessenkool" <segher@kernel.crashing.org>,
 "Julian Vetter" <julian@outer-limits.org>,
 "Madalin Bucur" <madalin.bucur@nxp.com>,
 "Sean Anderson" <sean.anderson@linux.dev>,
 "Andrew Donnellan" <andrew+kernel@donnellan.id.au>
Message-Id: <aeec8edc-bff3-4d0c-8b9b-0e7b49852cf6@app.fastmail.com>
In-Reply-To: <20261221232105.3275-2-8@tle.id.au>
References: <20261221232105.3275-1-8@tle.id.au>
 <20261221232105.3275-2-8@tle.id.au>
Subject: Re: [PATCH 1/2] powerpc/io: Use machine word accesses in the I/O block
 operations
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026, at 00:21, Trung L=C3=AA wrote:
> _memcpy_fromio(), _memcpy_toio() and _memset_io() access the device fo=
ur
> bytes at a time, also on 64-bit, and fall back to single bytes for the
> whole block when the device pointer and the memory pointer are not both
> aligned to four bytes.
>
> Access the device one machine word at a time, as lib/iomem_copy.c does,
> and only require the device side to be aligned; the memory side goes
> through get_unaligned()/put_unaligned(). Nothing changes on 32-bit apa=
rt
> from the alignment handling.
>
> The cost of these functions is the number of device accesses, so this
> halves it on 64-bit. amdgpu saves 32 MiB of VRAM with memcpy_fromio()
> while probing a card that needs long memory training
> (psp_v11_0_memory_training()). On a POWER9 (Blackbird, Radeon RX 6600)
> that single call, measured with the function graph tracer during boot,
> takes
>
>   before   12.22 s
>   after     6.11 s
>
> and the display comes up that much earlier.
>
> On 64-bit, callers that use these functions on a block of registers
> rather than on memory now see 8-byte accesses. That is what such calle=
rs
> already get on the architectures that use lib/iomem_copy.c. The ones I
> found are fsl_lbc (save and restore of the local bus registers), fman
> and the ocxl global MMIO sysfs file; I could not test those.

The changes look good to me

> Moving powerpc to lib/iomem_copy.c instead would be a larger change:
> these functions are called through the EEH wrappers and order the block
> against the surrounding accesses with an mb() at each end. This keeps
> that structure and changes the access width only.

Not sure about the reasoning here: EEH is only used on memcpy_fromio()
but not the two write-only functions, and I'm don't see why powerpc
would need an ieieo() here when the other architectures do not need
any serialization. The way these are defined they are only meant for
memory behind MMIO windows, not for registers, so for the portable
version, we decided not to order them.

      Arnd
