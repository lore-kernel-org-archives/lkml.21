Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825371;
	b=hiAUUwA9MbtWZyDpSjhVShj8CiynkPCo/DrFSRU02X279wo2Uhr40y+CrPC40zaZjqz5
	 pzG+8X3uN7DHWfpfO9H7XmJycgxu8h7duUOTLi/xuwgHnfbz+VaAA65AEz677Jzg7yCBa
	 zw04tIcdyFL7dQ8DjKiMhDQnhv1KamnpQvv1AQInMJV5PCM4XjMSOIpwSuDR34B9NS5+A
	 sdpJDJKc+rDOVEktFttG1uBSAe9Fmxov58vSdI0KS+WMboEe7R+TXYkG0U542ANknFPT8
	 QFvRy4H1bwCtbTdyi4J2Dw9vP10hT+GDtgAzCwadrTAH3Xk8xqym54EcukkfPBz5dGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825371;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=oJ8k6Ofy6t0hIJrM6m897fJ1BSF72myJTLoBHTiMCkg=;
	b=pqNTGAlHCmwHSRHE2KXT6WPUY2BcyJF1rDhwB25FGJaTotg3J6imsef1/ySxInznwOtT
	 3as6xWlOumVIzPFoniomf+ZKINoLDhyPMn+guUBG6KHy6XElTDVsYQ9g7OjUGiPuZ88kI
	 +m5GGjGTYAfsxDTVaiFuw106OZsby4xdoiiZS6dP0KXpxDR238A3vVZsxBlOQtGpDVVAA
	 1tp96WzEtUM8AFfg17Z/6SZ4wPSoqXDgITXaj+1Andeo7DZ9Vc2DaPdOFVErGSvgqllri
	 BJt7RkIe0gdyg6MocI60MB0enR7LcbDCMZUP9CnI7b0kmVOjdl0dxZB17PaqRbHPpsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tFktdgs4;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2790E606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2790E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tFktdgs4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 7CEA44E4192C;
	Wed,  9 Dec 2026 14:09:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 49774601DE;
	Wed,  9 Dec 2026 14:09:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 383E311ED18BE;
	Wed, 09 Dec 2026 15:09:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796825364; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=oJ8k6Ofy6t0hIJrM6m897fJ1BSF72myJTLoBHTiMCkg=;
	b=tFktdgs47I+KV2G+jEQzO+pvLagP3DQNWKYSKrlX23/8EbZ7KX23qleRgm20Gb+fIHKL3g
	2sRRnrN1QmvolrqotBujQdOIAeiLUcM4EQyZjmrYDdyan557ACDfpQXNaFy1zhm+kvvaNk
	Zn5snikEScdD+qRwT55ghZKUmqGpxx0whofmSG4H+UttcLrgTW010WY+l776bhSrpSkbfw
	Q8781nct64bToZr7a5Mq1yaE4r9MqSMAtfIKkAuydF4QvK/37VQ2yl1k8TYL0w1xmj8+hb
	AIkdh7Fh3DhZaIOAqLBU/V4ApDyiZK4zKz5mlfRoEuGvUq2QvpDECd2oKE7L6w==
Message-ID: <3aa0cf42-6055-4156-ba52-587ce18b326f@bootlin.com>
Date: Wed, 9 Dec 2026 15:09:19 +0100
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
Subject: Re: [PATCH] drm/vkms: init vblank after modeset
From: Louis Chauvet <louis.chauvet@bootlin.com>
To: Oarora Etimis <oaroraetimis@gmail.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Harry Wentland <harry.wentland@amd.com>,
 =?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito89@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261209090712.478143-1-oaroraetimis@gmail.com>
 <179682289807.2752957.14542667601623158033.b4-ty@b4>
 <axlY3HIZC25cC6ii@Oarora> <46a087ee-aace-49fe-baa6-f53c6a3d7122@bootlin.com>
Content-Language: en-US
In-Reply-To: <46a087ee-aace-49fe-baa6-f53c6a3d7122@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



Le 09/12/2026 à 14:49, Louis Chauvet a écrit :
> 
> 
> Le 09/12/2026 à 14:37, Oarora Etimis a écrit :
>> On Wed, Dec 09, 2026 at 02:28:18PM +0100, Louis Chauvet wrote:
>>>
>>> On Wed, 09 Dec 2026 10:07:11 +0100, Oarora Etimis wrote:
>>>> drm_vblank_init() registers its drmm release before vkms_modeset_init()
>>>> allocates the CRTCs, so the CRTCs are freed before the vblank timer is
>>>> canceled. An in-flight commit can re-enable a CRTC after
>>>> drm_atomic_helper_shutdown() and re-arm the timer; the timer callback
>>>> then runs on freed memory at the final drm_dev_put().
>>>>
>>>> Call drm_vblank_init() after vkms_modeset_init().
>>>>
>>>> [...]
>>>
>>> Applied, thanks!
>>>
>>> [1/1] drm/vkms: init vblank after modeset
>>>        commit: 45fbe4a3df446c5beebba91b5c4cd2c377e8c7ed
>>>
>>> Best regards,
>>> -- 
>>> Louis Chauvet <louis.chauvet@bootlin.com>
>>>
>> Dear Louis
>>
>> Sorry,please hold off on applying this one i found problem, and I'm 
>> working on a v2 ring now
>>
>> I will send it soon
> 
> Too late :)
> 
> The issue don't break compilation, and kms_plane was green, so that ok.
> 
> To avoid this next time, if you find a bug on patch that is already on 
> the mailing list, please inform as soon as possible.

Ho, sorry, it was reported by Sashiko, but it was not in my inbox... I 
need to remember to check the mailing list and not only my inbox...

Is it possible to configure something in sashiko to get a copy of the 
sashiko reviews when I am the maintainer?

> Just send a new series with the proper Fixes tag.
> 
> Thanks,
> Louis Chauvet

>> Thank you,
>> Oarora
> 

