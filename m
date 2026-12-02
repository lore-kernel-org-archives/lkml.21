Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250147;
	b=vYZK74uyI1qNnYC/XOHgAd4rr7hF9xuShsdhqOruGoDfgaPTE2uZttz0PW5WPiQebhC9
	 TC9kAWo5EEqYBz75W5qD4hLZZgTZ7J5HwRpjn/3S7AKeNp19hTnsqMzOX91QXDumPgbRl
	 MW/3/T3Fsk5frTM8yt8rQY+mbe0f7byGVxP7Q9E7VISymil4d9NQbgOyKBR84yMEDvXXX
	 winiVPGGoNJpDBq1QHS2jILhXwn/26oX2rTaPWC2Swp0ZK8RFuaLbhI1l3ZDa3FLBgMDf
	 YGXvT51zzWrYYErOll3YYRjUhVbNBrzj0Z3SIVDEi/BZXbDUplIwNGqPnzdQv2pEo7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250147;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8Y23Ntx67Lfr1EZD2WV7zfkq25DZ3xRsJCGa168nP7U=;
	b=L5O6wlJVhA9aBzOoxt8ID7cGcwjYqLnQWWtQpJf8AcJuHVBHZ5h45zDm1RSCJlWCRLoZ
	 KORZeNtXlY/A9JvuGqdW0F2aWK4/WOcHrz33DHp6s9Dg5H53YLmoWmv7D5poSXXkdp1kJ
	 pON3gGdvywcYxoxoOibfyI6nTX+uHvPGpLYS3euBtFYO5xmT/s0odDBMp+aZud5Lxu/0c
	 h8WbUqeEIbVAJp5ZgIhZX9+93F1ZoTbFmz/q6kFFFs1RuKhupCt6CYcWeLw3B6CoLZJpn
	 ZeeiGfbXSqxvRRG/wgBoi6rVx0oewkvnBMYI2JIccVi6MOSrhU/CWbnh1TL2y9CsguQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=cB1EMXMT;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E79606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E79606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=cB1EMXMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796250143;
	bh=FWzIy7Cm/yIoqfX8OFaMuKNHl9X5wLMiXD1jLpWbn3o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=cB1EMXMTk7C0xT205IveJ6DwaRXk9tJMkaw8amGMs1IE3yOahXVIJ3gqCO6fvrSHw
	 n789ZHanvp0J9NnNBUAuwF+Ru5H1KClw0Rc32/TJu83+bUcx37D00iYKFcNGQ9BCrB
	 53Vxcz07pqpubeDB6QBhQyG2X1MxYA7IEAwbGM6rEapeeXzwBT3CXrgl3RhONaWJgN
	 SQ56Fq7hnmE/daZciStutm+XprbpwuHmErjuLa73iqzExjGd2LgwPYYzRIcA9m/2Bh
	 yP3Loz9j+11VDGHoXoScwVsqjAOwryLeKXRPzi+FtpMCtDndFn7tseGEnSIMxGHG2v
	 yGjYE0GvNOm6w==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3153D17E03F1;
	Wed, 02 Dec 2026 23:22:23 +0100 (CET)
Message-ID: <0dd82ce5-5b0a-45a9-aff5-cee64b31429d@collabora.com>
Date: Thu, 3 Dec 2026 00:22:22 +0200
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
Subject: Re: [PATCH v2] drm/rockchip: vop2: Reset the AXI master after
 detaching the IOMMU
To: Tim Surber <me@timsurber.de>, Heiko Stuebner <heiko@sntech.de>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>, Sandy Huang
 <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Andy Yan <andy.yan@rock-chips.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Daniel Stone <daniel@fooishbar.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 kernel@collabora.com, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261202200037.309413-1-me@timsurber.de>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261202200037.309413-1-me@timsurber.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/2/26 10:00 PM, Tim Surber wrote:
> Asserting the AXI reset in vop2_disable(), while the IOMMU is still
> attached, can hang RK3588 hard when buffers are mapped into or unmapped
> from the VOP's IOMMU domain at the same time, e.g. when a KMS client
> exits and fbcon takes the display back.
> 
> Assert the reset after the IOMMU is detached instead. Mapping and
> unmapping buffers then no longer goes through the VOP's IOMMU, so it
> cannot race with the reset.
> 
> Fixes: 67a391e50271 ("drm/rockchip: vop2: Reset AXI and DCLK to improve robustness")

We should also add:

Suggested-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>

> Signed-off-by: Tim Surber <me@timsurber.de>
> ---
> Changes in v2:
> - Keep the reset in vop2_disable(), after the IOMMU is detached, instead
>   of moving it to vop2_enable() (Chaoyi Chen)
> - Link to v1: https://lore.kernel.org/linux-rockchip/20261125204511.2867433-1-me@timsurber.de/
> 

[...]

As previously discussed, I confirm that this solves the problem, and I also
didn't notice any regressions during manual testing.  In the meantime, I
verified again on my ROCK 5B board with over 1K cycles of the reproducer script.

Reviewed-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Tested-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
