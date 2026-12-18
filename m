Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621450;
	b=ESgdNa7P7aolvEvSr4h6zrTkfobUOd1K4WNMb160jcbbMVPdXaaYKbsq9rXpSLGgcyse
	 6R2HCeLCS4JTUg2Bf2y1Uz4zx3gr45dmSPnb9YicwnTUJyqYGnVpGrvQNJI7CzEHcmjXb
	 T9hjtrrkcfrdnFleaS5Xi8w1gFLIy9kUYFjSXezvlahqQsfn8Q2XtTu3CYzmWgpnCzDp/
	 RGwfenhbLV1EQEJKNJIubp7JYwvoYzlr6qcp63D08+g8iBABPX+U9vlwO0w4nIA7eqEYK
	 6KYCTOsbjuAR5IpQmAR22xqH8c5Ha1QQlMigoCXnZ0ptGYgO6u4RWXdhfvm8Rd/Xnzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=q4x5fN5huQ7hRZwbOI5OARFJIt+lyrLgJzG1h/ZrKkQ=;
	b=xkV1N0LeTsrfLEh7feuBsrFiQZJ/IT/s7b4x4/g2NplKSeeWmAjbgdOqIPnFxrFyIeML
	 WBfuZhb648034oxmIZtXYNrwk6ZSp5+ZcqGKaIY1w9+B8EjrjCSy8LuvpN21/1OUW/noc
	 gnubwwcw5lTdSfO9Kh6k7slxggUj55+4vOrHc/aO5xtYcgwt3DHDY25mFQjfQeWAi2ztT
	 BcbDP+oVt+/GXnvQWOGEtPSO7U8e70BbgLo8WNPIrZKpKVAUMWumdrBGnnC7HdvS8PbTw
	 PumSjPDBBT6qYXzABguGKH33a/GYvYs1L9NnpcMCGEzkN7RSiCoGu6Ui8PW4NCBt3Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o6Rb7YFI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2496B606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2496B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o6Rb7YFI
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56026665960so29589471cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:17:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621449; cv=none;
        d=google.com; s=arc-20260327;
        b=Co1K0YKAJlXsUq9k393i6E/iRgxntZlO8M3GesrYIIaix0cS9uRxjLOKO62nnScEr9
         /MJsF1kwqDh3sC3WwIMljwNmnDQTzbKpiy2/Yy4mzbcHBKIq8yGsSby+bWA6wbM21spy
         VGiqzK67+KXbDMikAWN48P05utdP2Vkn4kxqWdMXfdpb5iS1veGBg6gkoCSRNlIicvhm
         Q0tVNLmHy/zK1Zlx6qaGsV9boivet2psGpIDK1wMN1NlXdoNEPKZr1jq4+Ga5EjjBJbV
         YTxJf7CEPZ4WzLYem+KiXF5R84l9t/nXQB74IaYhYdlDScfUYPK4l5qirGZPw7ku2vt5
         Bssw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=q4x5fN5huQ7hRZwbOI5OARFJIt+lyrLgJzG1h/ZrKkQ=;
        fh=1YG9vL8zz6H2eDcmtnT1shBQa+sqvYjMrHTzJCZDazg=;
        b=Lnl3s5H/Gcjv3PCVgWcoDM0mfqpZwMtWQciK+o4uowdbZqNR3IFmc6ZFDWzCA1nK+I
         LYia38vjLTeuJKx+s3/+aU31Qz123IG/ci3tr7V3Y3GlhtMhyasYNJhzbaUHaeMM0E54
         +LaGGZ9fIkEzgOphfhIzatKp4on8X4X9ZUgKwjpcasn/8MCF7LYZC/nMFAaJRBLYrYXi
         lfZiP0T1OpGtk0aAEOtrDKkDcCjFfCV22d7oodypPIjU7weX1y8CYSbj/xhPpVwNFmTp
         qXpT4qfGetnNpTvSL8hVyHCxd7Xp9AwN6T7sw/1L3dDX6xxWaT4xgIcfmn9Ylv9g/ut5
         dAdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621449; x=1798226249; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q4x5fN5huQ7hRZwbOI5OARFJIt+lyrLgJzG1h/ZrKkQ=;
        b=o6Rb7YFIBqorzWNMqI2utbnyfdaBWGjbxFi6kqoP7KFAJNHb0AfZ3uJyE/xl0mbBXr
         7exks/ifvjtR2+vycC1awu1CAAk6hBr2tfrs7dpiwhd8URnziXkl2ZwR/Gkv5VwGdsxX
         Wt8/3X8nr2gGouBOD9JEV65a9pQkapwOET1BldmenMRdpC2wmbQ0FiR/kU/5msAwI+RA
         Ya/rNWL9GqKvga0f07LdKfo4keoU19WQeKEsulBrsxV34KIkxvY9KVt+KtqwJFtZkdJW
         l0x+y+ChI8aL41silSP7z4wPyELPonjTR+k3IcZyz+AOAIgJnPQVBWs7gDjl8NXfjr8X
         Hisg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621449; x=1798226249;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q4x5fN5huQ7hRZwbOI5OARFJIt+lyrLgJzG1h/ZrKkQ=;
        b=PgAZ1CM+ihuPxQgx0dRMFkBbFMXTHtp1PcsS6nRZP4vtOWTLLRTIIezaYiYEqnUmDP
         k0G36uj3YHl6rrBhTedSIfEcTI5KCMBCik+goRDva/+068BnCUyDB88Ij8IiLVFDct03
         677O5nf/REuARBKYlzbr13RL1pQ+UL2B6xHBa9L67HQFzbQKumfdN9pEGz5ixSqrN5gg
         WaSh23Lwd/D4WMuq8nuTPTUyTTN6nOkEyURR2vKwfAgh/3kqiovXoq6nRzBxS3Rmo/S4
         92oL1vK9jBrz/pKHa3zC922m4LR44jTP6CTj8V3VVrsIQ3He6xK+22P42vAXW/Muqg2I
         ObRg==
X-Forwarded-Encrypted: i=1; AL+hErEBiMMpUZuXVFfGnqY1JusTmDThyrShPbanMR8d300087GZpqnMk7+JGmaVvhrSkHPosfCWUjKTs8dGj1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzsKvQdbSHRU1ScB+ozzclgDvcUDYl3/omQs+PXax8I6e2VBiE
	IyucMJnMrEB3sHbMAIQW8mk0DnBOMJN6mpg9HmEs2YZe/asIwkRGD62DqM7IKeh4jfdBFYDR0fA
	bmGZe4m/M133rRY4JeFckaY6q65lhlrAiHzn5n5Hu
X-Gm-Gg: AZFdTZcmFFsmdMV5PUNzolZjRVrrBaemiX1aMvQpK2snXwFgsF4lsAKop2RBckX4X75
	g0TJEHA9WRRXVJPdHDAqazDbUiSCeS/1/qc9aBCgs1gM4DsGNQG99jId9WsS/hvO4RcHeivmykc
	qN0sLe6yzsVoWu5lJb0nwAzHfsgBPKfoLXpBVRy8MSWn8voY20ZjhkAsiYx1LKFnJvibsdZ6f5a
	liG4daluEaqJi2MZ0aHAB644aE+29q0p8JVCbr721zXzvgTbWQFQtk3ENLW3DdcKWRvijz97q0v
	gHZ6mAkLOHrIg5Y3jfoXjQp+ogLZcYfnGhhQxTLUdz1MJZDnBZPyTBZnSn52UrfqZTPRWsJ+o6N
	fUk2GHyg79jgRg5GgSWCJrYJTU+B9TGxh5RK6C/glerYYArOjV3mXc4XH1XT0gg+jGY/ea53Pzd
	gFyOrvcP+88w==
X-Received: by 2002:a05:622a:a8cc:20b0:560:4203:6abb with SMTP id
 d75a77b69052e-56050b3395cmr88670411cf.55.1797621448205; Fri, 18 Dec 2026
 11:17:28 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:27 -0800
In-Reply-To: <20261218-vkms-all-config-v8-25-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-25-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:27 -0800
X-Gm-Features: Aa3M54qimsvfPftNhgZyhKrRQYmrw0NB1pgRmKubMRtEnYMM6wMKi25gMNiYD3o
Message-ID: <CAC0gqY48em9J5-5O=_crfCx8R5sHbZtosw52koWeMW+ERgZfAA@mail.gmail.com>
Subject: Re: [PATCH v8 25/42] drm/vkms: Properly render plane using their zpos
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

On Fri, Dec 18, 2026 at 19:28:14 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> 		plane_state = drm_atomic_get_new_plane_state(crtc_state->state, plane);
> 		WARN_ON(!plane_state);

If that WARN_ON(!plane_state) ever fires, execution continues and the
second loop dereferences `plane_state->visible`.

> 		if (!plane_state->visible)
> -			continue;
> -
> -		vkms_state->active_planes[i++] =
> -			to_vkms_plane_state(plane_state);
> +			vkms_state->active_planes[plane_state->normalized_zpos] = NULL;
> +		else
> +			vkms_state->active_planes[plane_state->normalized_zpos] =
> +				to_vkms_plane_state(plane_state);

Turning `WARN_ON(!plane_state)` into an early `-EINVAL` return and bounds
checking `plane_state->normalized_zpos < vkms_state->num_active_planes`
before indexing `active_planes[]` prevents any NULL dereference or
out-of-bounds write if an invariant is ever broken. Otherwise the
normalize_zpos wiring and NULL checks in vkms_composer.c look good.

Thanks,
Mark
