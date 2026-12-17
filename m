Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512969;
	b=M8VYFMlOJLrI0N+m3wXpnLh9Vr1vlT9hz6vPhrnFYWQ3MzPlXq6T0F0g33oXjrYacqot
	 ++mu8B2KsewaC7JVKysfwOygv1vRlOo237LHB5FOUcGsZkgTCRh227HBDK8qiHS9iz5NB
	 e/tSMm6UN2VrvzmaptiZIb+KGRQMPLrkaJuq+qKQCalinswc8D532zNscEk6NEjTaNr5B
	 RoJLi8vP1/mxyEatoVokmBQ7FfPexE7SDjFM+z3EZiJGIZOWEGEHn8Tbex1bYXE9/Vs8R
	 BXc46bsmQBOVMJdk+4qsCUPGLogGDIIXjjrpnfumV1UaZbOslMkcBwev2NC/haFQWMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512969;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=UUzGNcVgJk63hdd6JqF3mZnKWhq5nKNqeaSJlDLTfug=;
	b=qzem4IrvDRakvHkUJytrmFqUdB3gSQ4J3gY9wVzLXHvrSBft8GzQAojXGb5O0r/6xcV5
	 Nds2LyAa9gz8el/R19S46cHVwuemLBKfchUbzilJnzjTEZIvcguabRht0m0bkDxxg4Rdt
	 M+VV6VpGiMsObRzXvkMCG/Q7neGHmXxPmZE4Vi2UUrr1CzcO1Y03xMCXTQZATQyysKont
	 ljl2thhTsde0L33M9uDeKzR0XeE/uVYQgaK5MYgHQ1z6YerzQmvnCFfh1HEKf0DAf1ANb
	 auBCFzc+SqPoo8wA04BKYVFBcgZvnqPGB4mL/5y6wv81sZPlzexLeslHS9ArvCvRSLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=obzIHyzO;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D41606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D41606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=obzIHyzO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 0D2261A1969;
	Thu, 17 Dec 2026 13:09:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C5DD4604ED;
	Thu, 17 Dec 2026 13:09:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 52918103C1CBC;
	Thu, 17 Dec 2026 14:09:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797512962; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=UUzGNcVgJk63hdd6JqF3mZnKWhq5nKNqeaSJlDLTfug=;
	b=obzIHyzOlI5rnjRbVyxtgo8hfLpIBx4t9WYYxikSjOGPyvN4aXWzGbBBT/G5y+TLUnH40T
	g1rM9JaPzlUtS+/wFbIwny0w1JkpPDk/xPN02dFkPQgrvHwSXQOmvd3fF3mmwvYyKC/Wkz
	a+2Zwi3d11vcXusS0ZxTSZmH6NHzkrase5ZFr5wObyzd/n/Ee4Qo+9hsQqMz8+ezjQIHuP
	Yu+BVWDURPKM1mtS7GjkCiJ3xBickBBRflaVD2yCY8+i56PHaAgXB2rTWsdXcEjGPghq39
	qyq22EJPtZbufkHMMc7GHYUVciSW8NheBHE94KuFeD3mhQ8sVvdN5P6Zc5PEag==
Date: Thu, 17 Dec 2026 14:09:18 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Krystian Kaniewski <krystian.kaniewski@canonical.com>
Cc: Michal Simek <michal.simek@amd.com>, Harini T <harini.t@amd.com>,
	Tomas Melin <tomas.melin@vaisala.com>, linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: zynqmp: reprogram an implausible calibration at
 probe
Message-ID: <2026121713091867da8df0@mail.local>
References: <20261217115204.3539127-1-krystian.kaniewski@canonical.com>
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
In-Reply-To: <20261217115204.3539127-1-krystian.kaniewski@canonical.com>
X-Last-TLS-Session-Version: TLSv1.3

On 17/12/2026 12:52:04+0100, Krystian Kaniewski wrote:
> On boards without an RTC battery, RTC_CALIB_RD holds an arbitrary value
> after a cold power-on instead of the reset value 0 given in the Xilinx
> RTC driver headers. On KV260, 0x001fffff and 0x001fffbf were read, i.e.
> max_tick close to 0xffff. Since commit 07dcc6f9c762 ("rtc: zynqmp: Add
> calibration set and get support") probe programs the calibration only
> when the register reads 0, so such a value is kept. The RTC then
> increments its seconds counter about every 65536 cycles of the 32768 Hz
> oscillator instead of every 32768 cycles and runs at about half speed.
> 
> Keep a retained calibration only when its max_tick is within 1% of the
> nominal value, derived from the rtc clock or the calibration property,
> which is far beyond crystal compensation, and program the nominal value
> otherwise. A calibration set through set_offset within that range is
> still preserved across reboots.
> 
> Fixes: 07dcc6f9c762 ("rtc: zynqmp: Add calibration set and get support")
> Signed-off-by: Krystian Kaniewski <krystian.kaniewski@canonical.com>
> ---
> 
> Notes:
>     Tested on KV260 with this change backported to a 6.8-based kernel: after
>     a cold power-on without a battery, probe reported "Invalid calibration
>     0x1fffbf, setting 0x7fff" and the RTC advanced 60 s per minute instead
>     of 30 s. The mainline version is build-tested only.
>     
>     The 1% limit is a judgement call: set_offset accepts any max_tick from 1
>     to 0xffff, so a deliberate offset beyond 1% would no longer survive a
>     reboot. Crystal tolerances are in the ppm range, so 1% leaves a wide
>     margin while rejecting the observed values.
> 

And so the question becomes: why aren't you setting the proper
calibration from userspace instead of encoding policy in the kernel?
You are going to have to set the time anyway.

>  drivers/rtc/rtc-zynqmp.c | 29 +++++++++++++++++++++++++++--
>  1 file changed, 27 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/rtc/rtc-zynqmp.c b/drivers/rtc/rtc-zynqmp.c
> index 5bcb7536e973..9d063b9c1fa9 100644
> --- a/drivers/rtc/rtc-zynqmp.c
> +++ b/drivers/rtc/rtc-zynqmp.c
> @@ -44,6 +44,8 @@
>  #define RTC_FR_MASK		0xF0000
>  #define RTC_FR_MAX_TICKS	16
>  #define RTC_PPB			1000000000
> +/* A retained max_tick may differ from the nominal one by up to 1% */
> +#define RTC_CALIB_TOLERANCE_DIV	100
>  
>  struct xlnx_rtc_dev {
>  	struct rtc_device	*rtc;
> @@ -273,6 +275,23 @@ static irqreturn_t xlnx_rtc_interrupt(int irq, void *id)
>  	return IRQ_HANDLED;
>  }
>  
> +/*
> + * The calibration register is kept across reboots and, with a battery, across
> + * power cycles, so a value set through set_offset survives. Without a battery
> + * it can come up with an arbitrary value instead of the reset value 0. Keep a
> + * retained value only if its max_tick is close to the nominal value.
> + */
> +static bool xlnx_rtc_calib_valid(struct xlnx_rtc_dev *xrtcdev, u32 calibval)
> +{
> +	int max_tick = calibval & RTC_TICK_MASK;
> +	int freq = xrtcdev->freq;
> +
> +	if (calibval & ~RTC_CALIB_MASK)
> +		return false;
> +
> +	return abs(max_tick - freq) <= freq / RTC_CALIB_TOLERANCE_DIV;
> +}
> +
>  static int xlnx_rtc_probe(struct platform_device *pdev)
>  {
>  	struct xlnx_rtc_dev *xrtcdev;
> @@ -280,6 +299,7 @@ static int xlnx_rtc_probe(struct platform_device *pdev)
>  	u32 pending_alrm_irq;
>  	u32 current_time;
>  	u32 alarm_time;
> +	u32 calibval;
>  	int ret;
>  
>  	xrtcdev = devm_kzalloc(&pdev->dev, sizeof(*xrtcdev), GFP_KERNEL);
> @@ -352,9 +372,14 @@ static int xlnx_rtc_probe(struct platform_device *pdev)
>  		return -EINVAL;
>  	}
>  
> -	ret = readl(xrtcdev->reg_base + RTC_CALIB_RD);
> -	if (!ret)
> +	calibval = readl(xrtcdev->reg_base + RTC_CALIB_RD);
> +	if (!xlnx_rtc_calib_valid(xrtcdev, calibval)) {
> +		if (calibval)
> +			dev_warn(&pdev->dev,
> +				 "Invalid calibration 0x%x, setting 0x%x\n",
> +				 calibval, xrtcdev->freq);
>  		writel(xrtcdev->freq, (xrtcdev->reg_base + RTC_CALIB_WR));
> +	}
>  
>  	xlnx_init_rtc(xrtcdev);
>  
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> -- 
> 2.53.0
> 

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
