Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164992;
	b=5RfaWf9U5TbIKgP6MoadlVIA7k8FckNbDneR1MWwsmN32kt8lE2soD3ZcvAbT8hmPKNv
	 qvjQX99qQvXKqO4KlX/hE7VujvE8p1GeBUJhwzRICCcJPOd/7LMqFULR10RiR7uibYQMp
	 Q+gzfIAMJZHLoJxb2jDa//CNWfHYNdjBWIjZbJUYPL3umBcYgavGkDrLeGModZqQvoU54
	 xaypDv7WOBOVqPOF/dPaPZrH9A0zvHFpWNVQkxTmB9vl/3cEWvmevUeylJGC0XvGrA0sg
	 o3TEMkYrkF5vOe3a4pT1RK/7l5CB4SZXGQKxgY71+L0n2odqMKAaHtyr9JWz5W2gt6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164992;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=907Ih+vsCAS1ABVWULwEE5Q+e23d05p0iE5yVc1rMCo=;
	b=auAn5bs38Dsq/DlVka33Fe3gAItvJHNyV7EbqOvWKLvNlq3GtpVQT4LPwjmS9t/9zFDd
	 8moOt8hf3h3SdKwfqgdra3uAy1Fla53IdM56JrvK2GnucZv9bMtnr2RYLjLvX23Cj1umB
	 75WiLcOiHCvfBjEA0Utrgc8Z4GSL+7i+8z7DiZo3PcJ4sC0jhfbfCcWzYUEoUa8lrwt4h
	 cVywtjKAacfnD4OVCzBe2ed0dTaNTmz2NCft1zjD1wKvUFakqaEiJE/Ekg0HOBH24WDlW
	 dwH/EuFIV2IV7m1k4ZudtJlrbDzBEbvPocBPXrqFs59qH5d/nrvsqZ8l2iY3SfCPIOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=timsurber.de;
	spf=pass smtp.mailfrom=timsurber.de;
	dkim=pass header.d=timsurber.de header.i=@timsurber.de header.a=rsa-sha256 header.s=MBO0001 header.b=itTgwShc;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587A1606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 587A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=timsurber.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=timsurber.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=timsurber.de header.i=@timsurber.de header.a=rsa-sha256 header.s=MBO0001 header.b=itTgwShc
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jfGBF5gvtz8vQV;
	Tue, 01 Dec 2026 23:43:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timsurber.de;
	s=MBO0001; t=1796164981;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=907Ih+vsCAS1ABVWULwEE5Q+e23d05p0iE5yVc1rMCo=;
	b=itTgwShcpMvf2mfxw39qvFS+dIx5tKYSdObu+9FyA+nicbyv+oYZh2NH8fL08C4478Mmnb
	jT9REklA28X/LZJvAQPo2swp2DpKtEmjvxy20MjxcOFv9BMMal9C42r8EXW3FwlzS2WiB9
	ZpXVnxfUPsfMUDy5K0zQ8+a8vXqjsFIkzhmFAd0W+MmYkBjHxXKE4TUc7zAb7S8YO5SZlo
	7fUNwVskiQPEu6lJSLUV63YYGt4wNYgzlI/OYMUEbpIuETCYWhr1R/5A/M2tEkaI2iB1TM
	6Y0WfFU1D6JFkOgSHz/DBreXJudJHqVZfdKzed0FgT3uxEgCdwWLoIqTMNTnPg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of me@timsurber.de designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=me@timsurber.de
From: Tim Surber <me@timsurber.de>
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Tim Surber <me@timsurber.de>,
	Heiko Stuebner <heiko@sntech.de>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Andy Yan <andyshrk@163.com>,
	Andy Yan <andy.yan@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Daniel Stone <daniel@fooishbar.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	kernel@collabora.com,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/rockchip: vop2: Reset the AXI master in vop2_enable()
Date: Tue,  1 Dec 2026 23:42:35 +0100
Message-ID: <20261201224240.28157-1-me@timsurber.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <4476d230-aad2-4514-88cc-77535b2e04b2@rock-chips.com>
References: <20261125204511.2867433-1-me@timsurber.de> <4476d230-aad2-4514-88cc-77535b2e04b2@rock-chips.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jfGBF5gvtz8vQV

Hi Chaoyi,

On 11/26/26 03:15, Chaoyi Chen wrote:
> On 11/26/2026 4:45 AM, Tim Surber wrote:
>>  static void vop2_disable(struct vop2 *vop2)
>>  {
>> -	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
>> -
>>  	rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
>
> This looks great. But what happens if you place
> vop2_reset_assert_deassert() after rockchip_drm_dma_detach_device()?

That works as well. 

Would you prefer it this way?

Best regards,
Tim
