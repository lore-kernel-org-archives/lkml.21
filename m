Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621488;
	b=3vMIqyAoS2tM+6ebdzehs6xvYf6DjjeeAROG3H5VWKyq7CDUxyAGa8ENkPhkXzOh7Y0J
	 uic8FekLQ0SzGvaPraxfWbqKCnRVHRi5koeiHsqAlv0rlA04ui/TVSwo39ske20wgScEc
	 +NM76G0egI3FsLZ+rH3357NFwAzyYFSI+H3AAzZF4PGd+N2BRRDerfMKpyk3or8jx/4mx
	 AYHidnGBjdHCeS4a+RZT/zyavFevI5T/PTM0gwp5k9nHZO8SKfCwM4KouyzToZ1jMKLYQ
	 Ok/tr4tsMFmhckaVT2EP+4bXYzey04uw1g65mZfsQ24vyatbXbEIUqxVud/OdRLMQiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=INsiPM0ht2NrQFiwSa4IHxLjVdyupi2nT+DemJh8AnE=;
	b=xifpH7Y7JhQ1GMpt5gxHzUb6AVGuQ43wMNlfqreiuEfMaacBcFhn6hpga+UxHsm0V9+o
	 0BYlTFf6ZNuiHddSyYeMHh3ZiycF8/3Q/AROiPW38hAFOEMU7Junb+nfAJNTYqzo8JdUW
	 HZBmXrJQkBUxjOPPK87AjJOMBZS175qo7SI7kQ1ONJhT1eWhUMFBqCMhD4tX2G4I3gRiS
	 iI7YUVRQRLjgRLmRGk20aGKdtNeDLjSAfAGuZ46JwUv/QwoY3jsSI48g8uzZxE64SjLlt
	 HF75MDz0nDiI8Eql0R4fMrHjkKJbXSwNTBcz9c7OOJdBoc7K1uGqatRwxdUa+fBJeyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q36vNDab;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 123A3606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 123A3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q36vNDab
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55e6cf94434so23317171cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:18:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621487; cv=none;
        d=google.com; s=arc-20260327;
        b=Id7kGxx3VoycbGEkuQ+MacVObPrvuc3+c8Z1+K58bICuqlCG1IwMEDfdy3/2RQZRJA
         ROr7eeXxiI4S2CtpldMxBNYEUrDU9RzUDDNzJ7fPcU8aiSItiOK8VJUuOmc2Bu1fn3ws
         tkTwpVjcTYT+uh9z1LhlTCNKZ6cQ6Udkksxu3NEn4HFIZSpKU+TP2M5Qr5TlM8riZ3wv
         1aXPeZ/54EUKi0DEgfyjCiRGqPzD4IbHUoOzVYOdaEbSPjDG029bmFBHVZZsFKCk2inJ
         yUtlfSPJHA8giGu/LCiqxYej7S7TYTgW92xft8eFxOEfq2rCzL4WX4s2s05BsOx/KN+X
         rgog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=INsiPM0ht2NrQFiwSa4IHxLjVdyupi2nT+DemJh8AnE=;
        fh=GeAo/zAbZjX+KGpBdEMkWsc0sLdJqpGMTQjWbXJ54r0=;
        b=s5POUzPOsmIsaU6c4E2JWnSjgobgTTgzwOGTY0QbsX0KfDytMeWLPV7omsxt2yd9nP
         SHL6hJMFf6DNrIl5dIOFpC/VZx1Ockl8iAXP4aKZWZi9csr3VxGujYStIJyCjQCU8KbF
         ZWQj/lDymklotkCJHXY+6ivZqVt/+PxKiQVjETJ6a/iMStPGczStxJkrL/909rvvqJuo
         Tqd3wDlrp1RMUqY6JhBipR0rnvHxKz11ZN1EiBsaiurGpFk5QiX5Fb5woZ9rXqCk4LNv
         +97hMeYio92wKp8caWOmTQW06/InM+Jlp5xJ8LN7s82IL0bjTQCGkOzxA/rPVo+Avzfg
         QEng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621487; x=1798226287; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INsiPM0ht2NrQFiwSa4IHxLjVdyupi2nT+DemJh8AnE=;
        b=Q36vNDabCRw2sbW6Ci9H/ikDfAIf5hY0MHaHe8IfHN+3OK5OXkFosuOznjW6ilNocu
         fqV2iFByBPrEtLDoTJBNnsHsjrt4NHo+D/PF+C4ieMIxfyABfdlmnc1aHs8FNDKSHr7y
         l0flQQPaEiB6RZWFZt564BeRM+AwHj1zb0rJRfa4br/zTMcgwnH8DA5L6nX9lszm6wl6
         x5CqHmOwDhVnWdnylvvMl5g5fa0mEi5aYFi2vNH5wvq5A1Qs14sCkdTcGKHdld0Ch73P
         iXzxJUDbrzVc9Cg4ES5YwXoSYm5DpjX+WU6jfeul1SgkTzL7tEsyPE3TUc/Fh3dZMow9
         YVGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621487; x=1798226287;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=INsiPM0ht2NrQFiwSa4IHxLjVdyupi2nT+DemJh8AnE=;
        b=jZsWHtaGlrDUMQgBLagJWVTPUcTyoxEnTR/eIt97sVdZxE19nvMBho4g9u2GhBwGVy
         zoBd/qP6cYS6rEczFNzQcCbAevPgDX0T4JWFHb0TzarFVHb0sUU5KPAcht8WuQmVQaUb
         oEqbHiP66BrkYCKD/Kkr4j0ygYDDSI4YUiGWYHyuRW6s0sm5fJruAizK7wZPxlm4NLd3
         ntAc5as2+j7Z+FSGufCVUkiFMdxiPA4o5+T1GAOAWpdhmxZZHFtRIUe2MQe9KTtHIwqD
         FkmuG7zl+lFUy7d1chThJSpY76PvHSho2j7tQf4SYNyfxluBjammV6f7hVBrQ4D/4GxP
         5mZQ==
X-Forwarded-Encrypted: i=1; AL+hErGTvt1IajTWnxjpW1QtnxdoShXYbDMV7gKBwHiQxscniLQ/HQ6tOqpcoDKq3oSgbEBwJVSExO2IEelDAow=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrH6k3eCz9f6sQNp1SwgSMrkIxzGY7NMPKoLikHX5o48zcHSCu
	HLqk+VgcK6PRE596Qoo3ehb49GKT+pPqrQI6ZbEchXgRR0gfMVCAKTeZuYcg6Q1Zzv8YUwq79dm
	v4PqmMCt7BzeEIUA+KcmPW4BZFVkl/m8s4Fol4oq0
X-Gm-Gg: AZFdTZeJ0YhUpR22vCsYhdM1NYAaaOyOstjdf55etmJ35rXQ8ZJznC3+l8qkx2jKGq3
	RMww+gK1+q3/AhX0EF4tHv+uj9t+3cELrfInQyCmGyoXYnRBzh7RHA369xqD2TR6XJZS187Sy5T
	126xtpHQmj7r45NDrGfAdLNpn/MmXYyGt5JIZ3gF07npIaDcPAE4KKJI+Pn5SlX0bs329FOSuuo
	a8JcMImCllxXyJEacQPBQ9B6wsOoUde3B8RQcalgPNk+PyZOHKhc2bt4Ax0KMVL3qs3ZkRC7MZI
	pN7ePIx4FHU2VMTQq7N8A1rwj4LdPA/fqBSwGbmt5vUm/sIyvPST5vFDsj/rxOvdn6WDcQIsWfy
	eqXqVxFhFBONw5wBq9iLVYTCc6HzCfCIpwGUoFMZwHliPUaercXGwrD7k86AUilxf91SD+R/JG9
	OQjogpsx3AFQ==
X-Received: by 2002:ac8:5a0e:0:b0:55e:ac9c:589f with SMTP id
 d75a77b69052e-56050a9fde9mr103212141cf.16.1797621485776; Fri, 18 Dec 2026
 11:18:05 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:03 -0800
In-Reply-To: <20261218-vkms-all-config-v8-27-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-27-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:03 -0800
X-Gm-Features: Aa3M54qBLrSaEihMaQJ5qmEn6AtlRzQ5vsS2zwdzWrAqXHPfO5sUcKdgnQMl8qg
Message-ID: <CAC0gqY4=CRQq47iY2U3w9pwbr=9VxJ+_L5jH8-FGKOgMQ-vVgg@mail.gmail.com>
Subject: Re: [PATCH v8 27/42] drm/vkms: Introduce configfs for plane zpos property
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

On Fri, Dec 18, 2026 at 19:28:16 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +- zpos_initial: Set the initial zpos value. Must be between zpos_min and zpos_max. No
> +  effect if zpos_enabled is not set.
> +- zpos_min: Set the minimum zpos value. No effect if zpos_enabled is not set.
> +- zpos_max: Set the maximum zpos value. No effect if zpos_enabled is not set.

Could we move the vkms_plane.c error checks from this ConfigFS patch back
into patch 26 where the zpos property calls are introduced?

Also, `configfs-vkms` and `vkms.rst` omit two rules enforced by
vkms_config.c:
- All planes on a device must agree on `zpos_enabled` (either all enabled
  or all disabled).
- `zpos_min` and `zpos_max` also have no effect when `zpos_mutable` is 0
  (and `zpos_initial` is not bounded by min/max in that case).

Same note as patch 26 if zpos values above INT_MAX are not rejected or
fixed in drm_blend.c, since `kstrtouint()` allows up to UINT_MAX.

Nits: typo `imutable` in `vkms.rst` and `deticated` in the commit
message.

Thanks,
Mark
