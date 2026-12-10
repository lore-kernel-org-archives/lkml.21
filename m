Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942697;
	b=yqDF6fwIuJPM4v4GYG808BqRIFr4YgsYYy/2zM+6tr+pEzuMq5w3OoaLPYGpQv7O8mu2
	 OJref8ZtugNBK6F7f6q+i/xIw/ct83U042amlHy4wuKMLSVoSeNigasrr/UGmUoMRZWc/
	 9fMbjFMQYYroMgDHuGmBNnBVuMAnxtSNgilQG+3MXWT8CgZCG5tfqbBU20Eu6V5gJkpYN
	 Y9Adwlswk/mWZ7tMu1bT01fO7Fhm14GdsRe4t2M5XRdqWs+6QjcAmRUiBbowJTAwpsjcb
	 rUK6bULuaI4bEh82CjAdbEwV1oIa952ZvG1A5j2Yj1O4+XmakR3oAuuWwxW3MVSFQ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942697;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=oB9vEshPnmt05q8qkTUjox1g5gX96lUDFoz4hUNiCn0=;
	b=Yjw5HSqIp/t8qerZlfcBIph8T9FeX6faN6FjUPO3mRZVzzFKj9oTee3Khlfe6kshH5QO
	 hQB0OKBvdcA5WYoHurfsu5sTVZhqxq1X25M7zDX1UFLL23fgUM2vGDypaNjG3rp2i2eZW
	 Bm98k9zUAhtq7VSlrcBgBw+UHaJL/6rM1IgA7M5lqHNz3RB+bmDAmIiudSAg5SMkpFE1+
	 R8NwfrSiRNLq3ZOTpv2OkVjpiX+X02iSRWjeKTYLisEMc5lV0RKQypfCpO9SavS4+fVXy
	 jX/Yle0h+5UDoqkhSBTx5pJNA9luWIDraHbSJ/2JyWzOxXCWvThmNvcXsc0gwjZheAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=BnuXP1kE;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C9A606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9C9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=BnuXP1kE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796942694;
	bh=pWNkb8pkHtBWzgcCqQ7/377l1muy4tviumHAFylw4AI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=BnuXP1kEjX+ms/JG0+Npf3ST0onjHzBeqXEEt28cDU/2Q2E1RG8b1vYZWLjOlA70M
	 zM5fgNZk1qFF7bI7RHPtJBE5cLmFUe4MgcDAj+ZcziBJteUjoJbRPt5Ls9DG9YJXhq
	 QW9ga3QsMiEwZJiM6FixOIa8PS0hnPBCI4PmSoMdwggipcYR7nO2Yi7wh/Iz8uIK0C
	 8avgT4A7zPyclqnNarDDqd80aweHQNLftxdGKU9Q9Yl3gbnySk3ozHHlTl4ESU6bUo
	 tVTQ6UjUXuSHkY0AmB8A5Iqp0ax40BPOvCpB0Kz6h3kGuFWDaOKRb5+gq32EcDyTBc
	 PdfL2uXRNtf0w==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id D72AE17E03FF;
	Thu, 10 Dec 2026 23:44:53 +0100 (CET)
Message-ID: <5cd21fa4-fac1-4d36-97c4-19b6f64daeae@collabora.com>
Date: Fri, 11 Dec 2026 00:44:53 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/bridge: dw-hdmi-qp: Skip audio infoframe clear when
 off
To: Daniel Golle <daniel@makrotopia.org>, sashiko-bot@kernel.org
Cc: Frank Zhang <rmxpzlb@gmail.com>, Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan
 <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 Sugar Zhang <sugar.zhang@rock-chips.com>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
References: <0a97c0848f480651ae1cc53ca461f0373d5fa481.1796609448.git.daniel@makrotopia.org>
 <sashiko-outbox-258570@kernel.org>
 <179692929240.1375443.1580997866861419125@makrotopia.org>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <179692929240.1375443.1580997866861419125@makrotopia.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 9:07 PM, Daniel Golle wrote:
> On Wed, Dec 09, 2026 at 11:16:37AM +0000, sashiko-bot@kernel.org wrote:
>> [Severity: High]
>> Can this unlocked check on hdmi->tmds_char_rate race with PHY power-off
>> in dw_hdmi_qp_bridge_atomic_disable() or PHY power-on in
>> dw_hdmi_qp_bridge_atomic_enable()?
> 
> Yes. The test only narrows the window. atomic_disable() clears
> tmds_char_rate and calls phy.ops->disable() without taking any lock the
> ALSA path holds, so a PCM close running at the same time can pass the
> test and still reach PKTSCHED_PKT_EN after the PHY is off. The existing
> tests in dw_hdmi_qp_audio_enable(), dw_hdmi_qp_audio_prepare() and
> dw_hdmi_qp_audio_disable() have the same gap, and atomic_enable()
> publishes tmds_char_rate before phy.ops->init().
> 
>> Publishing hdmi->tmds_char_rate only after a successful
>> hdmi->phy.ops->init() and serializing it with PHY power transitions under
>> a lock ordered consistently with connector->hdmi.infoframes.lock would
>> close both windows.
> 
> Frank Zhang's v8 [1] does that. It writes tmds_char_rate under
> hdmi->mutex after phy.ops->init() and clears it under the same mutex
> before phy.ops->disable(), and every audio and audio infoframe callback
> tests it with hdmi->mutex held around its register accesses. The
> infoframe paths take connector->hdmi.infoframes.lock first and
> hdmi->mutex inside it, and atomic_enable() releases hdmi->mutex before
> drm_atomic_helper_connector_hdmi_update_infoframes(), so the order is
> the same everywhere.
> 
> Its dw_hdmi_qp_bridge_clear_audio_infoframe() contains the early return
> this patch adds, under the lock. v8 was posted two days before this
> patch and I missed it. Please consider this patch withdrawn in favour of
> Frank's.
> 
>> [Severity: Medium]
>> Does returning early here leave stale audio packet enable bits in
>> PKTSCHED_PKT_EN active after the next DPMS wake?
> 
> As far as the code goes, yes, provided PKTSCHED_PKT_EN keeps its value
> while the HDPTX PHY is off. I have not checked that on hardware. After a
> PCM close during DPMS off, the clear callback returns early and
> dw_hdmi_qp_audio_disable_regs() is skipped as well, so on wake the ACR,
> AUDS and AUDI enables are still set while no stream is open. v8 returns
> early in the same place and behaves the same way.
> 
> The next prepare goes through dw_hdmi_qp_bridge_write_audio_infoframe(),
> which clears and rewrites the infoframe and the enables, so the stale
> state lasts until audio is opened again. Which state is intended after a
> close is not clear from the driver either: the comment in
> dw_hdmi_qp_audio_disable_regs() says ACR, AUDI and AUDS stay on after a
> close for sink compatibility, while the clear callback switches them off
> on every close with the display on.
> 
> Frank, Cristian: which of the two do you consider correct? If it is
> "off", clearing the three bits in atomic_disable() before
> phy.ops->disable() would make the DPMS case match, and it could go on
> top of v8.

I think that's an inconsistency that should be handled separately, i.e. decide
based on some extensive testing and/or additional research whether the clear
hook should keep ACR/AUDS/AUDI enabled, as the comment says, or whether the
comment should go.

Cristian
