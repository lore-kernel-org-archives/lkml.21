Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621526;
	b=EESQnezLMQQxJtL6Ht1hfQqgSXpVea9ln4yjU2rs0NBA2fZzKjEtLTlyne/NtZlw7z9I
	 vU3crtQDlr5qP+h5FDZKPoZ7Lj7qI0RPzsCSL+/v+86dpd9D2mN+FDRdMbADo4Woo3EFz
	 YIoe5Q5l2nBu/zrZcJVM/h0TFgtRw8dgX6sS9GecOponNucKI5H4ya7QDLlZtZKk+7nws
	 0n7G/X1I1WAMIylvrNhqb+ONU1Fj2vsl8lgIH4UsgZqfI0GFz+q0KEkuqB0Wn65G4lXrf
	 5FAOmswb67dv3AujpxnSUIw0B2qXFyBLnzAAzsfAE/+QGV8I0ne/8eqnYURLjCXdEIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4HkHZ7BMRrJoGVu41iIeWOD5g79ujNDbb5eW/622O4c=;
	b=UfjsOstU0mr8sglDk+ERRt0ei1UeUQFI6If0DOEO2LT0b/BfltbgrVmnHzx09qdkTFX3
	 c1QORn4gAIBq926MJxwujXh60tRqj+qfxjapeqBgkjvhFJ2M/hBUKiFPRBC1CTs66HlQZ
	 e6l/YvO85bYTW5B2vhN21cgjlCRg555mM3sVaWNO1Pft0IxBADaEAdDYe/9GAug2ZFLVF
	 Gps99GYJlhTEJwYeGW8uF7hFWPmsh8Fj18GtHOy438Hi8xrthBI8vxJiZybQyt+XQC+Q1
	 WAgECjqXZvW+GTGuJBwTTUF0lPRKwAUVxDGJanl7SL9CKsGpIGNXpGX08pc3UWPa4Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nWGCXOsb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D32606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D32606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nWGCXOsb
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5604006459aso18681311cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:18:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621525; cv=none;
        d=google.com; s=arc-20260327;
        b=mxdWkmv8EKbxcV2DRyM0aTEJhxNN8j5DWnYbyozMyBAwUR5AXO+m8xmKdPv7oUV6xV
         UktYzVjqFUVhMHfDB2kOG2AvF6PiyG11QIssxwMuYUPfd+kanGXh1ys9vKbylP2GXo3O
         qhTM/K2BHqwffJNd20kCL9/yxBkpYLOHgyAyqUxwUWGt9BpSQkhm0r7kxsNRtxmcicUM
         qeNjDHhsui73rHoLa8tQc69UmmvSKJ8ox4h7xWNW326MfwnPEHGPlW6iOO18Lu6fgtAN
         3N24tYa3YOXhFeY9Tt9bvg3e779Uf2+ZebyLIPbJI8dVwvJZpT+46VNXNCIV7bVzQl1U
         6wgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=4HkHZ7BMRrJoGVu41iIeWOD5g79ujNDbb5eW/622O4c=;
        fh=gA6Cj5GxWAyYxPzZV2FP2vlMgQVYTFXt1AGzdmhW2cY=;
        b=IuC4KiKm7dlDhWY+856ECFqicGaJzoGsPmjKMl5sbujZ7hNHzP6KGS70bBO1uqhCNs
         Nm/LoEbMVsTM0qjJO9JHy7QaJpYfI9rNL9dXn1Ey0Jd6jwHvoYtYWCOCURZLE9Ia+Cyc
         URYgmIEeAY8tV1QYz0+1Y7mYFCN8bH4FhneiLfvgCiO8+Wqh/4hVl9iX1sUTyrF1DGpo
         YVirlWsyvHHg3ULEA6vM9LY89kli5AtonhAeLXQz93Jm3HqyIex+WGv3JUTejEGx0e54
         XZKho8boL/ihhx5Za211G8SGKF/EfL+3Xx+18tExbSUUe9CJuKHz4yDn1MPe6Drb4y+D
         kXzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621525; x=1798226325; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4HkHZ7BMRrJoGVu41iIeWOD5g79ujNDbb5eW/622O4c=;
        b=nWGCXOsbW0ZMwIDkCsYPLSUEB3iH63oiyF+2b2FmQB3V6FOOo2oyrEi85zhrXazYX6
         vVOULOcOmSu7AnGhSVKGhv3GD8xlT3rPSrII7pOnnxNCx2h8BNrL2MbzrrAYnWQFjDbM
         70CW0+ISIVqzKcliTD4/09vzx+CHkcI9XLFTSlcapW5+f1HPdc7i/OXR8esGMUmpWR6w
         moi8nBeJcQQ00ipRGEqqCm8yV2xfQOxP93IDsnxn/Ce4jxI9xcozoIQe8BMVZClmbWe7
         Wp7mLwXaLCWrT8HZP3zFXuwnmVyc/hIBF2jazsCGnVKPZwFGA11i7j3DVh0Op0mKIwM6
         AyiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621525; x=1798226325;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4HkHZ7BMRrJoGVu41iIeWOD5g79ujNDbb5eW/622O4c=;
        b=ffeVpvv9ejTEh22h9DDXEB+faP0GF+ItghY+HBvC4UkRG435ObztMA0/L0wo/KZz8s
         geT45yEcMQiGS7O0OREXmCj0zAWlNEnrGAtXhayeA9fR1YokBygO+8VhRqUEFqSeHuqU
         f8O0a1SZ6hqyPUDEWemCkF+M63uZbjSzOSjPY2we0L5bJgyIV3mGQztlAml376/UgA2o
         SGIBgEU5/ansygbpM0o45slcoFQY8lBq6mR+lhZ6x6hB1qhcGt8S1b75RmOXTYbhHUjO
         YWBgyicoSGfz9b39EWOAjXKSAId2y7z15Zy5jDzEhL/UR8J3AfcSdyg8+862UKcxQkuz
         40JA==
X-Forwarded-Encrypted: i=1; AL+hErE2GdwHRnUfEbOe7S1uLD3Md4QwizWFLAFtv6Mivwd6e/DJKj2ztjsqv9W2SJdqzM77fwlF+bUsF9oc/xE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuLCE+n8OwBh1RV333mHpVqXHD+O2dDGSk5dDtCfgimDKJGXp7
	wEmYhHb/YgAwxPN0s7iovbtNrZht+a7amz45sG7yzQdiZ1C4xIWRfq+Htam5DSCnCXHFvoiCmGM
	03Nrm1PAyr8C88ZRIUNdmuVAmoE3DhackndQAyMAl
X-Gm-Gg: AZFdTZfsvnXulkl5oXZe1LuIrHjPWkNvzSPw1HtoKnGddWUccul27MNhqT9j2HfOjuY
	2RXQw/Vs5L5Ci069sVgCOKDXnx7Fi2+rXgNzptu/4aiD2DeiWY9PCjaGm9nya7Aas7NyTsSDTpm
	4lNKUD2m0hrhdPTIMTri1isR1hmQFhHN9ARvhw5k+feBuUPvzl2UXwcDd6qam58nqPXAWtwDAO5
	qStNG9vfD3clxD+vntNLW58zBf79dgX9G0GboFBZtZlyQD+MIklxpG6sEvydhH69SugSsicolg7
	H/Cyl2knrBRgnNaxs3/tBnBEgdtHEVNomEdBbDW7TvgIt5+luZXSDgXqXB9yDcxcFfewwjKEcIj
	RpB0qq2ewW6biQG9VVPCXbCN9dnSrgQK4D7yQQcRwC7nupBVE8sSy+Eb08D5PhJGg/28FYb3jYZ
	wFZNU1/Raziw==
X-Received: by 2002:a05:622a:a946:10b0:560:3d60:c7e3 with SMTP id
 d75a77b69052e-56050af2d2dmr96884821cf.57.1797621524316; Fri, 18 Dec 2026
 11:18:44 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:43 -0800
In-Reply-To: <20261218-vkms-all-config-v8-38-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-38-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:43 -0800
X-Gm-Features: Aa3M54rYTPEIy-myGSCU3gWD7pIfo8QG0ZIPvvsaLFpoS0cWFbhgD4nIy1XDPHI
Message-ID: <CAC0gqY6_HAMvT+ezcb+WdibqZXwBi9o5UVD6uOD8AJftL3gDTA@mail.gmail.com>
Subject: Re: [PATCH v8 38/42] drm/connector: Add a way to detach encoders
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

On Fri, Dec 18, 2026 at 19:28:27 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	/*
> +	 * The caller must hold dev->mode_config.mutex (or run before the
> +	 * device is registered, when no modeset can be in flight):
> +	 * connector->encoder is written by the atomic path under the same
> +	 * lock (drm_atomic_helper_update_legacy_modeset_state()), so these
> +	 * plain accesses are serialized against it.
> +	 */
> +	if (connector->encoder == encoder)
> +		connector->encoder = NULL;

I think we should drop this patch and keep `possible_encoders` immutable
while a connector is enabled (returning -EBUSY in ConfigFS instead).

The locking assumption here does not hold in atomic drivers: per its own
kerneldoc (`drivers/gpu/drm/drm_atomic_helper.c`),
`drm_atomic_helper_update_legacy_modeset_state()` is not serialized by
`dev->mode_config.mutex` (nonblocking commits run `commit_work` without
modeset locks). Clearing `connector->encoder = NULL` can race
`connector->encoder->crtc = NULL` and leave `encoder->crtc` and
`connector->state->best_encoder` stale.

More importantly, `drm_mode_getconnector()` (`drm_connector.c`) reads
`connector->possible_encoders` twice outside `mode_config.mutex`: first
`hweight32()` to check `out_resp->count_encoders >= encoders_count`, and
then looping `drm_connector_for_each_possible_encoder()` to `put_user()`
into userspace. Mutating `possible_encoders` at runtime lets a concurrent
attach overflow the userspace `encoders_ptr` buffer.

Requiring userspace to disable a dynamic connector, update
`possible_encoders`, and re-enable it avoids both races cleanly and lets
us drop this helper.

Thanks,
Mark
