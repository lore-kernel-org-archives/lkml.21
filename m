Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345115;
	b=bHKJyyv/zWaYFH+CLk6xMTgcTWfVIK2YHSPTeIHgPNsZTs0zTkXdu3EquyTSj9k3dDh2
	 0dSKTIuh90GEfQGOFASOoETow4CThvFNRrEKjGKQxSCRQ56wcLeHss12W6yo3Ii4xWw5m
	 X/A1BDk1TZiymbqiWgE/SMK1e5rtYRt3j5UuEkGggXSr974IPCYNi+BYPkOxbvixABrei
	 86eVPaKzLDE9ZRFUU8B5OrRTVYKmZkJ+NLyuaIUi9L9rjyF2iNQjBYYHqgYIHmfB5O/fX
	 RtMgt0YtFShCv24syCmFwXazQjizqw/iYeqTb3aJVSsOugRASoADJSkm2d6Gu+xdGDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=F32ykBLQjxYmTmJHjzEqGO0jXFCHoEpn6zJd52efFtA=;
	b=e0ROHeiwdvBwgJAVmqgx3R+mNtKRdAFRBIqfowCgIomQUZER98eV430QVTgJM3lXW6Lb
	 dtgcUxFVlza79wfOlyYwgyTIOB4zIsKqNfR9r1YrXdQ8y4GSiPkNP+ccrmdJPERToTOlA
	 a2s/vcBp7ImpxI+U2mjIXeOH2ePjXYA4rlSa5zr4GVk5gbA4/7AIgf0aKE8/t9B+sRWe3
	 TM2y/JrjeObG8lu0LueNEwEwN6vjy3dy72Jp/boez2reCh9N6SoALitckbGexLxSJti0x
	 GeJzMDLQTiqZwGD0pUTjsLKWV5POyIdHpu+UGdTnNmWwgw2QnyicCnbFNlVfFBjokNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FOkPYdrr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD76D606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD76D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FOkPYdrr
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ffcf1681so934383c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:31:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797345114; cv=none;
        d=google.com; s=arc-20260327;
        b=CPyaGM3u48IqfjdQ66Z71w4UZzlmiBEW7hsjzCCqLyYTfe4KOKgTDKk7gBQ2iC8VeV
         ovazcoG+JeRJB7zwnAuxp70L+8cMqxlVXC8T921/mmswhpNn18n6FvfCAmvhtxAvJisN
         pVILnM05191roOr+FTWqBCMXk67yeQ5kQRLlztHO3p4R7HvAUxBV6tLqdgKKge0yADq7
         Y+Yk8OQrBrO8Wcj3Y768oHsowJBGZCrj0tlvgc+72DrbQxaf5Ak4dOxNIH0KPgGxEUJz
         UGcBF1WtLl06LrXvhhWnqr+psVB7qN7iSbh3aS2RQ1vSQyGuMR2+scSzQsqZ/LwdPc0f
         kqCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F32ykBLQjxYmTmJHjzEqGO0jXFCHoEpn6zJd52efFtA=;
        fh=YVXIX1ou/MB96JSU4QCljQ+7Jd6CGWsqDn8H2sNO7LY=;
        b=G3wgk4eNAwnMsLTdIGS4nGNYE9D9rN0E2Iw+Nav+MwguZ1o59rr0pP+BLYfRBzpHgc
         rNKvo4jWQEKMkW2KhVHs7QMe+GJboVQpxxZBSk1jwpIb26dRMeNJcKRlFJ1S9Ii6V71+
         NSL61d9SbEQnU6S1B5ZoGOmKGBcXBXpM2hWlHTqIFSxZy9PSiVLI2hQcSZXGafLMddKk
         R4qxiKYv6LGVIfrgsIB4nOPM/l2D2B6gLc+c8+z7INE1daobFSo+a7m3PX5NWdg8xr8E
         dCbMecZecaGufKttEJ/IOM8GrGq2lYc+ZZP7uvw5qQuSxFCgDdzXFP0YBfVIrDwRsdCH
         EAYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797345114; x=1797949914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F32ykBLQjxYmTmJHjzEqGO0jXFCHoEpn6zJd52efFtA=;
        b=FOkPYdrr6voIFGsRvGZ4dRoniouwgfSeiFQXcNQQc/3s4w2Zz8EBPQj7tn5L83zK6N
         MY7bveMvzDXMtR8SLFGbyJrCn/fQkIXT4y/BnfJJvM1rSV92q7u8m82vR9Mz2t7hlhEz
         lD683Qmjs7mpBogzltYlqw4401fpuurT0nDs918m8OvynEYNBciHXJ0lKzOIerN5c4iT
         /bDWrA0hD3rCn5KKmVilM0uWeodRGrQlWlmSpMoZWBRb7zPKz4aYo9G69KsXDjBUfBjn
         +5mhX2jYBx+3tl/7xiMJdg+6Y1JpijjnF77MwYY6fY8kvO1x2LcUPzOm09looKd+deII
         jvDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345114; x=1797949914;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F32ykBLQjxYmTmJHjzEqGO0jXFCHoEpn6zJd52efFtA=;
        b=m4URHhBQm+egWBAJDw0w5rKZbrHLzUdRHWeW1Piu/e9k6G65aCH3gNL//vMPtnwAtN
         vVOGsMctLiGVGu0T6lKLUaFviIicpdlLJmS0gwYNGTEYcgY+jB+ggR6u7zZxYocMfs90
         bhe0PEHyzmRUQeU0+ZaAjIxJ7eztnSvi+drk3LWVYDpSqSrHlyGjazIFphUWPIRALzLs
         aHSp6Owz2Z0cKTm0XK9Idulc3sxGSVK6wuVqP/OGhsX0SMBlyJr231wCpcQEUFlZ4t/I
         9ZnAJzojV/fx9LBMXeHnnAAQqsv6WCZY+RAEOymTm0a0JsYd2kFqluBTavUIv3mh3qn/
         7Ucw==
X-Forwarded-Encrypted: i=1; AL+hErHfZHD4z2/vt142V1HWedYditC22XbCI3J2iSVBsFujnxhGKY3GCgg2MrBslyiLhEqRsf+/xk3D+aOixqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHeacZ4fdX9rNy9slKM2XTuEpYYOjS06DOqekaxdslig6tfeSw
	iHZ1SBhvcJYrv/+ImwW0jylx6kJ4ushduOOi3MizpioBuA/8YaR7w8ibrA0exaVTQ6IzqbP/dl+
	cN7V9H2NDeTfMEw7MPPsYhNSQLGdDekt/KOiIv/xT
X-Gm-Gg: AZFdTZfFx2Mv3PjB9HxA5mRT11x1W+Q3x4xyjPW7kcl7tYVrgJoNbp+Rsrn5IDL0Aqg
	w9C2gfZgOVCBjmbnn4k6v6KsJ1CJAJF9wATeso115QIy2eQBFjS7IamT3DQtEQY11K/ml1LWCW4
	B5yw7aPpIPsb21BFdClsGDUoLkaINkqaUMhWj9jjU104Yzve7JM/z5aYahjWjETEFxxCyop4e4e
	Dw6VJCjxI80WtSKZNcAzyvMPKuu51iA7lPRj+DWMYDEjAfpYC/76Zqvy54yjT+SrKJgQZtVo4t3
	ZkUWiQZv4xUmohMn6ODuQFGXAJbYra8KnUgnB42iAEAyJP4I7xjHZB1iNdsh5gb/yk1FuQnC38f
	/xx5hdkrKeHwXwldsuPkaUYoKdEcmAAdNjGk4AaAoI/7IJoWWyEk9v3TlZ+c9qUhUHpZfah5tUZ
	ry/KHqfBKMCsVtfA==
X-Received: by 2002:a05:7023:c9d7:20b0:1b5:8265:33a7 with SMTP id
 a92af1059eb24-1b783bf4b70mr2128636c88.17.1797345113047; Tue, 15 Dec 2026
 06:31:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207133807.3175503-1-matt@readmodwrite.com> <20261207133807.3175503-2-matt@readmodwrite.com>
In-Reply-To: <20261207133807.3175503-2-matt@readmodwrite.com>
From: Alexander Potapenko <glider@google.com>
Date: Tue, 15 Dec 2026 15:31:15 +0100
X-Gm-Features: Aa3M54oJC3S40WaqJsMUGGnxOORoUSXxZ4k5gSEXpJ5VMgnXnfxE3Qs7wat5z74
Message-ID: <CAG_fn=VT5wko6u=RDK=e8e5DKPXzhEk6ZMcgwriYuVu0DN3hQw@mail.gmail.com>
Subject: Re: [PATCH v5 01/10] drm/locking: Zero the contended lock backtrace buffer
To: Matt Fleming <matt@readmodwrite.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Oscar Salvador <osalvador@suse.de>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jani Nikula <jani.nikula@intel.com>, Jan Kiszka <jan.kiszka@siemens.com>, 
	Kieran Bingham <kbingham@kernel.org>, Omar Sandoval <osandov@osandov.com>, 
	Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
	kernel-team@cloudflare.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 2:38=E2=80=AFPM Matt Fleming <matt@readmodwrite.com>=
 wrote:
>
> From: Matt Fleming <mfleming@cloudflare.com>
>
> __drm_stack_depot_print() prints its buffer with %s. If the GFP_NOWAIT
> stack depot save failed, the handle is 0, nothing is written to the
> buffer and drm_printf() prints uninitialized memory.
>
> Allocate the buffer with kzalloc() so a missing trace prints as an
> empty string.
>
> Fixes: cd06ab2fd48f ("drm/locking: add backtrace for locking contended lo=
cks without backoff")
> Reported-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
