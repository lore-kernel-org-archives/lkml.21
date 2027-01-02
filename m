Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894932;
	b=iZO95z0LZi2MgOXHUy9qbbHu3C8j6+v4+hi2+80JT/YSLIyYk68l71+iXvwcSPACl4ex
	 jbsT7iYMQbTfr0MIDYi8wmh1SFi+auBJIVuDIaqISEM2iun5yI2toYl/BedAkCd2GGIQT
	 GgBGtY2pyAKZq1cD1h8X23FkmoXIE5BB3H7OFVnx3qo5p/n15ftpO3NhOkd2u3HpDDcJg
	 /JPBct24G8TMV0Zi/anS8IE+VjZoef9pCA76yfOf+QV3Te3u0q/oRapwpEo9hdDiQV+JY
	 JqGfPzCjzGhTew0WzLtAxw3aLfzNhnANtPpWnkWMUpVSw1oF//DkJKe/xROZiTR6rCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894932;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=SPvzW5XICaN4n/AxAvga0juYRceyYDP/PL7ZB8OcKR0=;
	b=5Evg3pBpXiTMYLiCUY0UuhGthPlKUoI9MyC1GpiJkoLZWQ5M0TnfaqNjdlAivyi+7xKb
	 SJPiTczxJJI141WBKA4fAaNnT2KWGkWR88LlYZNsLSJUGB+KIwaqzkx+hnEXymF4xHs81
	 eW6pLvZm0AY5uvbVQw1q8dHpoLxLrtJJ72vOjqnJQ8/oDUFI9t4APXpPdzxmjwUNvLNE2
	 HYfyqZnQ4t9hgUgVL4W664zSVjKkDbO262xFyYTMxVRxUGVwCDGZNzGODFOSX0HgO7wSH
	 LkKXB8P1uhLu3O3KJ78Va/Z63WwAKE9hXRDjBWD9mfe4xYJ8yLCxOWzomOYaDhRvocA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0oTxbLIY;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F178B606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F178B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0oTxbLIY
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 98B0FC63454
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:02:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7DCBC608CC;
	Sat,  2 Jan 2027 13:02:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2639211550051;
	Sat, 02 Jan 2027 14:02:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798894928; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=SPvzW5XICaN4n/AxAvga0juYRceyYDP/PL7ZB8OcKR0=;
	b=0oTxbLIYhPh5GWVtIyC+uTV4xGR+LbYzAqT7kB4y4YykoydzQP1pfnEieMtIAZlRo8O3RM
	/2T+HlZ6LwrtG/fnEGwdhxON9dctfYxYk0vUbrCxqSvQuHb7GHYwBdQk1OLngU8kRmhJhm
	GPpg8JlTKhCVTZv4MKuBizTauQsVLCIorDvbM4lQSn+vnU+FQ5TH9pu8XPWj00cC8K2H0M
	N9suyG6YOt9kSmgUMABTafBMuA6Y4f61PUwbtcI1kO0m3Xi12vxHykkxVt971moplzmY22
	q6+QmbZ3kxdbFIl2Kveu+oKobwzgnUXf0BkroQNi5Oe47s1tHphz687+EkdjDQ==
Date: Sat, 2 Jan 2027 14:02:05 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: cminyard@mvista.com, Changwei Zou <changwei.zou@canonical.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
	nmydeen@mvista.com, stable@vger.kernel.org
Subject: Re: [PATCH v2] rtc: m41t80: Write the time after kickstarting the
 oscillator
Message-ID: <179889490518.3079238.8109528545966366890.b4-ty@b4>
References: <20261216064220.1777049-1-changwei.zou@canonical.com>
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
In-Reply-To: <20261216064220.1777049-1-changwei.zou@canonical.com>
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 16 Dec 2026 17:42:20 +1100, Changwei Zou wrote:
> When the OF (oscillator failure) flag is set, setting the time on an
> M41T8x gives a wrong result on some chips. To reproduce, on an M41T83
> with no backup battery (here rtc1), remove power long enough for the
> oscillator to stop, then boot. At boot, the driver reports
> "Oscillator failure", which means OF is set. Then set the time, check
> that the driver took the OF path, and read the time back:
> 
> [...]

Applied, thanks!

[1/1] rtc: m41t80: Write the time after kickstarting the oscillator
      https://git.kernel.org/abelloni/c/d7f54aceb083

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
