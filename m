Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=66.45.229.233
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797005592;
	b=tzDXq9l1vBoPlGEIYSXPYCJVdWy4K6ex+XmW8N3Q0wghIRYjLn+QzUSyzMyvZPR4YQHL
	 02jbIWBB3frE0s1YupbC+sNFmLPiFYtydtOGkJHM4zKGJ2Bb9FQcBw7IYwaGCg+s+ZhLW
	 SIoAI+aTRmZRGuDY8D/cr9iNy/muTx5YgBeTZbotNYGR5EjApAnd7J/mxnd7gZhem8sn+
	 EQTmpc8KQ390qb5DGnZzK1izMw+IbiJL1tciBIeheWI2AuqT4pkqiCluf1SlsqEZ9zH3w
	 dDw2frLrIwfStn9tzqghIxl1nPa0S9GP9bjXpC6sl/mwVSSY98hFIlWStV//aFC3Muw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005592;
	h=DMARC-Filter:DKIM-Signature:Received:X-Zone-Loop:X-MB-ID:Feedback-ID:
	 X-NS-SCAN:X-MAILBABY-ORIGIN:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Received:DKIM-Signature;
	bh=pm1aFEyBXDyyGpmvUxqIp7XiFy/c1uO8LIip7YbkRqc=;
	b=TToeQc5XT3AwRy9igyr/WdTXN4fB2KJq7Poh8nXRxTpAmK4SZ0UMs4eqK+h0Otv7Bmmd
	 LGp8AI/YVVtg3eutDZ9vNFjcS1NdNitkabgGWvrxdhEGCwQlNEHrLjw6iNlNjEPlT14i0
	 HylsDCztFLWCcvfP9uoszG1ReQfGzc7yVgggxg+2PF8Xr9aeuoMMbCv8JOBRcelveIXmk
	 KKa0kA0owqmhBm9w2ZKCOrUdOeZ44YgEQwWyP8OzK7keOQDgQcEdfy+yLAa5wt8sBo0Q/
	 yd0NmcAXpPrnTz7VSa7DIWcDMcZ6gI6KZBXqbiEFaS2QBnS0icxS7Xj7oXn5gO1Gq6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zoysoftware.com;
	spf=pass smtp.mailfrom=zoysoftware.com;
	dkim=pass header.d=mailbaby.net header.i=@mailbaby.net header.a=rsa-sha256 header.s=bambino header.b="Sz9Auu/n";
	dkim=pass header.d=zoysoftware.com header.i=@zoysoftware.com header.a=rsa-sha256 header.s=s20260409331 header.b=F7F8eRHN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=66.45.229.233
Received: from relay3-i.mailbaby.net (relay3-i.mailbaby.net [66.45.229.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC32D606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC32D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zoysoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zoysoftware.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailbaby.net header.i=@mailbaby.net header.a=rsa-sha256 header.s=bambino header.b=Sz9Auu/n;
	dkim=pass (2048-bit key, unprotected) header.d=zoysoftware.com header.i=@zoysoftware.com header.a=rsa-sha256 header.s=s20260409331 header.b=F7F8eRHN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbaby.net;
 q=dns/txt; s=bambino; bh=pm1aFEyBXDyyGpmvUxqIp7XiFy/c1uO8LIip7YbkRqc=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=Sz9Auu/nTx8vNZ1V6tJAKNTyK8L72E5naJJci1o8fvrcwiuOKIG37+53bN7nMc++pySon5X5b
 pePdndP3NUgY5RlMwbuR6TB3phTP0NE8UPVJqjBX/zr+U8nHz2bCdIqfVbxNZwrfrBR0k4ot7yp
 O7tSg3Q/HmSFXJuyLQ0kWyA=
Received: from mb-nj-kvm1.internal (mb-nj-kvm1.internal [10.10.2.10])
  (Authenticated sender: mb84774)
 by relay3-i.mailbaby.net (MailBabyMTA) with ESMTPSA id 1a265e1141700043e9.002
 for <linux-kernel@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 16:12:59 +0000
X-Zone-Loop: 1d051f0e9998a88db5951d302b46f4ecbf413b2dd6f7
ARC-Authentication-Results: i=1;	rspamd-cluster18.mailbaby.net;	auth=pass
 smtp.auth=mb84774 smtp.mailfrom=ricardo.castro@zoysoftware.com
ARC-Seal: i=1; a=rsa-sha256; d=mailbaby.net; s=detka; cv=none;
 t=1797005579;
	b=Na+z9LEadRR6EQMOBCFI1OmernjYMwZDmtWc9iklodE24+fFpzYDXZeJ8g3Ts95etTbSfi
	rml3NFP9bgQ4S0jG3orO/Qi3KLgnl1m/HbIgSH3FNd9yTGK3iE/I4EzKTk+W48aBandS0M
	Qt8ARk4tj1bczPvr9S9QcVHyJ/EW6S2Bg9sRZnGaa1agrHmurHxGbFGWKOy5QvYKo27KCW
	pf35LP55JKnCxfKgzIsR7F+7e7T9Q7HPJwAjiWAea2e/5cFA1Y2nZjSQ0BF/rihX0tp6w0
	9jrc1JOq1/oZ/MvcafBoTeynUnwX7Zroob6XQCOl3cD8aib4qRjItGvPb1mNlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mailbaby.net;	s=detka; t=1797005579;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pm1aFEyBXDyyGpmvUxqIp7XiFy/c1uO8LIip7YbkRqc=;
	b=bYOdSUnLY566PFwPWkOfBJm20J5oo1z3xPD+O3P8s/1SOmj8tyWztfUl1jxtRYT2g9TM4D
	OQ40UERGHPj/Svymds0JGn9g3YskNJRemE668qR6DQRCuGK25Q4jk6v5VZtJs1qod4fE0M
	ITnPTFp5VDCTyUqsW4t7BTMMM+hkcWXamVMtJ5r3W0/Sa1xKqwH+JpuZbg4KU1ULk8ccEi
	1eB0O3Pikaa2HvOpWNRzrUmVFFY93WgxymSj71gDWCQ6cCJaQukVQ2OLzudF2doprCYHZo
	c6fm6ZWs9oVmYYVUwpFkCpxMI6pQ5r3eSlEx7ZBrPfRvx+ncCDHyIQCv3Z8jug==
X-MB-ID: mb84774|zoysoftware.com
Feedback-ID: mb84774:zoysoftware.com:587c46465b425f5d42505e5a4b59:mbaby
X-NS-SCAN: PASS
X-MAILBABY-ORIGIN: PASS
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
Date: Fri, 11 Dec 2026 12:12:46 -0400
Message-ID: <179700556694.290339.5545098438552350735@zoysoftware.com>
In-Reply-To: <sashiko-outbox-263897@kernel.org>
References: <20261211154533.208852-1-ricardo.castro@zoysoftware.com>
 <sashiko-outbox-263897@kernel.org>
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
Received: from localhost (Unknown [127.0.0.1])
	by mail.zoysoftware.com (Haraka) with ESMTPSA id AF7F733F-1DB0-414E-9E45-39EADB2B502D.1
	envelope-from <ricardo.castro@zoysoftware.com>
	tls TLS_AES_256_GCM_SHA384 (authenticated bits=0);
	Fri, 11 Dec 2026 16:12:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zoysoftware.com;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Message-ID: Date: Subject: Cc: To: From; q=dns/txt;
 s=s20260409331; t=1797005578;
 bh=pm1aFEyBXDyyGpmvUxqIp7XiFy/c1uO8LIip7YbkRqc=;
 b=F7F8eRHNvWGqS7u1D+XOALYnIsDSmypf1U2f/V37HxaWudUuSGmfb4WfjD1UhYKKqrmWmmkvE
 ol6eJpW5aLM+U4tLESzzwFypRd3yarvALDC2wgITSayJbdSK6Xo7q61+OkEqNb0zhySec4NWrip
 KJTq9crrep7sPXBEqLhznve3IFDxg6s8OJ2XDndkA0cpWUmc2By4udZ7GETVfgnPHRi1qOxlc9r
 apIeo2VSuLVM2j4OpF89YgUaVeSjY9pFO7SKMOubwpygjFq0sZoEJR4ibdP1ozYLQJRNjkZocwJ
 MntAp4r/yXHL/dGNkTpGhWzK8d/IH9P4UM1T+fS56KmQ==

Hi,

Thanks for the review. The High findings are correct: snd-pci-ps and
snd-pci-acp6x both match 1022:15e2 and accept rev 0x63, so the DMI table
in pci-acp6x.c does not guarantee which driver binds. The Medium findings
are the stronger argument: rev 0x63 belongs to Pink Sardine, and routing
it through the YC driver drops the ZSC programming, wakeup/error-IRQ
setup and ACPI DMIC probing, and changes the card name. I am dropping
that approach.

What I can add as data from this machine (HP Victus 15-fb3xxx, board
8DD0, ACP 1022:15e2 rev 0x63):

  - with snd-pci-ps bound, the DMIC PCM is created but captures invalid,
    non-audio data;
  - with snd-pci-acp6x forced, the same userspace captures valid audio.

The main PDM difference I can see is the clock source: acp6x_init()
writes 0x03 to ACP_CLKMUX_SEL, while acp63_init() stopped doing so in
a4d432e9132c ("ASoC: amd: ps: update the acp clock source") and now only
programs ZSC.

Would restoring the ACLK selection for the PDM path (only when
is_pdm_dev, or board-gated) be the right direction, or was the default
clock source a deliberate requirement for ACP 6.3? I can test builds on
this machine, but that requires temporarily disabling Secure Boot, so I
would rather know which register sequence AMD recommends before doing
it.

Regards,
Ricardo
