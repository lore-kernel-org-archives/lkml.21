Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539652;
	b=kdnr5odCUAst+aiIDXTzVGryReDSJIu41eU1dM/faHNcKElkJ/+tbedTZQoBXsgvANbo
	 wvc9aWjWT/G2NMyDVxCymSXdKPmwy8ovcnbLlovGBR2pAmK49Qy7H+XoxjBRiL0OVbg0V
	 57VAOvGb2+4sBykV0jiDTXwER886vXiik5MRpKHLWDMaqM5VGjnJl7T6aEFj8SCfCApUm
	 uS4qqaYwrgIS7kcghCzoYCdWYL4lgV6FTFv1i6bUChiZcNPPch7BaKqlCvlDjSstpu/IC
	 WIxihiD0pjpZbmU+U3rhFV/WVVIe2qaKaAHJQf0gafdDsIejBA08C1c0qhqcdURL1nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539652;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=b/sJi1YT1n9ZT5L4XwVpge7CAPkoWf3z5c+nJ2U7zYA=;
	b=qgRF4deUoIExc/5zwq0kxEbcWi72kx7ypodyjq3KTAzVoVPhE1TjMEv06e2Nkl33LV5k
	 If1en4+afdmqecLjtFSk9EEuIzRQ24WT5gssNGE/gPIKBnp305+HLBNic49j7NGTnisax
	 fLOqD+nTSQuKVI1SfM/xNWEgYKH4vaQu40xnIsFcHwf0TPIB0yrEFcYv3XtFgg2eyUXi+
	 3RH33SloY5y+UUW+Cl4OxIPRipFsKVBFRUiSK+l6Mxp9vaTuY+V0Z+FnMvkJpTJwNVs4J
	 gGN3nW2kfXhE5nLr3TyUPOSSOIYR9/xAzaPsDrJCk2Fs05gIAY7P6frNa/WDbFbi+jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="Q//OPibe";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0360F606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0360F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Q//OPibe
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 46B22C17B7C;
	Tue, 29 Dec 2026 10:20:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E23BC60772;
	Tue, 29 Dec 2026 10:20:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E2E7C11550051;
	Tue, 29 Dec 2026 11:20:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798539648; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=b/sJi1YT1n9ZT5L4XwVpge7CAPkoWf3z5c+nJ2U7zYA=;
	b=Q//OPibeCq5o8jFI0QT0kvwicBtWMZ6k4i/Og5WbAxOnHP87pe5ncmZlPvCAMswS9p7/it
	SDKCKwfN5reNmz9108U4i2kw0xD00EeDuhL7FItbDzgmGdvKBea7h2tLPvnapCFc4XmSH6
	r3T7DbQz2pUejpQODnbKzW6x5FpPqKpNSCgJBxs0+J7RuMVPciSNffRdlauCPUzHwkRwoa
	bzkobhE+/DG55jSBHvFl/pK9mZIxBwVYAVU5ZYjGa8S6x782PQCVTHjl87QoYt/1ybDDWO
	GzxLnEMV/wBPmiUAJWYwjjgRo6DIdz1nMBzJERognzT1zpjk+s100pUKjx/ReQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Ondrej Jirman <megi@xff.cz>, Icenowy Zheng <zhengxingda@iscas.ac.cn>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261030055806.4102994-1-zhengxingda@iscas.ac.cn>
References: <20261030055806.4102994-1-zhengxingda@iscas.ac.cn>
Subject: Re: [PATCH] drm/bridge: dw-mipi-dsi: fix cmd mode transition when
 disabling
Message-Id: <179853964105.100768.10182505584831927649.b4-ty@b4>
Date: Tue, 29 Dec 2026 11:20:41 +0100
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


On Fri, 30 Oct 2026 13:58:06 +0800, Icenowy Zheng wrote:
> With pre_enable_prev_first flag set, the atomic_post_disable hook of the
> next bridge (which should be the DSI panel bridge and calls panel
> unprepare hook) is called before the hook of the DSI controller bridge,
> which leads to the switch to command mode happening after the panel
> unprepare. In this case some panels' unprepare hooks sliently fails
> because they expect the DSI controller to be in command mode.
> 
> [...]

Applied, thanks!

[1/1] drm/bridge: dw-mipi-dsi: fix cmd mode transition when disabling
      commit: 3a0f2e74d9c6eaccbb0448d7b7c70545cb3d65d4

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


