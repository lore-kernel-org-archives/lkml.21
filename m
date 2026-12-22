Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956705;
	b=YoV8vJ5vxpy4jpNitRKo3mtfcYhQ8S4/JJt9eDx26WL3PaajfOgssgQKFtLdVac2vfNx
	 SAAQykZ27CA6h0G5OqRFoM0gSXRR+7QrL7Wq89kdV+S5gTOBXz6k6AHEMWhp0ctQuR4dL
	 vTdz01mTgW+ome1K025SC9cIU15bvoHfDO0EXsC8n/y2H6uyQbkYcQ/DYuU0onmLro1F+
	 gOpyx0jC74eUSxAjBK5UWKwYh9AoxVgFKiZWClGUFZkycpuPj5gwSpd8oVrJ1Q9r7Jswb
	 /yMRUogRNnZ3Y7FOt1qCj2AwVRmsqXOaErXKADV+OJarcOQ1/+lpZVSpiGsUyuoQVHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SP0bYQmJMt0Py4Y/1bDx4AMIJjzKSW+UfZPDtiEcAQc=;
	b=fs87h9U/AsdS0tHbUZUeFYDRZZKrpMDVQHqf6KlepWfeC/j8t71X0/IBkkXrCRWinTjh
	 ddFsGBALKWXeEouzURBJTwq0iGXA6KyTiLvd5TIBLY5duJ2+hudNhEah/4F5+0usgJJNH
	 yeoeYnJ7pVuUkIZ8V/kr5kjp5NqDAFkzR/HrxiGZzaURFfAW6lqRXrKK9EGpROata/hQv
	 ezbcXt1txuar9/C7h0o0FMnB5ttDcC1Pf0EQvyat2Aof1D5ikewT5ZLk1iXfP0slROKjj
	 l10XWzNKmiEuEnBDjSqaII8S97Xuq2MPEguKqvghCIB05me+r+P9f06zDKBFkcN5qzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EhaD9Ofj;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B29606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B29606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EhaD9Ofj
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efce145bdbso536892f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:25:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956704; x=1798561504; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SP0bYQmJMt0Py4Y/1bDx4AMIJjzKSW+UfZPDtiEcAQc=;
        b=EhaD9Ofj0O48zi7pzZaAerNsI3k9xNjPcmg2LOMQEoCZOKEbiwMvstdr4i8Qq1HMrF
         ju6jTCiJ1i2rDfHJyTm/8R7cJe5VZi2/kjnprWB+NZd/BcQrP9TLhm50j7NtOBQNFqf2
         o8/xbwteq+EDdfnWMfs5uaevyS9hsADGKLrVQMmPqZBSRoh7/8HJLi3esip7GArM7NKs
         hyeD2YJkn9s4crn6kH3ouU/x37QU9QCzUKvMkbR+5wxf65+7Q5roG2Lv8vHfUaxZDeuV
         ppMq/U0ssLKT+fksUDjOkCy0f+PeFf8K9xzDm6eZNSYeU3m8o474Fd73ThG1Grp5nuzL
         4t3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956704; x=1798561504;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SP0bYQmJMt0Py4Y/1bDx4AMIJjzKSW+UfZPDtiEcAQc=;
        b=dhDsMN3vIll8E7/MvP5JJTtROQpi0Nuo1AxBnHBJhm5e2K07Axuooep8UY5Lpx+4ea
         MC2U0MALX+Kk+xTkBCtHklZUS13TcxAWD4mZObP5zZtuBEhjCHaidTjcLyOmKoXrkyYp
         VXGujk3udcC2EynLdKgeObsDakrXHnSbEL4cfwSayzlNUn0/5yiYj5Fdqoh5gMmeCzlj
         FRB1o4GGxA6iH3Kpc5B4kieGEx//TNvVBHbZweP6AKS7F3JjLz3mVqONHqnvzBQOrS8E
         Q7TGUolmLaaHRWyRItN7pJEbk32dm7vMF56s9vkbkU0JLxbE7HRmmSAPiM8UoKhUGOlw
         NeZg==
X-Forwarded-Encrypted: i=1; AL+hErGo1YUZvFsQxqoG5uSPA2coBo+pnAtODnLa+6LO5UCAD/fSRnhAuCcePmgNlh483Ydn7rDKRELgYLir04U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCJwWUua+MpK8DImGUfPh28wnSVqJl3YxNfNCJ5LPmrVClt+lZ
	MI/3a9qQk/3TkDnCHOWh+tgIBLKVKqjkp4p41ooQlmwhzrpVF/A9/KFJqB6cj0hBCms=
X-Gm-Gg: AZFdTZczVPlV9KkbGgXo3sDo5XiwDtOATdXwzdB0x108TRDqEOcBAbzjLO06bf2PtNs
	qT27JusrDmbvHoAVgi2N7/FaB88o0lxn1uY8X1mIfNbhJmu5U3TKlzXTYHUGff1QxJaga0HCWgf
	qe97zk3I5EyCTOWuPRpb3f6Y0xv62LAN6f6DPJE5az8qk49RNhq1kkNtZSFBqizYnC+pVQbM1F3
	orD9lwh4zobsQPzSxgkazlVAfvikB72QvBPYJfcj3g0CrVKH8/FnqDlmW0RVW/8LCmGEPALMsJs
	q69txIz1ZXcfO2oBO7Kq1KGmIeBqBqXp4xWERkVmJzbxayr3a1rBLf0/ulMMVQvE3wDb9pi9HXz
	V2JUBg4h6e+SvElExFhh+8PuSXJCv86SC3M9RTRMMc1bQETWY7kEKAOF2WqafFyRylxChr8PH2J
	iDvdVnZPuRjPFXLjLurNHsZK7UHN3U37HHYeCjKASbFBcCtLbHtF01G1psHvTIbzLqkCZYOBqIi
	GOKmzNpHwHZzZhiecx5pHg5IYEs4l2yYnSBWeMUTcPsWHNuxof/JIYOOrHvqTjU97IAk20q9Bxo
	39yRv3CxlwlWazzbaJX9OaNhR4BpvGiOfVZoKem4cJN/ZSGPnTLezZgN1Vd7uG6r0qgIRTIh/ty
	wJg==
X-Received: by 2002:a05:6000:41d3:b0:4ec:2bfa:c4b2 with SMTP id ffacd0b85a97d-4f005f071fdmr5261869f8f.24.1797956703654;
        Tue, 22 Dec 2026 08:25:03 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:25:03 -0800 (PST)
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
Subject: [PATCH v6 06/10] drm/locking: print deadlock backtraces with stack_depot_snprint()
Date: Tue, 22 Dec 2026 16:24:47 +0000
Message-ID: <20261222162451.986282-7-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222162451.986282-1-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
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
index c8efa89c69daa..43316687f7f8b 100644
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

