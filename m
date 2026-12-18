Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621420;
	b=mAzdG+Bac/jVxHajGq5g4mO56btSIU+DE6w7Z1KeAhpqoLXYUBNsdJAU/GRQWW4E+Lv4
	 OPx6n0v58MtuGRLJOQsncBcrFk4Ygz1dVRyjhGw/C9dm3OjcgXhhTGeBhaYcJ/Lv/Rqpd
	 4eAvvz3FPJ6/KC2fmcqaVX5mojKs5GkWFSOMzknDQy/sE48ixG+ps2n4ZorTix96K1pkp
	 gqU8xWQbwoa4J3+my50y4iS1OkI8uSr5OcpCStSsUnQcjaUb0RyzoTv45bYqlfvS3Z6cP
	 dmu6RRto4psUE3ynhwYZnRAtgx48s594gzVKAHXNYryhQRN49Zf2nSz4XSQ4osOWMXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/QwF7hFtpb3DPsPah79REGnA2NW7a6WQ0DSmI+y3lV0=;
	b=yG0J4HnygzDbyeIckvMjD7ebWcGtnhWW9X0oGSWmsmHhCsnKJKothSu9xPkzRwi2niEj
	 hx9q7RCaUZHTi8hYVc4YPy3BaWAeh/9ztOGhyBBki/NHC0j+RRN23rdbL5TGACE46B0ox
	 aK7hzbV93MlXsUs9271h6j2OpwCn+PLF8sDiuNBZQUoxnQK1jPmET5pBiFq4+35hfcH0a
	 125KJli6G3yxU0OgdC+zSDu/NSd2hBUcS6N6swjLu1MdAGYAA8HvogWrg3G0o1VtNfoRo
	 gBJjpbNTXR9gDKLDXmUaR/QJjFtBkIVZzAHywG5IRzY4pXloQeEXsG+46WdPaIEIkHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KNc+arZs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E054E606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E054E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KNc+arZs
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55f5dd35dd8so24184621cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:16:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621419; cv=none;
        d=google.com; s=arc-20260327;
        b=eA77IryufUwSRYDTw0zxp8/hvyGobPj1GWgzpExJYVN+zqfg7MeBcUM6Q6MNNe7AUd
         xAI/FhkiSgDRtFA3CnqX0st+lLqNe1PTN8p+JOXqvXNxA1Y0bKvzKLUH0lrqZZsvIcC1
         zNv3PXWRoOPVIw6R3hv7LrUpZ2I26I/WpCgzbQj7MJkdkkwXfW58Pf7TxrCnf7u/abIJ
         pXERoKmarHqZ3PqbI389Ltlquktou18R3l/q/XEPVACoAD+v0EL+JRk/+Q2y6/D/GmwL
         JkPk2NPXKiOrQbKJe8JoIy4pJQYR3rYZj7V2R8UfRUfMlN2Q4kXalIlkp7h6aMe0bAPV
         AAPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=/QwF7hFtpb3DPsPah79REGnA2NW7a6WQ0DSmI+y3lV0=;
        fh=2MZl/BqfFkwYsZhxo9/sTSfC7vwgLDC3IdD1iXZntl0=;
        b=alBvl8/kidS8dBhMGkarKD908AE5qFpvjIcOuf+yDMzntT+FAqGUD2zyZYQlPVHTqD
         xC/LZPPjzJrDJcunOH4om3pmYKHXHGY4HKRLg5Ty6GcqV7BQd+mmNas8L2X+bae1iz5D
         WomXkADKSOkq3nnEaYYey+1p0I+08MOuYdUJRItldxmS60vMbhBuUyvfX7KH0EzqgZQ2
         /9PX7US3bhtVWWLux4Nuhgjmck3TnYCHQ3noPf1dlQPN6GY6to9Rgf0mf2deb/7ZAtr2
         EQCcKQ47fQXneqU9VJlwieH12kZxH25lU4rbJQn2nPH0mBlvfZzQeAMf7SNMdnUgQZjc
         i+HA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621419; x=1798226219; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QwF7hFtpb3DPsPah79REGnA2NW7a6WQ0DSmI+y3lV0=;
        b=KNc+arZsxV7y+RarlQC2BxJ4l0oJEY1mOyfITj6L7OMK5CO6A5kI9Pbu6HVxyFWzTH
         EfnP48p4iAENPp5gWSx0Pwouwoe83DPUR16b6597RtgoeSMzzP1FKPlGuLr/XjDt1pIc
         9ES283aB5IbG7WMqVo0iBQfkSjzqO7/BDZ1xkB2Nl0F72Vjyr6MoIe5CCuppmideG/Oi
         wn569Wg7iRHYZyzIwAUDoyqe6OO/iE7xyrdY0hOtJdUwTGTPpaKbsKbuXB8XixH5E2a2
         GNv7plOjO99oIDNdbID/QFlblA0s9YWQfy9vZoS4OY1RnCGLLYTCoiULhWrmylrBpgd4
         sz9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621419; x=1798226219;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/QwF7hFtpb3DPsPah79REGnA2NW7a6WQ0DSmI+y3lV0=;
        b=VndAiVwun6TVLwfq0EkHZAGe1RnMSxa+zqo6NSsck7zMQKAuImnipwgnZCPeOBQzRB
         gjC0ObLXr6W6d74QkqbK6LlLccIkfKf2ebLSwn574Fsctpt4Qa9B2StwI/XktrgHo2T3
         TPGMLiLyJrpKASCQnCiQcJBR7yatk0nGqcBHUz0jF01JExpdbWsmgiVOfE5FjmWBXkaI
         nPuWMUkHJLWehJ6pjI4Cutw2OscsZR7XIAowpzv8WGFI4QetRtbmiaTczBvAVk2jYt6B
         oHpbpJM+xsFun3WyQ/A2aFYGfBemsdDqLfwurRnFf84E6en2zMJkwkj2sbnyinoOqhKN
         75kQ==
X-Forwarded-Encrypted: i=1; AL+hErFhzC1JFJMlcbYl07uIAv9VsMW6D+IXGBTZPyw/Cl49xjXajOM0mYHcK5tY6L7ofinfkvPtA9/exDs4pBI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzIBvFDH6+89N3ozWO3WfmXnz2xCH/B8WYG7LLTa01/nUAj6CL
	HKvFl1bxu7IpXkfTCKfExrU23QiXTw/iXg+4OZLYjTWTLL8gzWhfKqJpfiB67olOkbTVoqKjRoD
	aFnPkAK9ffCtWEIjOZVrC+Kjram1eZbWc9qBAEZGe
X-Gm-Gg: AZFdTZfF7QQawpHffzPnfqaIW18oS9F6gKqG7ev53Pec8wNgFfm0QnPJ31TdiKUSvq4
	Gd4ddBs9s2x9oixXZsXWFxyg08Lx/kt+dro3gp5AoXTlMI7i0pQ/39VEqEo89H/D+aG+E9LL4qo
	DTvk+WdFNJJfHTL8a00qTiBVxVHCiZsQ7XHpFVhU7EqFm9KRyIIeNEQp51++0zGVgYC1pN8Ve4W
	+OQA2O1tlm/z1ACOh2YcUDD03J2kCMUaZxhrLadBLmQJfhAOR1OcIxIxMZCIeY4725Lak0HxQ+V
	kIG15ZW+NlB4/KwrUnR2cDpjVoWINaUBJhR7RpidnlBQTJL0FOIOr/IIp5LORSlFNKcRmQbbDpq
	wqWCyFgNUm0BRmQrks0k1r+Pv1IaZpraHPhuYzz5PqhZcdaKcI3FAx0gy1zDAMH0yK+CqHsQG/+
	d2llB84yrf3A==
X-Received: by 2002:a05:622a:313:b0:55b:90c0:69f4 with SMTP id
 d75a77b69052e-5605d04b90bmr52664641cf.65.1797621417968; Fri, 18 Dec 2026
 11:16:57 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:56 -0800
In-Reply-To: <20261218-vkms-all-config-v8-17-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-17-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:56 -0800
X-Gm-Features: Aa3M54rP3SZwdsao0YfnYabRF405i_aLh8SqOGTq8iOe_7fStgkEt7_yI3Dj8zk
Message-ID: <CAC0gqY4w_uVyfXBUW97pPYi8nWw7uw3FxSmBQtA5-b4PPMQe4g@mail.gmail.com>
Subject: Re: [PATCH v8 17/42] drm/vkms: Introduce config for plane rotation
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

On Fri, Dec 18, 2026 at 19:28:06 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	if ((vkms_config_plane_get_supported_rotations(plane_cfg) &
> +	     DRM_MODE_ROTATE_MASK) == 0) {

vkms_config_valid_plane_rotation() does not reject unknown upper bits
(`~(DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK)`), so C API callers can
pass validation with invalid bits set and then fail inside
drm_plane_create_rotation_property().

> -	drm_plane_create_rotation_property(&plane->base, DRM_MODE_ROTATE_0,
> -					   DRM_MODE_ROTATE_MASK | DRM_MODE_REFLECT_MASK);
> +	drm_plane_create_rotation_property(&plane->base,
> +					   vkms_config_plane_get_default_rotation(plane_cfg),
> +					   vkms_config_plane_get_supported_rotations(plane_cfg));

Please check and propagate the return value of
drm_plane_create_rotation_property().

> +			seq_printf(m, "\tsupported rotations=" DRM_ROTATION_FMT "\n",
> +				   DRM_ROTATION_FMT_ARGS(vkms_config_plane_get_supported_rotations(plane_cfg)));

DRM_ROTATION_FMT_ARGS() evaluates its argument 7 times; if
vkms_config_show() stays under RCU without config->lock, load each mask
into a local variable once first.

Nit: adding a case with reflection bits set in default_rotation (such as
DRM_MODE_ROTATE_90 | DRM_MODE_REFLECT_X) to
vkms_config_test_valid_plane_rotations() would cover that path too.

Thanks,
Mark
