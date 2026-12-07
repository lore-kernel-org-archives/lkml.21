Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650698;
	b=Xa2V53Qpp6bgHTFdiPhAwV4KSRGXidC9vVRUrMt2pNrd7BKShMTEHy6Qyk/i7atkYJP6
	 uRrll8I5WNg/hVo7QzkmaEchIUS8nONwkyXCyzZhVUa1e117k7AsNM3P8YTRMeveAYfL/
	 LAgry1JAL1jGRTaSo+g6fHkqX/PmHZTZRjQkJ8ulOW2qQibnMC9oDzcDe7CXc5P4efcJM
	 5XskpBvgDmhjWfT1GMS97iyln3TwWiE4Q+v/BiiZmK5lR+8FG4UMJt/IsZ6NnVSJOv70s
	 /uh8NDUU/CDYfvBcZ0Gkse5TYjyuUIBkbfjWbsttQB+oi1hEGo9bf4LnAxLvkynWbjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h8lSiLXtXZ1pZqJZBadUPNSQr+zfDoCDjw/Y8Qu2swI=;
	b=SmrcDNivu301ZhHb+fuCe9VJrs2eoIZ19Inf2Sy9zQc0Vm3r0OZWHf4Y3EvMpdsSItnf
	 QJEpn89EjAS2kLcT1D65Sw7bJANvfl02KiIMsAlwH0roNTQGbgm0Bx1EH+tYNSkP682uP
	 se4CIOlCOWdoOUkzehN2hJdqal/qX7G6kMggAeThGb/POywT9VBFB+JGjUgbDFttRCpst
	 IEcg/Mcy+zJkjX7uSkjpvMVjhFL6VzIDb2nfllFhvI/B3WEY3qkFWkYrSXw9e45F9bGO7
	 QkOq8A97HDD+iW2JIKPM7bzzIFSxeDYNrkmPWwexxPJG+lhgQPmP1KI+cvKnw6jW/6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bxd1FH1H;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA2F606A68E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FA2F606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bxd1FH1H
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo2349941f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650696; x=1797255496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h8lSiLXtXZ1pZqJZBadUPNSQr+zfDoCDjw/Y8Qu2swI=;
        b=bxd1FH1HyF3xqxv0/zkwmVStlnM5vChqQxycPR+EpabBKaBPEPICRPm/GF/1Ag9g3l
         SE5UqYxq5V5+ilvR2YCPljvTpLMRuEcmfafFdWEeWAkdr8x0LmH9p//vhzETIvdtnRFa
         HcwjzCBv/bTZAlqBgPIDM0i5kVwBhyPi/Ie8pod3cepfOkCwOrAnxi3Q8lRTEmkwmkAg
         g4onp7Ow0KvYBeSv9bG0aGi+hYLyy06ZqssY65IiKHVzndCA/CD1OpdnXyUqALLTanPm
         apgPPXG1+/IEJFltpcOv1PnDNdLzuLaJZCcD8XDtgvG4jpoqV07iSJH2cHUxcJyPncIa
         rPlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650696; x=1797255496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h8lSiLXtXZ1pZqJZBadUPNSQr+zfDoCDjw/Y8Qu2swI=;
        b=XIMmSIIf4jpjf9w3SJoG5LBjB7jo5InZm9iMFe/KbmWCY77MD33cBeloXH48Kfxjov
         QnTU2FGnxXI2iX9q8cPBv+VDT3lN8PT+264IZCOavK+gtRbN02k7gCEg1EmstSgkKy1/
         RkYwKsELCZkbT6aXUexrrL9WlNIL/zz1UBb2iHsD1FGdb54ci/BapoNrakMiN2JyiYuS
         hVk6pPavymM2y5vW/NHEs/Mg57c0lId2kkU9jfilj5A0RXAfIVal/Zev39icHzqXIK3/
         0zx2/nwrzpBx6sdc13xJqWFCEw+PUN0WW9VXfE+/cEFn9gHO1rR5MmjiZM/l69mbf0D5
         sIQQ==
X-Forwarded-Encrypted: i=1; AL+hErGS7X5hlkjPLhhWi4xlFshlpPr/Hw197a8BHK2nXR2r/lj2Mxn6cK2NP6zyZlofvjALm59/Vyq9N7kUmUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYh8XkoZ9s6Yv/2oGOSvlYvZZyO272L7eGVYD49m5P/0kffvw/
	Gy1ztLUtFYwVc8NuQEOjqCyVSQNVgnxw2rE2DQumAvZu76DQxgQenSogHewfFAHqyPw=
X-Gm-Gg: AZFdTZcWaH4YWk9x69U66joQfw/n022crgL1cMLagm82Z7X2oEdSrPYZUXyEosz7taS
	xfRPBq8l9t0L+9Ox4SuRNdGz6sxxW7VmVKD3xSjLjp3tG3PZtihhwNrpAMQTTDzqs37lGe3H2tz
	5P4cRV3v0X/WLnbHr+WIGCOHv/SdMcdsK9tlysmA6c1eU8IQrcgGJCwSwDOlzqwB1pGn91H3evn
	c6ELVwhN71tmf1/RNlC05G4XvpKMoH8uUnkoehmIWl3wZup2ntT3Acn2aTqmS4W4nB7TSuPpCTi
	0IiasXBRwtSHeBUOJJcBd00jsgqt0+WC5SMU26J8N5Q2qzOYvN9ZdSxcJfZOnsIFZi6SozvRglU
	PKiP34UcDRhRKirFdxO+QS0FLE+poR2t0qiXUIeUuKB90P1CSCq0vFpu6IiiHM4Ak1p7wuFYZu5
	ZAHWv9N68YWTHIYmQiOeN2+Nt0oTUzMTwHGgLSuWSm2w2sJfXt78kEEzlz+K2tWvMYwUwDleOcC
	R16zYPPJus32RDqzAsHNT9LbW82jdNIrriYzQoB3+kT/DqCxErWNqLqOmg9e/l3FihmBSQZyMnz
	YnuC5yivunPI8Agwh1zEK99vyIZnxxo=
X-Received: by 2002:adf:ea41:0:b0:491:e477:6820 with SMTP id ffacd0b85a97d-4d1eb5ed0f4mr16519162f8f.20.1796650696617;
        Mon, 07 Dec 2026 05:38:16 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:16 -0800 (PST)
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
Subject: [PATCH v5 03/10] mm/kmemleak: use stack_depot_fetch_into() for leak reports
Date: Mon,  7 Dec 2026 13:38:00 +0000
Message-ID: <20261207133807.3175503-4-matt@readmodwrite.com>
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

kmemleak stores allocation backtraces as persistent stack depot handles.
With compressed frames, stack_depot_fetch() cannot return a pointer
to unsigned long stack-record entries, so leak reports would omit the
saved backtrace.

Use stack_depot_fetch_into() with a MAX_TRACE-sized local array before
formatting the report. MAX_TRACE matches the save-side limit, so every
valid kmemleak trace fits without truncation. Preserve frame order and the
existing report format.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 mm/kmemleak.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 20c0eb41c873..61ff4a10ce11 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -378,10 +378,10 @@ static void __print_unreferenced(struct seq_file *seq,
 				 bool hex_dump)
 {
 	int i;
-	unsigned long *entries;
+	unsigned long entries[MAX_TRACE];
 	unsigned int nr_entries;
 
-	nr_entries = stack_depot_fetch(object->trace_handle, &entries);
+	nr_entries = stack_depot_fetch_into(object->trace_handle, entries, ARRAY_SIZE(entries));
 	warn_or_seq_printf(seq, "unreferenced object%s 0x%08lx (size %zu):\n",
 			   __object_type_str(object),
 			   object->pointer, object->size);
-- 
2.43.0

