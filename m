Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824188;
	b=KuDhwVLreFuYvBHOt/8CIrTg4jEJCQ1ruYTdgxYg29xzjicIhCX14EdK9DGVsgExNJfJ
	 pClryPObR8JWCWAcoDwV/BKSbs/wmk2iOlr21TNoB1FnfQcgeSzs8V3hfl8q4yOhcdd7W
	 vPb5cGb5a4rCww30LL9TQPczDGHgQ4OEg2foUN2pxAQV67nTRB4+nog0cTGY2RW1oaekn
	 abJNQ53vAJuRQm5fWPvO4ovpcZD5hyav/U/GcRbibwQg0SXJcbEwdZAcCdtks5W7JNGN6
	 XPsgDUQ4t2LxdAIgHUBARI8l7AN9iu9JJPJzwtzpfU7l1LHDJgYlLesCyxFoAaO0Iqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824188;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=1nDpmTcYAGno1IgDZPCPj1Q6QiOjwNrqMS/9U68uc+o=;
	b=cE94tEF613Z1wI+rx3EBmBWxCfqVoLB8Un9yVTdKoaHrejHXw0xL2Nyhk9w2cQQGM+dT
	 vHueIJdv48CfpVdkcdw0uoJq+tdJdNSFN8JoKXOvo+5t/YzN+a01Lil/cUIye90zNvXu3
	 x1i3jGo2g8NQnYxNkdSvjxP9VLdWm160GvHpJDez1CLBoHSPn4kWavGVQoyCRGpBOvxQ0
	 KJOQpZv/Da+UdEuZBMFTfTiZTjr0NZG8hq2CUAQ2QzOuDMkhkwzp/yx7PDzjIa63vZpLF
	 SQH7yHQDXJKWy0xn5u63aohuln9FGjGYZ4HO4Vlx7GZlZmNqbNVaBDSokvu8QTchUmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=L7t9A1s2;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE7A606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:49:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE7A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=L7t9A1s2
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 88CA21A19E8;
	Wed,  9 Dec 2026 13:49:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5C08D601DE;
	Wed,  9 Dec 2026 13:49:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B1D1B11ED183C;
	Wed, 09 Dec 2026 14:49:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824181; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=1nDpmTcYAGno1IgDZPCPj1Q6QiOjwNrqMS/9U68uc+o=;
	b=L7t9A1s2SCBoO4JS40/tvs4y1EaomUlLx8whfkJ6ydBdaQcAZT9uUZLmzaWOMCC2NKpL7J
	3gn9V/3AD+wSLFtx3j4EB2G2b2YPK3jlKdR156tmHBr/Sq450ta84Ks8I1hi6Q9XmGLBSh
	FXQbPOG1FD9CQ15caO4dh8j1EhZZPAjFwO8j559QEgdj9yar3XqR/swOisRr5Y6ly7G7E3
	2xG7Q21i2iSFnb7PBCu1LM/J2lQH3F4x1hty8YrDQU/P0St2gDP3HS7IvWA+2ySolP1WPv
	3zXkQNJVdf51p5FCMA+4cp3nbAmzyOnpoaFFvQiCFS01gAdWClUpNp35DQmShw==
Message-ID: <46a087ee-aace-49fe-baa6-f53c6a3d7122@bootlin.com>
Date: Wed, 9 Dec 2026 14:49:37 +0100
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
 <axlY3HIZC25cC6ii@Oarora>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <axlY3HIZC25cC6ii@Oarora>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



Le 09/12/2026 à 14:37, Oarora Etimis a écrit :
> On Wed, Dec 09, 2026 at 02:28:18PM +0100, Louis Chauvet wrote:
>>
>> On Wed, 09 Dec 2026 10:07:11 +0100, Oarora Etimis wrote:
>>> drm_vblank_init() registers its drmm release before vkms_modeset_init()
>>> allocates the CRTCs, so the CRTCs are freed before the vblank timer is
>>> canceled. An in-flight commit can re-enable a CRTC after
>>> drm_atomic_helper_shutdown() and re-arm the timer; the timer callback
>>> then runs on freed memory at the final drm_dev_put().
>>>
>>> Call drm_vblank_init() after vkms_modeset_init().
>>>
>>> [...]
>>
>> Applied, thanks!
>>
>> [1/1] drm/vkms: init vblank after modeset
>>        commit: 45fbe4a3df446c5beebba91b5c4cd2c377e8c7ed
>>
>> Best regards,
>> -- 
>> Louis Chauvet <louis.chauvet@bootlin.com>
>>
> Dear Louis
> 
> Sorry,please hold off on applying this one i found problem, and I'm working on a v2 ring now
> 
> I will send it soon

Too late :)

The issue don't break compilation, and kms_plane was green, so that ok.

To avoid this next time, if you find a bug on patch that is already on 
the mailing list, please inform as soon as possible.

Just send a new series with the proper Fixes tag.

Thanks,
Louis Chauvet

> Thank you,
> Oarora

