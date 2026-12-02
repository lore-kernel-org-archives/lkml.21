Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=154.81.10.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175611;
	b=qoQZqS+2k8/jjjpSPPzOPUsb8yJLxvxav6Y8GyI81NHh1CX+t0F4bAyepESGMMJ+8tYR
	 EzTImsbN28Ckexq4yWckt/TomoDZq2aMwMdRTnyL3xkqVUta7IjMVjRv9X8EIz9LOjXAK
	 Tzr4Gpra92BZWUh7JzhLuFABMwx3jyvPAGmiMzoWVBgXvif+khKaB67C1jZ8QkrW/jPtD
	 28mdmjF6Va+/91zUJPgkSw/CtlI4bRVkN/iO4jKpiAVszrh6mz3o9I5fikNhUrxcZXyRK
	 Bub4JxDMbMlC93J9ghCGaJoR/xD1e9VWCBkBZ+VCc7UiI+FGpXnYGGM9y8RjJtjh00w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175611;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=fICrCvkL78pg5JlQwcvAh57xMRMHU5bq8Jnp2iVBgx4=;
	b=RwOMnK33799ljrjgZSgWsJNgBpBGgFnFoMh8Ld10MJoGHyJ7t+2C6+29xoYLFNFub2r/
	 HjRegWPcA8SwtUANw0gCo7CXbNZqaFZ99GKAiZWt4LDlwCEeyaKO7k/OK1x/LNNZt631l
	 enyoS8tDyQcrqKVu/5fqeVBIyiC+x/2yUXk0Plt/lgY8qTq2pXLvtqzB5jZ91l8FHStSa
	 OgUnTK7P8g5dEWysQect4pvgXDVW52Ke19kjrJ0fIQLYgWz+gArjCYwBLq/uV51WsZ7DT
	 bwf5hkSOkteN/gvQ5i/s07NMZHzL+L3GdATaZNYoerZIElAWOTvuBTN2UzaWrnPS81A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=abEiG8D0;
	arc=none smtp.remote-ip=154.81.10.140
Received: from mail-m10140.netease.com (mail-m10140.netease.com [154.81.10.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE86E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE86E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=abEiG8D0
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56bec7b4e;
	Wed, 2 Dec 2026 09:39:58 +0800 (GMT+08:00)
Message-ID: <551837f7-b500-4bb2-b0ff-419c1ffc4122@rock-chips.com>
Date: Wed, 2 Dec 2026 09:39:41 +0800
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
Subject: Re: [PATCH] drm/rockchip: vop2: Reset the AXI master in vop2_enable()
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Tim Surber <me@timsurber.de>
Cc: Heiko Stuebner <heiko@sntech.de>, Sandy Huang <hjc@rock-chips.com>,
 Andy Yan <andyshrk@163.com>, Andy Yan <andy.yan@rock-chips.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Daniel Stone <daniel@fooishbar.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 kernel@collabora.com, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261125204511.2867433-1-me@timsurber.de>
 <4476d230-aad2-4514-88cc-77535b2e04b2@rock-chips.com>
 <20261201224240.28157-1-me@timsurber.de>
 <669ff367-8d5e-4105-8efb-348dc322310b@collabora.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <669ff367-8d5e-4105-8efb-348dc322310b@collabora.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa23468941003a7kunm7fdba0b915aac34
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQk5PVkMYTR1CHxpPQkMaS1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=abEiG8D0ahGDJOuZB0I3x4V0MmqVcta/nagv4S2HxfXUeGyF+PZOCk/M/9SB9sevGNKTTb5P7Rg3kH/w6avI5/wbAGsdKKXZllLdrvNKioGZcvdsnMy3ZsQcqomVWKLZBOXpFsQ2VDlz0BuPwefsugQ/LWJZCICjpy64Ky8XLd0=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=fICrCvkL78pg5JlQwcvAh57xMRMHU5bq8Jnp2iVBgx4=;
	h=date:mime-version:subject:message-id:from;

Hi Tim, Cristian,

On 12/2/2026 7:29 AM, Cristian Ciocaltea wrote:
> Hi,
> 
> On 12/2/26 12:42 AM, Tim Surber wrote:
>> Hi Chaoyi,
>>
>> On 11/26/26 03:15, Chaoyi Chen wrote:
>>> On 11/26/2026 4:45 AM, Tim Surber wrote:
>>>>  static void vop2_disable(struct vop2 *vop2)
>>>>  {
>>>> -	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
>>>> -
>>>>  	rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
>>>
>>> This looks great. But what happens if you place
>>> vop2_reset_assert_deassert() after rockchip_drm_dma_detach_device()?
>>
>> That works as well. 
>>
>> Would you prefer it this way?
> 
> I also verified this approach with over 500 cycles of Tim's reproducer script,
> as well as with manual modetests, and didn't notice regressions or visual issues.
> 
> I'd prefer it for keeping the reset in the disable path as initially intended
> and leaving the enable sequence untouched.
> 

Thank you very much for your testing. This confirms that performing
a reset before IOMMU-related operations may corrupt the IOMMU's own state. 

@Tim, could you make the changes as Cristian suggested? Thank you.

-- 
Best, 
Chaoyi
