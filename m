Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795939527;
	b=a+CImimUP/aVccyaaKIxICBAlktgCyoFct1PYxMk/nzReHrEfz9ZT8/QBvqiT7XBvUBQ
	 QOZX/9E17x5tRoo2DrFYh3ZrVK5tDJste0eh75aV5AeKsDTEQwUtz1cmLlu9hMrLC+VZ0
	 j6zasaTN2Dcj5HDnnu3I4AjlOW71MayJEOvKeKA4PLtHFJBbt1qQs8hKY54p7LaudoS3O
	 5qoHAuAXifBHkbKITVVgUhV5aKGWjKa06SvxxkD+NuLQcJolTlW2I01GBjM+ZNOTBrRuv
	 vII59kNVvixuD7fxpBw93UfzvqfFUHmp4BjtCr87Edvrs3nM/tPvxQrHAOY/vPC/jDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795939527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MAIvp6FMOlhvgGy4bWzq5uPAJ5wGqsn4so4AZFeoHXg=;
	b=piak7hXx/6oXOvoD3kv7AP1t7p9vs6KMUEV67YIxaPYHYcHcUHixZoHHOaz+R177f5Kx
	 m2Lhn8IydW0kZAy7XAmxKBlXvBR3Fga+pty7il3VSY0l9XJHk84aXMbZaCo5UILXk3zqy
	 JwFYzYIZajXRLKTp+F/A2/LRXU9k8LZ10eLufgleWlYQOEU0wMTPTi9V6vd46Rms5GE+u
	 xZhjKVTfLox9WnQAjY83KP97aF4+kH8025Qaoc3KZLK7+wvBA9koZD2wXYjTGaaqEcWLf
	 47w3wxJu7ZRZyAtJUaDfpmMWKmNWvU2WE1kF8a8SesJIUlHbYZar7ufwtcBEjKJJQkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vl8TsecY;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3954B606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3954B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vl8TsecY
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so5370631a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795939526; x=1796544326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MAIvp6FMOlhvgGy4bWzq5uPAJ5wGqsn4so4AZFeoHXg=;
        b=Vl8TsecYqlWjTawH/c77uWTbRru2WHWQIOirX4sZCufSkakUBZFWw/Tv69l0I76ICG
         IGdPA6t0nUiTGsjY0GN63Dux6Qy2hZumZk8U7tdBLHEE32rUVgBmgYla9WMK8UE++GNy
         sbU3h8iLXsQrazwO0EMYh64KAAFsS9sq2lkbzpI1G/QiyQOKA7LgfCYC9ZGaJdJUJP39
         fzgznQxhRde89YRA66c9mwU2/WOe3CdH4ALJ2pdyKaZ6zb1erpYxglduTdpaen/fjuYq
         GKkP+aRb8d7BVpNtEQyPx1+u6CU0puYtgcvZKQ7bbH7QzuqLqfoAYvlmbMPxdMdMW5zl
         3v+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795939526; x=1796544326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MAIvp6FMOlhvgGy4bWzq5uPAJ5wGqsn4so4AZFeoHXg=;
        b=Rl5D1Fgqhx2DfZksBX3agRbFw/p5fQlqCRtKq6UWvGfjxubhWcVDhIkYvLPmu8pG7r
         hMfSikILb5YEoZp5A92eK57Be62+6QNzlet8xFnZ3AS1ei5NsCFDsoa8ztew8HVzsW57
         dJUKkA5q/W430R6hrYQqRhqmwRrFH6jmpor952udCyMJC8B3/hveShbyZh0OlMA+KFLv
         Fhe3ZBn0e3y4d1GUX7CD46FuWZNYkoj5mUeYVprLEZncUhIw/fmvVv06blGgmOAL8439
         JFFAzIlGbCjCyughe3i46WBcqbPUWOr2cg5hfBaC+JtxzrWYgrc1FO+eKxwv3hX10kfT
         o4lQ==
X-Forwarded-Encrypted: i=1; AL+hErEvz9atW0Qiab1cEDSMcfftIZ7aSdnUf3Gd0g2l6Hoc+9J9Nt+SjxjJQ16RVWoa+PE5hL/V7NuXgxT1GJg=@vger.kernel.org
X-Gm-Message-State: APuU4Z87tGCHqeVJyYkgwDUc6qN9qW2HPkv+UcAtTsruGzLpB6m1MVeg
	HV9UNLoTVd5oMVU+7yCW/73njidy+4pQXhnI0iuMEsoYp7ju4/Nj+c82
X-Gm-Gg: AZFdTZcbl0kktAfz4OzgUSg3vDWNfdQ/372tlwlKm2qLwbKnf66c6huHe52JZHyhlKp
	ryR19W5NtqYkeRUqIYPpMI4Mhbu3DqxfXTSWK4iRF0+gA9avQXDh33Q9L4EzqoAPD0Rt/60XWoO
	bKjWf1eZt5rsLiIv6fei/r0LWKfsV6umEjS95HV0/HgHuXsd3HoePvr8Jfw3iw6YGRaM1KrBCas
	sT/JG+R11ZTdN8B+muC9F/aRfiP0FnW/Huw0oQLYEx6LTD8qRHb56uLxdUkqCDu4/1MUN/dKNVo
	yebd2T6RZ2Yd8+1ZDHGgK8tAa57k6TQYbAfPGD7sXOixbG12Pc+XUO/fYyEXeVikAnRj748F9iv
	8g6zyYOhyA/lk3RC3wYrx+00AEbJ7PmZosJUNNGUHHSGPySH8Y7YhuAZPh5uRkm0Wl2rhxw4UVG
	TAL3BQw/UR2Xy8ErF0rhxab9XRSZPwjfhap9kjfJEgW72+ujAwr53BZA3/d88XZ0UjTrMVhNFob
	I6jrx7aHuugYFz/OZ41PAWwctRyAz9gwPwGMSd8tSOGVxR5NRvjiWqoPA+iK3rwEcN35Mg021X/
	g6v7XrrjCwsEG754RqSVeGbqlX9xpDtnKiJTnDzOzZtDuD/t6ppkyGlc8MQXgkUnXCLpxoP26++
	aIF41p2o=
X-Received: by 2002:a17:90b:2f8c:b0:3b0:b556:ba9b with SMTP id 98e67ed59e1d1-3b41c9b227fmr27754717a91.23.1795939526358;
        Sun, 29 Nov 2026 00:05:26 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-229-10-180.dynamic-ip.hinet.net. [36.229.10.180])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad92c07sm47276017a91.13.2026.11.29.00.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 00:05:25 -0800 (PST)
From: Roy <rongh7426@gmail.com>
To: Aleksei Riapolov <tsbol@icloud.com>
Cc: mwen@igalia.com,
	mcanal@igalia.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/v3d: Fix double free of the sg_table when a PRIME import fails
Date: Sun, 29 Nov 2026 16:05:21 +0800
Message-ID: <20261129080521.784813-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
In-Reply-To: <20261119144339.43896-1-tsbol@icloud.com>
References: <20261119144339.43896-1-tsbol@icloud.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Aleksei,

I hit the same bug from raspberrypi/linux#7504 and sent a duplicate
fix before I saw yours, sorry for the noise.

I tested v2 on a Raspberry Pi 5 with 6.18.39, as an out-of-tree v3d
module. My reproducer fills the V3D address space and then imports a
vc4 dumb buffer. Without the patch it oopses in dma_direct_unmap_sg().
With the patch the import fails with -ENOSPC (20 runs), and bo_stats
and dma_buf/bufinfo are empty afterwards. Self-import of a v3d BO gives
the same offset (1000 runs), a vc4 buffer imported into v3d can be
mmapped and read back, and the igt v3d tests pass (82 pass, 2 skip, as
without the patch).

Tested-by: Roy <rongh7426@gmail.com>

Thanks,
Roy
