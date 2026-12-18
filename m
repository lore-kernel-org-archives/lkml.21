Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621438;
	b=jPMwz+AZwTKvb5wM106HpSYNUhRwvPR5iqOL22omz3Cjyk3DwMZ45u6lKQh86JlIWl4H
	 wBdHl1Kiq4K8UxUhaNLHyZGaYOatI0apPCa59f/CmfmcJxKyutzYFonvuVl6qIxkra0kj
	 f9rjuR22NSbj3yTeyZZk38UlHA+WvThtoG4Vx75gRf6tyzZn6p3NSZRMEUqt94hwSoBjB
	 8bY6/L4ZAnzAo4LlWcS2uBSyrNHuNeZYJQAeIe0KMgF8oL45KvzBCYH5ZQ/co5xoJy8+2
	 EqS/KqAmBWPhfoKKO03rewIJNQ6hu/+PwGUWyvFrN6hRYHQOgzUbkhmxomTl0DzCSdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zUJpIyjuI3Kz5LN4BzZrfxYixdqVz61+SjRNPD3FAl4=;
	b=DkGRLviRoM99Y5yF4NkSJWFbAMdd6fK7gvx16YPyVQ3PdqAmargHJtvldvmB5eRWyjnj
	 lTR8tTh5pqIM4KokTJmWIf3r42H3tz3sF7zzA5p48VQFNbdfEnN6TQFo4LXMT0NVfUx4W
	 Ouo9MZqhiVNDOjvywgN8MymmvmklBJtOK9oFRMBVJAipyui26Bv0Cz09qu1p+XHQrmPoP
	 /h9/Wdy6b3OV0KAXj9TRSyQPVGswWkQUJORFgT+W0nZm3sGdZ2GCcBOezVxi1xyfJW9/H
	 EAH2bkFM+AgvXLODXx5NDaN4IhaiiW3ARwRHEkJ39XlOAk/EJifNZBejADE92rNS3VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ZD8QYM/J";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A04606A33D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A04606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZD8QYM/J
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55fd54d5d91so20686971cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:17:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621437; cv=none;
        d=google.com; s=arc-20260327;
        b=TadHRXAwQrMe35EVBmPFqbeaNMlCdpRFQ5IfOVcJqyjC8jhB1aFdmM2jTQjcsPWi9b
         rikIMZiD3B+eS7Ngjtgl/+uJyM2NgVAUSKvxxcYj6FMcC3IpYQn82c5sHjcxxlwTFSQt
         LZJ0cY+oDj8X9dnE6g5VbWd5xb38FpBX+qPPZzZbfHIjL4UoSqTDY7wdP5giDaS0rJqB
         tZKIRNS1v+fBFLGJj4acIKutT0VFKIQdle8ddkEqoKZp9J6cQu3mbucZRXTARSqzXEee
         Joyl6yAreMa0Fg9MwgKTyeSmGQSShQoyUFMOZ9R7ggHDsriRDelNVS6UvIFJhjoqpEeo
         MICA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=zUJpIyjuI3Kz5LN4BzZrfxYixdqVz61+SjRNPD3FAl4=;
        fh=nfnxg+ymcc2ANK+AY6ZWTJiHZNNyB+BA0d8nKe/r//c=;
        b=Kyx9ABUuPrtZRF+RLGAl4b6Z0Nus+Oq1BCdQfAT+0uB7huUTc4udWYJAMHPM9v23vr
         kIlItKUMdf7WQ1+dVw+hncJfJi3RQS2+jLc9JWjewTTk1yKfCr1XslVMM3ZE1CBW/ufU
         b3yB4hyL4I26Fqm1PA8TQ6wszyNr4zUhIzK8XOdMq8ZN4BJ6oqFuuiipnUqQv+iBKsxB
         iMjVPdRKLu7LyybQL+1eb8NXZ0R3JD9mbyPQMHSYJC4Um689TV+D6DQFVN3jODe8U/Mx
         ri0uvESrmwjtsxarZ3MCpZJXTZOdjzhDn7UzOoxR/Nwmb6k9SNODG/OHWYWYITd6F7i5
         5cpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621437; x=1798226237; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zUJpIyjuI3Kz5LN4BzZrfxYixdqVz61+SjRNPD3FAl4=;
        b=ZD8QYM/J29Ea/Gn+WmAYMa7yTYGy3n26EAbhK6Ed+/kp2qiYliAOlV/k6e51HaCx5w
         KeQ4e4mp7ZxfuPqQaDr0uze62xYynIfK3EmfMVzaZfLVW6NmB7vURgFykmruzelHShwv
         St6uoBh8B3EldRHAxuN0fxHJhsmjyQgYKKt3m9WGzEaNW6qEwxZ5jH8knNpJI5vtJ7j3
         6lxMWtdIynMZmH+79gOGl4QFAGO/XgkfdXO/NHgtLfVVyBcKmaA8tEA6cdDtYqTf+ctg
         nrPiAJLJIRQfHqfOOCgWYY+5tbhAPnITl91TOquPzNkjEvrkL6wnRoULWhJboGbt0tCo
         NBtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621437; x=1798226237;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zUJpIyjuI3Kz5LN4BzZrfxYixdqVz61+SjRNPD3FAl4=;
        b=rn3+jrnzDs/ke5x+bYo0jf0pOFgQxkMfkpVrB3QKsdzhhfkUJG6tDgDOqWJOqP67nl
         7u8FdZ4E9ZBwVay/90Xihco7UTRvdKLfso2OJSFO3dvG7Rso78bbYnKebO2Hum2x5thM
         8U86kvWuO+9PZ8IODyY8wTMMZ6ubxRyvEKL7DB75uNl9sRxW71TCQMlW8ksXuhgmKTm1
         YydrXPUez5sL55mTMXStqRTMLu545bLG2XmaorHrXJ02UZ/U8219Sf+66X1tvauZsaij
         bQ2VLdqiXFbyBwXsK8lFp8PIj5OHUTJxbVQzM6VHyVDNoShtY0FpnttmhdsBdTF+AwBc
         ExQw==
X-Forwarded-Encrypted: i=1; AL+hErFgt9NnOvp/ez2mpdIfHzUnvoSkcWyRCIBZL6TskiL5jg3b9QeYSkGAFe8fdGjWqxl8gb3M9nGpfPNey4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEssaXxPaQdPEr2iv/bydvqSCTF6KYBltR7mMeGKIWik97L0Pf+
	u+lP78A6gdb4PyasBWjj/zP3N7EharoqRQZoQo20CMnlpzLBi+rjohvDxcgO7olI1yf4Rd5vFr4
	0yHTsrEii8qo3BdTD+LeiavwIPMYk0l3DsVODT4wY
X-Gm-Gg: AZFdTZeNBN07AWWrNyAnkSRGhvroxM20Bm/2pwcwdaIPRYSLhvzpiOk8MC7IiEZrXS1
	yUXI0kbMdAJWqrhFE3W6+ZhiArsXfyU/r9AgVz3SvGcUBU9F892R9XtM+Un0ed8cYM4tnRNG2R5
	fw4Q7MrmFHS6kjCc/+ggqU2BjpWQKSFGv6BlR7OoEXD29122KROtvUOesRIiXRT9KFxUErjtLh3
	Hcl2G9+B/L1SOibRHNMPKGbMzifHAkKgL4cqy/5g8KuEFTBqyyJNwTemAdSYlIfSyDr2H79uw+H
	Fy2w9K6y/AErBNOfH2w7+lTOu70t+DHsQ6DBWauHdEx7xI7fjoL03L8Cb4dFskjmHPH2f8apeEa
	rs4INOHaPUqmqqq+YPyPSzpBLZxDd0XtxZwJFoyPxwWkis7q9dN8Ys0akvhQdrayzeFnh/giJgT
	ZhhRoLX+FIGQ==
X-Received: by 2002:a05:622a:1b8e:b0:55d:2e93:ffad with SMTP id
 d75a77b69052e-5605d04e3b4mr55650651cf.37.1797621435882; Fri, 18 Dec 2026
 11:17:15 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:15 -0800
In-Reply-To: <20261218-vkms-all-config-v8-22-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-22-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:15 -0800
X-Gm-Features: Aa3M54rq4YIS5OYk0Xz1bjl4Ycm-z-XTnTuvlUBL3zY-GHqsKw_M42I43oeL3wo
Message-ID: <CAC0gqY4GTqS9oAJ+Ti_Zi3JqaDJPMMtyQX3Pv4=8Evb_U9j6NQ@mail.gmail.com>
Subject: Re: [PATCH v8 22/42] drm/vkms: Introduce configfs for plane color range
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

On Fri, Dec 18, 2026 at 19:28:11 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	Default color range presented to userspace. Value is a
> +	decimal number with exactly one bit set: 1 -
> +	DRM_COLOR_YCBCR_LIMITED_RANGE, 2 -
> +	DRM_COLOR_YCBCR_FULL_RANGE.

Two doc notes here:
- `configfs-vkms` says `default_color_range` is a decimal number, whereas
  the store calls `kstrtouint(page, 0, &val)` (accepting 0x hex/octal),
  and it does not mention the cross-attribute requirement that
  `supported_color_encodings` and `supported_color_ranges` must both be
  set or both be zero.
- `vkms.rst` repeats the "same values as those exposed by the COLOR_RANGE
  property" wording (property uses enum values 0/1, ConfigFS uses bitmasks
  0x1/0x2), and has a typo `supported_color_encoding` (missing `s`).

> +	return sprintf(page, "%lu\n", BIT(default_color_range));
> ...
> +	val = ffs(val) + DRM_COLOR_YCBCR_LIMITED_RANGE - 1;

`ffs(val) - 1` is already the bit index (`__ffs(val)`), so adding
`DRM_COLOR_YCBCR_LIMITED_RANGE` only works because it equals 0. Using
`__ffs(val)` and `%u` here would also stay consistent with patch 20.

Thanks,
Mark
