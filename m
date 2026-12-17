Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516308;
	b=VaGbE/omw5KVFmzgCqk9XQiRtF4P7b0jxoZ4ox1CG3aHj5P7/LSrXl32BXgfcN8wJzrR
	 m9o5hTtEwN9RXZsAGvVfXYLd4q1v+aWATUYyZhzgCM9tMBbKsNdgSEyjyZS49LKj+5dEQ
	 h53H1q+EDR0p7gKdYdTCiklCDy/W7N6fNIgb9PEDBP8NU0zVM93atyaz0aynrUxaQoGAm
	 J4kaDIRYV6vqXJ0StW48PHSkpML/E5tpL0DDyuBvxhaRXxMcg0Z5j38fUSImxnsJFavoC
	 EglQnvoHcI/IZcHtDqBqtAHqxSkBl1j5dtbB4fJyqipbB+urptpx4Ql2G2Gh2hrMfvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516308;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=17/lPIggzNpQSw1orVFK20OJfq1hRxby7pjquEoGmi8=;
	b=RsG52ZIx28ThLySWuXDynz3jWB6+ATaT7V8eXNHetolfF0OquhrLaYnAO6INnrKzfQRG
	 XcLdoBD5RGA9DpaM7/fUM567kna2nrsEPRQDjdTg8qtCrw/5poa3DD/SN06Vfoiu8fIT/
	 gRY1q4n7lMLnpqCgmlGzcOkAezwLSI7ka6aCP0GOp6ukUs9qdjRbyy/Ckw+AEBbeydJeX
	 SkWqybrMDfKfhZWC3jVmVK72qex6Ab/AOnEW6AQLIk+H8eiNHRn84nDdi8omMJqKqmWJJ
	 1uD3Ie+KJIyu9xAWqWJt0iIBhs9FMNEG0CzhOWBP9HYCgcj1CS+ggSBeX6jDO/cclQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SiEbTn8p;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A09606A331
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A09606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SiEbTn8p
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id AA01E4E419FE;
	Thu, 17 Dec 2026 14:05:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 77D30604ED;
	Thu, 17 Dec 2026 14:05:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A686E103C1126;
	Thu, 17 Dec 2026 15:05:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797516305; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=17/lPIggzNpQSw1orVFK20OJfq1hRxby7pjquEoGmi8=;
	b=SiEbTn8pp656RsdHYDo5qpIGHrTU8vttyLwqOYkZd6n3qP7N5Ubp+6bnDdqdM4WQ1FllCz
	bXcl05rL4j8qvkaId3yQ5baMmORvgdQEHoQvZ7L2Biawkmou4SirVWMDTUGEVgfoSd1mol
	2Jd6Ya7uTp2SXW+EmwRLO2tFU9KwBIyqH1M+ZpGQcsjirsZdiWAT2Co0E/qMEowYOvNhiZ
	QKDF3FESmsT8N/zJP0d6kNYSa37WBRb/YMsUhZ35NuGWmBKmFIHetUgYuHsufpvk4B5sJL
	fUCxvZeOiRWMWMtaoqqnjEKpftkCQHgiKvTQFf7l9Szu6RWjomLJLOEXCG52TA==
Date: Thu, 17 Dec 2026 15:05:02 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Krystian Kaniewski <krystian.kaniewski@canonical.com>
Cc: Michal Simek <michal.simek@amd.com>, Harini T <harini.t@amd.com>,
	Tomas Melin <tomas.melin@vaisala.com>, linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: zynqmp: reprogram an implausible calibration at
 probe
Message-ID: <20261217140502e89a3e11@mail.local>
References: <20261217115204.3539127-1-krystian.kaniewski@canonical.com>
 <2026121713091867da8df0@mail.local>
 <20261217133733.3580666-1-krystian.kaniewski@canonical.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217133733.3580666-1-krystian.kaniewski@canonical.com>
X-Last-TLS-Session-Version: TLSv1.3

On 17/12/2026 14:37:30+0100, Krystian Kaniewski wrote:
> On Thu, Dec 17, 2026 at 02:09:18PM +0100, Alexandre Belloni wrote:
> > And so the question becomes: why aren't you setting the proper
> > calibration from userspace instead of encoding policy in the kernel?
> > You are going to have to set the time anyway.
> 
> The driver already does this at probe: if the register reads 0, it
> writes the value from the rtc clock or the calibration property. Before
> 07dcc6f9c762 it always wrote it. My patch doesn't add anything new, it
> just fixes the check, because on this board the register isn't 0 after
> a power loss.

Yes and I was against having this check in the kernel in the first place
because this is userspace policy.

> 
> Setting the time doesn't fix the calibration. set_time doesn't write
> it, and nothing in userspace I know of (timesyncd, chrony, hwclock)
> touches the offset. So the RTC keeps running at half speed even after
> the time is set, and loses about 30 s per minute until the next sync.
> 
> To fix it from userspace, every distro would need a board-specific
> script that checks the offset and writes 0 if it looks wrong. That's
> the same check, just in a worse place.
> 

My answer there is just fix userspace so it actually sets the offset
properly. There is nothing board specific here which was a very
important part of the userspace interface design.. Chrony even gives you
the correct value to put in the file so a very simple shell script is
enough.

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
