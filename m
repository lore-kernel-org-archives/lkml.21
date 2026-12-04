Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376996;
	b=DzTvbPN90+fFGLqvWZJzSujyPlE7QBOmeu1J25/L3t2cmGIYjhMGaFQ4VRh0ZAL2NGqu
	 LLbs40c+h/0U8pjlGwMfCHGGcwo8AkEjilqxJzN0/PKb7M10/vXTF7gk1T5ZtFH2CpuV8
	 BL4VYx/SSowXOTSdQwNp4Y7atfNl9BKP+3itDwZNSdjMYGjnFIRVQTp5e2Xx7f0LDogTX
	 LdMjbFYoexs92sHJDTUGrXFFaDSRzGduTHKCl/o+pqXGV9/td6fGdSg+931VfJSyM3V4h
	 qiVjusADsXgjIRFNlZIcPNhHBB/EfcPMBz20UzUEzqBMeHgE8qbWjzvR/okfhiatNhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376996;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=mXr55p/uAUB9E6wMzJXITg80dvTBSIxeyn+NUzMKnUQ=;
	b=njTMevcudixB2DxxIfk+gPG/2cQ3k+n0oVHSFWTqZc+SIrfr7GOBUA3VUsC51YTdGhpj
	 6knlUG1K5mgpcBqV7OjJYwtv4XZTGz8pHeif7TAjx5HdzvxF+URpKIst+ifh5DLfUrIkE
	 Bufzj4/hip5ZLs+jTqaORiFjEB5KvJ+REl5fwlSZvX4B1Q6IguOPy5hjWixbZrkogU75x
	 Orf2UUzRZNXhs8LRTiibkXDDRxWrW2VEVF6qFezCvuHK0t14IVVv87q1ppdD9lvgL/psN
	 aDC85hDilVDJ9fRO3m3EI5+2mxdt9XhsVSaFEgkWWQHwz2zlWgicSUmJ2hooqyJaDxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nKrGXqfT;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8094606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8094606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nKrGXqfT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E85F14E41881;
	Fri,  4 Dec 2026 09:36:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B5528603C4;
	Fri,  4 Dec 2026 09:36:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6D22111EA187F;
	Fri, 04 Dec 2026 10:36:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796376993; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=mXr55p/uAUB9E6wMzJXITg80dvTBSIxeyn+NUzMKnUQ=;
	b=nKrGXqfT1gMFUViNDYhkN5SwYDtV6E7GkB4sV0P2jpD/8Y4ysIwAVbdmv2xK+wLnysZPEb
	LlaCydhQQKxUZBr5Jh44KJsaqsMekjsG4QBCsPR+J/ZstmOYrRhkh0zdGfPfa3ezKaKPlE
	2t7ngJbIbK6U46aBN9zAjfnRASGoAMtSjM45ss4eEcxCNCFTwXDiuw4GPqjftRdTYODGzJ
	FzFoI8IKtkgN0cyak6F++2cND3qRVyiuBQIGmCGbz71bPINzpsuGP4cLPv3zqViVIjEWHL
	aVLUja3LvUOA7hcvDrBm/09hOGooAl7q534pMqympTzCMEbmCBP9+z5C8ClBMw==
Message-ID: <5044bc7b-5e72-4a64-8ad3-ecbb78dcb875@bootlin.com>
Date: Fri, 4 Dec 2026 10:36:30 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 05/11] i2c: cgbc: Use plateform data to get bus ID and
 adapter name
To: Peter Korsgaard <peter@korsgaard.com>, Andi Shyti <andi.shyti@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
 <20261130-cgbc-i2c-storage-devices-support-v8-5-83734a668a98@bootlin.com>
 <axAkO0pVqJYOlm5x@zenone.zhora.eu> <87ld67v1mv.fsf@dell.be.48ers.dk>
Content-Language: en-US
From: Thomas Richard <thomas.richard@bootlin.com>
In-Reply-To: <87ld67v1mv.fsf@dell.be.48ers.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 12/2/26 10:00 PM, Peter Korsgaard wrote:
>>>>>> "Andi" == Andi Shyti <andi.shyti@kernel.org> writes:
> 
>  > Hi Thomas,
>  > On Mon, Nov 30, 2026 at 03:28:13PM +0100, Thomas Richard (congatec GmbH) wrote:
>  >> Obtain the bus ID (from the BC point of view) and adapter name from
>  >> platform data. This allows the specific definitions to be removed, leaving
>  >> only a generic adapter definition.
>  >> 
>  >> Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
> 
> NIT: s/plateform/platform/ in the title.

Oh nice catch. It was not found by 'checkpatch --codespell' nor Sashiko.
Lee, should I send a new version, or can you fix it while applying it?

Best Regards,
Thomas Richard

