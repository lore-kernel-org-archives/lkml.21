Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825186;
	b=2eg2Cr/zq/n+QtsECkQ3G06d5FIz/GO1a8eaWghCcyIhMl6pcEXT36nxw3eXwnFbZO43
	 p7d1ZwzquxEqO+U5GBPPniA5dG/i2Tts2Rq/FyvIM38IRkUFdRztTanJAQ52tEtn0ewHy
	 feJgtDIxo3XuPUJJjgO1Zcu4sWwy8CIDP2TbsUV4uEmpJV/BCjvnQMzVXvsg0MO9SThdB
	 sDw//eKbRdDzAhXDlVuce0osZ+PeS6JNkquMLOYYvGhR1ZVOQurx/txlwacUruJLgOtKG
	 DUPD37jriVlV96B/nHofYV6XYX65ySilbV1z92/mjolPQj5k/QFdbbu2LrO8Vhnokkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825186;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=bPRssOmAahdaMH72qPEc3HJaowGrjz0vo9/67e3l0T8=;
	b=Sw9uzvv2LxfQDLd+jgahepkwqwmtXVIfC2rtUThi1klubW1FjwzIhfzOJwh+XPVoCCtv
	 KL9MxxlDt8GLeShVhlmNLu+gFqm5vA6N4dGgK6FTd59Cgw3AjFyglkVU9gf+MemHFzpR0
	 baw2oxAsb0JPINjEI7BxxQSxMSenC8Ie/jFadeg8p4/HSqESflu7/PHJXFDfwPJfEdWXq
	 1xf4RxaKZCFnJaO3PKx4ueaEIl3y7uDKtzflMSYgnyz9V6fw0EtjP9xDqAiSHrfxciv+T
	 MebnbmfXzgVrOCPrbeuIcB9f8eMvWVQE3W5XXl5KAKVrdQ45IJf7F8+LRA50mGOoegw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=C92tQ95j;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63739606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63739606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=C92tQ95j
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E549A4E4192C;
	Wed,  9 Dec 2026 14:06:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B8229601DE;
	Wed,  9 Dec 2026 14:06:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4003911ED0168;
	Wed, 09 Dec 2026 15:06:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796825179; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=bPRssOmAahdaMH72qPEc3HJaowGrjz0vo9/67e3l0T8=;
	b=C92tQ95jhvciNyCP9Sfze3BJlvEU69/YOVEmYGlGuQPu63Nd7MyGf21C7aGIjUdaH8TQiY
	kwbF0RePq+3Rc4Za5T5RKOH+g94L0Z2i8SUAE80nkh+S4qam5d4gy8m3njTMfH7lEpoucH
	8hh5YdHnh7sW2QpGiJRgiI/ef+WPQcignLoNHu0+jf8dOlsu3pMxB/qXrfZRY2B5K3roCY
	+yEf5QnI+4RkEqaVVsRwJukBXYqQWtr8lu+T5zGn8qiUVZxINh4PDLbyJKJ9Y8UzxhaPcG
	mxcsWaqp6RNzn9fzzcQRJVIoA0qHTqJeEkDdhZn3NW5VEIFX9fGQhDP8RLpMpA==
Message-ID: <47278032-e4e1-49d0-b354-d6ce762aefe9@bootlin.com>
Date: Wed, 9 Dec 2026 15:06:12 +0100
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
Subject: Re: [PATCH v2 1/4] drm/vkms: Fix inverse lut naming scheme in script
To: Robert Mader <robert.mader@collabora.com>, dri-devel@lists.freedesktop.org
Cc: Pekka Paalanen <pekka.paalanen@collabora.com>,
 Harry Wentland <harry.wentland@amd.com>, Melissa Wen <mwen@igalia.com>,
 Sebastian Wick <sebastian.wick@redhat.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>,
 Leandro Ribeiro <leandro.ribeiro@collabora.com>, linux-kernel@vger.kernel.org
References: <20261204145427.221618-1-robert.mader@collabora.com>
 <20261204145427.221618-2-robert.mader@collabora.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261204145427.221618-2-robert.mader@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



Le 04/12/2026 à 15:53, Robert Mader a écrit :
> We went with in srgb_inv instead of inv_srgb in commit 3c7c3c12dfc7
> ("drm/vkms: replace uniform sRGB LUT and its inverse with optimal ones")
> thus adopt the script to reflect that.
> 
> Fixes: e64f6256cd12 ("drm/vkms: add script to create optimized LUTs for color curves")
> Signed-off-by: Robert Mader <robert.mader@collabora.com>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
