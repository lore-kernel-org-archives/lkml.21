Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246082;
	b=dc8F4aLCmhZ6c7lhr/7ClJ63kKb4cuY/33sYdmuXtX6yujpBVaNivL9GQBvmi0R3AZMo
	 kzAAfAO+1BA6D9nOiVXxf/z0eK+t2cVsidkkGRbE2umypzCRk41oZDCXBl4AhJt/+GzCm
	 0t4HAXwx16fhVhGOElK3bI1bJDBR5+rh4Irt4An3lg/SQmn9YF2GaNI1/l6MifdPNXz+a
	 d1DJF4X0LTIhG3KY4WkvhgtfHgfXf6KVN9bacNpcWWnKAMApJMM4QxwzUPRJJVlenOwPL
	 nUZmYk2p1RG+Omk9dlSIGif0Xyv/skP/z/uEshP6uTqcfEG+LvgwVXTWibtmeQajEUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246082;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
	b=tOtXnNqTFvn9ZmvJ/Yxg+T0KIJRuC9mzXUMFn1QWZiSpbrpOjH1PnGcJJyb8XG4maZmZ
	 hto+e5N9cKYlhmO8mMsTy2rU6vUDYbaWfXtx96wSdp1Jn137RQZPLT480nBKuBlH9k6Jc
	 /1H0zbIdCu2vFq/W8DQzT1c6Lwp7belCG0QWg8A0/o2oqlOBVkLG3lewV/8qfME8nVnB9
	 uM5cefvuQOgSd8P/vdB4JMUwMyQ0jnRpoA6ChgvGCGin0KdVsxpzMeBh9QvN6ZdOZh+xf
	 G6UHbiG0MaB+FeY1JHn2Tzu9QO+mi53Ou7ZBGoAjmIOf8quLtVLVOslMPogBDAe9KiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="W/zKxHZk";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PBOt9aZn;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD94606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD94606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W/zKxHZk;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PBOt9aZn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797246081;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
	b=W/zKxHZk+X4v3BRNTkATFCaZc8uJQ4Qu9H9aODTO0Lt+ptYJar0ncCwS02abomCJ2LghSB
	RpjfXxCLic/MHWZdlxGFU/o+qfS/2GDT4oteQ1QSmbpCbyAWjoOv2JppwRhi6Ky9jLMc+z
	+Knf90ukie39X7YV0TEWecOszknPu7k=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-594-fuG8hPsuMcStvcI1V1fkog-1; Mon, 14 Dec 2026 11:01:19 +0000
X-MC-Unique: fuG8hPsuMcStvcI1V1fkog-1
X-Mimecast-MFC-AGG-ID: fuG8hPsuMcStvcI1V1fkog_1797246078
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc1a133e70so19319895e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797246078; x=1797850878; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
        b=PBOt9aZnKj/08UzZNJgXchXLyd1LHXKyiaIizZU7dlW5Xj7fcCwfdqdq/fTEYOGX8z
         +d+geV39Dz2jlvC+drKxgntnXidU+ok5FlCowpIflcPgEoAwF7XEC6UxqIB26/5tIYk1
         WBrqW4BTbTy8W/yeY9UDyXL4VFg4GuJrFqKtTXAQBP6BmewE91jM/tNS5sdwrB+N4qaC
         0NJw23ibuxiA7Dhmm2b0qfT1c639vbMtw5zOf7nR/WsOkrwOUXj6gtgMMG95gcNWd8Fn
         MJBBRoSsI3N8qyfY4JcGMfk2l0MZpZ3MtFUlfJqwj8VkGkEg6jiEyYffEhe7axZaFfdH
         A3MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246078; x=1797850878;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LbjqvYj0w9lx3cCk2MDSd2v9nPwbC1K3DVefjd/Qif0=;
        b=Q3YWHiUbnfS+JQYs+1T30vnFuxDm7CdXwf1scXdgvVZDENvDJfZHmpbWZyCf+U+vsg
         c8nLyQ9GxZ2uEnhrse5r2uUPqOGj0AW4qhctYcVcygPYhACGpgDZJ+SyJFXl3zSZc9Tr
         7F2BpmTap49DbdDAvtqStHzMWxvlIm23PWb7GWtYwEHVJjxG5rXq1JR8w3nwjQEBJGyV
         gbUsQHeW9euQapisnjVsKG46HvF5J0r23UDkcSAdEMLW2GYlti/Fe35YGwRCMfG2r9cZ
         MWyJ2CVUV44gVKDUEor+L7c8Oa/DvAEe44MEatI/8yfWsfgLam6jT9BmCVtSeO4ZlyRo
         QAKw==
X-Forwarded-Encrypted: i=1; AL+hErEd5Sj9RQL0GyF7eeYb6FIlHTwRle4APTmQX6YhyeQ0bx7ulAg7Syzw4wM8RYtX5vs2OaalyvO7ErlhHoc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/To4QC4Tl9ZDB4DHcSHp9riszzRtMq9BtpgFj+l1dsNed7/qk2
	4S5l5F6sxvpsY5WrHGR+AEnZ77Xph2AEVv4kYjIuF3fSTPW9ir1cdaSCuZTakv05qFhCo8TqgMk
	3iU4WV67juw/toV3/2NzOZR4sW0A2/+hRPEcvbYjKMJr64np5CqMSoR/KamLwDt+DCQ==
X-Gm-Gg: AZFdTZeiU/YkdDMVa/lmB/X3nPeL0fgavFTeiDfG9rRkkc5M9x0kkEdollimS41zoYo
	6blDJ8nS/KCR31eo0dRaihjZboOebtXNb7g3tZ3Ifj5DePHQ8vFFt6nQRFPOFrHyVYh9AmhaNfQ
	LdybBp8bCnwBPv3RbdTtIAZMezO3zJw5XQqfg+ZgpDYGC9fdwFMUImrGLWOFhCicyD0wWdH+NBI
	pptmTexmqGLrP8R0H8XXjppThLIFfYd3ehbGWypR06lC7GM825xB1LHqSnZjBDZiZhk5qmpCSyZ
	VHxfNfa092UcIIAP8rJUtrSJmbXbWfcQgswUqz2To9mJmKaI6c4xqp7QYst/duVCat0DHUySfEp
	13Wzv86Vrd/YwUCegmHTs7hLoG6fBz1lujiJIZz2z7CRhHl3xRJE0RQeegfQlMqU/GxU4UnunXx
	gJCa0DAIaH6VtQXBEuTuupJNGfI2xR7hWzb089tqc=
X-Received: by 2002:a05:600c:c4a7:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd7fd6e387mr64761215e9.4.1797246077758;
        Mon, 14 Dec 2026 03:01:17 -0800 (PST)
X-Received: by 2002:a05:600c:c4a7:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bd7fd6e387mr64760755e9.4.1797246077101;
        Mon, 14 Dec 2026 03:01:17 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc393c6576sm83056045e9.0.2026.12.14.03.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:01:15 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Mikhail Rudenko <xyzzy@yandex-team.ru>, Ard Biesheuvel
 <ardb@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, Thomas
 Zimmermann <tzimmermann@suse.de>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Peter
 Jones <pjones@redhat.com>, Helge Deller <deller@gmx.de>, Hans de Goede
 <hansg@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-doc@vger.kernel.org, Mikhail Rudenko <xyzzy@yandex-team.ru>
Subject: Re: [PATCH v3 2/3] video: acquire firmware framebuffer apertures
 before mapping
In-Reply-To: <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-2-126a3425417c@yandex-team.ru>
Date: Mon, 14 Dec 2026 12:01:14 +0100
Message-ID: <xlv1wlpcnn2d.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Mikhail Rudenko <xyzzy@yandex-team.ru> writes:

> efifb and simplefb acquire their framebuffer apertures after mapping the
> framebuffer. Move acquisition ahead of mapping, so each driver claims
> the range before accessing it.
>
> Also check the framebuffer size against the memory resource before
> simpledrm acquires the aperture.
>

I think is better if you split the simpledrm change as a separate patch.
Usually Helge merge the fbdev patches and the simpledrm change will go
through drm-misc.

> Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
