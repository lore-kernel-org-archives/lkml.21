Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621541;
	b=VhmtREa0WRK8uxTbw3Tr/hmDSeGvuwYAcpDL5jJLNLUyEIXfPyJKjNVZvEROWng6EePb
	 YzXs3+mNY8g/OR6EZcXDlFpaE0dosMM1ydOFNmWzny8YGOTkI6JSnYhxNBnOV1PIAB7Et
	 yZZtJ5iWb/rj18FC16sX2t4gwxKuAKbiDGJvsTrmB3YDp4I3dyneYc1eCiMTsu9myaHz1
	 5uCuKPsQzUJPpYxJFtWeCneX8yo7WH/f42vTEV6qb0SQ9GkVuH4s8z4WiPeUmIWIR7XoJ
	 3gQ2kw+06XNULNVQQ22WkZhiqR7dlE4fpUPNp9FyMmr8NciXfTxMzkNoMLye0q5gv2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=C2EfSFRIkyIBgTq6MecFLGVCSoQiFhQi0rWhJJhPuJI=;
	b=2EElmqNPW0NfT3Fdtoul6ohTmXmlzor6g7xZ4m7d0WxnBmJbivlq/qOLxOWxJ4GamVS9
	 FhqYMgpPIX+j8MljSZlQf3LROr07OIyeM7m2tJGFqWMKPLbQWElmOQZYE3SAXlpxZBpyR
	 j7vzpl91ntM9mCaJ7fmmx50bPlLDPiXeFIgF9CdRtUjLhbKS1Y22HqA8Fr1v/hsPgyt1O
	 V3HS5N7UmgRWgwB4CyZ1GUq+yLkViAGMze8t5F7AhFsfnpNUteMfV0Z8Q1GLOeI9jro7b
	 d3iqk92S9RjoUc7JSnM0FbZYgmbO+TZRTUk1xfmbT0iRMEEjCySTSEyv0zYUsIxYmVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JJN5pC9a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F5E606A688
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F5E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JJN5pC9a
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5365d26ccbdso26710611cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:19:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621540; cv=none;
        d=google.com; s=arc-20260327;
        b=NCUY2JTWUOrPNW9pDIRWvysEqNuxjHigtknDM2GUcQt2wSUfysywaMBKYrZoSAngjM
         7MRZP5ofqAwRwQjG3Abk5N/B8MvEN47xtFkdqsOls5142aatC8SzXI7Ai1pYKSP6eJ6+
         c66zlA2Lw1ZeOo1B42DKCO0pBftykucOcg/xiStvg7374AgxKZ1YS6c8coXxAn+R6CmG
         d1n4+EkqHyQ/NbZsHWYjfTbTRRopVK8P7rnkfX/X/FgFrkuyFQbXN1yUXzvgEtp5pyUm
         2juKjU88C9Ypynakt/zzXF4SR+wUCHJUca1ei0IOEFnIs70HLoiOrFey0XFi83ENjGy+
         UCtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=C2EfSFRIkyIBgTq6MecFLGVCSoQiFhQi0rWhJJhPuJI=;
        fh=eZoEqxMK5CDsvnlJChf7z/25Imi9O3r5fWBIhKWDTuM=;
        b=nGN4YJa7+nSk9RaLKd6oE0mX4Tb27br3dl3t1YFR6vd6UlVhzEIin/ywO8UxgOsB5S
         rI0RwvkZdregEi11TEwB5VKLF0UYR5Yj1S4qAl1tFsQSO5EOkwh6GNqtUj1C0R59mdLn
         QB5JnMrw8XkNsyrdGhHqulGbQaXokEwnMbfoCEGYs2YSTmHzJQ0bbm9kzry/Ur8Pamwj
         mgsB364uszK6Erjayv6CYjZNoSaKPmSDEhlHWi22GkOkVUZvkgWVLI57LTuddTLfe09/
         EfgVg1Gv3fIC/ComlfLJAnXn1bur4HaKgyEuQMYFNC6G2uzWm+8rejwKuhniwj5rSV5O
         ahyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621540; x=1798226340; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C2EfSFRIkyIBgTq6MecFLGVCSoQiFhQi0rWhJJhPuJI=;
        b=JJN5pC9aMtjRMXGM+OY6IxC01KnLeaFg4Tbdp7D40JbLjEbu6+p9TRnTDijUf0MiBM
         skmxAv//ZeS/GJtNnnYGb6kkiw/byM0071xFh3TukP0ckbbmOPl052DSqR03asxVlfXc
         XPZmWyNl+TMc79yD+Hep2bvQ/xGOez1HxuNvHAgTe0npLzIGHDzJrINm8o6wiM2tTMnh
         o+f0W6qA3mkvB/sq3Mazo/5bYnzDbbZQODUIbWIrwg1RQId5JCXJf3VuVgTAN6Kghx0Q
         iTVFUnLFz575T6BnVrFrv+DqvlCstL2sJufRdmxY35SZQLFrlSVsHJ3t2HTUtfD6TfhB
         zF/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621540; x=1798226340;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C2EfSFRIkyIBgTq6MecFLGVCSoQiFhQi0rWhJJhPuJI=;
        b=S61/hPMjzmdJA15oKkSB+Hzs8sib5/EOV15M5t7ybCwq0/4YqQbTfLk0c6iow/GAPv
         MYBRzDV8+MWfJaPVIhEyllKDCsvPfum5ZsPH42mYOinndtS6XOf2aD0Wnb5M0sIhiZ2g
         wb74ANSM5gZu8B+1vClFicRElkJ7fZu+burpcwWvKzcgTPHSl/SXAnelG3uCECLkDEYK
         yscatG5kiEMvv6oVgIrsLR4QAu9bqnKg9/vlLf8CXkn/5lHFbqosIvuXfepqApvM/Nz7
         1onVtUMDfuNB6AHI3NcnMszisRrUUUHxa5tmr03PLxkBZEhi5ZqZfCgTjhNBsYz+Fa18
         BKhA==
X-Forwarded-Encrypted: i=1; AL+hErHGPSR5Ba2M6GOtGEZeXCNKrKqj+XC9Okj8d5jMYh3tmnrU2OPv2WR7CRvsaQeeUDi9Vdd/ryAsHcshYzA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuD40so87Mom1q91vRYeRV87Bt5qsYhq4frmnaOZLwUaV1jlcg
	V4IndBcSGuaD1d5jCcS7xlO3U0PYoNRR3TT50xeC7OKmqYfvTDTz29sgktYUkr2ERt46Euv/CH3
	r2FgTeG8C7qLMKL4wRJfWZX76WXmv3IZx3Y67C6iE
X-Gm-Gg: AZFdTZeH9UxHkY2d65pVpCDhAkziD1kMapzhvV/DrXDj8looQsnMYMM7KSaEtDTYfAq
	AG6P1WtD/NNB8LAb0r7iEDYE9TrYeBOe1uG99+jx0p7Bx9OmDzT9GOxQY26crNtIMbxDZOS9pxW
	KVwiavrsuBAzx+yMSPIKDKrGbYCsChAxO1Srt36oDLLypmMSyCVO5qUFC/0q3BaO9OULbyNMNTM
	m+4B0Mgu3iG7l/0uqX4FEznxavYogNNUS9A41g1L93bvZdOLTRcx4KgYwpQ5ybIbGvH0fs5SUBa
	TYTO5xQttE1NdQDUCHvd5tfGACwpeS8QyDYHeXVRTds1krRbEM/ISNnOkK6eOq4pGMYeAPsIBH0
	Ae/K20n4Zoeco3wOFlLWdE4R6Y0Lk/99Yyp5W+6KQS8obHDHNRkyKSHQa3mR5gbfDszK5UlKGA2
	G+fSCTX9DjZA==
X-Received: by 2002:a05:622a:5448:b0:560:513b:454e with SMTP id
 d75a77b69052e-560513b48a6mr103046031cf.5.1797621538865; Fri, 18 Dec 2026
 11:18:58 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:58 -0800
In-Reply-To: <20261218-vkms-all-config-v8-42-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-42-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:58 -0800
X-Gm-Features: Aa3M54peKigPpTfkHMEe7tb8qsbQKG7uey2T6uZ3R6jgfsGtR3E-8oxkStwRekU
Message-ID: <CAC0gqY7Ds86a6KEbz8zK0k7Bjtn=U_X_RitA-D8cpoOZfznYcQ@mail.gmail.com>
Subject: Re: [PATCH v8 42/42] drm/vkms: Add ConfigFS interface for connector
 parent and port_id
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

On Fri, Dec 18, 2026 at 19:28:31 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Fixes: bc4d0b3bfa75d35d1588cce1378e32ed416a0211 ("drm/vkms: Introduce configfs for dynamic connector creation")

As on patches 02, 12, and 40, please drop this intra-series Fixes tag
after Signed-off-by.

> +	Creating a link that forms a parent cycle (A becoming the
> +	parent of B while B is already the parent of A) is accepted,
> +	but such a cycle is rejected when the device is enabled,
> +	during configuration validation (-EINVAL).

This contradicts `connector_parent_connector_allow_link()` below, which
calls `vkms_config_connector_parent_cycle()` and rejects self-links and
parent cycles immediately with `-EINVAL` (the comment in patch 41's
`vkms_config_destroy_connector()` says the same). Please update the ABI
doc (and patch 41's comment) to reflect the link-time `-EINVAL` check.

One more edge case: `allow_link` and `port_id_store` return `-EBUSY` while
a connector is enabled, whereas ConfigFS `drop_link()` returns `void` and
detaches `parent` on live connectors. After that, the live DRM `PATH`
property still points at the old root ID while `valid_connector_parents()`
allows disabling or removing the parent. Documenting that `drop_link()`
limitation in `configfs-vkms` (or updating/clearing `PATH` on detach) would
keep userspace expectations clear.

Thanks,
Mark
