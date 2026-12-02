Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203375;
	b=0Rx+/LofHLX7wjtObsp4sdmTcsEZ5JCrXhTsJQWsdNiEEyK+GnpHjbeE6rjlmbFCK1Rr
	 6pF3eBeQ0caTOayMJ232H5zdqhEDhH1FqSO6Noou5QyPHnyILdnN6/d/WP8yT+GNnLNCS
	 thpCHlAniNXRNddZU5au/ctwRPibPems4KEMXJKmG6TFoE+/1pnbJWqiMl3yPM16g7XUt
	 j+eTlEWy59MJqXI5Z/JzN1wY2DEN1sVa4f/lCcAuSx4y3354fb5GUui6RlvR4oK4ukTfK
	 Msyr7fj3hk7PHRpkIsWXRJkM/7Hj0s9LIa8Pjjnyv+8GZHCNXe//8o4UnxnMiSGUwQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203375;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=w5fDha/RKwqMuWBFedFKw5Wh9XZc1liLr8J3db4xxko=;
	b=hlsVIOaFV+dnXbVY7ICAKETCrUmFCiaRyWqiGEOd0QNK7VmW2EQRmyBUFK/73dsvUMmH
	 ea9EHVxpIOCjHjy8lotuj/ZQ3VjhT4rgpjfWiig9TGq/rK37JqaAoOtukx40F699jJ62F
	 lIMfrU+ToAkWmFdzMTCWb9gLR5qIbQQrvE1TuRjVtnglLZr42A4UO5fQzIlmlAoTbpaow
	 A5zUQm7KgbuNs0/fGqs4g9D3zsPJZbG2yhraq7g30cHCffca0HQYk+Luk192OpUn5sQiF
	 TkqwHkUSffpK77FBvqZnBORyCSj9XuefvoiiYYBjW+QmsoidOg6CLcic+NsrdbImAcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yr2OjRnm;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED2A606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED2A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yr2OjRnm
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E5B834E41750;
	Wed,  2 Dec 2026 09:22:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AE22A6075F;
	Wed,  2 Dec 2026 09:22:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F11DF11EA2802;
	Wed, 02 Dec 2026 10:22:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796203370; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=w5fDha/RKwqMuWBFedFKw5Wh9XZc1liLr8J3db4xxko=;
	b=yr2OjRnm/DLLH8XPxGMQpU864sx1/FLfIGwRgWgtDzuMhdXU5pzOer1M3VczvSOlwrDBEs
	YsC5LGNoqs+fEnClR7Gb1RrRBM6py1dvmBo3XoS1WoZ4jh5rzrFLehpd0FO8Db269Xzkbj
	vsmx7Vl83wqMGynklByeglnmm9lFgug053qKIVrD31Rpma99jkuXL2FLE0TTEPdrb/TSEA
	ewkoYJyYUarvxCfhqKmpCNSW+SeZz/7JItCq0W7hVXIDnwIxB1m+4S1+x6uLy43EZE9oHV
	M6GpEh4gkUqmwtTR12rytvod6Mnz+u3hNvVgZNNK+yGwMggu/DhqVShxxGcalQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: dri-devel@lists.freedesktop.org, Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, devicetree@vger.kernel.org, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, Conor Dooley <conor+dt@kernel.org>, 
 David Airlie <airlied@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Jonas Karlman <jonas@kwiboo.se>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Maxime Ripard <mripard@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Philippe Cornu <philippe.cornu@foss.st.com>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, 
 Robert Chiras <robert.chiras@nxp.com>, Robert Foss <rfoss@kernel.org>, 
 Rob Herring <robh@kernel.org>, Sam Ravnborg <sam@ravnborg.org>, 
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Yannick Fertre <yannick.fertre@foss.st.com>
In-Reply-To: <20261125075455.772826-1-stefan.ghetu@nxp.com>
References: <20261125075455.772826-1-stefan.ghetu@nxp.com>
Subject: Re: [PATCH 0/2] drm: Fix rm68200 panel shutdown on nwl-dsi
Message-Id: <179620335957.894022.13536491719682322381.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:22:39 +0100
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


On Wed, 25 Nov 2026 09:54:53 +0200, Stefan Ghetu wrote:
> The Raydium RM68200 panel sends MIPI_DCS_SET_DISPLAY_OFF and
> MIPI_DCS_ENTER_SLEEP_MODE from its unprepare() callback. On i.MX8MQ
> with the nwl-dsi host, those commands never reach the panel, because
> nwl-dsi has already shut down the DSI controller and PHY by then.
> 
> Two changes are needed, one on each side of the link:
> 
> [...]

Applied, thanks!

[1/2] drm/bridge: nwl-dsi: Move DSI host disablement to ->atomic_post_disable()
      commit: 5bc8032bca8f4a39c458674a3ee1210514ae7f06
[2/2] drm/panel: raydium-rm68200: Set prepare_prev_first
      commit: 69623df21da0b0f429af1bdad8465c0f29346a91

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


