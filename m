Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=208.73.205.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673871;
	b=2Wgabe8AUpW+QrFGAJgUWOL7n4EK4AW/hF7NAnzBAkMtidC4aN4naHtx4wI3xc4R7ZKs
	 NYWOjFZzN8K16KgfvnW6xLaZPr/hsJ3VvPTlqbALqB/GL68HNVfXM6rTekb7JgagAjuQv
	 8/6t9ojWZ0UxfE1Kpo8aupaXIQS2Q/JC3WI51IgncnkwsgYvxpwGEkKkBm67Tl+0a7cj8
	 6DgKrturqSiINiLGtJhRrg6GKHkoSYPsJ7BsKP5xEbv7544hBcfMso0oHPXh/CrqMz0gQ
	 DGyY+/8aKwaK14lYDgSqq6mOD/dKp1jLs2jE8X10TnlAksITLvFdeaetXYi4o9vOpuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673871;
	h=DMARC-Filter:DKIM-Signature:Received:X-Zone-Loop:X-MB-ID:Feedback-ID:
	 X-NS-SCAN:X-MAILBABY-ORIGIN:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:DKIM-Signature;
	bh=w4h/D+tLvNA3YvTEM0wQSEH958QmtDR2crJbKDiNPmE=;
	b=WPttQjMXDs+hobLlqmMxlG6cSfumX2kSYmRy7wbFa1gKeCy1/YKANgMmWhhL5Mc5REaK
	 vGdLZZTbLtBGb1+zzY18vW3LE22v5qY3tmKd1lmgkNv7xRc1rPwxNvcBnOVtB8eXXyaLQ
	 37HPdrzcIxLDNZ1ZRI50Qe0tvlwDI2OQVBUiqEXr3H6yQTSfkJigUiawOtOSO7Y668iNp
	 WwSgBbykkLW1cG3VDpXqGKlDOsoozAklHh0caIIr0Pd5JD4bwvaxEcW0Jaq6tbjQHpIj9
	 HYnh1H+SyNXCR0GlKnlU65U8UhDYg3YzHduLfRmrGn2XYWPuPAsSG5fCtU8oVFRm9eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zoysoftware.com;
	spf=pass smtp.mailfrom=zoysoftware.com;
	dkim=pass header.d=mailbaby.net header.i=@mailbaby.net header.a=rsa-sha256 header.s=bambino header.b=TrDU3DpC;
	dkim=pass header.d=zoysoftware.com header.i=@zoysoftware.com header.a=rsa-sha256 header.s=s20260409331 header.b=u0kkFgGX;
	arc=none smtp.remote-ip=208.73.205.250
Received: from relay3-o.mailbaby.net (relay3-o.mailbaby.net [208.73.205.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B0E606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zoysoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zoysoftware.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailbaby.net header.i=@mailbaby.net header.a=rsa-sha256 header.s=bambino header.b=TrDU3DpC;
	dkim=pass (2048-bit key, unprotected) header.d=zoysoftware.com header.i=@zoysoftware.com header.a=rsa-sha256 header.s=s20260409331 header.b=u0kkFgGX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbaby.net;
 q=dns/txt; s=bambino; bh=w4h/D+tLvNA3YvTEM0wQSEH958QmtDR2crJbKDiNPmE=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=TrDU3DpCsTsvs453wG/UJYJbf8LYqN+YiHxV2BAosDhWuuSCqn76EyPXhIS0nzGnBYOC13QRK
 YCd4WsBk8Bqh5UTwu6IhKi9zMqJDUniNZKdpFeeRREZJLcLvq3zHiB9/DIzdd4CgeJ/7CFgos5j
 X/yzhiRTUPNYKrHOyVRM0vU=
Received: from mail.zoysoftware.com [162.216.112.20] (Authenticated sender: mb84774)
 by relay3-o.mailbaby.net (MailBabyMTA) with ESMTPSA id 1a2c9510b59000cd86.002
 for <linux-kernel@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 23:37:41 +0000
X-Zone-Loop: 13b85dc42892245926f63b2d2df1be41df9a4979e290
X-MB-ID: mb84774|zoysoftware.com
Feedback-ID: mb84774:zoysoftware.com:587c46465b425f5d42505e5a4b59:mbaby
X-NS-SCAN: PASS
X-MAILBABY-ORIGIN: PASS
Received: from localhost (Unknown [127.0.0.1])
	by mail.zoysoftware.com (Haraka) with ESMTPSA id 7A2FE779-678F-4E12-91DF-03466F3893E0.1
	(envelope-from <ricardo.castro@zoysoftware.com>)
	tls TLS_AES_256_GCM_SHA384 (authenticated bits=0);
	Wed, 30 Dec 2026 23:37:40 +0000
Authentication-Results: mail.zoysoftware.com;
	auth=pass (plain)
From: Ricardo Castro <ricardo.castro@zoysoftware.com>
To: linux-sound@vger.kernel.org
Cc: Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: amd: yc: add HP Victus 15-fb3xxx quirk
Date: Wed, 30 Dec 2026 19:37:38 -0400
Message-ID: <179867385832.533453.6118365839667214899@zoysoftware.com>
In-Reply-To: <179700556694.290339.5545098438552350735@zoysoftware.com>
References: <20261211154533.208852-1-ricardo.castro@zoysoftware.com>
 <sashiko-outbox-263897@kernel.org>
 <179700556694.290339.5545098438552350735@zoysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zoysoftware.com;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Message-ID: Date: Subject: Cc: To: From; q=dns/txt;
 s=s20260409331; t=1798673860;
 bh=w4h/D+tLvNA3YvTEM0wQSEH958QmtDR2crJbKDiNPmE=;
 b=u0kkFgGXCIpyozQFWyyfWkIOBnb88uTXlFNhYbEJ9EvEOqUb95KnkvK4Iv9K5ghoYeoN60q51
 /zC8HnIOUcLrg/FyQTJEIVTwhfrdhRwEQo3GEzgTnEjPWKOZ/U4JX3IftAfHNYtgoxG7AFShbNK
 e9JOqYzYeEJMoSc5jYG95Q7Ns2YtHxBXMY8XtCWIjeUm0Z+nub6P7034s7URiDsJK0NRxNjo4rI
 mqe3D/hG3jfJngAZ9hk5v2gISH1dbmOkYa+ZcrH/PCxmfLxNdRWIh2qVv8gzUOrvwGYjGCdDPCO
 cb3vvwiCYoPFFxUNEG8vQP++wWERrIFR4zkuyFt2lSDA==

Hi,

Gentle ping on this, in case it fell through the cracks before the
holidays.

On Fri, Dec 11, 2026 at 04:12:46PM +0000, Ricardo Castro wrote:
> The main PDM difference I can see is the clock source: acp6x_init()
> writes 0x03 to ACP_CLKMUX_SEL, while acp63_init() stopped doing so in
> a4d432e9132c ("ASoC: amd: ps: update the acp clock source") and now only
> programs ZSC.
>
> Would restoring the ACLK selection for the PDM path (only when
> is_pdm_dev, or board-gated) be the right direction, or was the default
> clock source a deliberate requirement for ACP 6.3? I can test builds on
> this machine, but that requires temporarily disabling Secure Boot, so I
> would rather know which register sequence AMD recommends before doing
> it.

The evidence on the HP Victus 15-fb3xxx (board 8DD0) is unchanged:
with snd-pci-ps bound the DMIC PCM is created but captures invalid,
non-audio data; with snd-pci-acp6x forced it captures valid audio.

Is there any guidance from AMD on the right PS-side fix? I am happy to
build and test whatever sequence you suggest.

Regards,
Ricardo
