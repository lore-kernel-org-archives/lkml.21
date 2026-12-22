Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956712;
	b=Uhkpq3yFJS8CHcG5HWaSEzM9wpSbUWR5s9bt4PrVDJvQJWuGCTIr3OT4ACdYdRCYiyjL
	 4l3VLQ/si6mTho7j0mOcXM6tVc8UZxYrM+QI2wz7bMkkH73ppp7YgzAjtC3tRNi7+UQPZ
	 wWDfXfJ0/Ou11dA5I5Zoutsyx7dtqbkvrPrLBoMNVET/U3sfX+WKHmT2aiwaEQGG4CcXB
	 IcQA39cmM4BDi5fN2PBlzTBGHnY/Y8FsOVTJYADB2hFRgjU7LJ7bux9PAgEbRIwkb1QQF
	 tBwH0CY+Yr4dqZQ11gzrqEa0JF+WAtQLqG9ojApbO4r6FJRiihMf8k8H8nlXho/a2PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hN7uDdE/IE+NKFoHN6l3rTZHpoE+j921Ima8ofSg0MU=;
	b=G3tb+7LgXn90EiiLAtTDF00zcdii94FHnkNk9z2gRAoAneprMa8AKAFRCm0xH7rpRYZt
	 l1+nlLGDS0/p+7V76j3D9Eh61oWRvmHwVjsYUaWxfixY9oIOK1OuwnuyUGUJzZJZvoh0r
	 1FeWtzOFAAPIy5O4DVBQgJ+e4OlKpVpoaahMjriDrAAhm80Qqv6a5gDLAXCSZU1pcsNAj
	 9qulaYtvLW0aODrf8GWejIiEbs1X049Sg0fsnMMxzUPpXvxAQy/359AuOc6p2aEXPFs9O
	 KjY/qoLcw9v2X8oi28CEz2J58UyfMg7jRDSDtbq+qhmXhotaeI0/Tz2E58zb26Ruu6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qRjgYmA1;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68321606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68321606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qRjgYmA1
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efb90d8790so628789f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956710; x=1798561510; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hN7uDdE/IE+NKFoHN6l3rTZHpoE+j921Ima8ofSg0MU=;
        b=qRjgYmA1Hm7OG8wnOGuqcTmWUMvWk6ytXERWYSyiy7+b0/UVD8jCeh3wMyaPoE4rNv
         YnXWtqnhIq0Au53ULcfie5yMWLE84IjrUS5NKQp5AUUnLERTW30YWXkTBW0PelrHyfT9
         70J0Tx2fqb+nP2C1dHEX9hzE2986m3EKbN4orqIyY66b61nTke/QOc+4NgrMSGaj9Btw
         CqEnzO8IZxEOmAnCg3wKayB/kzPEaS/O7liGkTNuPbvf+PzwzBKKKI7Xmf4xEZQeXrnb
         QRr2nsHdbHSeSjQVOUiwJofEYpZv5uq1h0oFK8hclyovsiWjOdha8qerZEs16H/AgdDD
         C9pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956710; x=1798561510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hN7uDdE/IE+NKFoHN6l3rTZHpoE+j921Ima8ofSg0MU=;
        b=qKuMrulluZeBOOkmKuEGTB+P6exnrrB5AkzaldJY4/OZhFWPUL5topT4/yolPq7ljG
         G/Kmn9s9HN4v8+X49qAAdPWljXAg9piIQ2F7UAhuC1N66in8AfM5PvR8uHBJ/b1CXfcu
         EYRnawkWdpZ/J5lxL47MKKCKxfT0pFh9e4I/WkV0GpezFE0gTsWhj21ZfGR2bwr2hjBk
         C2SUBoZr3MqqSWQAgcFHP97Tdu+/I1f4hJ15SfSFbVSrxdePEhXfSOWudkh5ClBYm9Ri
         6ueEl+9tuscTS6FI3AzDe2LUawAtE0EEAEnaNIc/rjXk+pZYLrMgv2JtvHMuazslnakS
         0N7g==
X-Forwarded-Encrypted: i=1; AL+hErHlCthzHyGkRFaSvX7cAzw7O0cwAoqve7nUmIx7eiKXKveW2pH0WTUtAP5RrIA9m/DT8ppuoueUKbEbQlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVagDsHTLa7ohC99HeLwn+Z+jmdfxd4GkRRtL0fMIzfsk72cAM
	h3tThVt6Q+2P9/JW+f0D9KpVyzxN6Zuv5Xq4bghGiIhbiqg4UYbyLvNizUnhCPk/WLk=
X-Gm-Gg: AZFdTZcww0Ys5UjICy1qyYh6hQ/MKeIhL8p+p45WXgnKb0IesOTW98WKShafbxBpBIi
	D6cr9m8c3DKLAJ9wzcr4s2TyoopseN0KseQXPjhOG2UWROnrH6pDtO4pNxaa+vUvivarFHWyKt4
	iLl8jIbpinjM9YBCTgucpIsjHEgxu3B+9YhpFr1UtqnXUdsrvnOlAhKv2/r8PWzK1h+3qQ6p/Fl
	TMhbKx90NmEGT8ZkTGlyLjT3+ZCvtdbk80Merr8XFcm1V12qDKzloA7e6MsWpLhGHuknt3QCFOi
	RTEcFTLjU2e0XSPmiqn1Bfno7j2N6rxwbk6fLZeg2QwnSGrBoqnmJKeyQntOiYlWnfPIjdSc8o0
	+Tyl7gZgPKNIwG6O/5POoO2hf9p8j/duIVeR7DtTDTKKGvnKzR7yXUr5ZFrSfUjq+dH6ALBtjlu
	Q9OSoRuakTHEKM1m9/P6bLBDNcIjDEA4LIFCl/jpRZryfSf0G5FkH1S2x3xi8aEQMcE+DzRcIqG
	k4sUrG7zSfSsJKUtRGdXIUkka4TBzAJAb0/3NJU8xyo/kjF61/tnI1vKZKjQSc0PpBMeKZtMDfL
	u4s04dfPVTvjnIOtH9WEwlNRrfGIML7qYM7zyFWqKX7SCoBHq0CEMMcTuyCjMX9S8IoW6p+0L1H
	WNQ==
X-Received: by 2002:adf:e012:0:20b0:4ef:f9b2:b41d with SMTP id ffacd0b85a97d-4f005ffb7cdmr3781662f8f.19.1797956710462;
        Tue, 22 Dec 2026 08:25:10 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:25:09 -0800 (PST)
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
Subject: [PATCH v6 10/10] scripts/gdb: Decode compressed stack depot frames
Date: Tue, 22 Dec 2026 16:24:51 +0000
Message-ID: <20261222162451.986282-11-matt@readmodwrite.com>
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

From: Matt Fleming <mfleming@cloudflare.com>

lx-stack_depot_lookup reads stack_record->entries directly and would
misread compressed frames as full-width addresses. Export
STACK_RECORD_COMPRESSED through constants.py.in and decompress frames
the same way as depot_frame_decompress().

Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 scripts/gdb/linux/constants.py.in |  5 +++++
 scripts/gdb/linux/stackdepot.py   | 19 +++++++++++++++----
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/scripts/gdb/linux/constants.py.in b/scripts/gdb/linux/constants.py.in
index dab8b80bed698..da6b39c3dc13f 100644
--- a/scripts/gdb/linux/constants.py.in
+++ b/scripts/gdb/linux/constants.py.in
@@ -22,6 +22,7 @@
 #include <linux/radix-tree.h>
 #include <linux/maple_tree.h>
 #include <linux/slab.h>
+#include <linux/stackdepot.h>
 #include <linux/threads.h>
 #include <linux/vmalloc.h>
 
@@ -112,6 +113,10 @@ if IS_BUILTIN(CONFIG_PAGE_OWNER):
     LX_GDBPARSED(PAGE_EXT_OWNER)
     LX_GDBPARSED(PAGE_EXT_OWNER_ALLOCATED)
 
+/* linux/stackdepot.h */
+if IS_BUILTIN(CONFIG_STACKDEPOT):
+    LX_GDBPARSED(STACK_RECORD_COMPRESSED)
+
 /* linux/slab.h */
 LX_GDBPARSED(SLAB_RED_ZONE)
 LX_GDBPARSED(SLAB_POISON)
diff --git a/scripts/gdb/linux/stackdepot.py b/scripts/gdb/linux/stackdepot.py
index aaa18af25cd12..49927f03baf47 100644
--- a/scripts/gdb/linux/stackdepot.py
+++ b/scripts/gdb/linux/stackdepot.py
@@ -20,6 +20,17 @@ def help():
     gdb.write("Unrecognized command\n")
     raise gdb.GdbError(t)
 
+def stack_record_entry(stack, i):
+    if not int(stack['flags']) & constants.LX_STACK_RECORD_COMPRESSED:
+        return int(stack['entries'][i])
+
+    # Mirror depot_frame_decompress().
+    payload = int(stack['compressed_entries'][i])
+    if payload & 0x80000000:
+        payload -= 1 << 32
+    stext = int(gdb.parse_and_eval("(unsigned long)&_stext"))
+    return (stext + payload) & 0xffffffffffffffff
+
 def stack_depot_fetch(handle):
     global DEPOT_STACK_ALIGN
     global stack_record_type
@@ -40,7 +51,7 @@ def stack_depot_fetch(handle):
     pool_index = parts['pool_index_plus_1'] - 1
     if pool_index >= pools_num:
         gdb.write("pool index %d out of bounds (%d) for stack id 0x%08x\n" % (pool_index, pools_num, handle))
-        return gdb.Value(0), 0
+        return [], 0
 
     stack_pools = gdb.parse_and_eval('stack_pools')
 
@@ -48,10 +59,10 @@ def stack_depot_fetch(handle):
         pool = stack_pools[pool_index]
         stack = (pool + gdb.Value(offset).cast(utils.get_size_t_type())).cast(stack_record_type.get_type().pointer())
         size = int(stack['size'].cast(utils.get_ulong_type()))
-        return stack['entries'], size
+        return [stack_record_entry(stack, i) for i in range(size)], size
     except Exception as e:
         gdb.write("%s\n" % e)
-        return gdb.Value(0), 0
+        return [], 0
 
 def stack_depot_print(handle):
     if not constants.LX_CONFIG_STACKDEPOT:
@@ -61,7 +72,7 @@ def stack_depot_print(handle):
     if nr_entries > 0:
         for i in range(0, nr_entries):
             try:
-                gdb.execute("x /i 0x%x" % (int(entries[i])))
+                gdb.execute("x /i 0x%x" % entries[i])
             except Exception as e:
                 gdb.write("%s\n" % e)
 
-- 
2.43.0

