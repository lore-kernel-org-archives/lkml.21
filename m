Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844618;
	b=Z4icv+N1sEwfiq1nEvX5r+iP5Z9QLW9jCOOiucb982CMJXilGNh95xa5NL9ZJtDxMzff
	 gMbC3tQWgipOB2qdHaF6rnVZn/CfAkbPDmf4hzboG0iwLjTFqf7V98pDEepcY5+r7hn1f
	 lLe1WUMvHnr6nE/+ND0TygrvXvoml88Z7wRAVVOwt5mK86EmxI39HD0eSdVinMryG67o4
	 ECoFmDgk8qjx1u/6DkAYKs9D9Ckz1MdQA53SVh7ia4jk+TR9lNkPdaggzuJxjeY1xhUP5
	 nThBNlCPt23kkGoQx+zbu/e+EFZVVhi43G5D3sDa30v7Z5brqTLBRrj/sTo5UIPEV/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844618;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=Q2CUqCtkZla1Tp8afitktHUlucICni/jVx3qH/SGJo4=;
	b=NaUpi9WIuBErLIyqXUCZJGFMr9ZxWlb0FDyIkO2QVir0EIviuDw+Y9whao/UXIktmZwx
	 9LCvWLvs7P3SRdxJkswvCIDpmqBJediFVLTb4B1exth2GRn01HTEu6PXaG9/V8AuqpB4Y
	 KKXEJH6cTg3fc+EjWSab5Koec7y6c08F7Nder+W1hGCg704lJHQqTAq5bufua/gVv7xUt
	 XS733VYja39GEQLiB+UfOO0V3ZA4F20CXcs9zyNd/ZXJyr1Nqg5oJXXpnRo5fUWFuqAQP
	 cQ++K54ywA4qTgeQcGUaGnlN8DEdwY/D34l5D/pq6ahDBkAnSMR+rGfGdkKr3W5T7Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bRaQnUS4;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85719606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 23:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85719606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bRaQnUS4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 23D2CC6344B;
	Fri,  1 Jan 2027 23:03:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2168C608D0;
	Fri,  1 Jan 2027 23:03:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1E0D11155006C;
	Sat, 02 Jan 2027 00:03:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844615; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=Q2CUqCtkZla1Tp8afitktHUlucICni/jVx3qH/SGJo4=;
	b=bRaQnUS4lBBxcxz5MfqBR9/oiINus6F8LGTRLgktK+qy4K6u89hQpHrkqOcB6Bloo9claA
	XwuTg3OINdOsEe/pKX7AYBvpOpIjeHc3daxhFKGuu3BMbVHCgMIuzG9wmmEPvCEsFiRhSn
	N28ca9OHz9C3f3TD3myhkAy1tBBrEngkaUlESTFuG1jUuOT/xhC0qVRoDHzqOOk/vVHRnQ
	I3FtoooYfLQ4hHl0kGkVKYcYaZJQBPiMIWWi8Dnv4JVjIa8C/lT3T00zb1H2JKBXzgIrC/
	Tuo4URV3H/m1QYYYDNo07jBhoi7SpOBdUIwh5u2WafTK1IjrpHphnLpBtrOltQ==
Date: Sat, 2 Jan 2027 00:03:34 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Thorsten Blum <blum@kernel.org>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: gamecube: Fix supported time range in
 gamecube_rtc_probe()
Message-ID: <179884453880.3048436.358712549095493896.b4-ty@b4>
References: <20261102022110.206609-2-blum@kernel.org>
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
In-Reply-To: <20261102022110.206609-2-blum@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 02 Nov 2026 03:21:10 +0100, Thorsten Blum wrote:
> gamecube_rtc_read_time() adds the SRAM bias to the 32-bit RTC counter.
> However, gamecube_rtc_probe() sets the supported time range from 0 to
> U32_MAX without taking the bias into account.
> 
> gamecube_rtc_set_time() subtracts the bias from the timestamp, and if
> the timestamp is smaller than the bias, the result is negative and wraps
> when passed to regmap_write(), storing the wrong time.
> 
> [...]

Applied, thanks!

[1/1] rtc: gamecube: Fix supported time range in gamecube_rtc_probe()
      https://git.kernel.org/abelloni/c/3b177b4a24df

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
