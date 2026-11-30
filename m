Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040026;
	b=kWb71/gR4W3Q42NvgaLCi0dUURW2b2Bydnnq57/5Hu2AyyLaUDlhOYXXgeOIfSQ9nj7o
	 3gdeUFaw8814E2ZU1dKYsBx0+rzo7vbc+HrrynyEnQ8kN7754YAvo35ZVTBNd8TY93Htj
	 mvEFhLXTvHaKjir1c5kaY5UsC1sGMGHJ5wNvKrFRVPzEZaDtoK/HxSBabFqJZcTvmujyE
	 rezLy+3+s26vM5LgjCb2uWPPy6TjpaJ6ic2glQFg4c++OQUz3fqTIijmEOaGn5/Zvjr04
	 fSyxKzwtuph4OF2tzUYe3LWPH/ZsRYPQf29YnnZ2wWOPn+UkdK3Xf+C9GGUCRcVNq7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040026;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=VqVTyfh8CEgb5EiPzX3O/DivYr8Y0xP0voBO703eSD8=;
	b=QLQFWn/U9UkM73g2EUoydaAT4KGNjBf5Ri5aCoRg5uJuNOSL6mF3d8aRfsuZjO6NcIGF
	 fyfGizhCL3m2fqi0AhcUVjvE4LbcAqT371QQAQd62QAt+sMQ2vU3+kCwfmh/U0M7TFEwg
	 lafBdSQHSBX33CJO2NAKh/d27ltyR6/JU6qZ77btGchd92hHqvdVKcZzqFle8PafYfmrZ
	 XxeQahHqfbXgVUx1+3jYFh5O2Kihd31iMbfgZNFwAftbWmeU7VI5LPpqWQVXFh66oHarA
	 xFi9nBLl3aHTax1FH0V8TMkEwTFkpGkODK7j3fm6+hLgD5CiuaOY2Ur4PEyTQqTQYxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=g0pdTaJX;
	arc=none smtp.remote-ip=160.236.52.122
Received: from mail-m16023652122.xmail.ntesmail.com (mail-m16023652122.xmail.ntesmail.com [160.236.52.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8272C606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8272C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=g0pdTaJX
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56847d785;
	Mon, 30 Nov 2026 20:00:13 +0800 (GMT+08:00)
Message-ID: <b6dabdd9-3295-4201-b389-4b86faf167e9@rock-chips.com>
Date: Mon, 30 Nov 2026 20:00:13 +0800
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
Subject: Re: [PATCH v2 1/3] drm/bridge: analogix_dp: Check runtime resume
 before accessing hardware
To: Nikita Zhandarovich <n.zhandarovich@fintech.ru>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Alexandre Marquet <tb@a-marquet.fr>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 lvc-project@linuxtesting.org
References: <20261125153958.1349811-1-n.zhandarovich@fintech.ru>
 <20261125153958.1349811-2-n.zhandarovich@fintech.ru>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <20261125153958.1349811-2-n.zhandarovich@fintech.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa22c53b5bd03a8kunme8693f5fa52388
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTEhNVkseSh1NH0tCTBhITVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=g0pdTaJXdHrUdGtwEcO5EpFeOQ3ejhQXO9w9U96dAdRVjUGlMPKyBifBAKsOTCdW4w3lVh7Ymq1+cSbArTIBZhkBnl9Y+cKw0IwrwPdafVuyEZFb3sokmBWWmH2O3m5mvq02IXUAzzSHY+pF2j/kKUWmZREY80sn3k2khonTKDA=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=VqVTyfh8CEgb5EiPzX3O/DivYr8Y0xP0voBO703eSD8=;
	h=date:mime-version:subject:message-id:from;

Hi Nikita,

On 11/25/2026 11:39 PM, Nikita Zhandarovich wrote:
> Check runtime resume before continuing with the bridge's initialization
> or accessing AUX registers. A failed resume may leave the controller
> clock disabled.
> 
> Therefore, use pm_runtime_resume_and_get() so that an error return
> does not retain a runtime-PM usage reference.
> 
> Fixes: 3424e3a4f844 ("drm: bridge: analogix/dp: split exynos dp driver to bridge directory")
> Fixes: 8fb6c44fe846 ("drm/bridge: analogix_dp: Grab runtime PM reference for DP-AUX")
> Fixes: c8f0b7cb01ea ("drm/bridge: analogix_dp: Add support for &drm_dp_aux.wait_hpd_asserted()")
> Signed-off-by: Nikita Zhandarovich <n.zhandarovich@fintech.ru>
> ---
> v1 -> v2: no code changes since v1.
> 

I rebased this on top of my v8 HPD support patch series and it
works well:

Tested-by: Damon Ding <damon.ding@rock-chips.com>
Reviewed-by: Damon Ding <damon.ding@rock-chips.com>

Best regards,
Damon

