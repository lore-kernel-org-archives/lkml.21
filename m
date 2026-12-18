Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621494;
	b=T4pporLRKi3un2R/VEMm+KLsRPVAPj46HlamNXCaR1O/5XpMunqRYO6gc5afH7/b4fRR
	 kymks9s+HQ4vFwxxOplxGbZOAoFNWZRsyipyS+UWZtRCwU1DaBA1rKYTVmDhPv2/M9V87
	 g7vAE5cXWmveK5xDsscfUi4yL7TErpnLes+7HbLv6JaHJ3bpMp/JZYqrojFnKiEnWG/O5
	 oghmumPO8ZI2JxNisCXs0Bis/eDLLP2VQZD3SbEKTxVsvUpH+NttYUUQBjMH9m4GZiBUC
	 Y5TDKhu7F6E1vw+Y2TRAPUlr7vr1yNgaY3oe6A9bSIHM5DuYkjPMhZHVMNWaHFktz5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1aUgvapLmf4W973U8J+jWoqvHD+v9i7k5w8Qp5woC64=;
	b=zgwHXQ7/P2kNHjPGpEbh1fAYxnGgO3IAcCrbqwiGPmHGGnUq90xC+cK/04od63AriWax
	 E0AOev/sUbIQC5uS2waOVUIEKREErhK9BOUWWaheh1QA2TZjTPtD/VeEcb2yHCo3+eUIu
	 gp2MDFX3NC5KK3Nyom6gN4YoDjspm8KYNAQ2ZHmBDHfMFmFegX3c1ixfMfgmDzpXh1YBf
	 UYjXrP1KFu28yicrx06Ew5x+lR01KvrluXSwM18gXFTXRaurNus7BeLqXLiF/3qKbwx9q
	 bcOsFMXAzs+4YnAEhnE3byenu2cKWH73DeCnsja6E3JVytbEJT+/Sjh9T24lx27sgNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="eiNdDxY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2AA2606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2AA2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eiNdDxY/
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-91e7fc8265aso24148456d6.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:18:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621493; cv=none;
        d=google.com; s=arc-20260327;
        b=PlEBwfrjtoRil9mM4E+9amUPkfuhfHuGXSOTtMX5/jW/NzNQwXKwLqu/dMAER1aotj
         m07TqvCT0ZwnpUenZqey+AGawlb5ayKzBIW0VMAk5s0asl3Wb/6cHNzXC1kTNRlgEAc5
         XIsIYrUsIVF7YuDpTKtae5GJ6VJwYWDG823Fkzs9dxps19KgE0B8p8deLeAKzzSq1hWi
         L5twQXUCpjjA7nt40UOxiohlwiZrXftfN7FvyI6IlJLkSiNndcPn4tCm4h+2rAFzYHAU
         kYjqc5he+QZ0oBwgLfGC4D5Ifa/n1wVJwfV9hQ0csqaQqVhnAmXiXJjsJ3NyoXyCFKjC
         dTew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=1aUgvapLmf4W973U8J+jWoqvHD+v9i7k5w8Qp5woC64=;
        fh=QWtXZhWB34NOMmAglNpkW7kah2TQJ5opVR+j6ep6vZQ=;
        b=O0IIqmL3xsIJJqtvGwJz7M758l3L7iNIudUdVt5lzl52aBfo/b3rAW3/P2Imhl9il9
         THZJERhKCyI7beqPFXvtLXsbyhgGuvPsir+TajLknN39PBfPqWXKVN5R0OcHUbVzG+uI
         MMdjWB/Dj+U5D9x66kzQFxzBbRR4SOn/e5M4Xo13o7TLeOAN/ST0wLfx8xp4ediwgSTm
         Fn88dOxcygMl1G7mhrGpzT8Rnda2hJ9GT85X2910puzPSxpEX2Sf066zycgUXtGOA7Ru
         PEl0h4yZ5KU076tn4iYKoeKpYaNTqBNHfhg37c0XyI5n2bWmc1coCBCKaJKGziAuIDWF
         rilw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621493; x=1798226293; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1aUgvapLmf4W973U8J+jWoqvHD+v9i7k5w8Qp5woC64=;
        b=eiNdDxY/JbYPQeOXtV/nkMj5t4nC2o2T04Xz1a02Xl3OsTqz1c1D271vlxu/3EX96z
         Hls1zCZd3VNsKjylc7+TpIN/EWy/ltRxw39ceo1fdJsRuQ1xSpZ7wKc8iYnbHr6E9KV2
         UgqTb53b8AGP56qCv4LNcuxMzA9Pm0qjRi37CvkAMYgzdSSD58fnPG6P5bF8e5ii3M5I
         5jZtzH0e+2Lo6OUA4zbRin51F3nZSzXuSg8F3NzcJ8xwgmB4AieePIE+R0EEhKhQh6sj
         mJbD/9ULs39Hs+YCp52NXN//SVsOVJWTrDGqtdiMhoho0fqBCcgk9sAOqAhaTn9kxYco
         6sUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621493; x=1798226293;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1aUgvapLmf4W973U8J+jWoqvHD+v9i7k5w8Qp5woC64=;
        b=twyVTMjCpMTJygzJKCyfUgm6nAh6fZs+Dn1sKHBEnqkpsmlBOgU74vPwH2Mgv0BCoL
         T7wK/xp3NecPgYK0VmNRWdUCV9JLJvMCgsjGc1q6acTAyVl9j6GWHxvOpjW1Qo6pWKst
         6wf1ed0ABmb/jAHNd9d9yjZ+zLzxcM+9V04vYFYH7YiexnEqbdCm6OGziNXtsigm3Znb
         eujhv5sQ17bz0q6aWfQMQe0mKcut9yuRzVmSjjXAhU9WeryvY0uGRzzLm4H4y/KI7N+7
         kfOHHos4hpcKqqzlW4Xw8vxnRaYj6TcpZlnJFvFfb1nvbDT0Ro/DMFqkxNV+TzJ8PVV6
         ophA==
X-Forwarded-Encrypted: i=1; AL+hErHlfJcwyGhsd8Z50R87LBJZxHgdRVoswRXVSY4kNBY/aLIicEF/3ZfPgwAGFjxU4me4h58AYQrSclYeqPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5F6gMKFJZMsdw5YdYuZRAkbWt7+A6ikc1L5DMWV35gCctvvLL
	ICNyN5kAzggVug4wGzcNUOwRaJdxQcMe9BO8yK7XIW5B4zC2iuKHFPkuKaLuQqjHdFjRgc7KE9O
	IBZcHn/OWk3YCa9UD8Qp1rzdel020WSrgUbzF7thQ
X-Gm-Gg: AZFdTZfwBmOwZGA81kBMqLY5X5x+FuaqMMBMkbqfWX54GJge+3kGzonpFQ3oJMkf2yV
	CshGvF8iTnoWRi8IHlxLcXtlp1KNxMgZLvX/q5bx7w9/jNf0WJWOEGgg4sehTnbuowbUJlvbg2k
	ObhcduE61n1uEUSOY42D/t0NSrn1avI21NUW24Avm/QRaagTNl473DFJD8eOmtq8lZgTFQZwW/T
	m4NL0FoV+tMfCuDpVo4nEZucj3q1LWYC5Gwu/9xzsJDvjYPfp4fVhAMtqhhRqU8sSgrmKureuU2
	Syh2hVrebioPSEHq79qFYSs5g01WINID+btguVCQx+X+dS/gWcEsKEnmCj1AT5sRqd0OhKqOPWN
	vTvkcxBgPc161SeycWSdg/8VKyYSQ2NsmIzPLdQOkpaLtoPhh4z94RoU2JKJIVmZDl3bhDHzdlL
	YSQpmOgsgAOEk=
X-Received: by 2002:ac8:5fc2:0:b0:55d:137a:244 with SMTP id
 d75a77b69052e-56050a1ebb0mr97368771cf.12.1797621491482; Fri, 18 Dec 2026
 11:18:11 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:10 -0800
In-Reply-To: <20261218-vkms-all-config-v8-29-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-29-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:10 -0800
X-Gm-Features: Aa3M54qd3WSHSRI9uxhbiuDKoJ3MJIs8fiHhEa4ptrll32hn51034LfWAI50TjI
Message-ID: <CAC0gqY4_bexTgJE5XxmVqPujaxvtp4FJYF56COPH8KgUfcr1XQ@mail.gmail.com>
Subject: Re: [PATCH v8 29/42] drm/vkms: Introduce connector type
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

On Fri, Dec 18, 2026 at 19:28:18 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +static inline void
> +vkms_config_connector_set_type(struct vkms_config_connector *connector_cfg,
> +			       int type)
> +{
> +	connector_cfg->type = type;
> +}

vkms_config_connector_set_type() accepts any int via the C API (including
out-of-range numbers or DRM_MODE_CONNECTOR_WRITEBACK), and
vkms_config_is_valid() does not check `connector_cfg->type`, which would
cause an out-of-bounds lookup in `drm_connector_enum_list[]` inside
drm_connector_init().

Could we add a shared `vkms_config_connector_type_is_valid()` helper, call
it from `vkms_config_is_valid()`, and reuse it in patch 30?

Thanks,
Mark
