Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855728;
	b=LfqGt7Yrr04NM4jH62DJIzxrlevrhLzYpdsIP0mjKHGyqUrNDyaIH96Sf7A9ENVKPtj6
	 hvXOYilb+QE1d/XWzhzvY++t12QPKIgQ10e972nbAMXKZyEycTjWo80zvX4QBeN7cgXGU
	 fQrcB1bpRYYkAauPHxaEsVX7HGk48BHJ3TLDWY3yZvrCNYmrcU3k3/ViYZh2Mrtv0maAw
	 lEhMxpNpE1pvMn1XD0g3jy/rcMBo734NKRtZcrD3bW/6Mig8VhCJ3ku4PGsFO/JECnf/a
	 yv8Lg6eClc/e2KfiFF934wq7TDmpVnRGKP8ru621Xw4DKTmM9tFiURtpDx00Dd4CbgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855728;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=G7KegpUMwqhSD3wpV7R8nmZfCGZN3t3RBRrQGWIg/vI=;
	b=ZCixMlAv/EuAttCzw5zh03VbDdoccv2NWddU5/p2Xt0ZSjZXNx7Ayj+DKy1AdmaOqg78
	 SxBzGdr6H0AIdtah9pMmyQZfNZ065+jJObbdPxXr1+RnYKsRU5W/OIKoSNV/Prgd+FjkJ
	 HAa0O1m743tpnLiU2cBNvHpHxF8kBbHl6MpvoPS3mQgrn7weyS2zS0apquJGJfFcYbA69
	 pJGVaS3diOdYUHVU/hRZ12o1BVDsMHpInPFpGcjqUX/WEbmjUP6umE0G1Q5PGnECtrMP2
	 GU7zuvZCNrvK57lc2eafqWM9xqCbGsJiux6WvNVzZYO5RmId0Ru55V+73ZhvZzL9R8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uhxmr1Ym;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB33606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=uhxmr1Ym
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E04181A1B82;
	Mon, 21 Dec 2026 12:22:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A6E4060360;
	Mon, 21 Dec 2026 12:22:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 92A4E103C1725;
	Mon, 21 Dec 2026 13:21:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797855723; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=G7KegpUMwqhSD3wpV7R8nmZfCGZN3t3RBRrQGWIg/vI=;
	b=uhxmr1YmxtOgjwWlTftAcynIwybwdSr4YOCPw2kMBBNRg0u/5egN0ijRmmWmGjuc8bPKLV
	d2EOwv6F1IQXm1I0RTqkOvkvvlCJH04tzKVu0/YKW38iVjx527M1GwXQCtzldcP2wAW3bS
	hIR8+Q33Wf9XoZ22NU+auFWWMnao4TlLBB9Lxzs7PDUVkBVw6cRvsReYiA9kODG6qqc8K2
	uaCY7PZZ+0wDSIr4o7D1ejx9fLsDe/g+B5mdAExY/kHaMCcjwii49bGlRkWBdMUABsRjmN
	NdeD7PFgtO5Owk1UAUxPWYAR8nURgd2ftrF82FyZKGc5JyA6ZT7gZkXnVB0ZHA==
Message-ID: <46c5d791-6273-4b92-ab16-c327caff7ef6@bootlin.com>
Date: Mon, 21 Dec 2026 13:21:54 +0100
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
Subject: Re: [PATCH net] net: stmmac: dwmac-motorcomm: reset the controller on
 resume
To: Cornelius Wichering <cornelius@wichering.eu>, netdev@vger.kernel.org
Cc: me@ziyao.cc, g.nespolino@gmail.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261213175622.307949-1-cornelius@wichering.eu>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261213175622.307949-1-cornelius@wichering.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Cornelius,

On 12/13/26 18:56, Cornelius Wichering wrote:
> On a TUXEDO InfinityBook Pro AMD Gen10 with a YT6801, the controller
> sometimes comes back from s2idle with a link (1Gbps/Full) but receives
> nothing, so DHCP fails. About 95 to 115 seconds after such a resume, one
> CPU gets stuck in stmmac_mac_interrupt() (NMI backtraces in
> dwmac4_irq_status(), dwmac4_irq_mtl_status() and timestamp_interrupt()),
> followed by RCU stalls and soft lockups until the machine is hard reset.
> 
> The dead RX path was reported before, and only a system reset of the
> controller was found to recover it (see the report linked below).
> motorcomm_probe() performs that reset, but motorcomm_resume() does not:
> it only deasserts the PHY reset and calls motorcomm_init(). Unloading
> the driver before suspend and loading it again after resume avoids the
> problem, because that goes through probe.
> 
> Reset the controller in motorcomm_resume() as well. The stmmac core
> reprograms the MAC and DMA afterwards. Move the delay needed by the
> eFuse controller into motorcomm_reset() so both callers get it.
> 
> The failure reproduces with a loop of
> 
>   rtcwake -m no -s 60 && systemctl suspend
> 
> that checks whether the interface gets a DHCP lease after each resume.
> On v7.3.6 this failed in 2 of 15 cycles without this change, and in
> 0 of 30 cycles with it.
> 
> Why the dead RX path ends in an interrupt storm on the MAC vector is
> not understood. It has not been seen with this change.
> 
> Fixes: 02ff155ea281 ("net: stmmac: Add glue driver for Motorcomm YT6801 ethernet controller")
> Reported-by: Giuseppe Nespolino <g.nespolino@gmail.com>
> Closes: https://lore.kernel.org/netdev/CAKx9m6PywVwkirvkAtz144c-yg71c2+OcNYOTM4Bjtd8dF2PaA@mail.gmail.com/
> Assisted-by: Claude:claude-fable-5-2
> Signed-off-by: Cornelius Wichering <cornelius@wichering.eu>

Thanks for the fix :) Can you try on the most recent 7.3.y though ? There's
a chance the fix was :

https://lore.kernel.org/r/20261113103236.2184751-1-maxime.chevallier@bootlin.com

Maybe after a S2idle you end-up having a latched RBU/RPS that wasn't ack'd
before, and caused interrupt storms on these motorcomm devices

If this doesn't address the problem, we'll try to better understand what's
happening here :)

Maxime

