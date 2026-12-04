Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382409;
	b=Gh0fVlKQnze9ZuCi+2Ic3e6+f21jLVM/voNkwqJwJVDw/KWvROH5iux3uzFMXbMLKHh/
	 BJcrw6vYM57+E8nj2Iu6+kTyVHtrsNk+C8JX1TyMrQLC2t0Q9Ry/HUQLqWleTqRJskT4i
	 vARUEsk7Vb40GcEjj5EUnnH3wGeIXFGntpUqDEFcMWzrBqPcwBeaS/g3QrrHV/D6kJc0P
	 ALGb1+sFGdh2her1YtiSM/JFKjnrNF/YKmJecz6MrXNNb5nIScGqQObKqSpk9tNImLwmo
	 k5u7fXDy+GskiKUNof/go5YMaggp7k0OOpo+bFfroc0sx91yCRCkLCQwAt9tNoJAgZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Operating-System;
	bh=LptF2zRIMXCWARwqLJ+dMsvgyegQ8Kk6hjrtcK1dfU4=;
	b=zyUSsufsuKJJYI1BjtMujy+dMG3y2hj7igXGSyYC1Aux9LtFzzzdYv8BnmECwMZSsR2B
	 p2xpc8MoUYaUJiUilyQBz1dtW/x6qRKx23h36maye74baCSJ3NWEKLo8nQshTQKHkdsDF
	 kgBLg83B0D4RKg/TZmdDpKNm5LS9pl1ScIhrLuIBKYjOEyeP4Vt3t3ltYORhk8qJLFX0v
	 zBVfEPsA1T5dbKwWRCVuTJwDxfijkCxqJKKZCTz26wUiwCJ6WdeU4sKl/FCvEccifx080
	 IoLdWqM6aD2tDVoi82UB4ZGCK01Zn2EFiQzFLO/Noo1qo/6iZPoXC31fFmQVRdXwp7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffwll.ch;
	spf=none smtp.mailfrom=ffwll.ch;
	dkim=pass header.d=ffwll.ch header.i=@ffwll.ch header.a=rsa-sha256 header.s=google header.b=N61VFf2s;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC3C606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCC3C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffwll.ch
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=ffwll.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ffwll.ch header.i=@ffwll.ch header.a=rsa-sha256 header.s=google header.b=N61VFf2s
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so698326f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffwll.ch; s=google; t=1796382407; x=1796987207; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LptF2zRIMXCWARwqLJ+dMsvgyegQ8Kk6hjrtcK1dfU4=;
        b=N61VFf2s/tkF/sDKI8OvADHvV+ZVZtgSSfUR31E8zgxA7lRQW5gti85OLmeNF1mGP3
         8ar2vWucbI4V1CGTyMRDatKKvwBTyCXqk9Gy//5194K9JL8E9b6e3NxZPiHigPHCiAf1
         O/YdzG546/gRbEE7mj7UIewj4Xok6ZAnwB3hY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382407; x=1796987207;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LptF2zRIMXCWARwqLJ+dMsvgyegQ8Kk6hjrtcK1dfU4=;
        b=IcAXhGCU+rY2TYfOQ6L6iDpgcjNCyKVzFeVdMTvpMbRF0fENWAPFbYra4wgI72kYOe
         2ns2pDtFJ0vBuGrfBLMt4WvwiMIBoYQgGVo18zT9RgJ7sz/xK9MBa80lEX5TOD0XPTFx
         llzeJ3hqcLKXR9wfO/GzhGsfYEJ/LGghxFVE5Lg01vaqoXrN7PXlpRYvEjvBMHwWh5dd
         nykONUjxfiJD0We+IUsOhhtXy2SwGIKh/jLJVbxbVgPZbxueU1CPhsnlr8WKCf3WqvrY
         xw/2umeFfEQODfx0LSKhyjT8VlfQ2lQQgXnjjCtcI+PImhqDpDEIjzc2cDPWrh0ozEtw
         xAlA==
X-Forwarded-Encrypted: i=1; AL+hErG73sUBzdLP2/qZo2U75IqLKRu/3ma1xR1Xei8+BaLN1cAyHlhV9OaT7AP2APj8LNq5upvwiJGdcFYQHUo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7F7MawTP77Bs1eHNjwWyJv7Y+MwQHjKV4txnuxC7xLRCvZ4lj
	Ek5LIF78tFpUrTm9/tb46/KixsRiaVdnuFY7lV0+entzLFf/awKOTWFNdQ7ChhyZp6U=
X-Gm-Gg: AZFdTZff1MJDAwmmtikXbq92ziqx1xgDl8w2Opn4cEYKyVcdWG9/urdb5HnQue/6hV4
	vZ98p0FRj1GuRnZ5CiUHpD6ModdFLO44p4W4+d6XLRkrOM+5ct9avaxyaOjozpK4m1JjvD7Mc1j
	IQIyD5bdrHXrRawKYnKF0TUqU4v5E4ri04/2oSOYKkYpjMlSsgKfubSrCAuTtVX3lQ2tZDKw0WS
	YsYI2PUbR5g8BCwzb7PiGjNMJ+Tas5Rmwp+04cbcd8ju49Ic8S/3N4klllJGPaEcC8nvPrnUhov
	WN2BZRmXuUz0bDa+q3EwRc5GbDWyTljgKMYB/qx3Q3IohQpsqbgb74YWaTE4ofcYjDx2Mb4LN+k
	c2E8J+Y5RTs7Owip+/OOgGxmpQNWkjKOAODkj8rtbqMEhkF2HSf1HjPKv6R0ecE5K6R+QXdYoMa
	ciVHpYQqRO5NChoEviA1/b/6E0LqlUbgLHvnlMVL/vUNJpnDpQzO+NcCRBnVHyn2hNO5Iftzr06
	FJm00T13aVcutYnN63sjwWhv1RWKFUiyYn+B3Y5N6G3oJO+pu2yvMRHT8oan+LDOxqc5fKmOt0T
	QQPAfO6m5GPsHUrAe/2CGCdx4mtN7aEuHc22Z70=
X-Received: by 2002:a05:600c:470a:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bbeb603179mr33919285e9.0.1796382407177;
        Fri, 04 Dec 2026 03:06:47 -0800 (PST)
Received: from phenom.ffwll.local ([2a02:168:57f4:0:5485:d4b2:c087:b497])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea29f9fesm43087835e9.10.2026.12.04.03.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:06:46 -0800 (PST)
Date: Fri, 4 Dec 2026 12:06:44 +0100
From: Simona Vetter <simona.vetter@ffwll.ch>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
	Dave Airlie <airlied@redhat.com>,
	Simona Vetter <simona.vetter@ffwll.ch>
Subject: Re: [PATCH 2/2] CREDITS: Add Jani Nikula
Message-ID: <axKexJFvaK6OG7Zl@phenom.ffwll.local>
Mail-Followup-To: Jani Nikula <jani.nikula@intel.com>,
	intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
	Dave Airlie <airlied@redhat.com>
References: <20261203204011.28738-1-jani.nikula@intel.com>
 <20261203204011.28738-2-jani.nikula@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203204011.28738-2-jani.nikula@intel.com>
X-Operating-System: Linux phenom 7.3.3+deb14-amd64 

On Thu, Dec 03, 2026 at 10:40:11PM +0200, Jani Nikula wrote:
> As I move on from drm/i915 and Intel display maintainership, it's a good
> time to add myself to CREDITS.
> 
> Cc: Dave Airlie <airlied@redhat.com>
> Cc: Simona Vetter <simona.vetter@ffwll.ch>
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>

Acked-by: Simona Vetter <simona.vetter@ffwll.ch>

Thanks a lot for all the work and care you poured into this, really
appreciated working together with you over the past more than a decade!

And all the best for your next endeavour, wherever that may lead you!

Cheers, Sima

> ---
>  CREDITS | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/CREDITS b/CREDITS
> index 226a71e45edc..dd5a1028cda8 100644
> --- a/CREDITS
> +++ b/CREDITS
> @@ -3087,6 +3087,13 @@ S: 2364 Old Trail Drive
>  S: Reston, Virginia 20191
>  S: USA
>  
> +N: Jani Nikula
> +E: jani@nikula.dev
> +D: The drm/i915 driver, DRM subsystem, Sphinx-based documentation system
> +D: drm/i915 and Intel display maintainer 2014-2026
> +D: drm-misc maintainer 2016-2017
> +S: Finland
> +
>  N: Sekhar Nori
>  E: nori.sekhar@gmail.com
>  D: Maintainer of Texas Instruments DaVinci machine support, contributor
> -- 
> 2.47.3
> 

-- 
Simona Vetter
Software Engineer
http://blog.ffwll.ch
