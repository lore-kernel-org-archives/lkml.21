Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782966;
	b=0rH5P/WxnfjrzEDJVKuZoe1nsucqxcDHqeEhKirwxTHq3EIosD2uOuzZgphHSdAjFJ00
	 R/u5MIpw/qjeBjQ/5rxI/rA3SwhgNt2S2BynO1LUSQaWXPV5DzmfdtPdLxK1EKSoW83S5
	 I61bp5uCfkqa/IKzStFvS/FyJcNqCWlCakYVKmiitCFVDMu+Z5UE2Y74/bs9MliwKawpk
	 LbvBdfa58UlD5Wz4BA1+iQIyxKwq4Z0W3QX4avQ369rhXWv/BkNOFz3xpXk8fE9y8chPa
	 J6mRG9Qyb53jgz11fZfwiN8i5QybZz34zYs6BGtv8iBQBJZJ87uWcdRKXn4tejs/xjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=+pzN2Yk/KdOexwmNjgbKvLKipUhXJ3fMehAaRgiPn/A=;
	b=3QDdeb/WvNLZLFqRpKQzlJoArhnAwg05A+odEE6t2ec5RXstHPaGyr7Pg1Ojovfgc7wB
	 JzO0OaN4W65Tp7IErL+gK3eVJOfrQichWU8UCPP6y+AgddIHglhYxcIHOOadasZO+00qo
	 FOo8dukseJM3VEMO9eVByDXzf+d4jNd3xvddUATVHrXov1VOlPpQa4NC0fhJpbl8VMJDt
	 1lnwI/FfeNDAFt0mKfGkuBpPcVjooEtGO00oxZsjVSkMiUX9qW9kSdTQ8SAPObkq3Y/Jy
	 QI6nWzrPh1sVBzRNcWB5lciOjKeNtRThyUyqjBFa+hdsf39iDy/0ayzbwEsKhAJxg0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLEeUgXy;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1709606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 05:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1709606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLEeUgXy
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so76989695e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 21:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798782964; x=1799387764; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+pzN2Yk/KdOexwmNjgbKvLKipUhXJ3fMehAaRgiPn/A=;
        b=SLEeUgXyOyrxlavhFW1kTZ6lpYaHlRf8lnN6YMGYB/UIntXrUZk0nFA5Akba+7QhcZ
         xAwpjS6j/jA9+UiBggrffOSyNml0q3FSYCgQJZKBclcBS/nVrbhFnuD6cUCDZTKnUjju
         oi8z+NIkdZsvL3EkCNQwJduev7DB1JD4pB9gmNtAMQT2v4JLKgXewaDT0ObPHZXMjWWC
         VnWM82XIhkXLNJzfUXHwYTZq8gGSvG4gVLoPwwziWDQsv6YSl4As5jggL2OLmHdTRX+L
         d3Dni5vQa+qzmDZPutCtJ7htoWkvx1eLDZ+J2x89hEDke/Yk33pi/uUf01MzyjVXtz5X
         9n6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782964; x=1799387764;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+pzN2Yk/KdOexwmNjgbKvLKipUhXJ3fMehAaRgiPn/A=;
        b=ufv3wlM5pzBYNXZQHaPK5vaU84ltibniVgPtbWRMDHntOKqOdbqHQqXaHN4vo9TQAr
         GfDnzPbwT2camFedoPGNC61/Pr8nm9gAq0g46wNXcTYHvuSMCm0mq5BLXZvMPysr5vkO
         6AiZ2pM85F5lZUVM6+mIPHhlTrLRkUXtnpLNLOnW6BEFuT8ZAUzhVx43rZ8WvvLSRKEf
         dars0VVPEnfndzniu5Ye1D6S1Crj9mxGBFr48fMJGjzcdplMkZO7K1ydMcPBJQ/mcb27
         4+eluxByyc61zkUBcTXwN1Kf3Oe3/VsbZSalNg+wlZaRWXMFt4Cnhbsu9o2SXXD7+nFL
         kWQQ==
X-Forwarded-Encrypted: i=1; AL+hErGuX5OnbIO44V4iUvs8ORmyc8zu1uDyPBj2iNBzTVZLzfXtelUIaqV8rO+8jkvCYXLwJcsV/tFB52wnYT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZF+2/Eru1Bjwrkl2wFza+4W9y1OjTy3No/b9rYpoqS0yiEuF/
	zVp2XUdmJkoc8C8S2kFxT/2D4w93lkBorA7UkBxgThJAlFzlt0Ndj3Mz
X-Gm-Gg: AZFdTZdC8wyrUKV8j2q9DDIbSEIfJdJoW8pFiqGR0TORfU8zcDjH7EaPymeTMmhcYBN
	UvX5eyrECGtdAIK31nDP6Mtne4vSJnvkZOJRg/WDJrjSY1bG5Q6n/5s9d/kjIF7JV84VhFsDlK/
	ixsWoTivQtiFWwoXY9MPw6tsFlac+Q/nx7Jp3+tNQwZbNA8Xs0J7wCPtyazC6pBeTDPQvWG7Eex
	ZbQyP2XSyYLAGe5LAm0CeyudQJYJXBeeBLW+55OCbqdZRz8ZR45zxC6twPReD6O3hK0PEehFiR0
	IF8XTW2PRRlhQp70A/i2hF5VgnMyvHC1uKj/lyBaOOaLVV3prQQr0V95XO6SwgFAmv7Veq4s/p1
	MluoelGZNWff1goLah26HM0qHAjBClLctVEB6xEwRi8XnR7lGem5MabRyy+k9O0OUF2P/W0Qh3Z
	JP67DybfFHlxZjNGM2lbgCdCG8iKyh5yk3JHVs3/mLur4tViIrGMLRq2TgGpCRlPIeewqI/Pb2Z
	y7PMFV7NLeG0deWCC+dwQzC2nBHj5f7ht7a43V8noE/EmUZsZR0MK0YO/XyB9wvaPTisA0AwzP+
	JugulYovAC0ZIfggt+gW3PKmPR7MC/3r1VTGVRXd7A7uqN32PJhO
X-Received: by 2002:a05:600c:354a:b0:4bf:3357:2f1b with SMTP id 5b1f17b1804b1-4bf335732f7mr271581835e9.22.1798782964160;
        Thu, 31 Dec 2026 21:56:04 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm1072876295e9.13.2026.12.31.21.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:56:02 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Aleksei Riapolov <tsbol@icloud.com>
Cc: Dave Stevenson <dave.stevenson@raspberrypi.com>,
	=?utf-8?B?TWHDrXJh?= Canal <mcanal@igalia.com>,
	Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Iago Toral Quiroga <itoral@igalia.com>,
	Eric Anholt <eric@anholt.net>,
	=?utf-8?B?QW5kcsOp?= Almeida <andrealmeid@igalia.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Simon Ser <contact@emersion.fr>,
	Mario Kleiner <mario.kleiner.de@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/5] drm/vc4: Fix async page flip lifetime and validation
Date: Fri,  1 Jan 2027 06:55:52 +0100
Message-ID: <azc8lY2yEkpZkYaa@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231224332.55844-1-tsbol@icloud.com>
References: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com> <20261231224332.55844-1-tsbol@icloud.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit


Greetings Aleksei,

On Fri, Jan 01, 2027 at 02:43:32AM +0400, Aleksei Riapolov wrote:
> Hi,
> 
> two async page flips crash the kernel in vc4 on BCM2712, with and without
> this series.
> 
> 1. Atomic async flip of an overlay that is off. The ioctl calls
>    atomic_async_check() before atomic_check(), so patch 4 comes too late.
>    vc6_plane_mode_set() then reads state->fb->format with fb == NULL.
> 
>      NULL pointer dereference at virtual address 0000000000000048
>      pc : vc6_plane_mode_set+0x5c/0xbb0 [vc4]
>      lr : vc4_plane_atomic_async_check+0x48/0x168 [vc4]
>

For the atomic async check, sending it as its own patch might be nicer
for you — it's a separate pre-existing vc4 issue, and that keeps
authorship and merging clean.

> 2. Legacy async flip after two atomic commits with the primary plane off
>    screen (crtc_x >= hdisplay). dlist_count is 0, so duplicate_state()
>    sets dlist to ZERO_SIZE_PTR, and vc4_plane_async_set_fb() reads it.
>    The check in patch 2 does not look at visibility.
> 
>      NULL pointer dereference at virtual address 0000000000000024
>      pc : vc4_plane_async_set_fb+0xb0/0x160 [vc4]
> 
> Proposed fix:
> 
>   vc4_plane_atomic_async_check(), before the mode_set call:
> 	if (!new_plane_state->fb)
> 		return -EINVAL;
> 
>   vc4_async_page_flip_common(), at the start:
> 	if (!vc4_plane_dlist_size(plane->state))
> 		return -EINVAL;
>

I can fold the legacy async check into Patch 2, but then you'd only get a
Reported-by there. Are you sure you want me to include it? Or would you
rather send it yourself? Either way is totally fine!

> Tested on a Raspberry Pi 5 (BCM2712 D0) with rpi-7.4.y at 3e8f79254681
> (7.4.0), stock and with this series applied (patch 3 is already there,
> patch 4 needed a small manual rebase). Both crashes reproduce in both
> cases. With the fix on top, both requests return -EINVAL, and legacy
> async flips of a visible primary plane still work. Mainline has the same
> code, but I have not run it.
> 
> Could you add the two checks to the next version? I can also send them
> as a separate patch, and share the reproducer.
> 
> Regards,
> Aleksei Riapolov

Thanks,
Oarora
