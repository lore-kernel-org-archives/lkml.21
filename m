Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798846374;
	b=QAI2Z/gJg+Jz+4u09VUk7ddDZHgAqiyhQNrNVuMwo5bc0XLFDErf4GL3GkCBhyult6/a
	 SwDDIZxxAnCcJ4lKKd/hNLi24RGKK6Z7ucESymPvGyDXSXl8kO34jTmhbLqtbuWlIHXYU
	 0UGVSC9D8HsG8XrHEbUL5kmR4qxBX2ooIPRooWwO1I+x2ZFKfngoTkvjM9nQzfjq/bmOz
	 ZsWMjdfzyvbHMEapnDCVK9tXxWy689ZacGzL0H2NvQ1uWEvEg6ZcBUuOIMUW973zVltfa
	 w8UkuDEQSvEKEeyFMITCcpiqQr0EWf7NPDhK8Tsr9Kw8RjhvcOkeYIY+tOL6g2Cn3LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798846374;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=pg53Tp+8DFDEYu5cijKPI27nlKNHnAlVaT1uD2J3cQw=;
	b=LDALbwBZjM51SJEuiK2MmkFnubfnJhO/LHlCr8NW06q4mH3rvM2E0tD1OJNhRw3EX3gf
	 AVATi+JsXeKEwjZVjiIYkMRBXPDtxKqACpruFwLQCjikjFcJ+CkJxM/+0oenEWzna60yC
	 pJHifoXMe2uAVZSbsITfoiGlp8+gfx+k6fWAoggkM8uNDDdclwOMXNqzuS1y6vKmQjznp
	 svW8fI4LChsRdDWFRTdFNEAw1KNsunS/MyT6CqsoOotfxmkjH0OQpmjRXNCUBV1ZPTfuL
	 U9gCQMpeCwdibLp73OUbl8N02I9VXjLS0SP3gMvV04g9dBp/Zy6VofYDYuGEKcBl/Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yRqSBJxc;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2868606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 23:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2868606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yRqSBJxc
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 4E9C61A03D6;
	Fri,  1 Jan 2027 23:32:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 22E81608D0;
	Fri,  1 Jan 2027 23:32:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 59EC511550051;
	Sat, 02 Jan 2027 00:32:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798846371; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=pg53Tp+8DFDEYu5cijKPI27nlKNHnAlVaT1uD2J3cQw=;
	b=yRqSBJxcdrRmwoPPoOwkn8gTg6pMajOXTfg5+Q5e0EENKYTUyo5DWuHLpkuW1iz/zZAzgH
	Wt5LfBOllIM9HLBDHxPR6QWlr99fumaf8ZvGggnqOLPf5FLPE25n2AZ08Uun/AAapwI3a4
	yK+Z1VTySewrpwn4FY41VBGo6FE2VKKXpZtQ1/qnCfdDzCuxDZzyk04rXWZoT4mIx9VkOQ
	YDPiZ2byYiFPqiy3jx0tvvDyy7wDv1tx0IVfr3ZRIY7SHuc+YG/dxlOjp6RDM4q/MHLaNa
	08/ctY2i0wnfQ8HelGFw8Lz4rEgxtMozR2dNGGYFrLDisHDl4yzHt88lBb3eIg==
Date: Sat, 2 Jan 2027 00:32:47 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Igor Velkov <iav@iav.lv>
Cc: linux-rtc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: meson-vrtc: keep the alarm across the hibernation
 snapshot
Message-ID: <179884633931.3057784.16034208375482583820.b4-ty@b4>
References: <20261117-meson-vrtc-thaw-v1-1-b58a2c3919d3@iav.lv>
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
In-Reply-To: <20261117-meson-vrtc-thaw-v1-1-b58a2c3919d3@iav.lv>
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 17 Nov 2026 20:13:03 +0000, Igor Velkov wrote:
> SIMPLE_DEV_PM_OPS also installs meson_vrtc_resume() as the .thaw
> callback, so the alarm is cleared as soon as the hibernation image has
> been created. An alarm set through the RTC (rtcwake, wakealarm) is then
> lost: with hybrid-sleep the system suspends with a zero wakeup time in
> the SCP and does not wake on it. The alarmtimer is not affected, as it
> sets the alarm again from its own suspend callback.
> 
> [...]

Applied, thanks!

[1/1] rtc: meson-vrtc: keep the alarm across the hibernation snapshot
      https://git.kernel.org/abelloni/c/7d8661bf8b87

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
