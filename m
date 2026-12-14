Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263229;
	b=HeSyxrJv9YWluiENtQXfw81CapMGf3NFH6agMoIoV4++5/2lVjpLfAV1uNzR1J/s7dw/
	 23i2HwBb9Jgp5mjMl0rMzLu63RZJPvOUwBsSsLmmVllvXbKoqjuoFd7t3LkiAqfnM0gtt
	 aOitQdRjwE2KWqrQ7ZJ7gdVxubiIDB7lEZ4/glZnTKowMDcMuBRF6u49byZcFoUStfk4Y
	 QkKcjUmeqLv/Ir8ISR9JlJ2trjAVdY6l1UddVWF6xhRUpznUX4zkYuYOGwFFrBazR2jOx
	 9AOyXyenfCEz5D9OiwCb6wmu8AFsIdgpmUkHdpaq3MW97oAVk0aHm+cvyPpdxSs7jZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263229;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=oUn0k0prXRzMP8jRyimzj6HuFaVv8fCat6If8eSW/PY=;
	b=lNJWLisg2JbvZVhJwr3/Xefa8d0t3NFmWiVN9ZwUg0rOJEZJ5/MPSfPMDlwqPkssB7kP
	 VFwcxWysTBGoI2IQnTp7P4J/JW/96HdFjxFYCsniGaB8FujCU3a6Mdq0sHKVgzCXbAGUG
	 Qvp0fub3U4D5mWgmxvC2IK75zLLNEx93ogFWLS2c0XcpjaFuQxs6dMX5UFjlxcfPNlieA
	 blCzeio7Gq8z5KHiusPxSEEkvQLh0s7t+YwNf9Twv80PQKGiAsRIjgxCUMKL2fgZTXusE
	 rQZ6lQuOfYNgGLAx7gYNPgrJ0sblIhEzvpF5g1RBBRt+PAF9ddRPEl5dWVk/NI7EVTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=B5v9X8J4;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B71606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38B71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=B5v9X8J4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E2E62C0A2B9;
	Mon, 14 Dec 2026 15:47:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7F9B960223;
	Mon, 14 Dec 2026 15:47:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 33FB3103C1BB3;
	Mon, 14 Dec 2026 16:46:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797263221; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=oUn0k0prXRzMP8jRyimzj6HuFaVv8fCat6If8eSW/PY=;
	b=B5v9X8J4kcCRlJbjaQ8nvhQeen03wDYwuXja3cAIukvsMbyFzuYW52huIwMIKFarqXYgfT
	5Wd2W22GJammaUp28kVzJLmddUHru8wq9VVQPeLwk8EAusxWhDn5Ns1dIuyBqvC0cOaxNJ
	z5jVSrdsB+P88NZDnsk/MUibGlC4HFaZrX+5wRqaHpewfMLsbdx+msyuhUYKL1aRqC5iul
	eiFdmNnsgrWXW4uG5WY25Lrfcdc8DXXM4TeLKhaY70poKYpQQ62HumT75ucKu2jCJKvm4Z
	9C5ze3H4wNHOlx45cwf1UiNiJ2oXIRNnMKxm75xblT3ZD9a4DAMRmSfvyS823Q==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
 airlied@gmail.com, simona@ffwll.ch, 
 Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Cc: Laurent.pinchart@ideasonboard.com, jonas@kwiboo.se, 
 jernej.skrabec@gmail.com, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261111094845.1673-1-laixiangwu@cmss.chinamobile.com>
References: <20261111094845.1673-1-laixiangwu@cmss.chinamobile.com>
Subject: Re: [PATCH v3] drm/bridge: analogix_dp: Drop dead error check for
 analogix_dp_init_analog_func()
Message-Id: <179726321470.194244.17408775435349341568.b4-ty@b4>
Date: Mon, 14 Dec 2026 16:46:54 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3


On Wed, 11 Nov 2026 17:48:44 +0800, Xiangwu Lai wrote:
> analogix_dp_init_analog_func() cannot fail: since commit 917c8d192ba6ad
> ("drm/bridge: analogix_dp: don't wait for PLL lock too early") removed
> the PLL lock polling loop, the function only performs register writes
> and always returns 0.  The error check on its return value in
> analogix_dp_set_bridge() is therefore dead code.
> 
> Drop the dead check and make the function void.
> 
> [...]

Applied, thanks!

[1/1] drm/bridge: analogix_dp: Drop dead error check for analogix_dp_init_analog_func()
      commit: e5d08e0784996e02adb04efc03f5df2cfe461ae5

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


