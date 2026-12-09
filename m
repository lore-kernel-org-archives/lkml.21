Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804913;
	b=XFifcSY+T1Hdpe28wFXbD6jzZ3JCayKqzsiwSfFfjaM20ELj20tzUszCpmsfLBUKgPqp
	 J1vXoSBDGQfC2pmjLLv9pDl5OSD4g4wGWba2qdulodepThWbiY9ZUDb/lpO4zGLdRAHR4
	 7EsknZuH1823IFnwW5xPSI5ahSoAlN6u4CLm2tBh5gxuzbgF+lyCchnRUudvYbTjl/VkM
	 qJf5AeLYn40FUN/T2qpCbzkVWk6ObjQskkKUnYY2MRuje64vaReHvPwPkRM8Pyv1bkM1q
	 EMauS8Zj0uQt2eWB/GnwTeq/aOeHOoFfzeJPNFE6XceNBbiTzVi5YTzY/IRUR9p/5ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=vCXCe5dLkQYBTUd+NDA05NXKr4iU7IRED80wnsz3ga0=;
	b=dghqhU53e4oOb6FAcqaOr+GWYL6kfqaoZnn84ZNgjXYapekrYyJOstUXWGQfHmca+0T4
	 JGWQltFRj/gjV0AVA8gSEFLH+ozQ23+YsqgwtBtbkW/NXR6QIuwYKKFrDwaaaED+qPZN9
	 KBx3LI0ysz+Qd3P8MucnBLi+6IwjC0MKXv1ahc7m1AH7DDBpjNBmaHZW0iTMK/xASEtjY
	 55AIKqWr7UBVeKSFVav6ra7H3ConPVNLorFb7pmgvCuzTgrvMhcVC+j/aIXQBij0pYGRI
	 D82FqoAni7euFqpaNDdOlhmf8mWITqroWoo6kKFy+qvVMZEWsnmc200cKZwhQmgZAPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IWVTt3DL;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F67F606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F67F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IWVTt3DL
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so2114555e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796804912; x=1797409712; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vCXCe5dLkQYBTUd+NDA05NXKr4iU7IRED80wnsz3ga0=;
        b=IWVTt3DL8Uhd4F9v9RkPSp0T+JtubF2KxLXSGAO0HnIE/usherDUZiQKOoMvXJJm89
         kDhKPlWcOiDdv5tXduh6ofyMJMB8Zq9AkuOBn2L5l6dmvXjZXOxxT4Wnn/lD2/4wBVI+
         iSBLf/V+tCai2jXx5Dnh33LeZZpzLvOc4GwifCYqe5K71OZOpANeqU9B4gK/T9JCE7bJ
         Q1tydbjvEVq1xy85cO20XlV+xYkfLKtTRrR/XWCDOeygWldJ5Gluaizwdz2TFKwHAXap
         593eIlDiSVEmON1h0HpH2jOh+UINzdYgzPd2Ddj4XP+GiFvNwYo6I8RztX32OIU7ncUh
         SnTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804912; x=1797409712;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCXCe5dLkQYBTUd+NDA05NXKr4iU7IRED80wnsz3ga0=;
        b=XbO7bvFwjXPCSqvAxSUPXH4HCoHZjGFNl9h19fr8+ZeBPOpJS82+uc5j06TL5Hz1X/
         FQLi+LrZRdCv2c8Z7F4hwmuas07gcUufwrR3hSniD3HlnTPaWey49PZgqGVgxjlbcVfg
         TleZ9iffX7paiq+bKsvw17z6soxd4GkFELaqQ/W+U7M/N2GLDhxPj7dp3d+wNxwW4yKO
         ctqJ3mC40s1GABn/Y95zEuKVi4UPfMIOumALJzgzqVPhW/jk6n6mXYyMj4WslViOOCPk
         hu0o4qjq5waGjHluH+e9paVMwTULXD8p+vZ8ty1X8d36YudNGXJiTHy6yfgUr7C/9ZpN
         tkgg==
X-Forwarded-Encrypted: i=1; AL+hErGiBXyrfYPql0OSYqcjtR5zKdVxSjRVZ+zMDfvYsRd9Lz86dmuyeSzsaU/Pr02oglgzMBQRKVyJGPwoFfw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8l/vs4HImdkshMUwU8yr4UXypcUq0VZOPdhIYJYL+vfcEUc+hP
	+MU6TIwsrMpWJuIb/zCO2rptQMZ9DGgFTf4sKm06TUtnezjnp8Z4CwF1jkCooUuX/pLmfWFOqMG
	azAYS
X-Gm-Gg: AZFdTZf86Z8xn8FPDhBbf+InUcV+lc75hMcUnPuBdyWdzJR+BRHzn3lItf9KBWRHTWf
	5xtfNDLCMSM06Z7yaWSTrPq/pSytuARddIWFtXqhfYBFyP/ZzfsBioSZKDXmZA+fMtzA6BS+TT3
	TRe1O22OPuO6b098wC9AYpT3qwGGIcc9dqeZfZ8IxbGiON1dPmFJIDWd1s/OQZuTB5MvUDVghLj
	FEsJvQ6ZDQAua5cixmSPz1rxEob2mIA2TIIl/QVJcrxtbfbmI9aT4jbP2wXKXX2IXw+XrsdNfeP
	cURD5puJDNI0d8CeLmgVUCzdTPs3LB8GlsG2JdmH7tCYvMAnfeDis5scIIGEUpJt8ZejqgTlPPZ
	jrGdxAqvxThEwocy7vxlLPvee7yoztNLhav1Gywfbvh0z09a0sUQx3c8aS0N0HQ/WC+NBSqBSNN
	o4szOO9pGwl9qWuefSXSTNlW66AIfHAjNHr2XcS3OvI4LMHqlTMT09TiOE5/1IPf2Yd01GXkLtZ
	t/XbI+/AqBhf6t51yvgHo7DXeHYGcAYPuLtnw3f2ASQKnalkDonjTuZInVWJghxniKEs/c6gw2y
	aT0A3ji6TwXywwjhKk7zKXKwoV2LWkn9S0MRvopDx+3NXznJ4fM=
X-Received: by 2002:a05:600c:3489:b0:4bb:d8f0:2088 with SMTP id 5b1f17b1804b1-4bc0ecc4d19mr35575425e9.4.1796804911512;
        Wed, 09 Dec 2026 00:28:31 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed6441esm20044785e9.0.2026.12.09.00.28.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:28:30 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Zinan Zhou <zinan@mieulab.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260718090710.70534-1-zinan@mieulab.com>
References: <20260718090710.70534-1-zinan@mieulab.com>
Subject: Re: [PATCH] drm/meson: constrain the DW-HDMI regmap range
Message-Id: <179680491056.738493.7254228410067024072.b4-ty@b4>
Date: Wed, 09 Dec 2026 09:28:30 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

Hi,

On Sat, 18 Jul 2026 18:07:10 +0900, Zinan Zhou wrote:
> The DesignWare HDMI regmap declares 0x10000 as its inclusive maximum
> register. A regmap traversal can consequently read one byte past the
> directly mapped G12A 64 KiB resource. It also treats the Meson TOP window
> from offset 0x8000 as DWC registers. On the older indirect interface, the
> address is truncated to 16 bits and aliases register zero.
> 
> Limit the regmap to 0x7e12, the last register defined by the supported
> Synopsys HDMI controller. This also keeps register iteration below the
> Meson TOP register window at offset 0x8000.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-fixes)

[1/1] drm/meson: constrain the DW-HDMI regmap range
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/8ae1fdeacbe4c5b690e0bd4eba43003bd18f6079

-- 
Neil

