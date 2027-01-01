Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844558;
	b=0zsEvamwUDmsfbKNkwrl7En8f4NoIaMKCSV8tHwWuWZzJywASR8IP9Rq+v8uQdoiGkC8
	 a1jlnpUGB/FaHwaBXXhPRXT6Yt8LNnQSM5gCX5A1eXWrXRU13e4scBRxx12c3NkDjnWn+
	 5kRQ+GEuMxRm6+4wXR5WoLSsdhr/Hhla0D/EamgKr38wS4ltNYP9l1suEGhvDRKmtB86m
	 9zbsta0d588cEAwiWhqfWKWKfyRFjZ0kkkTsnZAHVuXRss4mEz2+iaQyn+CKK420M0XcU
	 SyUl6rwdAEynr2DK4vbiG1wl4BgIAlivgqT3vG6WwI1yS38hirZ5cORqbO2GhpjAMGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844558;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=ZL7gNZSuoo3bebUdoGeCSOhXgwc799Vsmt9DXONxB28=;
	b=5MQv9o0r3SeDZaI9K3WNXRxrWKJXqWmwZ0UGX5A02GmcZJu+DVLQ5pItFet05TKuXxEd
	 wxre3pgDtDtj5snI7m1hXIZurlPFfZtCGy7KnoM7PW1YSll+en4qK+HPOLjgenfxI7gy/
	 5yvYE3FQ2KWjSwscbBFGWHU0hz0hWbJV93iA677V3AZSkx2G3+Vz2SlHcTl2k2wLGrZ85
	 4ITJb4s6GpD0uGRbbWF/ny8vt4Jdfa8633bbsrxHDrh2WdUxailYdp+hE0c1/RIGjd79Y
	 8Nzz2MDUw+6tohlyVYx+oHkDxGB2kw+u5wkywlPNsgKN9mBite7WBlNwRf/7/MZ474A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JrKyPowc;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52818606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 23:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52818606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JrKyPowc
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 201D0C6344A
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 23:02:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EFAAE608D0;
	Fri,  1 Jan 2027 23:02:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8A83B1155006C;
	Sat, 02 Jan 2027 00:02:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844554; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=ZL7gNZSuoo3bebUdoGeCSOhXgwc799Vsmt9DXONxB28=;
	b=JrKyPowcCxShGLpw8Xr6RyZwvKQi0W2Z9KGO4L3Rkcb8AmJJlfVF2brZQDPvhUHdgazuzO
	oFGU6n7DxUKq8FeGyL1okfWa+QkZ00+ZeiVUrfJJ6DJzxX2fNjmhOrMJtkqW9kVXMPqNlc
	WRAa7YUBflLPPXBX6R3ZlIvhxQ9eCohTecn9pvjjaj8uOqzB8mDzI19FCc9hjbpkVOKSxK
	vBXgsG4w4PnohRF4sbpiK5BT4WcTH+dSTOlNmeGjUpkOEXIqnpR8HXGMAxPN9wexnAhjXu
	X0/CpZQkhzoPhuo2hdbeR53jwsZkLQDL5+w2tlZlIlR7TbRtIZqG7RWsf5pJlQ==
Date: Sat, 2 Jan 2027 00:02:32 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Akshat Rawat <akshatrawat095@gmail.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] rtc: as3722: check return value of platform_get_irq()
Message-ID: <179884453900.3048436.8970176176124681823.b4-ty@b4>
References: <20261107160839.422-1-akshatrawat095@gmail.com>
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
In-Reply-To: <20261107160839.422-1-akshatrawat095@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Sat, 07 Nov 2026 16:08:39 +0000, Akshat Rawat wrote:
> In as3722_rtc_probe(), the return value of platform_get_irq() is
> assigned to as3722_rtc->alarm_irq without error checking.
> 
> If platform_get_irq() fails (such as returning -EPROBE_DEFER when the
> parent interrupt controller is not yet ready), the driver logs an
> invalid IRQ number in dev_info() and calls devm_request_threaded_irq()
> with a negative value. This causes devm_request_threaded_irq() to fail
> with -EINVAL and abort probe permanently, breaking deferred probing.
> 
> [...]

Applied, thanks!

[1/1] rtc: as3722: check return value of platform_get_irq()
      https://git.kernel.org/abelloni/c/b154e4b5dd1a

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
