Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274590;
	b=v5J1nyv8velCWBCmPuewbx1qToH0xGLYsNLw1EuCXM4i6Lz6oTmyBaBYwDfeIZetpJwq
	 qbM3q1pFAHdOUgJegwy8KIZEz+cpd2DlMzF4wm8TV3jT2RnB1IkqHrpeg0J1SaeJ8sQA2
	 Q1E8rO3IkbNkv5XpRwaOxGyH1N5k6ctyia/aDVl68SAsuclW4+Ko7B2vAxM+lggjzUBR/
	 FHuKeks2iQXa1YfE0cJcsU5FoAoxUTF7Phi15Hwy8M9IazCfhYEJtVIu1ntTbRAWhMfMy
	 Tq/owx6+8dJbsDBptb+HFtZ/dF8EfTuMAMSnitE8H5yWG8+N2UfrRAfbcYjVFAltCrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
	b=aTkJ8uFVQx+LEIWTDi/vBSakTxVArLU7AzQqvt6w2uY/HJCnR8Updd8+jJvi1RVwl+P2
	 MsYqWGsdd/Y9zPNxCS8IjWNU0bvDi1zM4xEq428/iRhNxttWnFsznCb8K1vzHmIGfpp+y
	 rOKiv+LHvJYT9f/WgBNKXYw1vb4lFLkbNOzrOUdImA6MpqQmBOaJMZZXB32cus8UpeQG7
	 WG/88RgeIDG25f4QEAURf/8EQaeLLM+N9YxwjrlS4abUsayacYE7WqXZoIOelVoGd3E0i
	 XyuJtjw+jP0xqfyYPad9HBtECVi3TmO8JMLX93i6nJ1MkPBjjlxQnFz6tRBB2oDfDhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QW4F8EHp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EF7606A324
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51EF7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QW4F8EHp
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b522b07010so1249517b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:56:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274589; cv=none;
        d=google.com; s=arc-20260327;
        b=a69VYMMM/G563E8Xyy/DppyeLuKc7l/cfiWEOWre2UcetR9YPF7V8cWrfv76GY/0+D
         7DkvEmOvCFrKvBbicWtWQlW62kwVkVrPBBcD/rE0wOLumf5zukyE2xQ9NSYdnJWDWrck
         hWyQsdBsdagUaKZdyf/Vg0y/UbOOlUb2fAQdqQ520zOJ/DGQIz5SGyBLW0zffZxKdmPN
         FgRTswbT2JQ23jzRZahqu80nle0VSY/ZuDMFi+tr9ZwV1r8ni+m6UGpqu6WRhfKznm29
         A2ldRJEbuw242VpzNKe0QdoJpk42lmikkwjBQA/j1AbNIaFYhmlr3dWxJUUs7oeCLczF
         3ToQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        fh=Kf5VdyKpudhKsyinR7gp1ENHu6vIVEPp+tmd2aiiuSE=;
        b=juVP9QXsriZRNvnUUG+hwJkodbT81mh0juax2oizhw33f+X24r6fGOJEVH2wR3x3Nf
         nQ9E/Xu/pcYMUzdueK9dsa+0XqmxPiKqVem5Dhv+4oRrH3hFbG1DyedIhvM/eNwDYq4d
         Bkc+z4s8WbitFDjxMZXCUIX4OiTwsGqO0sjCdUV7LoKfAJhgwkuBMI5HjI7GN1rysyHa
         maUjlSekDIAbnvk+V37FfoWvyFwDNHpcaPcYAoUbxxNbA3vxqPCsXvNySN3a+jOP1n81
         ejGfgKAqimNOulejFaWvFFM/bwySZ7dBMl/Nj8MEsmTKR6+Q6MJqVeNL+at0dZoohHkD
         PmqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274589; x=1797879389; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        b=QW4F8EHprh6uyWJcKORGorxEUKm/GG5UuuHPqVEZSJZach8BqY2sVKT8BKm73IyYPC
         4bB64DPnyb/oQHO0cwu26lr0CE6UX38G0i9XsY321IFbyMsHbPAiJTnuFIvxxfv7qj4+
         SiVe75OjyyZU7CMwbdzgCx4+gNs2ddkMaxASg6YIXXyFx6evpPnolJn/goB8kVClcvxM
         UFGf+eZN5Dxel+jcpXhhgwHo7xrRBN1JtFeYozfeZiH391YCkiiUDG9hqvCXQ4O9qbTr
         yJIymutat1uCGbQgoxecLL27m2boZD05M4j3iyQWYq8w000AkGxAOQKEpKeqUkipvk31
         VGaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274589; x=1797879389;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWcunZgChqP/+SyckaAS0t1T5WnSWxhgXTzdrtmh8dY=;
        b=OqRNtgQWL1ueoJ6gWvPEgqUIsiJyZ3h25J1JXvBQFquDgb1br+UvRs4erlzfjb7DJO
         iM+eFHxmF1XbCJx4JXcpL3FXyDxwj4VXNrJlOQfrmZt4ZzacJpa2mKcZ6gHD5GxKSdWp
         zEpc09EQ601YoQYaTAz7G5k2LzZLcK5xpOJQtuvbYE9+LFWeLya+svhsjgQnb52Ni4b0
         SAD0poRg/aL6C8/aE6uEzvg2yjK07DorIfNDZ52nCWs543VaqmzBZo9Nyl8KfWbHQatV
         KXrwtgIiUPOmZcFidabNxK9eG8oD3PA+eP4JQLsm0LqaqneM8gPnySuAfbWOCbmLmbFc
         Nn9A==
X-Forwarded-Encrypted: i=1; AL+hErFgUi3JiqQ39Izko7DWYUwj5/U8iVohI4h3bbeR63L8ReWjKqVaNRxrrwvGWRTi4y99scGSX2ckKSazXjQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE95hZ+A78wHHdruW4XIajNQLGG1/KBMZmfiaIuaFHwqUMgiedJ
	NSJip5IbedSoYrdlLByVbfXP2KP2v/Cr7nMdB7ORvAnbnVptAKP+mqT3Skz+a+YACJGOOLHfWrj
	ftSM0qU5HEUxvnzNV3IS8kFZn5XYD0yw=
X-Gm-Gg: AZFdTZf26xDrk7oyknusaJIE9TsqONLtKITH/lzb+LOxcDZKkPmnlgUF1PLj0VF9oX9
	cEz52GdUM9LrvmmFk3yfgzTZPuFo11bRACjynQ6N3baL1OtRgSGLmwY2QACxBGbjWyPmaCUxT2p
	p+tz78TjN3VYYygNtt77/RHSWkZHg0vXD/W6oIpV2MBcK+GdJrCTuQZpFDNJRXVBKgqbQrYgyhd
	zuBbgowSbcN76tVuTfhNaFG/uFWHfvs5P/mQ//dZtvdS/t3irPDN1CCqtHR1ceCazX7s0qmC4kQ
	tYfH3BsnyiTcce+nloF2JFmAQW671MqV1UyeGqFnDPsPT8QJkrL+QLLfjoKsrpypGGb7ld4gv+V
	k7ykWSuQiTg9geK6ApfspgRmK0t1tEUUfscEQwJuAhg2IP/2BxErNeMoqxQ==
X-Received: by 2002:a05:690e:bc2:b0:67e:47eb:8f80 with SMTP id
 956f58d0204a3-6805e9607c9mr7487332d50.5.1797274589346; Mon, 14 Dec 2026
 10:56:29 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:56:28 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211002027.1385448-3-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org> <20261211002027.1385448-3-jeffxu@chromium.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:56:28 -0800
X-Gm-Features: Aa3M54ottWS4ln7uNnKfaxbNYfScjK14xgZzL7w5X2EacduPwBbG7hHt0cdHwTg
Message-ID: <CAPAsAGxRY=DWhN4aNE_WVrO0N583VMd8QNFuNXgTkvZ9WQCbTw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] mm/kasan/kunit: add page_alloc_skip_kasan test
To: Jeff Xu <jeffxu@chromium.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Marco Elver <elver@google.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Chia-I Wu <olvaffe@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Ian Rickards <ian.rickards@arm.com>, Jann Horn <jannh@google.com>, 
	Jeff Vander Stoep <jeffv@google.com>, Jeff Xu <jeffxu@google.com>, Kees Cook <kees@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Collingbourne <peter@pcc.me.uk>, 
	=?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Tomasz Figa <tfiga@chromium.org>, Will Deacon <will@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Miklos Szeredi <miklos@szeredi.hu>, Baoquan He <baoquan.he@linux.dev>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Allison Henderson <achender@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-mm@kvack.org, kasan-dev@googlegroups.com, 
	linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, kexec@lists.infradead.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Jeff Xu <jeffxu@chromium.org> writes:

> Add a KUnit test (page_alloc_skip_kasan) to verify that multi-page
> allocations using __GFP_SKIP_KASAN (GFP_KERNEL | __GFP_SKIP_KASAN,
> GFP_HIGHUSER, and GFP_HIGHUSER_MOVABLE) under CONFIG_KASAN_HW_TAGS:
>
> 1. Reset page_kasan_tag() to KASAN_TAG_KERNEL (0xff) across all sub-pages,
>    and
> 2. Return a match-all (0xff) linear-map pointer from page_address().
>
> Tested on arm64 with CONFIG_KASAN_HW_TAGS under QEMU (virt,mte=on) with
> kasan.mode=sync, async and asymm.
>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>
