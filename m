Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621329;
	b=E1msLu6YbZWvE4DBapGdQJJdZSB7CModsA6h76MfvYRdo1MX+idt3JoARmFDRpMCNVOz
	 mUeHmhTwbpRr1RKgN+qRAmS3S1x8m6ci+QX5k1lF5fJyAJxhqIGsy4uYxtAe8sYgOVuHr
	 qduGvmlQk08JvFy2ppqwJYErK8u2F5xeERYiKoo0FRYTc3SpoDqQMciD1VcsSWZKBeXPn
	 i2F687/RDKP8eMdDgwauvT+j8KDWzBjy01A/DZ6O+4NOnrDhtj7ie0fuRZ/++E4/hMJEM
	 fVgcOXsldtPfc9vSPrRdRm4jJmhPqze5kROywBg+eNBN9tDrEhaJ7aoZqR1tvCNHL1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iRpDkm4nwgC0Pa6qRTGSBT/zsmYqA4RgIgl6q7XGCKU=;
	b=v6TwmMDto/KH/pT5s7lTk2MA+1SEQG3TyKWfZVcHWKCoKowHumsJaIv1jUcrqQMXsOZc
	 UtSGEdaPxzXEgJS4ZfL4400FHWTsMoPNJebhW6zbtZ3b6Y+sWmz5MVhhdsdiv28PksG0s
	 Zx6rfnbHVAlw+1jlBoKiQijtUmM3VnSDxQQCortWPzzEiGZzqgLLyVtudMqIVJjI5wiDe
	 mk0Sb7z7EMhGLZigJf+WlnKVAPHCKmgY8wAOKVmb7Yl93TDV1/9hM7cKig6D/YNrRkZST
	 SRGmpno9f8TogS1dLOvkKF34AD0tIv91w9JRnF7BbtjLKNY6oXDQO6WKfL+icpaC6tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iP83tHiG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19102606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19102606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iP83tHiG
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-560203069c7so28356501cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:15:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621328; cv=none;
        d=google.com; s=arc-20260327;
        b=EbQfoubNbC3tSW1MYgfGQxhW1JDMBwY2/RXRGuZsFxHBzWBbELUWJD5KJDxPyGVq2r
         dA98k7LKWOFxWACT8NDRtQb7v2E90D3bb21BZrnMK+I3j9pEw1mjZTkBu9Je+YSEoaxe
         a95QNHoJS5FnxVpZXVeYzUCtqr0Z5F1aZ+oYA1L/W46sq7956LnogVswTzYGCnlfjezj
         RaEvfCltm/Chtoi4RqQuzt0YQrcn7lVz/Cin7YY/tk+tExYB29O0FFKyxQ2wgH5vEep4
         1MiSsaV5Gz/kCs8Cm7ulm584EGAfBhPWA0BHLFCc0yGqoMS+lHqYoUaVr0gt3yxSYiFR
         /4HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=iRpDkm4nwgC0Pa6qRTGSBT/zsmYqA4RgIgl6q7XGCKU=;
        fh=rDSaLF7rHMo6Jj59+xcHhpzk0mBnGip4VKyISmC/7U4=;
        b=igvPrQWRIC5M959QzAmDYfBiBvF+iebeJw8X3njCiBIxeIIx4UamBpMO7b+jSRylz/
         02wqVWdxrb5YiEwnO4bmf+8syFydtydLwq7TzFK3u250Zdq+NHZDORegZk9p4IlXLLZt
         d/lpu3KF1usZQE3urIU/Hll/Di4DnwWLNudetBt512KQy7vsbw1PFZ43ZAsNl3Cf6nxR
         ZxLGizcIMkeZbmBKmMfUzSHSmW9ZtAZzB91mLrnu+gT8cw66W20ZFGESF7fsqJDUHqNe
         pN2lLCs2gIOcSExD8nu8eJJtTcexI/yFd6zQEi7AjooPi36qH9wnzghMj/xBWAe3AGI/
         mmOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621328; x=1798226128; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iRpDkm4nwgC0Pa6qRTGSBT/zsmYqA4RgIgl6q7XGCKU=;
        b=iP83tHiG+WmdGy5t92Y6uDSvbAFWgDsx2PGQpZE8fq6L69YCEDMr2AksB/Qeg5ErMx
         /raBUh6O8XHHDbItc05n7HlKeDN8i0tHmuk0qEd9Fizvlq3lUU3FxXYey3zV4ONudipN
         jF6Tnq2cR+1EUxd/jDTM6+Hcgp8NW7ywujJ0pJ5+BYU6Kf83zkNQowPt8TqMcpT2JRoK
         arLeyaYUZRO/nb1FJ4SPczT30DYkP+Re0sd4QIdZZ8lWdmdYb13FTtk6mjfuHWz4Dtjp
         WPie+6Vf8Ug+j0mc/Fdwck/S8eeCZevpzW66KLKdxiWI5Yta+/MbBz1FOeohiw3EtvCc
         u+BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621328; x=1798226128;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iRpDkm4nwgC0Pa6qRTGSBT/zsmYqA4RgIgl6q7XGCKU=;
        b=Tamieoo7Jr1AraNv5G+0acoPX4C0cc3qFWrrd1T+7mSvWq5LuiER+NJsg5Jwi1tFdf
         /IXGIL1Et7n0jiSMxdxzGg3w24/Dr4IowY1L3/3+ajUj7ccm22d2Qh8Y/JBeXeZCFiln
         dT8VwZCn49R1miXVy4C44FpBtQUDHQbG2G7KhvYVztRoDWUiHqG4jcDu9CyUrrqvbXW+
         E5OsxqbjM3gyGeODl95pvtaEDiK7erQIXwmoGMTvj/ktduNuyQj0Gz18/o+LRs/u0rqH
         S9vtdbih07M8/9DugKVHtjOpQYhtv2WF/beyFZqFZQd6HPGec50nOByJSNoSnueFiBgz
         KACQ==
X-Forwarded-Encrypted: i=1; AL+hErGYdJIepwewLd73GtB3GCjZLKi7DFA/Bkshj58m1Icqp2ur4Lj8FuvB6h8jC9TlHhFo2Fk/4NbyMfYeopA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7oMuZHuPLZp7XmORf/skAMI4nNXMd75NVFr8yQ5vr3IqsHZd+
	v7MIcWa+C650JWlbV1hd1qydkjv0rW4xCAjEulph2PK/HfPANAtyNkLnGwPXlJgXFb2CrXVMP0V
	oW38dgsy9jUhj8dlgaSEjvwmyUuNWLXlCwKLeO9nG
X-Gm-Gg: AZFdTZeQMyOBdabcQWw8yzKFNao6Hjrh0/4yhCuMTM0WkXv9vYzALrFy9NLFBnvgN73
	Kee39SBYUtSu4XoLIs9X4kuWR4qWM9GMdKd8xl/DPdaYCvXjcM8RGNMuETrXDvoKJgkKTZ8uOd3
	ZHOSgD7vtsVwP5ip/CH9VZGOV/cuYiawkcYxjUtDUIIBzXXJMaWMi1HNSLNJYQ2To2+8AOhK2SL
	r/14XyHszOMfAtzYWzBIgOGkrmFoynwltLNA+606liC14fJXDkoJAkfqL8odtmnaz+/QlDGFurJ
	7cMosZe4HVSW9czGlWfQXFH0jPK9tQgI1qZOATu6JZsshWakWv8zJR7r6eh/euId78XOupJpCML
	47lzxilxRsA/DKfwulhjORIU6ja+qj3JhAnbxAusDfvstBa4ULw8PwDiNlrma+MnGm56J1qftto
	Htz6mtBCZ3Zw==
X-Received: by 2002:a05:622a:558b:b0:55d:3669:e04e with SMTP id
 d75a77b69052e-56050a1204amr115333821cf.22.1797621327162; Fri, 18 Dec 2026
 11:15:27 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:26 -0800
In-Reply-To: <20261218-vkms-all-config-v8-4-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-4-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:15:26 -0800
X-Gm-Features: Aa3M54qhOmTg8RmFXqFxAJ4MSDYNNBt4kGuAqWJ5WSZ8_Q0pn__t6LKwwvT74AE
Message-ID: <CAC0gqY5_Ah4YU3V9QjsHVQt8Z9Df7bvKpJewPJmQ_Byd_4xNCQ@mail.gmail.com>
Subject: Re: [PATCH v8 04/42] drm/blend: Get a rotation name from its bitfield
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

On Fri, Dec 18, 2026 at 19:27:53 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +#define DRM_ROTATION_FMT "%s%s%s%s%s%s(0x%08x)"
> ...
> +#define DRM_ROTATION_FMT_ARGS(rot) \
> +	((rot) & DRM_MODE_ROTATE_0)   ? "rotate-0 "   : "", \
> +	((rot) & DRM_MODE_ROTATE_90)  ? "rotate-90 "  : "", \
> +	((rot) & DRM_MODE_ROTATE_180) ? "rotate-180 " : "", \
> +	((rot) & DRM_MODE_ROTATE_270) ? "rotate-270 " : "", \
> +	((rot) & DRM_MODE_REFLECT_X)  ? "reflect-x "  : "", \
> +	((rot) & DRM_MODE_REFLECT_Y)  ? "reflect-y "  : "", \
> +	(rot)

Could we cast the final argument to `(unsigned int)(rot)`? Otherwise
callers passing a u64 (like drm_object_property_get_default_value()) or an
unsigned long will trigger a -Wformat warning against `0x%08x`.

Note checkpatch also flags DRM_ROTATION_FMT_ARGS as a complex macro
needing parentheses, though since it expands to printf arguments here that
is a false positive.

Thanks,
Mark
