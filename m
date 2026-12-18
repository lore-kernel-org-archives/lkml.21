Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621385;
	b=LYsthz0ZLyG6quGnhDpJqyOBLDOm6UMcDcgpX2kcJKTaTZOGSqIzxvCjgdKhT8nDDiFE
	 vuGQnw/DKomvyIUIDUW1LK4Vs+7YGkqTa+tv9OCnljgw6JUAjVfUQuWmRwrr9CAeDa3Jj
	 LHEDDqORznZyIivzDcoI99bPoUZVfiYEO8xlqpuKCQ3F3R0M1LTAZcdDcgglSeqTAf/LT
	 tI/J+2IJ3QKHrdncvYoaL/fKRRUZ7KNyI8E0TBouiBbdtjYc3OpQKbexw3sSGv2lsPQGX
	 4E+z/cC3KZWQb99JENTmJxnywc1JhLDJFeNJ51WzOXkrE1YbIYh3vKAgwNepWR4KU1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1gsASkdQs6AD7Jpa2mmscL3lXXRTMY6P66KaBEX7424=;
	b=qacbyRwClKPFP7GQfLelN5wWLm0YRAqNXySi8jaSiFT/ieP8S4bMbbNqilM8lgmEjgm5
	 Kcu1x+u6mKLH/c1PC/4+HMMpj2942VSjoROgXho820wtAXy5jcK4w4ZWT54OhVII0TzFN
	 oVQHl4sfwiF/LzirKbSrtnSPOYww726oOFMBGX7SkLM2+3KcSBk3awDzhxIv6nIkMRaNi
	 yKYqX8KOZOudSYBTJIv2PIS+lkV999kj3b1ZZljeYz59gbdqV/oPQR7ZtelmvBIOz7WAi
	 AAwsExUntkwsAF5uStMu7kcji4ZNVJdFshJKE5i2PvgPWAA16ST6M7OKa/E8PfJkJgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KK1lbsh6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DCC606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43DCC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KK1lbsh6
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55e6cf94434so23297761cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:16:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621384; cv=none;
        d=google.com; s=arc-20260327;
        b=kUaaNgl50u3Sn3QsgvLYGLOPrR8OPXCXIkqTJ6oQ0rTvoP/4m1DUztco6xxSz574xE
         PMJ9f8HqaYyvRNvwtOAk92uSOT/2/r8oXBYf4jxUnlCVX9cziVBgswlR3N6perNcjwwG
         W3g1e+Ldw5SKCsINTR+Pr4rP6xxfQnFF5Oil5vOqGZOSUMVqZ8ku68tPLBhal6tnIULh
         WV+F36juJdUKgTi1zGRRij9oX3UVmfhtmGXDY0zElM16R+Xij/uLBKtMa0Z+EpubyaDe
         brfVqvPVb0nHo00NWfMvAbQFdQQNzc/O5r8SPGB2XTWWLXpLzuywDC5VLzNlotyDSjDc
         pNFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=1gsASkdQs6AD7Jpa2mmscL3lXXRTMY6P66KaBEX7424=;
        fh=0kEK8vxShq3JWernornKgsAyTFVrkukI6UA4hdU5Ocw=;
        b=kYwEoaq12LR+e3UuSvzan/knqKfAQ0/jCnjKHkf+RaAOCG6ax0I8KRkCqcYy/mSeyk
         sWcQLA3D+SwiF3ehQunHw5oSqhncCi1vQrCk8ZibBvLqY+QAwQIY+T6mJjW81mUchWsM
         MB+lpq8cCSfNv+3+oFlJvZqGkrGg8DF0dKjcRoZU1xuff0RiAEsRh94eVlSLhwBG/FLu
         WcQ8JudvuMDwzA+5hyKaRxGarjPVS2wTZpoH/h/5BTSBjpOqKaT5zRqlCuMExvKbO8Ff
         1B1asySvxzV8KMxKP6u7U0DDeFMMWhR4zWThtoi25s5oqO75uYARN/aCe59KNRvzqTW/
         l5Mw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621384; x=1798226184; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1gsASkdQs6AD7Jpa2mmscL3lXXRTMY6P66KaBEX7424=;
        b=KK1lbsh6ntzwJU8gd71H5kkavqBhpPkhDxYPH+7LDbzoK++jPsNkKIQ3brdj8RXTMG
         UgVrUcGfuyElcxKsIUhjuL3pwL8VBmBnq9hqQg9uzyGk+2gBYZs4TqSHmaY2/of9sjUL
         XBv9fGmAcoT99hUjAFpt7TVNjBZ9aJL43Ft9SlpcxWVtKt9B/xSTTc4KVpDBjzLslKi3
         1TB6kS8TyWXBGBlEwtiU+A324BHMA6jIX9d0GlKN3Ll2IT29A378dIq5kngu9hBJ4qjt
         gyvlPAHleA48yikZmJ8aL8BTRF8S0yE/8Qg+Snuf0yaskHUPhbcs6hzWvs8hYKEdL7nO
         s7Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621384; x=1798226184;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1gsASkdQs6AD7Jpa2mmscL3lXXRTMY6P66KaBEX7424=;
        b=bZV53zDsXX99fPh0X4OtnWzGbqNNXfl/ItQ905bbkon8gQcScdB+xCW6SfFaa0x1Ei
         zYZAW17LG/jZ3xUf1mfnJUMS1A3qo/BLdqtehav8HIF8U2/yhH7ecF47FGNvHTdg6ISS
         D/HJoQUCqG5UMiz8cxoSM8r97KrYu0vJErHZRsaB6B4S+3akooro5NjZnu5fGpBCBLTu
         q2/Ed47+7pTachNqJWy2m9R+ZXxw9iK7XTf1H8v2csgA5PX5+Y0TEzA5+XfLAS3kpiaz
         N572cMjTA9LLh9ieo3mBnKp+L4kV8/OnWms2/PVcfvIor2m4SO66Fy6490D3lmDx7O2a
         R8Ww==
X-Forwarded-Encrypted: i=1; AL+hErEGd2groa+WzbWSbPZ4uDwJ8tWuiBGGIo1D7chaHnPUV777cXyJpO4iNUW3PfQaJUBwEnr2H5Hn4yKr1BU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZrJqtOeuCd6oTqmLeiZMIQXXjufe3nMTdUnmFcvOidTxz5jSw
	Ez6M0RFqTuHV7uoRk/qLg+AFNtNQpEg4wrNhHlPquddl4gXCw8uO6whFQhgFwJ/KBJHfnQ8GNnW
	KIrYKbolsAhnXUx9F23B/jDTjSLA9hL0fogRFL0rr
X-Gm-Gg: AZFdTZdQ3dkeSncyPB5gzgOXzYxfTz7bBF56/VVQRJibK8HVDNQRdvDYrwEIQYEb+Y+
	8jWbFk2/adM1atC2Xu7Xz+TDnG+DO+42CYpDzbbsd9n5PhKhqqyaQKWAaMEST/QS4ar+/VOTU5P
	UV8UG8h5IuCcXRBytJGVCgsFFewaq/DsQCV+rm3eQjnDty2I2xUXKIw7BvOMh7AKUVpJm8uhG3n
	mDYVeB9MUWeS0KSfeeajKBNQ8ee2W+RXi7rSwhw2W3JSanXbjBBT9dmIP0Svd5bhJZiKqi4/PPu
	I7OFPOwIjQlZkr6H/k80BIi65PipHMHM5oAfTpkw6heHQKM2h7x3cDT7UFIPUdX7+N3u/6HJiuS
	JuLO83DifqUhe7UYfsrlH3XHZIr6zfAZybUEoHfU52tFMF/jg8Sw2joG/LYTtcNLhe50+RiVHia
	mYr3FCW5z1Sw==
X-Received: by 2002:a05:622b:287:10b0:55d:2d38:b08 with SMTP id
 d75a77b69052e-56050aba0e4mr81639701cf.29.1797621383481; Fri, 18 Dec 2026
 11:16:23 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:23 -0800
In-Reply-To: <20261218-vkms-all-config-v8-12-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-12-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:23 -0800
X-Gm-Features: Aa3M54p-kjk-chmryVYA79NGc9pJdwginbQ9AW9cYwYF6BApiQEud1BrbZjbdVY
Message-ID: <CAC0gqY6ptKahXtLr3E=-+qSWXBxUSfcUnjPWviDR1J2ZRL_JyQ@mail.gmail.com>
Subject: Re: [PATCH v8 12/42] drm/vkms: Reference-count vkms_config and vkms_config_connector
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

On Fri, Dec 18, 2026 at 19:28:01 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Fixes: e822da2d6a205b79429509e111415a0a04864c05 ("drm/vkms: Add dev_lock to protect creation/deletion of vkms devices")

As in patch 02, please drop this intra-series Fixes tag placed after
Signed-off-by.

> +	/* refcnt starts at 1: this reference is owned by config->connectors */
> +	kref_init(&connector_cfg->refcnt);
>
> +	vkms_config_get(config);
>  	list_add_tail_rcu(&connector_cfg->link, &config->connectors);

This vkms_config_get(config) contradicts the commit message ("A connector
does not take a reference on its configuration at creation time... would
create a cycle"). Because config->connectors owns each connector and each
connector pins config, vkms_config_release() never runs, leaking every
vkms_config and all of its objects (including the default device and every
ConfigFS device).

In addition, vkms_config_destroy_connector() takes a second
vkms_config_get(connector_cfg->config), while
vkms_config_connector_release() only drops one reference. Simply removing
the get here would then underflow config->refcnt when
vkms_config_release() runs with connectors still attached, so
vkms_config_connector_release() would need to put config only when
`connector_cfg->unlinked` is true.

> +	vkms_device->config = no_free_ptr(cfg);
> +	scoped_guard(mutex, &config->lock)
> +		config->dev = vkms_device;

If anything after this point in __vkms_create() jumps to `out_devres`,
no_free_ptr(cfg) already disarmed the __free guard, so that device
reference on config leaks.

Two smaller things:
- `if (!connector_cfg->unlinked)` in vkms_config_connector_release() uses
  `list_del_init()` on an RCU list instead of `list_del_rcu()`.
- `DEFINE_FREE(...);` has a trailing semicolon that fails checkpatch.

Note that switching to the snapshot-at-enable model from the cover letter
removes the need for vkms_config and vkms_config_connector refcounting
altogether.

Thanks,
Mark
