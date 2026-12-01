Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167744;
	b=kF/T/XpeIcBx0iDLjha3JouAg+01ZwOnTzbkuEWg/zTUxzcI2tPkNXT7T49wHo+QtI0s
	 22I6nQ/f3cQrm/lHYrwuTEFh9LB2JLmhFkg0uhM7gWk847BMuwlCVnlLi3KG8CINPltVJ
	 rj7B3AgxTqBi5j/SB802nC2WEiswpT9He8Kfu6yVcecIVWZFIvT15gcgUIAKS9uvyKCcJ
	 se+mISb1EcmV80nZL5GOF7P6xNeIE9KErswcScIv44n99hmX0IJqpZHP0I6+ptwz/pkE0
	 alzDu//c923SlPRGXRUE2DzhGP4CKjCQxiliOcmE4SaB7jBh/60CxoYQeGKK1/UpC9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167744;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SvGfTCc0JmBuAyZX3H6R70REfVzUVaZ69YBa08qndeM=;
	b=i5anXkZNlWuKW2hbKDUPI0D8aYobA1Hmy9KITGbhXzNYMv1rd8D5nHyM14gyZmvQq3wN
	 8kgjQQ1XdeyjJhaeVUYE3wZ1qbT7KuhCcI8mlaHSoztPthDDaxI9qcX/n7XuJ/zRB92vi
	 Li/U0hq6i/Woe+020tiVhFFqVs7C5IU9r53U/mZ3R4HgLqehc32c/4wNmH+ZEMm5fzqBd
	 HRPoBsZgnObzsZOyu+8pzzZE09nQRn63zhNoetUk1VoUsm6pioCglRE8w8FAL0AL9ncgT
	 PoQypsi7UDbWdDrXhU6w988UUp5U1TfzXGSsGMeb2TP8fp+mQooxiVxIS1lJfHCt8Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CIWQS6Lb;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6343E606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6343E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CIWQS6Lb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796167741;
	bh=+gAcc7E9T8wEYSuYeUyD2nm2LCTmkEUhFLhY+gVTgWg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=CIWQS6Lbq9ARZxzroESf4rx2D/C1xiPYi/0smFy+G5z5I1WiId4h88frOmWBDGtRx
	 jtw4RI0ZMNTHGGb7bBmhLUzafYit+7Wwg32I6iGu/FwkDFdwaVVG4kHA4j93XbTDkN
	 5b8Bj7vKc8DtNVMOliFSypiIj9CHVeyUDlK5CGLHLtoqZLnzxiYoCVpnFn6sac1MU0
	 2gVoFAvn3D3KgMYuG9YOI3EfVMIZHGSvAETgMyX7hJA+McNZ2QgWPeseqc/A6t/U9+
	 lbrgMf61hg2LXLGn9iocC/Ig04tE0+0VV00XvU2iz5Bl77Hw/jrti4jODZZO6XQCOQ
	 an8jXNzGhMUXA==
Received: from [100.64.0.241] (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id AB0C217E0564;
	Wed, 02 Dec 2026 00:29:00 +0100 (CET)
Message-ID: <669ff367-8d5e-4105-8efb-348dc322310b@collabora.com>
Date: Wed, 2 Dec 2026 01:29:00 +0200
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
To: Tim Surber <me@timsurber.de>, Chaoyi Chen <chaoyi.chen@rock-chips.com>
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
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <20261201224240.28157-1-me@timsurber.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 12/2/26 12:42 AM, Tim Surber wrote:
> Hi Chaoyi,
> 
> On 11/26/26 03:15, Chaoyi Chen wrote:
>> On 11/26/2026 4:45 AM, Tim Surber wrote:
>>>  static void vop2_disable(struct vop2 *vop2)
>>>  {
>>> -	vop2_reset_assert_deassert(vop2, vop2->axi_rst);
>>> -
>>>  	rockchip_drm_dma_detach_device(vop2->drm, vop2->dev);
>>
>> This looks great. But what happens if you place
>> vop2_reset_assert_deassert() after rockchip_drm_dma_detach_device()?
> 
> That works as well. 
> 
> Would you prefer it this way?

I also verified this approach with over 500 cycles of Tim's reproducer script,
as well as with manual modetests, and didn't notice regressions or visual issues.

I'd prefer it for keeping the reset in the disable path as initially intended
and leaving the enable sequence untouched.

Cristian
