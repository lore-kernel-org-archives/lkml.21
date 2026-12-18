Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621454;
	b=GZYBFP6vBaQh4KkNX8fo3N4iAO00ao1tNWqsYohQ++Tmx33bQ2JNKAKQSBQ3nqRicLEq
	 nOxw3q5USvNtTyWxpPgGXnSgwJSF8SjYptf835Ywk7C6B/ztUmnaBd9dmCryAsJ1iVYP4
	 zwZRFJu3HUxdQZExesw9sGhcWmqZqh0eesufzT8/ScpQu1terEhG+0Z5dP7949HM90dFZ
	 VkF1mnWMS8dnMPexyTmF5SOd9lrUgPhMwGEESpzXOKA1JUEucHpu4o4Q1DnMO50mCbpKh
	 YDDMEKkmnDck3khI5WbWu5K8u8RG7XGqod834fN9UCK+tI4ftirPbvQeyd5TY37IdMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zF0u0ceWeXRy3KDyYyXRK+a63XNw3FvLcZdCTWdUmAA=;
	b=zbvqyA7rSGTWGGBVPxWjXGLIPKp2lRBhLoBjOOrbx+Qz4LCIM/EyHQwzYma+KZPN25Sr
	 Kv73vFqHar0gwZX5C6ClTJt2f7qSyQSl64l97/46EUX7MZvTGf93gbgJvmg6eehYaYIrB
	 kRAfLXYlRto2UI3vBhDwV48vsV9/I6vx20PAvb9RbpaeS2KVDtLoQIAJUJKtTRJgyUdSl
	 5Q8Q9CcewCxVKK+IJppEeeEAuoQIwvmHvCEGafs4o1FZ7BLNKPSUsJhw09Nhd887w1EVL
	 uzjOvdwHmuKx9LKkTU/r/xnzUbzou65uEm6A878USKkIIphcup7qNGFaR1hjmICSLcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hQ3pV1jf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE3D606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE3D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hQ3pV1jf
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94bc68130cfso204002585a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:17:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621453; cv=none;
        d=google.com; s=arc-20260327;
        b=XQfV1M+MRFi2nP7Pi2nkQDnXxqY8H6RhdW4G+JChPM1wVRbBGov+/7cjtI6Snq312E
         K6KnrBHSm0DkdUrgozG99uxbcb9CyvJf3pZesSIMr7vYjkoSqo88Wt+SCykS5qbj7EtW
         RGnEyyXiVFu6BoEGpTy8bYvnGMG8ZHZtFcHP6rNm3lfiQVtM85uPgtnD93A84+L9gJnG
         sHC06iuHZJvB64pJofEa/nfHZR/GB3oCNr4qY/p1ZLcz5u/zoJ+YDbTvlzcCFTculK56
         Vjkvlp3wGU2MCgIzf37j9lShkIxugB+R04qxA585xmOKgZJycQmZZcnt4I3PhuDhDt8a
         wqeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=zF0u0ceWeXRy3KDyYyXRK+a63XNw3FvLcZdCTWdUmAA=;
        fh=HewSw7mgqWIm/kz/pwVL/awzdJGVe75MfU7PXsFgzbo=;
        b=rSZeqT+KoZJ13JlzooG+TkJb5cMPM5OsNsZ52/i7PK9QIRNFfougxaKrmvgVpxqCEZ
         iCH3x4MYdv+NkCcvfUZprY2/4t+1xO9l3c9DYGcRqHWHj/pmwJ2oW0jFf8XEQPMj89Nt
         iW7WXV3J/ce7wzvGhbjZPkxIK/sfDGwGdHdRJcCXHdQhPmqxGRJGCJkqsZUUsaq1/0TD
         fjd6J8irkEAhjyp1dKNPg3G9XKwzgx1zzTJhxTVI1dhX/lw01dCPA9XTvCTb+jxVgloG
         M05v3Ee28VJJzyyeYy1Gy6/WSfr9KAmAklIq3o4RbIIBnabY/s4ZbMeEYUc6bovgODjQ
         ctMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621453; x=1798226253; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zF0u0ceWeXRy3KDyYyXRK+a63XNw3FvLcZdCTWdUmAA=;
        b=hQ3pV1jfepGiW86UHc/Sk1mVed7MoGqx3nBlt/2ub0P7yjVvHJ46CYUdoI1G2HV4cO
         HmbZdvHX8Zje0uLf3LF2StER1VQet9LL67HJexgcCyrgwDhUDAI3tEPRRFKMvPZuggUt
         Dn1g/L8AmJ0NGrTlrcRb/4SvJ2sw6HaNjEBoMnu1/uhFQbhWbGPocUk9c9WNXgFRFnQQ
         3WDFKQGE0FjgsjOJLpomdodTt/eoBe4C8XamTsEQ8U36x9bkw+fMDwkIaHI8TjtYpiUf
         h8YYPFD+9UO8zm0tWrjC/DOoO9bxXjuktToB7HcbpG7+dYsILiJUGWsmykwSHtw7hJAB
         WnPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621453; x=1798226253;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zF0u0ceWeXRy3KDyYyXRK+a63XNw3FvLcZdCTWdUmAA=;
        b=zQipgWj55EXIqsmZM55sl2KdCe5pqjOdt7/MLNLjviP8R46j20W/7b1zVbdm+lNe8F
         w8D80J2o1b1laCXd+VVqXjthAskplk2yxu68+XAAIALDqZbJbw5/rsN4zplvKLD++6wY
         KdIYcDOH9Q3O3r4RDkjpNiSNkN987L4wUacJcf9/B3s9miQl43fP0G0DaiFAnppyGKAn
         BhotXojKnhyEvHpgwlDl8waweWcLDKS+qV7Dy02aSUpZvO95UFLXUfTVtXGvfC0U2lck
         iH8iX1IbeQnzGwH5PfdQ1d0O6PRpB+5GEdghZGhainCtWjv196V7FYg9JhYS45vTUVOg
         Vi5Q==
X-Forwarded-Encrypted: i=1; AL+hErGJHYtW9uHq7jnO1viJp3JKQnGxR7KN4R0M04DCgfm0Du9BACcqG//05t53K8F30ctxXx+Ay1k/JWnUBG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhlZ5H5+BDOIJms6ImRHoB0U7EWxF0rbxzFNMOoScY3upz1zrB
	Yb8ump/BPhHAJagSQpTKNSGsx9sFvZdPnX82MH/VQPZ7i5o0HNX9MgyYJOSkLX2/6nrhZSf98ai
	2JUAb9SHVuZbro/yH9Zj5xt1Mybp9rUmFNABYjq5X
X-Gm-Gg: AZFdTZfvb9t4FOJl3zf8s9D39R38Z3hs/Ndtt5E+YC39riv7bjwfwiQNnqMOiJKm9gF
	o12LPyc/+lTyaN9pY/vJRXnxyA6nG9eKDMBk1cl+jT3owoqQ9shSqLhF6VumLyhd62A5ooghY9+
	o0jvkigWR4RvFEIVOlJ3AsquHyHCTWietuactFaEU7HLzgKOtrIbZ6cMTQsfoEReMmm7OnCOM9Q
	rFOllRQixLrPNWrOEG1bLXESPW9Xf10z+u+Dw4q8jjB74xxS5UM0ZKQnfSwmzi4NGHLbfGDSrh5
	s4MbGyTNu3217P+MjKPAScYit+kny2U5iniJJcJb8jYFQsjIwE4Y0n4CpaOZNSh7wfvFpld0UdS
	C1WdJIp9dI5S+cNEWvBaqKUPYmTm/NPe9u3MUsTzyXx6gHjof1aHsgkx/EaM797ow/AuKQHYm/C
	XkTxRxMU3aNA==
X-Received: by 2002:a05:620a:444d:b0:94a:d021:420e with SMTP id
 af79cd13be357-94f11622913mr1118501585a.19.1797621452210; Fri, 18 Dec 2026
 11:17:32 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:31 -0800
In-Reply-To: <20261218-vkms-all-config-v8-26-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-26-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:30 -0800
X-Gm-Features: Aa3M54qdEVPrxmAU6HZNq5qVR1V0Oi1xTcj1Ut-i_MikcvJnINGySCxXmyC0i7E
Message-ID: <CAC0gqY4P1Khys1ycR_UoG255fz3Y_-W-ksM4wD-u3Rx8r+r6ZQ@mail.gmail.com>
Subject: Re: [PATCH v8 26/42] drm/vkms: Introduce config for plane zpos property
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

On Fri, Dec 18, 2026 at 19:28:15 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	if (vkms_config_plane_get_zpos_enabled(plane_cfg)) {
> +		if (vkms_config_plane_get_zpos_mutable(plane_cfg)) {
> +			drm_plane_create_zpos_property(&plane->base,

Three things on this patch:
1. `zpos_initial`, `zpos_min`, and `zpos_max` accept any unsigned int.
   However, drm_atomic_commit_zpos_cmp() in drivers/gpu/drm/drm_blend.c
   computes `return sa->zpos - sb->zpos;` as a signed int, so values above
   INT_MAX overflow and invert or break sort() order. Could we add a prep
   patch fixing drm_atomic_commit_zpos_cmp() to compare without
   subtraction, or cap zpos values to <= INT_MAX in
   vkms_config_valid_plane_zpos()?
2. vkms_plane_init() ignores the return values of
   drm_plane_create_zpos_property() and
   drm_plane_create_zpos_immutable_property() here (patch 27 adds the
   checks later; folding them into this patch keeps the error handling
   with the code that adds the calls).
3. Could we add KUnit cases to vkms_config_test_valid_plane_zpos() for
   mixed `zpos_enabled` across planes on the same device (must fail
   vkms_config_is_valid()) and `zpos_enabled=true, zpos_mutable=false,
   min > max` (must pass)?

Thanks,
Mark
