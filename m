Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621445;
	b=PQ7Tr6xcgaS4zNeD7bHbHMqQRauxk6hHLMCUi2vuqJb5XmI0TDSPaeyZFfIH+hEmckTF
	 Z6VegG94KYV3yIrY0+lbRk7QqpCOZs0mRLv0jQ6VQNHVdnZX465TyOtF/UDJCqeP8ZRTy
	 AlyDKhSDcoNfUemMvZkF08ywA/rifHYFHKW1qEO+l6vk3imAxxFaoB6A6XQM2svIJGbxV
	 fx5UfnHXZJKCxZ+nZCpHHAInoqZ7e2u0+UsJUdXj8hM37HYD+/JJGQ+Fy7C0cb9Hb4GvH
	 DS/jE3pvddU2cFQcMIW7yMu1Q8JtGWW+xSyq8Ziyy94KELRygXbyu5+hs9LHbCPyz3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JZ5J9vyN7/KFW40Yf1Hd1oKNB2ooXhaWaymYI++8WP4=;
	b=gJTja2EMd0dkb2afcJJv4RInZAFJMdapByYLjAJfx50/Uo2v4urUicz/5TSSeHdxClfh
	 pQGTBpkpgPB1ppgiPGEuZiaDoT0FJ4i+qFg7KdYdgemW5RxGLDS0TKidVz6r4xuLGi3m2
	 pglIwocPsmfHB5aZ+V7TX1TqDi43/jrHjopfuwdezxREMlLu1jJcrf8FgVY8ttmGvftL4
	 v2ksOeeqFvVWA9lS+LuRRMXi7DWWy4I3ElDglKvL5of2lvfp6qOSFPCRgrm5sdYLHKpZE
	 W9BoEbxasxARgJIVqfOAwT7L/e6O+9PIJawy1I3kBgqPFLeVoNqiCh2hVSrO4Gf6xPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E8efe5ox;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E883606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E883606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E8efe5ox
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5430f70c827so23600421cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:17:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621444; cv=none;
        d=google.com; s=arc-20260327;
        b=eOznoRagcq2aeraAH4xXrjev56X7b3CShLfNO7eBdMBc7Gvc+M3AghlUY6Y1bWuW2G
         4N+Jc5iTH1n7LfJa8OWKgglFBkUxyjJQjIxQYL9poUz6CMlpRwgGRcbllk11q0FX7M5B
         6tim7A7bWRVBmsZzbR46srtkeOYYYyOwujnqbYX/x0FFtETbNUPjsbTHitiJXY5FJItA
         T2cg8nvnuw1iYx9YokWzUCGMB7KIOwdRTb6gXqST67aIxgfAC1sKHP0LFWXC/ZuIYECT
         5+GmnsHmpmvyeNg0n/cQclfc/1wDPJWfnhHiX+TF6yMM8QQDiEsTKYyjoQiVMQY2wJTV
         sHiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=JZ5J9vyN7/KFW40Yf1Hd1oKNB2ooXhaWaymYI++8WP4=;
        fh=QeQAgS2xGKU0qZHVNX+Cqy0RCF8upXXklYGsMuOIBIw=;
        b=r6VNcJrWESGib/jISM8GojE3gdHwSrFyWDO4xvvHglM0sR6EGCqqzRNCajMYnIpXnt
         FQ4JQmOx0IQBBXAGDAQn1JaQthSoGLV0Xea+0Q+0DgIQsyCybbYTQaFJ3nFKQWQLLaeA
         YVub724FUXSzaNvN1WJW7ibTQzxYwScdW7CrrrcYRReLAi0hCwWtWjhqrDN9g5bPICJu
         nOY75R9YDNe5fzsSfFcgHda+DPSvacTC8CU1rodEIC9mu24q3weGyvaklQS3dIhoNOxe
         nTf4XOybSutilsVfVSVX9EoKWDDuirRVz8z0vqWPTkL4RPgJEMLQevLtiRW/rnI5xx4w
         7bfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621444; x=1798226244; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JZ5J9vyN7/KFW40Yf1Hd1oKNB2ooXhaWaymYI++8WP4=;
        b=E8efe5ox/qTAEvuCM5koHBjVAdJagJ08TFaOLjKNys1I/aUH3bx+/OEK23UcEY25vE
         giCYiFcvH1tQYNXCUr9R2rD3sBJPrClFahXFJhcnB/RbYOKqN4sv4CpLF/EB2AfMUXp/
         3x3sDT9/v4gJNXyGS6C0WVxiWefLUPFTfqfnSe9zx1n1/agJVLiLEDndja27bTtNMbfa
         40AFLaSPm9rl0xd7Wk7TpmSvcnaQd8wwg/JIAAgyVu9I3KZlqTbHpiuR4Y8lphrAI1Ed
         ItfGuMzPyxrTLASn9JELEwLB3n3U2mGMCm1LF08H+kBCkuQCgOy/sYPoSUM3W74Ufvfv
         H6Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621444; x=1798226244;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JZ5J9vyN7/KFW40Yf1Hd1oKNB2ooXhaWaymYI++8WP4=;
        b=r/vw8PIoCMLX1JkqE4yzLy56VZm5xuQDt9jQoGJf+nd7zxWW1vpRLrShOneI5HGkFO
         L52r2X9u7bmaJnOsxm38+PD/ZUhhDrq8iXhmwuSAtk7XSSp/ziJSKVrRv7gNiipd9Bhj
         9pdWmWDUGuz9cIGJ8cdXqDc9bzbDoA0USu+TJDtjSK/EYpKLHukOl0ft9DjW7O71WYMx
         QzAFR29NlO5g5PUsRkzpBXdSIjqdvbJ6UcyEFsW2Xg/1Xs+RIsclqFaODUt8beeN94lH
         uTCHx7JRxlTchb2XglYlJcjhouFv5hKkFSqksue2DciZLH/yYTSCR9mN4HFb+4KUre0z
         y2Fg==
X-Forwarded-Encrypted: i=1; AL+hErGzNWauLk1y21op6H2gvqFPbl4bj1GyX+TofRjsY67ihK2+/ssSJ0FAfx+6Q/dR0OtyrdhvW6ZzkmQ8lQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaLoDa892ZDprZCx+4l0w236Y/ZbJPwJCtARrHHJHHuRkrkf80
	IgQs8QvPOdGzmhXXrTyplhb+sZLuxSGQ4H+m+Dn4dWAvDhT4JZpJgy7bFL4zJSNAoBydKqqehLg
	CnNjpSxb/GRkO1FsEZHvkfoxouQamezMgg1Cl38BM
X-Gm-Gg: AZFdTZev5tCqYLNGSz7jkypvQqClK48NlAtbJsLF1Wny5Zr/oy86rF4TRwS+L3ymygC
	/tMEjNoYRe0d2eyyp36eQ86wUI410Rw99Xpb5iLEFWuBpVUb/4oLfEyFXeTjcHBPA1V8wQKG4t1
	w3FMCLgfZemG3LysN1QHyXCdlkFC4IKDKn3YFxw/dmOvbtPvgp/wO51RHICc6KEACm6KqrXP0fM
	YDE9opMQPRTQJYwstbvF+253GFXAUY7/qlqxETPldmoYzCer6rQ9CPvdK8l1x/PdyxFXAEusaqD
	+GZWTwt5vIsWbT3MH8CH8jDbIDN3L0dp8Gp23PqXPK+cgCdFE1lEFg86yOWJHC4NtjaHdbz1WvH
	G+auDhToKSv44nStRT1uEILxdpIp+qgv0XHtVjdviwXO2OafpKK3EIYvgcdo2fnpFLlmLeTdIfg
	IEMrfuFO2tcA==
X-Received: by 2002:a05:622a:1b92:b0:55d:1944:a2ab with SMTP id
 d75a77b69052e-560685af264mr1856461cf.49.1797621443359; Fri, 18 Dec 2026
 11:17:23 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:22 -0800
In-Reply-To: <20261218-vkms-all-config-v8-24-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-24-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:22 -0800
X-Gm-Features: Aa3M54o7EqFezveotw_9yq6lcTUKjGDVq2GQNm35BgmPVUm0obl6c3UIf3aqP3A
Message-ID: <CAC0gqY7CvUKhr0ZF+OsnmWeZvgs5jcWB=4MFXrs7UNdBb9Qj-A@mail.gmail.com>
Subject: Re: [PATCH v8 24/42] drm/vkms: Introduce configfs for plane format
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

On Fri, Dec 18, 2026 at 19:28:13 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	count = strlen(strim((char *)page));

strim() strips leading spaces by returning a shifted pointer without moving
characters to `page[0]`. Discarding the returned pointer here leaves
`page[0]` pointing at leading whitespace, so inputs like `" +AR24\n"`
fail with -EINVAL. Casting away `const` also mutates the ConfigFS buffer in
place; using `skip_spaces(page)` and trimming trailing whitespace from the
length avoids both issues cleanly.

Two smaller points:
- plane_supported_formats_show() calls `strlen(page)` + `strncat()` on
  every loop iteration; tracking a running offset with `scnprintf()`
  avoids the quadratic scan.
- Writing `-XXXX` with an invalid fourcc silently succeeds while `+XXXX`
  returns -EINVAL; either reject unknown formats on `-` too, or document
  that `-` is idempotent.

Note for Android Cuttlefish: our userspace tooling currently writes
`"ARGB8888"` / `"AR24,AB24,XR24,XB24,RG16"` in one write, which we will
update on our side to `"-*"` + individual `"+XXXX"` writes to match this
ABI.

Nit: it would help `configfs-vkms` to mention that 2-character fourccs
such as `R8` are space-padded on read-back (`"R8  "`).

Thanks,
Mark
