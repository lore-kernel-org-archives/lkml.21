Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621534;
	b=ibfL7v4eJ1E/fopE6sFS2ilnP+W4OloUmWcoiBjlPqGBq9pddjmd5FfIMpq4YNEMH2HJ
	 NhS1laeig9J0J4/RVRmc82LnYdmPqTw6RMow/hp+nG9MzwzDaAPr1lWkY++ohKH2C3TLV
	 yTfBHchLd9hgOdSuxIts/N4fvg4saIng3imKjE5R6HO67gUwTdxMyYi2jGSY67ZTQYnpp
	 V7Z7QOquWkYndIboTS1Xzmsn2jbzQbxmej/4Cb+queFvTJ+9G1eUYNku+NZd7c0a8iv3N
	 PYNa8oN2rqAotsJp3zFbdvOMfSUJkqepPcadzpeJNL4UvrbnVzjxkaDMaUJ44wfQPzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hEs+2+SfRMxQU6Yg5d146em1Rh/tmM66pyfqBaJFzUw=;
	b=NTukwqbv/xDR19nGaQ9W3XNJHKNKzJRT0iAgwgjwZdX6i1TG16MFZcw/AyfOw7kiEyvS
	 i4k2qa8TNCeY00wBWEjupQ+qlTx8gjF/OHjbIa+WzNBOqI9TxU4voIEUfqg2uqnATdQEY
	 wZ/HeFRVwD23QUOOn0Z4vcIgG/6cyLZjK49IAG+Gns4dC7KjT6xhApzDuiizILt2lxUzj
	 NB1ZeGumkpM+Ic1Di5QnJN99kKE9FGjHUZ6ljLphz98eW0M/eP/0LW16FflLgAHZTyuFb
	 yjS9Amtfy0U4sqtWZLkeSnRKFnFHijPKpxvxTQH1ZpYqNdOQ279O8h6bbi6GpOKviXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=On+k1ZB+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A283E606A336
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A283E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=On+k1ZB+
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55fd7f75ff2so26305891cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:18:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621532; cv=none;
        d=google.com; s=arc-20260327;
        b=By22x3uFeKQtF2Hc/6dpyb/FoXPB5ljtIZW6Z7+pVC3CdKWklx6+AY3xpCl60nCOTs
         wViLV6sCsoFO5kluqqtwuvgBvCF5Al7iPwyPNpS0mznAoV4sc7nGfZm6T9Gg0LlasgW7
         7n96L0/anLSkICL+yOPYpvzcwbHvLWygaWQtmN9xM0+kLwlHkSr2Y7+TZQUEytP+aNEB
         Itw52dsLGNtjoYk87/F5SQtdOqG4e5tXFvs6CqQLuUpWkf9DSh4hWM0jPtjYR0J/LB4G
         IgQ4F+RZm+nqDtMWVizjUuaKsPnITS54F4XjixsmM/nb6bu9rSXaPEtYUOOABowHqHgm
         7feA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=hEs+2+SfRMxQU6Yg5d146em1Rh/tmM66pyfqBaJFzUw=;
        fh=tlrQL3JpBDYO2jtABCHLrl633S5x1u7fr9gYqS9s9mY=;
        b=ojYI1lN6/P2+pVe1GqHGtGdVUfxBi3gJ1wqGb68MdK4/bhyvsexJIHzb0niNiJJaAr
         OWbarQzdYmp85eQBGCQ0eGNsTSpz6sxPQDlLZNdEG8kuoctUtBrGSVt4We7lrnTnk0l8
         2bFOwe4YbiAq6hsUai16g3UYyUlg1rLUQt1VrJbr9j43yWm+OCaUoa37Fv7HGCK9L5Om
         Ooks3eoo6K2pikgPZRtUc8nVmhGcrBksy7AWzfHvmdZrg7rfNhYbjoOwQvqrDFkMLacp
         vomrAtJwdwY7uJRty4RJKknmI/tNJG1+pu+zLNu9mW/KLrkCHbM1yZBV0uKZkt7JPtDv
         nIXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621532; x=1798226332; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hEs+2+SfRMxQU6Yg5d146em1Rh/tmM66pyfqBaJFzUw=;
        b=On+k1ZB+9FTcDLpGSJw35frL+mauBnLm4nesUEpyvlxdThhFVFEQvjrnuVVA0NmMPW
         ZdkpVUScD3QcOx9X+ceLg3lEls7670emRDhnzo+9JrRpIhbI/nsXi8H7Ohwyw+vRdB/k
         BYnVn3U6ZlfafY5NE4mOsxGcte2EltWremUeHRF9U3zloxfP0SNM2yTKmizug0zqMdUr
         H2C75G/ZnhWWUjJxCa8qn2bsSuQ18PWJgoxIHgxQ2JQoNrwsQkB+pNUP3Lo3BhisV3DD
         bGDpUiuChL3aXsRY/fMZDGvzKy84MAiW8rspYMYPXRHKUFTBCtUgjMk2NZVxCEW2n++9
         i7mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621532; x=1798226332;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hEs+2+SfRMxQU6Yg5d146em1Rh/tmM66pyfqBaJFzUw=;
        b=rsNfNpIoH8cLQahELFdvOlVMwF0yxUx1I0KjOKMwm+qfHl4KRI7pVQQiUp40gvhjGa
         f/H1/Qoqg+rZ6HtQctmlVcS81yFnxbr8kTtGd2DtZYlm2cIbu8XN4GKOIGd4vsxhFE/g
         7qGoEFwJaFybSrRUYw+Z75V4v0cql+5/CzWyJS9lJGT618asWcnlNsQvQ/x7YHHOHBc0
         /7DeXGFce+gxSCA5DlN3P+osE5nDZRU7wfrC9f2MftZYpWK9wNiBBAVK/X7OratWxqOK
         hbkx2x9UHbKUzHKkUI/61oe5SuRXxzOQ4mCnKbbSgkJCbMmLDroURfOCMUd9OTFROAIJ
         3R7g==
X-Forwarded-Encrypted: i=1; AL+hErFXdweVur1vtbnT8GR8tYkcXkLLaNzD1K+z2/l5JMZ7agf8+vbueDXszKvUVmGqKtdjeR4tbqLYdaEXRpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3/ThXoOOEn/I5dyZ3Dj7HMcdKCbKPJWRcksGyHk6cMlWAbMlj
	Sx+w26D3SQcHSnw1t7N3B6y5f7YA4g8xzr1xR9n5UcmTIWBVeMrZ7sOi3SaIUyuXdZ7Y9RMwYhp
	nNqlGf6s4h4nngc7/yq3EKM5QNRwgHya3yC7GM89b
X-Gm-Gg: AZFdTZcIqIXWfH3TThbtdNSpfMFhMQR9YNzyfxJc+0WhqnflP2lzEGg9DA+sTPRoZ0v
	1rip7J9H+hdHmOgqhzePUuDDGNPcnOko26q7Ixcm4zUynCqhYJ7QAn10KDuvKo57BJZ5OD/GMmI
	gj+XLAZL6y290kGsHzZT4MwB3/yrWqBl/fldvGRG8VBsGUkWOALEXeHH0wVX2iDX+urYBw6x/4L
	h3B4mkbx8Flzj/nC78GmQEZ/Tyv20XxcD9tHFa/JQX9uZg0MdSZJiDMbvLhlWpcL2Yd/h3ite6b
	zUlzBz7PYWzvMyv6JtP/BbQ9whP5aXMZuKQH8ZdovwEhGdFAeysa5sQOBtX0AI2flcD4XuGhmj5
	GZ+jWAxDGecoNagUUPTH73arNr83HntsDvEd513RBVwh6O8a/wEP4cc/NbCA2RrbT7ZGAPyl0Z+
	j4wK7Z4uo+iA==
X-Received: by 2002:ac8:5a48:0:b0:536:97a0:cce1 with SMTP id
 d75a77b69052e-56050af36e8mr111805941cf.52.1797621531356; Fri, 18 Dec 2026
 11:18:51 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:50 -0800
In-Reply-To: <20261218-vkms-all-config-v8-40-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-40-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:50 -0800
X-Gm-Features: Aa3M54o0wK1tW2gcJbyEyJ11DeCeGZoSj5e6EKjuJHtGB58KcT4-PJ8x5cKtUEw
Message-ID: <CAC0gqY4bhzJK=bbbX8wAUGGDMsXW62kPxV=hy-LUmE6=aXSDNA@mail.gmail.com>
Subject: Re: [PATCH v8 40/42] drm/vkms: Introduce configfs for dynamic
 connector creation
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

On Fri, Dec 18, 2026 at 19:28:29 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Fixes: e822da2d6a205b79429509e111415a0a04864c05 ("drm/vkms: Add dev_lock to protect creation/deletion of vkms devices")

As on patches 02 and 12, please drop this intra-series Fixes tag placed
after Signed-off-by.

> +			if (!connector->dev->enabled) {
> +				vkms_config_connector_set_enabled(connector_cfg, enabled);
> +				return count;
> +			}

While `!connector->dev->enabled`, this lets userspace set `enabled=0` on
a static connector (`dynamic == 0`), which conflicts with
`connector_is_enabled()` (`!dynamic || enabled`) and leaves
`vkms_output_init()` skipping the static connector or creating a
0-connector device. Rejecting `0` when `!connector_cfg->dynamic` (and
resetting `enabled=true` when `dynamic` changes `1 -> 0`) keeps the two
in sync.

A few other edge cases in `vkms_configfs.c`:
- `connector_edid_enabled_store()` was missed when adding
  `connector_is_enabled()` to `trigger_hotplug`, so writing `edid_enabled`
  on a disabled dynamic connector still fires a hotplug uevent.
- In `connector_enabled_store()`, the disable error branch (`if (to_remove)
  { if (!vkmsdev) return -ENODEV; }`) returns without rolling back
  `vkms_config_connector_set_enabled(connector_cfg, was_enabled)`.
- In `connector_status_store()`, status is modified before checking `if
  (!vkmsdev) return -ENODEV;`, changing state and then returning an error.
- Per patch 38, `connector_possible_encoders_allow_link()` should return
  `-EBUSY` whenever `connector->dev->enabled &&
  connector_is_enabled(connector_cfg)`, including for dynamic connectors
  (it also currently checks raw `connector_cfg->enabled` instead of
  `connector_is_enabled()`, letting encoders be linked to static
  connectors while enabled).

Thanks,
Mark
