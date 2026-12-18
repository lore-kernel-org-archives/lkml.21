Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621503;
	b=WJ5Sejq4CYbfWXsKGqy88h3HEKnP+jT5grorLc1vcXfnzld/mS53Ak0ldoE3gyZi7my1
	 ucm8Rg/7KCPZWkmLFlf0+uri36XKF5NncCD4FQwFRN4mXbv4aJOhN4p39tkEO5clapzKp
	 uU3UBLXCvPQhFwws+eAKyDxJIsZILfH9582Wr8gKPL/6f7mID78FrmSvvYXWZv2c+5H5m
	 Z+O9THtmHTLrgmISg+i27gz60xrpTtj9I6azcR9MMOEflGHIURycPQuYaUVzSE7uvubdd
	 KWuOwdchRRRidzQ6CcbzS+xXB1Ixgqb+Dbib9UXK+cixhNZKMu6H/KeHLA6yMrTansg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jKRhA2gYE14GTaurypkFG6uTmEGIrY5FAMPHkG8kCXA=;
	b=3dttnnhZU+JVnJQwQgIoFrt/rn+QN6udKrpnABKMIPFLZqov7LtYcdmxyeYKfjy5eUKb
	 6ij5IC/Qw6AB1LrHUMUl+zcfvdUZIeoRpvbekLkWTzU0od4FGFSsIzyR/ZX7SAlQr7xqe
	 eIa+uR0ZpwlaYyKyaJt3y/1I1wVyMjOlKuxDGUNunHl79elVIcspeaKSCVHCMkgf9f2yq
	 FqQrtG+hyG7ZU/ntuPHdJOST/tWI3t+oV3ME90ZYVlol5Sf3BCvYIpX5n7WgXk/R9VNmU
	 zMvAswoNYojSHg9kd+PpceN/EYhQSu+BHuK1p3nTuskJ3GsksomQYxL/GVNBkc8+kaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cg5fz5Gk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71393606A336
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71393606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cg5fz5Gk
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5604077255bso25643051cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:18:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621502; cv=none;
        d=google.com; s=arc-20260327;
        b=Vq6r+rY7I92UN1bMTJ97ncvmkSjSADqV1AKxDp7wep+UmHgnbNBm4BtwHibBYKUuXj
         3pRFmDbezdyj5TGj5bF+BFN8yc0wHWX22718SqACmm+N/5JaqfKRaFJ0oQAfyaiZYNl3
         f4Xs2x/qxwSp5SK3lJj6SF1CRgiejhiKianiLEowaZ9aaSDI4y4lZczMUPULK4UvbwDx
         yvDa7aeqNjUlp5xXrEgzvRh/MXj/grKqEibvZTHa7d3GNRGHcerYsHzHbkHLji5f4/xI
         mEdbx1l75CpqfT+lYQAZslHSXz3uslcV5nMnWMnYP0QZpuZMLrJZdNkGaC9dqxZzh6cD
         qD0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=jKRhA2gYE14GTaurypkFG6uTmEGIrY5FAMPHkG8kCXA=;
        fh=WWZmT3uUWNk4v0XVPWDu2kOhFxTA9O7vzi1XTk5PfVA=;
        b=dgXdp9fxBGiq9LwyFxYfaVxXtq5uKiIjjVjqemN7RyBrtMUdhzk3p/LuSrbCbg6zSy
         bUOpzWQOhRKpv6MZ4scaGeQnvC8/lwlwmX06f0e+PwJGk9gC5BL65K6aWJH434/BeVx/
         b6+GAX3NwbVcG1hR1VO8KwJjDh3vquIg/Rs6YaGtjKPlRZ6U5E83YNmqZ4TJKU1/IQ35
         WswN9bWW/7HIIBirvVNXwI9ufRiqpD6oqFtWAI3fdTNK/ZLtfiGra4nOUPuppQeIrHVl
         v1KCuIcq4LZp2XFcDxFCOJ2li3iy4Od+67n4OHDcp/X73/i2zVdZKdyuH4pCoL6ap/YM
         lZ3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621502; x=1798226302; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jKRhA2gYE14GTaurypkFG6uTmEGIrY5FAMPHkG8kCXA=;
        b=Cg5fz5GkUx/ybBGV66eJ5VReIMRuEojPWHu2uiSAT2/7MQhClF/wuSs9Te/TARG1td
         8IiEayonSu7lRmBrXE5jQOzM1+b1/74jV06CZZ5BXwkV+CrsL1RmRFolA00eVCQlq7vv
         bA6iPBdcg0Bn5KnKJqYOpe1/V9GHUJt76/e51Is1LMecLTq/ut9cpmWdAHfyPl5Bp67C
         2MP0wGEaGHxyN41pe/Uo0oH/VBtMDeJLkMR+jetNu9cWpbpeKxJri9x6dGqh6wvfOred
         S1ib7iAQgH6PuSrb13NCdNgqazCjSzGWMmSmeJQwhZssStgTaDSkDd7rysV9ShWgxL9r
         O3gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621502; x=1798226302;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jKRhA2gYE14GTaurypkFG6uTmEGIrY5FAMPHkG8kCXA=;
        b=r0NxnRk7oWO1IWvlbYoQjXDtIdzbFTpfuV1+JCEnSQpKLCGQAdVjGP4/Y4ztH2pJ1Q
         tJbhW9sXTbct3gyyQRV+cIYb8KcLatdrYbRjeCBMmakpnFDKdFd7MHbaRutalmUzPQ0L
         nzhHdeQ6NIRdN+KdWKRCERlkRKSoRYhYTFREsAIokcSHFFgeH9Z12Wmzr/5hQBqIX8jb
         31GaB/vpR+/vp/JJbiHl/sw/9sTe5YjQ8gvnu7yHYe7e2TC/H7EDH2CZ8gQuIPtwJUNP
         wwEaL18NHZ7MtYkzX4TqLWv/jsdSqkWf83RzLafe07Jtncx5RXiSmqdawoUXsdS2UHYD
         nKSQ==
X-Forwarded-Encrypted: i=1; AL+hErH1vMb0Iq9nzIxeSEpCiOdCuSdKU4UTHLzo0KVez4Kml6y9ik4JiZZeUK29d82EeoBi2uSbtfMgnf24aeg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7EioZCE9s1AnU8Uwiob7ZoiKRzcYRFsVKDMXOq5uYaTScvrlB
	ZLsQUouRDa1tgSD+ROIa1Njxwzdlkn/pnYblZMkUFs1hcFEWfHGwIsndytBA5PGjpSWtJ2n26d5
	8K6XPI/tR2xyZo0o9u2kE0QLFM3cTTSQuuKC1SsRR
X-Gm-Gg: AZFdTZcbYnpNpDr7PyzXDHr/6+CqDl7/1SNBTMdWXlSoylPv5QYqtlAd6LvLVB7rgF7
	GXVemZhLG0KQ8mVi/DPtTNq8oPQOnDOtHj0U2Iqys4NtfA9TrdpbBVU7r8W+MWlyXJ64HKC6L1j
	RNDk/4f8i19DxiJi/OvC1jVJaM1DrJvnpTMLMKMmdp7qL/1xmW8Xem5OjCCw/XxgopWTnMnhWKN
	pCE0k4pCqUwhY6rJK3uZUFjs1+38I4llxS5f5HkgiUbHyI5SByoxy8eUbrY6kQd3D8uXZleaPbJ
	xkPyV7rYsZrVO5MddW1EVVvnmjJHbMGDHCIqBd5d4m/H4Ud2zWMZdChW9t+P6fLpwQjMCyTADc8
	PX/dpyB+pytUUPfrlYr8qVFDRCmTLS75a29jKDj04fiJ6uVEC+JtpuEiQgyHSnG4DaemjemZCXF
	sZznjvggHsHneeBX5lzlSQR75M/HX1vLY=
X-Received: by 2002:a05:622b:3c3:b0:55c:d707:5994 with SMTP id
 d75a77b69052e-56050ac9dbbmr94202481cf.32.1797621501821; Fri, 18 Dec 2026
 11:18:21 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:21 -0800
In-Reply-To: <20261218-vkms-all-config-v8-32-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-32-009c1c59b71a@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:21 -0800
X-Gm-Features: Aa3M54qcBf09-pK5BWugPOVrMcEm7Im0kmrdW8VXL9x_4Y2i7B3bfa_a4tRtTZQ
Message-ID: <CAC0gqY57wkTsLpJSBY1s0oEq-5xJnw_3dmbKR=mjZgStTvKjpQ@mail.gmail.com>
Subject: Re: [PATCH v8 32/42] drm/connector: Expose DRM_MODE_*_COLORSPACES
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>, 
	=?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:21 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> To validate vkms configuration without duplication, expose list of supported colorspace for HDMI and DP.

The code change itself looks clean and matches the sets already in
drm_connector.c.

Nit: the commit message line is over 75 characters (checkpatch warning).
Once wrapped, feel free to add my Reviewed-by.

Thanks,
Mark
