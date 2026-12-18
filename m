Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621507;
	b=2WZJrVx9U0D0dfC2ZJx3AZBN6oj74kYvR17jLTAbVDQexWb7FtpUmw4Pcm9FGGCxvxcc
	 rUeOnmqdrp+Rghp5d6PY4cXvLJvRuHBR1ZdQ4sXrKXSbVlVOL8ORiAcm5kzJi+8upGOTK
	 AJ6skSiKMnhAniEHT3EtLv94zRmjvD51wLl3tPG17ECKb1ku816sqC66xiu9a8IhL0SqB
	 jhfmYoSzmVHkY2bsiVT/HvMquFV1Rjvl3hSEUWBFRs2e0Yc5T6fGHg/vFx3isFRk56Eaj
	 HSSFCHwGRFKN5BXv/tSHEJC7n6Kpje8KojHAqoTG15WMvbtoO0wx+lTQw9QgFW3OpYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nR8UEsMfdYoFwtx+ZbCcFnFK3YPp036dNl3FaQ7gm/g=;
	b=X8K49ferFdJDb5no5ZXswxynudCH35rxSUJPehHq9Y3y47rd7S0TxM27NbEZUkMOWUzr
	 hvxIOHTn1e6kK8N+Map25GxZxOqG7nlY0wT99AhVOvwSEIjAKrEN+Frdyv69dAlYvHEkQ
	 2o1PKEwvDNepuYyB08T+kc6kz5CVmCLldUoyamBxBplUPLo9pgsMYWtzgWvIbtMx3ILur
	 318g4waZn5LJqWpj6UQK05tPpxts3emWX1a43qXHcJcEl8bCEIAMx/2n4v0HyC2asEr3z
	 LrzhT/S5BBjoverAScnlXZKOG/IRqg8lTxLX5bjSISfZRElMYdBu/wFPtemG6b55VBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dmQ10YOU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68AB1606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68AB1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dmQ10YOU
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5569551d19dso9317681cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:18:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621506; cv=none;
        d=google.com; s=arc-20260327;
        b=Ub8fc7Vwli+ZSiK0IY9qnHI38yUyrS6D6t1kNkxBfmgBLLAMaMi7WuhTyStrwywhkp
         msMC4fyBbla1BiFdBHpTvk9GUiwvgHzBJyf8T99zD8HvyD10LMrJ3GMBS0GbevhMBhzj
         SIBWBpKDecapL7VB30bOstmXllb4AGANABa4VOmh0E0kPKFT8xKlboDCcCcV1824fnKW
         ROGLw/llwWBuHMOaORHZpmxxMBvt3A8JbqO2PP3+9jvv8TNXocR+7EsbrHDKtdwMxrCO
         iR47kD4VHh+HziEhCh5BjH0GT0RfE1uCsHYg0HXZW89johBVK3LxTqDS3XRIS5MV/cuD
         Jcxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=nR8UEsMfdYoFwtx+ZbCcFnFK3YPp036dNl3FaQ7gm/g=;
        fh=O64zAX9ndUB9kjBDxDmmtTJP4pzyTvqaJaxfu5juUJQ=;
        b=W10nbMEaHNbA0m2uGL5TxmaA5N/jxqDDDoASOwWV7FOpfY0avawonIKhv0QGr9W3bq
         epxhzeH1OKItDMZ2dXD6+rptcBOgIDgAPitdZTvibvHS/ugHqeM2+QVG+KvRgRyAS9Rn
         A8o+cGgY3WYO/zOv3B0VfgRos2IBXDV9tKbjFhaW7EFmu2gzbqFpNNeElf5tB9XDYgJv
         UK2xrlSgQfKPF0ZjVT2ATAYQoHtU9/6ZAPcp6iIWoO+SJF1+sldj7KO5IueI7GeP3NwK
         055/y26/zMFEflIHxfD2+KoCBF/lYSrfRzBe0CbD0WJGyf3B6epVD8K36PcGmB0XbSvl
         vkXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621506; x=1798226306; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nR8UEsMfdYoFwtx+ZbCcFnFK3YPp036dNl3FaQ7gm/g=;
        b=dmQ10YOUiTRemdVE6sCaQuzf+bEXnVXRETpzX8mk5OlY/h+EMZP7cf5tji7RbQtZvj
         PxkAjgjYFWuuI6l8FNcQf0/WRVzYn6p3n3R/5WGoedVOA3eZm/MMXInRK6Rb1rVbliK7
         QnBWeZaFp8K4AK41dVgrgNhl0M8v7lh8JcB+m9aqrzVWqRGSPOFzPRGEvTvoB5zAGmA/
         vLUD6R+fYaLEmhIa7NZT2NvoHsdWjB+8FoixBd56UFPzXJ7uLoQV+CZa4ge6DXEvZCmq
         PrXzhnUaHFOyqZxdCtMYVE0HpQNbR8UXDpLlV5J/+StsNBS0RjGpzGeUD1VUlw3yHv+k
         TDfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621506; x=1798226306;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nR8UEsMfdYoFwtx+ZbCcFnFK3YPp036dNl3FaQ7gm/g=;
        b=JnTklquvDK4orASMuyhnZ8r8BFjd+LKeXRhRbjaZwJww8glwM6F0oPB4MUK9331IgJ
         xCZW6kPaLAgrKV6cdAh4uBTtjdWxAB3ppngnUr6VpRgVIu8hZBYHp5fglLApGgk9S9uu
         oAcjcm1D7NGe8tNTBt2R79B6HBtCusSgSQB6nPLzPlJfVnqD9GiCv7OhQG4Q/xXMg85g
         1vydOlaNBsGj9mvMs/xmTRka4qk+H/UqLYxzTHYEaQruGKpT7oGG2XCVD/8RwsycSxKj
         lV5UBqXscVt2ZEE8Fm4N6upjnoW83aQhhXvxB1Li1w9BQjwauV7Flwuv+OLmJXWWTNMU
         O/1A==
X-Forwarded-Encrypted: i=1; AL+hErEE9REFIQ3EBi1tOIm2IUZI8iUaEanHiicOTScHnSkYxZWsFwCXjphPzt/eAV+/4kVXMY/Oj6/SJYz6qh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRmoDobKDjU8S42J0aYb7vJr6LVRLDljTfHa2hCV/7z4a41K9z
	XzK7kN1EaelmuQyO200sSZtnEADDbaixMl5cL99bG2nSO+HTyoKHwuMtXBaiajRcmEEGg5UtSKJ
	b/VojPwQxyilR/X+y5tk5lIYavVpTQEMIbD163VXz
X-Gm-Gg: AZFdTZdgvkcYfgDJlV4HHRDNRnGshDlVq48lrty9z+AOoGdpmF2k4PcUWfWWubLKwug
	tphsCXdKS4cyzH5tKyGjhG69hboKpjD8vObkxwPZWG/ySY9edabAScyW48qL4t4BJlH6Ekx7W+U
	6ivGsm9N5GVWe2LtSw0gvKl8S2WMU3N3SCnBhG/hmgUBRkLw18GTpSy6Tql/gbvbBdjTVC4ItCJ
	dtpNg2b6QYYX9OOc7lpr0AMObVM7+oHIhZpdxSOptrN1nUVFv7/p1pnT21oKWhcDNlwENRRtnr2
	2zXmMNv8l+9/5iVH43pmc5tJr7ykoRCOvFhwI3vMinfTH982P17eBHLBaq4oi7FunkMePlujYCf
	G3ZMhO23RyBzJiUgdJLME2L1RMOJEuom6myBtf1tg6FSoNSUHxnbOOD4svRO6steu0zgwc3rgBx
	62f9Kt3gdWpCo=
X-Received: by 2002:a05:622a:1c15:b0:55e:b0c7:532 with SMTP id
 d75a77b69052e-560669b9626mr16914111cf.22.1797621505611; Fri, 18 Dec 2026
 11:18:25 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:25 -0800
In-Reply-To: <20261218-vkms-all-config-v8-33-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-33-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:25 -0800
X-Gm-Features: Aa3M54qFBfqBB07uLkBIoT9N4KkYYBp2P6oylpmPsQtH392QJX_OtoGFuS_lozw
Message-ID: <CAC0gqY7O1QkJv2gzp331O1SA7Jtyk9V8ZHvX8YRfCqRfU51uVQ@mail.gmail.com>
Subject: Re: [PATCH v8 33/42] drm/vkms: Introduce config for connector
 supported colorspace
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

On Fri, Dec 18, 2026 at 19:28:22 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	vkms_device->hdmi_colorspace_property = vkms_create_colorspace_property(&vkms_device->drm,
> +						DRM_MODE_HDMI_COLORSPACES);
> +	vkms_device->dp_colorspace_property = vkms_create_colorspace_property(&vkms_device->drm,
> +					      DRM_MODE_DP_COLORSPACES);

These two properties are created in `__vkms_create()` after
`vkms_modeset_init()` has already run. Inside `vkms_modeset_init()` ->
`vkms_output_init()` -> `vkms_connector_init()`, any HDMI-A, HDMI-B, DP,
or eDP connector reads `vkmsdev->hdmi_colorspace_property` or
`vkmsdev->dp_colorspace_property` (both still NULL) and passes it to
drm_connector_attach_colorspace_property() -> drm_object_attach_property(),
which dereferences `property->dev` and oopses immediately.

KUnit only misses this because the default device uses
DRM_MODE_CONNECTOR_VIRTUAL (`supported_colorspaces == 0`). Android
Cuttlefish configures eDP/DP/HDMI-A connectors, so it hits this on every
device enable. Creating both properties inside `vkms_modeset_init()` right
after `drmm_mode_config_init()` and before `vkms_output_init()` fixes it.

One smaller design note: vkms_config_connector_set_supported_colorspaces()
and valid_connector_colorspaces() allow subset bitmasks via the C API, but
vkms_connector_init() only checks `!= 0` and always attaches the full shared
HDMI or DP property. Either drop the writable C setter if subsets aren't
needed, or create per-subset properties when requested.

Thanks,
Mark
