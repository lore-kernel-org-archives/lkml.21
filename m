Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844655;
	b=aoPaN8kNaQHxxsjV9BY92OGUkXro/C9UtJ7nowkfT+QyBvdxXkCYgYpmcywv0tezla9l
	 7qKNUOAH1N/PhI2fH1TZ7YI6Q88ss9jDKZDd3RQ1FfXOUpsP5IM9MHTy1qFaAloYQFapa
	 +clh12lXu93YScH8JZwpOec4tPddEF9hXN0Ch38JLxYaaqqd7wWcJemJsjx/D5CiyS2jT
	 16G94HDeSS0W+fI2atUiih7BDn4KQjQpR+pi+kNjKNW1CIvSebSylymj46G65zl9Qastx
	 jQ+m3+fZqf5fYwMwCDySADc/4R4dkj1lCgM3Qm/gePN7u0nUkUjf/iPaND8SFX0Pz/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844655;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=AagSOThZw2iOo+JufFozU6OA5OBIHA6hSGQYHmvqcnk=;
	b=PS5AJOvtfP/cbKmpUQzj52+0DeHABdNzH4nEKdykmi7dsXh5twJzDTaC+A9aKfJal4UZ
	 pnRODwjyg56uzdjP7gFN4+ArUO8n/k0rBsYBHXyDP3V6Tj31X8vy49fz/Ve9LsrB7mW1M
	 9K5wrReVV9WL0xMyoZX0LSfVHH/kIY15oxpDi873uisn2UJ5VLhgemvp4+ndypwJSnGmb
	 tsPPAbvk5iGoNWHLgd+kS5BIq9ylcNbXNQ+gusNcSrK3OETe+fsnyo7vkoZPs6YhQydcb
	 Pn9I0mFbimv+Dxf3qgS8bOd20dbMRnq6BoqqPUBFFmquIGTK9pXIlnD2qcZfx+Rfj3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Jrs9PK3e;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175FC606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 23:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 175FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Jrs9PK3e
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9FEC5C6344B;
	Fri,  1 Jan 2027 23:04:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9CC7A608D0;
	Fri,  1 Jan 2027 23:04:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BA9F71155006C;
	Sat, 02 Jan 2027 00:04:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844653; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=AagSOThZw2iOo+JufFozU6OA5OBIHA6hSGQYHmvqcnk=;
	b=Jrs9PK3eVJxWC55MrCDgbM5CaJNLEOUHbtGx3H+3CDMsI2JHaoYcQ+M+Ot/ZWxJ873lk8S
	TrfZ1PqKbxDuc/+WP3DEuK6w0b2IlfN9sCVjkN6ZstZdJ/w3UGxQ28XxVuxKOzLjS9e0k/
	6R8dH6mqcOQIqNgLbLH7NPWwnFie5sRpDk+FHIA0TfXXaeDBucfsYyC/1PTc/I8Ajl6Ncz
	9MIJftwSmfhu4/6A0q4LcFCM5CG6QOtpLX2koYQXjWa1sqgW4uiD5+5T0m8QdDfynmBO0d
	u8/gqX/zIvbk0KE8scJ9mjljw2TcWJRrhYwD35oQEMi2qR3dHUh8CEQyTuLnWQ==
Date: Sat, 2 Jan 2027 00:04:09 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: linux-rtc@vger.kernel.org, wim@linux-watchdog.org, linux@roeck-us.net,
	linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] rtc: m41t93: fix missing subsystem dependencies
Message-ID: <179884453906.3048436.1990394980603963698.b4-ty@b4>
References: <20261130133853.87210-1-hppiscas@163.com>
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
In-Reply-To: <20261130133853.87210-1-hppiscas@163.com>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 30 Nov 2026 21:38:51 +0800, Pengpeng Hou wrote:
> The M41T93 driver creates an SPI regmap and, when WATCHDOG is enabled,
> registers with the watchdog core. Neither provider is selected by the RTC
> configuration.
> 
> Select the SPI backend first, then select the watchdog core conditionally
> without silently disabling the watchdog functionality.
> 
> [...]

Applied, thanks!

[1/2] rtc: m41t93: select REGMAP_SPI
      https://git.kernel.org/abelloni/c/37470489e87e
[2/2] rtc: m41t93: select the watchdog core when enabled
      https://git.kernel.org/abelloni/c/fb76f0d3e0b6

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
