Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650703;
	b=lFJg5lq6jSu9z4NAXRsT2Xr4ku18jBM/0V8fyEo8S+mGXYRzkMOrU8ncLrGhAHfwakZy
	 EVZFAZF/JhulvlLNpaNy26/n90AWvPbOSSQm5sYrUlFXtxSbnrQUbIH73ee03yDs4ws2I
	 oP2iJhydbC4POenYBlaiM8go8bGZpE8SkuPGXwemmJTvgf4RXCRHooTZt6jjfgYHvomkO
	 iPSbhvjRCAPzps31hYATm4CG6lSbiKn23tttRZOW/oztXKGyBsV2VI2hYpFdhPhDcxmDm
	 s2NbsdKZzqVB1H/wDkmyNWPrLxOfgd56d7SfzA7LqvlZJVj4MM6cX/xrGiXNcTyZapQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nqlZj+bJfbNJD9GD4NLzAvezgoX9quxXJYD7s7YNK3I=;
	b=CD7A9hOtHBGqXl2Ys5rugekWOpOFhkuxHXFVA1WjJqrFGTtABZsO0kkGafCl10dmqQPm
	 0dQg7BRY6KVcCamyAoOhMnccWpZO3/jjKtuAqGdvF6t/Nx00Sh5G2WJ5A9bo9aKHoNOOg
	 evzRqM1WqpL8LAGnZLnt8ElNYUTthH/h19DXiUlMhWr5U+YAtD5q4U9ZtckLuwuZsKcwB
	 U7FHnU+OGtDAeuvHovzi5FOOEhNBXrvOKw7qyq5le5brqXvQffeJqQ096G7lsqM2fBbkk
	 mqztmMM2jU8I1ZavMOH/X1GKGnJV+ljNw7NZ9muy5lNPL8mzBPuWaAY8yPFhYCxjDmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GVgv4g0h;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52842606A68D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52842606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GVgv4g0h
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e47347279so2412381f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650702; x=1797255502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqlZj+bJfbNJD9GD4NLzAvezgoX9quxXJYD7s7YNK3I=;
        b=GVgv4g0h78Vd9OTfIeJv5PAqqHjnrXL5QCI0fjRN2Oi4wwb2Q/X6M91cU9KrhVGtkv
         G9VEEbxF1444lb1va24T1BltH+KdyCp4ZNStVSZfiIPUBX9JW8Kk8lR2FoQca3+TniTT
         C4SY4WqAu3BUsF4M3vM4vgnO7CJon2Q1zejdBjg+sGfpn9DXVwi5QyKL18pDqAxfhcn+
         pv6yd4ZR4BydNuuKD/4loou4kUys/KsOxIRtQqm4TdahQ4OoJnjILThQ6d1+W++btHGS
         8F/9rF6lwyMHb4LhNWLNuhs/fymhZ+p++WHlApyZE0qnyAXlT52ZHj76mcimX9UKofrt
         r+2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650702; x=1797255502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nqlZj+bJfbNJD9GD4NLzAvezgoX9quxXJYD7s7YNK3I=;
        b=SOd8A2CpWh0RHdyM2o2PuvlZP18Bp58dY0aQlIcyI2m119PZmceNbEMFdmLY5/00ww
         li5z600dTgMsJQ3gilwCwEmwPmcygc4josxTYa2FHL6tPoSpipLueImzrRKK2971VXbR
         K9AySHU4Uqa5SquN651Z+FbgrxH5ttD7Ba8WaB2N6zAxVAtP/l3BaS9BwJkiFzbN4E5z
         VSOZWtCaKxrl9OWtjWi93lRCzfNErI63QNBC/b9kMSWPZPxUge6PDbe4De2O2thkoNAs
         2gORFtmC3f9vftVWoh3njhohGC/OP7lSB5+qjEYwnm2qKkPVjAVXGtdNnvM1XuTJCdeQ
         suWw==
X-Forwarded-Encrypted: i=1; AL+hErEnPI721wBGXnxFCs67MItVsRZz1cWj+tHpZ0gWziaW0XnQsil0P8FuvE6TqN43u95qdqyd9UdLHUGc03g=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0ik9OOuPlj0964HYH+HgguMJ1M4PAWSnnX/qX27ODni/IkeLd
	hUOYndQ346Ug43YANSsyydMNuvb7zd/YudmdTmQLmILMxtK+H3nJ7LmX+VMEGLoYgYA=
X-Gm-Gg: AZFdTZdr4wlCRT4FZbRWEwKyA0pE82CLAwJvEPFVVIzjh+zHOVCSQ4H7iciY7VOd0DQ
	lmbhzbqyIfjJOpyik9AxsiuUkCs5tmj4fIISpYDKZUEKWcck4cERDR7Xwoe9jxahHdrnHWanM68
	4ywzzpmaANB59Cn6B1Oto79oHtE7X4RkAHeN6Q7HuOKrRLhn9+PHKXHaplR3ttgbS6dtXg3qz3U
	gsMVszix37obAca34xWAdKJ4sWGvZAc+XBFoVp2WI9JRgVSVlVf2UMdwiEg65KEhA9l5E97b9+d
	Yd2VUutJP3rRk5YYEoltxWYlBQ9J6gDgsTurfp1dY04sf+PsSJO8W5hJdBvSTTPYLt+wtbQ5w0r
	TINSsAfAUwE8QswZVXOrRst9z+3ZKuuEE7PVgFvVFSdvEx+N6IZ1YP/3/K5FiEwmunzOqzQy5uV
	GwlCIf5rmgYnFLmQ54bEF2rqSuJyL4Sm+ZSyt0zZESTFMSRiEWCEh/12Z5+KMe7+Kk7EC/HOFNA
	V0BKM+31mhkqFmDJzQkl09q2IjACURuUAEqHQNsVl5G3f2ip3DAutLH7A0uj6//oOmwqShEd8FU
	ZWTbf8piEmoZBYK5uGHu+BSvUj0E1aI=
X-Received: by 2002:a05:6000:2886:b0:4a8:dbbd:69ab with SMTP id ffacd0b85a97d-4d1e851dad2mr21183275f8f.27.1796650701780;
        Mon, 07 Dec 2026 05:38:21 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:21 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org,
	kernel-team@cloudflare.com
Subject: [PATCH v5 06/10] drm/locking: print deadlock backtraces with stack_depot_snprint()
Date: Mon,  7 Dec 2026 13:38:03 +0000
Message-ID: <20261207133807.3175503-7-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207133807.3175503-1-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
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

From: Caleb Kan <ckan@cloudflare.com>

When a modeset lock acquisition returns -EDEADLK, DRM saves the call chain
and prints it if the caller later attempts another lock or drops its locks
without first calling drm_modeset_backoff(). This diagnostic currently
fetches the saved stack through stack_depot_fetch().

Later patches compress the frames of persistent stack depot records and
remove stack_depot_fetch(), which cannot return a pointer to them.
Use stack_depot_snprint() to format the stack. Keep the PAGE_SIZE
buffer and leave the warning text, existing indentation, and backtrace
unchanged.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 drivers/gpu/drm/drm_modeset_lock.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/drm_modeset_lock.c b/drivers/gpu/drm/drm_modeset_lock.c
index c8efa89c69da..43316687f7f8 100644
--- a/drivers/gpu/drm/drm_modeset_lock.c
+++ b/drivers/gpu/drm/drm_modeset_lock.c
@@ -94,16 +94,13 @@ static noinline depot_stack_handle_t __drm_stack_depot_save(void)
 static void __drm_stack_depot_print(depot_stack_handle_t stack_depot)
 {
 	struct drm_printer p = drm_dbg_printer(NULL, DRM_UT_KMS, "drm_modeset_lock");
-	unsigned long *entries;
-	unsigned int nr_entries;
 	char *buf;
 
 	buf = kzalloc(PAGE_SIZE, GFP_NOWAIT | __GFP_NOWARN);
 	if (!buf)
 		return;
 
-	nr_entries = stack_depot_fetch(stack_depot, &entries);
-	stack_trace_snprint(buf, PAGE_SIZE, entries, nr_entries, 2);
+	stack_depot_snprint(stack_depot, buf, PAGE_SIZE, 2);
 
 	drm_printf(&p, "attempting to lock a contended lock without backoff:\n%s", buf);
 
-- 
2.43.0

