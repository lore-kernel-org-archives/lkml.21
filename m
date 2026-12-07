Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650710;
	b=LkxI6TI7PwsvEtFo5x159+8s4UYZvPOl1blkrlFVOnMDULRRjfDaeY66KDVnU1RF1SLy
	 OCflsKi3Bdgh/7Sg4dTJliqWgGBzjGRMtypJhAkwxf/v/9NG/Uv7+lyBHp8XdZVdQ/s3O
	 YH8gRayK+UMRHOphp4wX4sODkSt51usRHtp8Xzsk9GtnqqQeBveXUUoEIoXdUKg8si8r7
	 QpbSsDo+5isnejjz8KeW5Io0b+sxkdf9Almz2tuaI7tEVH17IXRwtO6cevZJk3KR7WkaN
	 fFkUms8UyaDNElZZ/TZUaKACsVXF3vmxY0pnxixaxlNFCuSUjU/P7X6VDN8tgcVmmNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=StMTj3WTTqen0L71EMPoLh+uv6zMr2NYd3PFWnXDmkE=;
	b=lk5ATYwpgEW9bCb5nq6ra3GrxgwJFd8ph4o6FQwgCc6e8W3rNxE6C2GKK7UDHhILkT9L
	 zprQssgmx/ydXNKc3sVELisSNMAgep4koaJZyB8ktb5nJekqcAyxZHGrv+k2+a+t8SiRa
	 cCULQqq+zBvJzliU0Oc8Y7AM7yXZF63ZY+8r3NhkkSRK7Wq2uO5UTKGBmcY5jIIQfCJ8o
	 bSxTBoxbkI0DQuWpOlASeNOzFTDG9sNWaJj1ZTwClPZXjJOW945tjlaPxUAAHv/JSxHT+
	 ap/a+JpjRmq7+oqllq1JsEVn7SVj7j7bTr3x/w2IrWe0Ce6DN7zFHKJjj4UCls1DOCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=he+wQ58Y;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D95606A68B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D95606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=he+wQ58Y
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so2297250f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650709; x=1797255509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=StMTj3WTTqen0L71EMPoLh+uv6zMr2NYd3PFWnXDmkE=;
        b=he+wQ58YtlWQRrTNtHr4UTUAUAaCq8JJKsMKIBSXolLlbM9+hIS/BrPNFdzZ0PoHPP
         etLSaNJiwvYPEsjn6XqR4Yh5R5kGdPFFKeKDzTp0uwsfYXfCNXApLCThAXX7SR4qbNu8
         OyUMFnQirXU3YJIAa+rYe4Xtv9YKSUG/wsX3fvMzGyRtYmlasgx/e0xRubXPwpqHBsAF
         FhiHxnY2bQBwrtewMb5eCBvV5cyd/ypgW1EZSwpr0qCsH2hzYYmoJ92Uwtx0lo9E9sVB
         Uo2fs9qBA24b2WE5vSlZfBXsWVDs2Imt9xKZG8uCr5aMIpl32s8v0gmgauyoA1spqYjv
         HsRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650709; x=1797255509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=StMTj3WTTqen0L71EMPoLh+uv6zMr2NYd3PFWnXDmkE=;
        b=sna5rdvXcmHDaLw5kLYv+Nv32lHZtAy0OBrmzq7SGLHv6ukY/J34ExdVFj175jSWkm
         wNWEeaXxcb/0SrQiYELI1A6wO/SP8/VdIxqCneelQUGBVWP173wgn6WMUFnQK37znB2P
         G0V0vYTk3c/D6WWM2RTuqx1aHuh3zs19Li835d0vV7Ov1IxloKnvkgGlul7EzRBr5yZ0
         LPJ3v1ats9ppTNU+2YJqoct1acPGNxgAKgyNSLZRUiPvUq5/yGVvcxMh3LdI2HBkJZg5
         DWYc7s6BTQpy6ba+6A+rkcwPGg+7afmPMy7dKOor9aUfjHKksMPngsXWhEWxJNKMocsu
         3TqA==
X-Forwarded-Encrypted: i=1; AL+hErEySg0i3tN/raQ7RjEPsA7/JfuwW9l3TQHBbIbMXG8HRWGtG+78gAKUXWLYaIOHWmHPO0y4yg+Y6qYh+6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9NxBpN8mi/dNm8r0Y5Q5M8aHJdBL+1m6U60ntaLTltVqNO8aY
	+uvZdQOUek+tJGCap93v/7j2o2HnPBLIiHoLRyOLj/I/lo0zcMma0S9xwOaatASwaRQ=
X-Gm-Gg: AZFdTZc2jWr728en6zKmQijoauOSYKd4GcsjeRSJ3GtzQkf/kaiHlyPpBK6SSRZaFiN
	Yn9vwuExpRoaundTLJ/BBG0TT9Fey2+VZe1zIwM5FogozmkgjnjIzq/XsoyCrvuIjmGjk5ow37K
	tuCZCZBcydN72ObMk22BLZr9IMjtsLj0Dor9T4eNVQ6t1bBKcBxgGMy7pAF2UbzErTdE4J9lz+Q
	jF1jRHaZvU4TakWj4NZfToE6TcYHFoWzDz8bh9F15z/HVFEqX5Eim0ee63U8vIkSajmUFCxUhn8
	uFnPnnafIejBZq5G2WVxAB8Mj6zGIOJzYwipf5ndaPSurTDcfweLyBCVDa5h1EDwM/rrMBh3XWk
	VRbW8rv2kyvd2jhdQk0OGtozmg22zkDg1kQlJ2uzjSSkeWqwUJF65ULn7ryUlVV45UxkE7PDmgk
	asy1DmX1TCO0r/A/3rd+N7vu7v8qSFUNFiFUMdJCVLUjYIu9XFqzPDjxLZON5NNzCrpsrOrgiHc
	iyiz53ryx0HnnUrJ5ANpUswf++VOLXDCklz18ftWZuYDEpWMtpMDSRxTmhOGhxqNZxJviohb0LW
	RejVwV95KwhAG750Re8LrDoTWJRj3LVSZSzNdsB/6636E8bIcpXr
X-Received: by 2002:a05:6000:2003:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4d1e9b20846mr20728326f8f.15.1796650708734;
        Mon, 07 Dec 2026 05:38:28 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:28 -0800 (PST)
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
Subject: [PATCH v5 10/10] scripts/gdb: Decode compressed stack depot frames
Date: Mon,  7 Dec 2026 13:38:07 +0000
Message-ID: <20261207133807.3175503-11-matt@readmodwrite.com>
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
index dab8b80bed69..da6b39c3dc13 100644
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
index aaa18af25cd1..49927f03baf4 100644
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

