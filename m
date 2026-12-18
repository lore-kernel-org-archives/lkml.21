Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621442;
	b=Oit/Aw4QfQVnx78RTvXEs1CWdlRkuHc3N4fxmqbJMLS8F7wVQHyaKDS/g2XZ+3afS24c
	 iZqpQ++ImzDl4vF9lowRsqC/y2xAamtxCeC81khLoF1zmwVPkwDBOgcUfrstcKdB3huHe
	 QQ6nqd08QyQXzHHFxxDAFhlN66Y/laOur/qR4J5vhtBqQrsUMTlo5NbKdNdKxodB7GUaB
	 1UVHAUlldpJYgbXtw0jkTTV3kvT4BfUZEHIf3MoLh39MmWjc/AWaIzJUGN5A9L9by32tv
	 Um/TQ3FfTdskWnxQ96G0W/1mswpywSNVHfeTFhvuuOYOcV5OmIPGqOIMxlZU6a1fCFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2d5eSxbQTAr4+Ml4pqOk3dmqgPhDBk4xlV5+ZUmWa1U=;
	b=gMee5RgY1E7yaNtnErMR0xKHNLY7frLrf2kw0iW2gZopNTKA+rhciHHyb8avBsjwrFw6
	 ZrNTILP9FUYZT8DmoARYIN6e/LMKg+sU8vvz7MjmJ5mSplN58Al2PW/AcOVQw5wwZM5um
	 8jvPCka/lmE72pA3yVvhIv4VhhQdE6nYp2//dlVSfx57XF6OsvTeFqKjErVnvVxiLjfTH
	 JbDOjClajb+/LM4REVVKFKl3jEB6mnB5O2aoXYE0ZoV+FI71tANM0WD/lvMAdLEKacXsQ
	 5Zco5+hV5FZ3KkXsLMBNm1FN0SzwmfY6PFFQ7ZOimC3bM7QNvV+18OAWtbZb3tQhyhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PtxhL3He;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EEE606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39EEE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PtxhL3He
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55f5dd35dd8so24191511cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:17:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621441; cv=none;
        d=google.com; s=arc-20260327;
        b=qVHKzr9oedUBl0OWGrYMoBziyeqmXZdmKOW9FYIcCm0mEV3dX2wPU/GWlJqtiElHzT
         mOKyCilfVIkz9MszXNUQCxecnyvaGVzQDgDjOsBF3IrTUEvxYiRrA751f7Gt593zLC0s
         04DuqsnU4qcs0riG2S0rBecYnlT9leAaBJthv7i0IJd4KnF0YorLFRay0thmrIOkxwYN
         0a3i4w9rb0a2vjnwIWwFlRVX938rzS+TKVSNNtjSpHtk5zfsmnOt4nUS5wgZO7Hkj4XZ
         N9PRfrWh2YpSLslgdkxjXOzJdUAsOZTtNdp/hqWHHbaIk/G3HFWNErwLLUbp5zMSFCCN
         k8ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=2d5eSxbQTAr4+Ml4pqOk3dmqgPhDBk4xlV5+ZUmWa1U=;
        fh=RMszpQDQJXy/3PmCtMIGDKOeNWafqwFh8alKIaYPAHY=;
        b=apItDVpQGDx3J/LCDO8hB4CnO/ooH0pIpAHzX0PoHIJcBfBkOVO8KJe6RXHwLAwh/r
         p4WyeX71MKQ1LJ9lil6pz3oZHsvVjsvRGuKpLWn7aMQYqQ1Ez3cGP0sW0+JNHn4KNbIs
         GUpGndPNEEvBG7wGnbnbb10KcP8U9Spl51QCUsfDmVbgMudk6+yECFHMyNzV/O2lbl85
         wDD8cDBslXuBLbYA5opkLO5RxL73VLAu8yMgRwafcMZWvXqHX5KKGcZoOs/PC97Qqqxx
         T1slpbUG8vopFq9nRgIWZG0+zJFm2rOfOkuebBA8qh0+i6scWKV5fuzEKqm5ofKb0Z9l
         tMig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621441; x=1798226241; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2d5eSxbQTAr4+Ml4pqOk3dmqgPhDBk4xlV5+ZUmWa1U=;
        b=PtxhL3He/RoNWsBsmkkRrOqTje41NAh74EcnhQ5GoQ7UV7L8OXn2j/mPpkVSPmlrsz
         lNlY84b4Lqq2wGvBkzYEqrdiFvDZJwNyMPt2LEfeP55iEzv5WMt26GeL6ynEw05AOi2a
         IvHfSbwRiivI0MtsfMKd7lFIxmGabdzEA2vzeXSwoifuP8bXk45YhpcVQuGZVwcE4hyY
         nuL99PQzEyms7HiQCalbKLyhWX4wObgG0as6a9bE9/cIYp7/x7GelnCz65NUfyi2sjqN
         1hZIrmx0OAIztuUGFzNwdXQKKtmQ3Nq/bob7q1gURJfhiPeG/KTuaHAfN8/avXP6714Y
         EyIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621441; x=1798226241;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2d5eSxbQTAr4+Ml4pqOk3dmqgPhDBk4xlV5+ZUmWa1U=;
        b=AJQUvA3NQOWEvgocpRcBhSF+xTwAQ5uU/KfCKZknWz7OKlxJ3MpTfaooR181x2BFNc
         PiEbOlVr2hdDuSSo3O35ZDV+KrJ8DdhWwjKAgyGYOe+RmYyrPZNem5NUD6NLBFNKJTA6
         lcxvgJ5oZXiafUe0KiW3xJXReUufRCXf859ln42i5UHx/hyqH0wna54oqNH/9q6afD2G
         tvLsNK9CZBXoHgqfhxiSwWhrkEAVhcSln2ozl+DM3PO8rkYDVNNJhbg/j11OOM+uD4MN
         wXnSphhoUsseDlEcuuly4mXQIo433VTETWJGoRhHA+1rxFQ7oH+iM+20yWTpowBi+9Su
         izpA==
X-Forwarded-Encrypted: i=1; AL+hErFHVxqNd42O6Ar3ry999jk1zhM3Xca9sk10vvOvPwNyf1b96T05brb0cdWZc49+xWm5L+hG5PdqcpNjEXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkGDfELDBTUKkasp3eaMWja4cDhvjJ5zFPO5YIgoCV9v9VHzh8
	dXA11yoEy/pOu3Dq/IvBn6t+UtWJodsbOOg/q1zVrR1WgoRb+/lTwmUWrL8W5N9wT6qYSedYaqF
	401AGOkBsTU50aGc3LJJmB27dfNzAenrpDEbkIdrV
X-Gm-Gg: AZFdTZeYOoND7aYyS/dFg0HumuYN9wjhb/yRh43sGXbYgr9XgJ0fvApDmDEO+lkvW6j
	JhGAKBdazDijAh4bmktK3KJn3yb3+RqZnda4achLVlJG5PtUzPt7ZYiJ9JWlzlxttYiYopkDaHU
	ureP8SVXF7WNEKqzQ8KdEWFKyEtvom0atwAX4b16rm2ZWb9aj76Ljngfc5rgOITEWjPrkQoV+sK
	hRCsGRc9cfysQoyVX81cQV6jU/IZ/s1G705jB1ewAsHgiJILwO30zRDYwDJ5ksjEECRHQm5rTo1
	k4fA6aYDgvH+GeJO+c7gnYVJiTIiAVXD7QwulYqmNeAFIvnhlcRq44nGPghq4m1x8kFdxMx6GQJ
	bMMjDUmrV0kUMdF4A4RBLhMmRNzTiSdFXUOj3DEdC48RuanpB7fixTTpdKE33WWHEgoY5SLLynr
	BfsXL9/dSrQg==
X-Received: by 2002:ac8:5f13:0:b0:55e:c53e:6b5f with SMTP id
 d75a77b69052e-5605d00bca7mr56817901cf.27.1797621439874; Fri, 18 Dec 2026
 11:17:19 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:19 -0800
In-Reply-To: <20261218-vkms-all-config-v8-23-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-23-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:19 -0800
X-Gm-Features: Aa3M54oM9WVlF0Q2-69B76p_n-dQK-3kSkfnxhVEdy_LzbJCvablx1UWuCAPKJc
Message-ID: <CAC0gqY5w26d4-O52TYbWWagEW+hC0WaQSJ9k=ssbjTM4f8yPNg@mail.gmail.com>
Subject: Re: [PATCH v8 23/42] drm/vkms: Introduce config for plane format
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

On Fri, Dec 18, 2026 at 19:28:12 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +			show_formats(m, vkms_config_plane_get_supported_formats(plane_cfg),
> +				     vkms_config_plane_get_supported_formats_count(plane_cfg));
> ...
> +	u32 *new_ptr = krealloc_array(plane_cfg->supported_formats,
> +				      plane_cfg->supported_formats_count + 1,
> +				      sizeof(*plane_cfg->supported_formats), GFP_KERNEL);
> ...
> +void vkms_config_plane_remove_all_formats(struct vkms_config_plane *plane_cfg)
> +{
> +	plane_cfg->supported_formats_count = 0;
> +	kfree(plane_cfg->supported_formats);
> +	plane_cfg->supported_formats = NULL;
> +}

vkms_config_show() reads `supported_formats` and `supported_formats_count`
under RCU without taking config->lock, while add_format(),
add_all_formats(), and remove_all_formats() reallocate or kfree() the
array immediately under config->lock. A concurrent debugfs read can hit a
use-after-free or observe a mismatched pointer/count pair. (The snapshot
model removes this race altogether; if keeping RCU, this would need an
RCU-published immutable wrapper freed via kfree_rcu().)

Other items in this patch:
- vkms_formats[] in upstream linux-next no longer has DRM_FORMAT_RGB332 or
  DRM_FORMAT_BGR233, so the vkms_plane.c hunk fails to apply on rebase.
- In vkms_config_plane_remove_format(), adding `break;` after moving the
  last element into slot `i` avoids scanning the rest of the array.
- Please add KUnit coverage for add_format, remove_format,
  add_all_formats, remove_all_formats, duplicates, invalid fourccs, and
  empty-list validation.

Nits:
- Add `const` to vkms_config_plane_get_supported_formats_count().
- Change "too much formats" to "too many formats".
- Drop the stray "by VKMS" line in vkms_config_plane_add_all_formats()'s
  kerneldoc.

Thanks,
Mark
