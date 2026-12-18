Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621396;
	b=QqdlX7wmnRSFeAriDYQvGO/KUIYyiUwLyA0A1kO5bHlCf9NSrEs/Zr7fH2Irm0xu0h56
	 uWXmxa2vYMCipSbnSwTbpH7YgBJ9FR5ry8AqlLTcka5WvuO8VhsNRXOOTmmv0S4fGwsTo
	 J3VxdSs5idf+ti+4y3RhRVf++ssnDXIeoUu8zYXQBmzcVFHOyyIXpIr0dBtNAGb1/sDbh
	 Rvkw8DXt2wds9wK0xKucuaNzwSfwhsWMd2QiWtOA2CLRp2hytRQcwfA+nDvKEeLhNCs0C
	 d9zvUsbgOtFAuzxw6euUXMHGpC6uN+xGLkeQhLNi2P9Wwx/YZHPGo58SunFQyWfv7UA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=89Znl9/8CMvMiy0f54j+iG3VE0S38eUkKIAsFSjVOgQ=;
	b=zsvh96vlGdqLzfys3qkqqSQ1HAOd+ziDGEr9sBrRGxV0KmmiyZYGQMGr9Xkt+6cotGhJ
	 fvtbzwBPeg54/RKOqFUMvWzmi6+klOn39igNZEJGpglq3qJptsUzrXNB8jXu6VwEVehdC
	 4Kjvn4uPXZxFYg/d/YXI06B5xWF/Z9hw6DwJLJczyjHfp/gAn3dOkwqz+yqpO4i/O/Y6K
	 634uwNdp6KnUPWnl0OOb0IvyypnSs7nqMX8I/aOP1PVijmdacN33zqUlppbB2WFXU5czm
	 HP/0UnLMmbbzTsk0/4SHrrc4aVW15o65IjrtOQOZxWEKVA+1nnAg1cOVwcBF/oFVJgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hDcCghxS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95565606A683
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95565606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hDcCghxS
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94d593e82e8so204453285a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:16:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621396; cv=none;
        d=google.com; s=arc-20260327;
        b=TtS8+3D4kPkKORqlrfOx5gUIcSct8vGvF3wGGBMAcnY/FidbO9xlNS9+gMTxcAXOQ4
         5MGKl28qb8V7WUbMmhqyyv/fIvDQo9dQTNp/7C4ooUMRuG0JbjUypH5h/VM0UXNtN/ym
         ofDoTfkpbAaxtOqeSeEgXklZaIaXrDOobsGoeT0IuPpu/UKgaj5ZUqxD6iWpVZjB4csA
         aCL42qDvXwyY6XzepwhBTwkgtl3hhcdHfBTzCIu0yS6MOC9ID2ihPGFJWX8HoXcaZ6Cc
         Lyaldv+e0HyAu8209hQgmN4EoYQ5mKVKOl1DbWkIKc7eMN4D6hJzYqY8PK0nomZr8Pbt
         rcoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=89Znl9/8CMvMiy0f54j+iG3VE0S38eUkKIAsFSjVOgQ=;
        fh=3N2EESb+eeVjwSTbXVBPvssdsGqp/6AeJS2QJzN7xCw=;
        b=qWY2A0u6XO637dWUWeK6iXF6ukcRW0vF+NJZapvobcqpy9UavqSlCns0TRKEUXblQP
         7u9CpBytyEbqHTUaqabRODomFIDc8LKFNujwMvZ9ZQt/3qiKzBWvrhS7BKLkt9ocdAG1
         OIJW3G7UVGnxR9mkzWvN0AalSgOHfqLxjCBhq6a5iK5v5I4Q8cR8dCGc33NM20kXU4S4
         zGpgggE2Mw3yE4Pee0yuAx+3cmet+mbrcVhK75reB75pOXmfeNnRR1KG+/5rPy1JIhE0
         bp2ycn6R+BTL1md9oZqHIYB+R9B+eYWDSaXCKBS7gbFwDI076xGYPF+EkuZiUhZIGkDl
         mlkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621396; x=1798226196; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=89Znl9/8CMvMiy0f54j+iG3VE0S38eUkKIAsFSjVOgQ=;
        b=hDcCghxSnQgJnFdMb9Dgs+u3iWoDSgbj5v041IvNKEkWf3OtZU5PXwu0YTV0CHEiQx
         +qLkG51dbzKgFq6BZRfQDJ2+aiIMGLZvMe7CrIqSwVbfqrNIKv5KOXMKCcxTQWwQ5cV2
         wQbNt08IHjpJks4yIMDMmruSD36rAi5LcJN5gWaFy72vxk+1LBN/aFS6g2JefWme6UXU
         Qwov3M6go5X1ON/FfIBkdI/dsiZWICzsY/3CfE8Q8HeFetttuHFATKSzY7FmmqpsMR0l
         CDwaOQk8F9tdn13iPtRQMZUzrzhj2CZ1AyXAmG33l7nYHlFIKWAOysR/a1uqDaoV8UvW
         BCHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621396; x=1798226196;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=89Znl9/8CMvMiy0f54j+iG3VE0S38eUkKIAsFSjVOgQ=;
        b=rU2tA6CmEaVMvSGyvQIdHuLQpRwQdK9rHqu6V6e9bddDkE3v1jzk6RHbgQnoYBqIjD
         KmFbLTvSDjifHijBbUN5n3zTbDNWet36tyUDaGSHqMLByYX/19cCnPaOP5EKv0NG+jxb
         Sxl2I/eY3j4U9ZgzE5PiwLPqpM5GY08P4D8tecNP/DOhnWtw3iZ/EKQ1qdxWUpPgpvGP
         gSOTLCzrQRRPUeM4QDpDUn4T5Ut8ySoMNvoy5OQSigFwwiPU1MfQ09QwElMEC6EKIQwA
         HEkVjQ6KXk8lX9Gf7aNulpPDoQraYB9BsSTeSzVOwSVA0nHRapQPNVNg6Z4ENdthTRZT
         pUPA==
X-Forwarded-Encrypted: i=1; AL+hErGQvM2f22Ibqb1MguHvnUcXBRKoYmywo2epnTYRsoIhmdl/6V1qA3Fdrhct8OeqykytkD5IswyEdPguMVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFItXLDpzIHA4ucCZzhhw3He+soSZjmb1RkPM0VBgG3FO6a2p74
	PoIOKebJdA0+/4bjKj32oC/Ps60lI28sDmuZbfd04HN6bxJd9hlEgwXCMC/bn2NrsRJqvf8U/Kr
	/QunJ4B6rbkeWbFfiLE/xdREegkaCvJ4WGDLHy1gB
X-Gm-Gg: AZFdTZdWmS2LR9+BYS0oxrUBxyqj8uxK28bvYpHZhIDheJMw7UKCW6KggLpJXrVSMkF
	cfJD8ok88Bu4Ka8RzEc83i3oFuPws64ya3fPaV3XwH45MYzpITcMeE0Vg9tr8YkgspqwYgt6gRC
	U3sVonqVwCn2jckuAFx1DJM3aF64xpWBc6pTXWswtKeMmftU1A4090yHztQJ67HIWg6rw1v4SgJ
	FDBLEV9FhrPZ50ftzRWa9NI+TDYEg/x7rwsXveddBaLqh2Wjh6jvH44JImwxF9hC+N7f3CNP0wX
	ogRsqJ378CuR7NhRRzgvkfiboo+wHW1IKpIYfKQLhOYM0ZFtmpD0C42EEIj/JbUqRy4omFWb88a
	HRe8wikARJMRwE2c8v9sGnF9Gd/5QwVxEIKVV2dJBt0gjeFN8ArS4b5BmoCbqrbibfOLTMm51bO
	PWrR8lpAj2LYE=
X-Received: by 2002:a05:620a:a90c:b0:94c:a02e:77c6 with SMTP id
 af79cd13be357-94f11d04dfemr940338985a.32.1797621394789; Fri, 18 Dec 2026
 11:16:34 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:34 -0800
In-Reply-To: <20261218-vkms-all-config-v8-15-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-15-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:34 -0800
X-Gm-Features: Aa3M54pXmj8Ol_Y1A48vp9t2dnIjK7LLZ8MG95QWMriJVIWdvbhiz0A6HfgPKZQ
Message-ID: <CAC0gqY6JPYHtDKR_pRS7rq0WWTZ2SguCqEQMkKqBR_i0DiSFSg@mail.gmail.com>
Subject: Re: [PATCH v8 15/42] drm/vkms: Introduce config for plane name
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

On Fri, Dec 18, 2026 at 19:28:04 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +			seq_printf(m, "\tname=%s\n",
> +				   vkms_config_plane_get_name(plane_cfg) ?
> +				   vkms_config_plane_get_name(plane_cfg) : "(null)");
> ...
> +	kfree(plane_cfg->name);
> +	plane_cfg->name = new_name;

vkms_config_show() walks planes under rcu_read_lock() without config->lock,
while vkms_config_plane_set_name() frees the old name immediately with
kfree(). If a plane name changes while debugfs reads it, the reader hits a
use-after-free, and evaluating vkms_config_plane_get_name() twice can also
see non-NULL then NULL. (Under the snapshot design this goes away
completely; with RCU, name needs rcu_replace_pointer()/kfree_rcu and a
single rcu_dereference() load in vkms_config_show().)

Also, could we add a KUnit test covering vkms_config_plane_set_name() and
vkms_config_plane_get_name() (including NULL and replacing an existing
name)?

Nit: `Lenght` typo in vkms_config.h kerneldoc, and calling
vkms_config_plane_set_name(plane_cfg, NULL, 0) in create_plane() on a
zero-initialized struct is redundant.

Thanks,
Mark
