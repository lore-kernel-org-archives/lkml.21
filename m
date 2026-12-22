Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956700;
	b=22YMwnp5i/q9Wv8ACm55i1QfndLVfmx8hqpUFv8EEyXo3DF50FGaNsLvTxNXL4iPf9Hv
	 kWz6wwyCi7nMCCjkLLWWxasn1rlN3Sk5AMAxkGR2Uxde5bYSmSMyTO+i+ZHuYGZVyYOGA
	 KJ7eqdViydNBAQGmSWuPfo9TGakLaVzkSg8gjy8jnlC/wnSstX3GIbocxOOVNAFsZ0fv0
	 X+w2DX27k7uYZlESRzy3OgRTePlRNvD6jWEbkGF4M4g96s9RfBl3qBO6D0aRilPBPmAcm
	 Y0Z3m21vknbat/Dn/dOex4Wdz8QjTIwIN+NujIQly7DMGgTDaxu6saFcrlGehdzRqKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+XylWyqpBvkIfeKuqt7q3RH1cDjmysMYQnBsfKW6QBo=;
	b=VFJk3W8AaHIxgM4OeqAdJ/daVQePhGRGmrUAy3m6QQQk5N8/raL1cPMtgoSQAbScPQwt
	 ksUkQ1HKn4KWlCjfOBhLhAes2VquvzUm4i+7AMi2BX6O/KLfvd6bgcX26CwUN5gr09Fmm
	 rXq6Bnmrt9vNkXuOezhb9th/XHtqWN3ScJx89u0xiByBcFH2U3jyTfKoOOrqQWUu+odmA
	 OG07AG/Zp2V213FW6xiRX6h89+6O4W4nwql4QKxTL2uQtVSD8sWZmi1efygXz8bLJCdzU
	 9ARNoWy2BDYCYSwHtaEw7EqDaow48jAp1hEbEsH6flF2jOxmR1RfZkVmAmLX8JSr/Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Nj8zWX8V;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4494D606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4494D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Nj8zWX8V
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso5390405e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956698; x=1798561498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+XylWyqpBvkIfeKuqt7q3RH1cDjmysMYQnBsfKW6QBo=;
        b=Nj8zWX8V/XBXB+qGaBWxHbfFwTgqQ49JWCmne/Bsfqeu9CB+7+W6W6J8ivZEUoqTFM
         A/NtNGp0LBUWsf+F4zm7y5rth+tJNUFg5AvQNBoSKj3t5DzQPCjISL7T9FWvtXjdC1gr
         3e90+ihUsySLuk58M3BMEcap1U3sk2z0loaSXcbB3hBt7VSYpP0wkccl6xF4kfKnSmYq
         +9kAsZPjb7mI+LvhgHjfAyP/lPoGTUHPTkGYHZ52GL+EZA3Jhl88xf/uW7s65oOqWeu5
         awzhZe2yPVRZK3s2+hxIrdaE5vqzAsUO3hdY9fotkWt+uc1YDQNhn5B38rWseSCwMvEW
         g2Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956698; x=1798561498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+XylWyqpBvkIfeKuqt7q3RH1cDjmysMYQnBsfKW6QBo=;
        b=KUSErq9kkitzty+XJ7W+qzdf0LoPkI94cn0s0LiTWnIa9q8DkljzgBafCVchLaRYn/
         v1yW0m3pEJsJjl9NqSOIUO6QunMxdpZHHYOWc3Lgq4APhUnSCZIHhGullNdPhqMVd86b
         ytf58RFFRfrcf9opPfj9ql5Mkc+WTlfc2AKQsxYbS19xpmasoD759w7WA2ru4ur2wFhp
         LDPoA6FoHt/v4DNyX7hzbmjl6E5v/YPLgHVIeKXOSVKTwNwTsB3m8SihcrguSllPRbO2
         PXh2qK01efKup1jwoxY/6VsiJrIgGj01VDEaLypmxA0WsXFfuM5SAC7liStCbNsmTX63
         DfeA==
X-Forwarded-Encrypted: i=1; AL+hErHCKgdJcgbvwRxk/HhPE/7t1lQ7VBPG/cQwUCl3AZoY8mmpBheuCAe2denvUB0y/D+BUPKky+JCmTRTY80=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvS/5hSufBaqEPkjclUkpV28GmsnL+zQMLJ2UHk5uRjAtXF87o
	cpqwh8n16UlmvvFmzK95leDkVP8Mu4YQ6jbYlwe+sCSNBWB3fobSmPJ8sK0UHSO6/Ms=
X-Gm-Gg: AZFdTZcezRL4NP7JdJmiMjw3LREOB+Z58ATJoa1LVa/Hz5yfhABVyTVIQl7CzkEEdCT
	33oZMEatdFqI4aFce1Of/riR5hpjAnI8GjKa5yIwlqm6Q0wQRzErrqOnLBQwPXUmfUCBtP4yaMw
	Mm4HZiYdJpf+vBlM77dAckPjcnKYvmxzRcLboMvUDcjPp832hY0TrUMROBcAogJQOoDk7xvPpOq
	Nz4VkvlCoDMUrkaJo4HXuh3pe+kHJLrV2jtFpTLE6UnQFWdGW/66NVMfL+qJmVWM5Po2voyjpSC
	0Dx4xROiUgJ/JNdwyS5qSBSS4emVFScMg6HSLqtn5zkbKFv2moVjWjQWPY9nYLfNrwW5B9jXETh
	1SGiXUZnMjJwbs7M0SO6Jp4WfkNlQd7HTHpPobKwMsHCekrzLLWclZ2XyOGtOTIGutEiM9ZYbjj
	ePGkqRrETW1J6UcGxugla3npjWsnI5S00jlmpiEN1u3wYCEg2xwrYtVHa+fU7xrHGNLAkL96uNg
	aO/wxFF8ONEgM923s+bSRFNdtPNgITX2vZ78lMhcD5hmNxiv42IyJi8OQUPDYpH1u/YiMwu5unX
	RLnqeVEL5V09erMO95VEDgZ409dGyl37sXSyFY/xA4VjGnKXO24q/Z+2ZsNATxU3aWaGHLAFRVR
	FBQ==
X-Received: by 2002:a05:600c:37c9:b0:4bd:c36a:5583 with SMTP id 5b1f17b1804b1-4bdcf8c0f59mr49910185e9.15.1797956698578;
        Tue, 22 Dec 2026 08:24:58 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.24.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:24:58 -0800 (PST)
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
Subject: [PATCH v6 03/10] mm/kmemleak: use stack_depot_fetch_into() for leak reports
Date: Tue, 22 Dec 2026 16:24:44 +0000
Message-ID: <20261222162451.986282-4-matt@readmodwrite.com>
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
Acked-by: Catalin Marinas <catalin.marinas@arm.com>
---
 mm/kmemleak.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 20c0eb41c8730..61ff4a10ce11e 100644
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

