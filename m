Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798399458;
	b=Io5WbbXKxyHgBg8qD/lCDSWGO0XFXouskx1XNccmC5Z42jtxvZHRudtfdHN+RSbF1W1n
	 F5IhEHy/8Vl2vRTcrvNw3TX3BvGJNCNgXEOil81BK0RtPGel9UduysRGX8onM9COyvdlT
	 Len6j/mY2l7moEogPvWk9s+O4/2OuETksutxu8l3VRcsPPAHUzNbMTXeJGWxCcGCzfAnc
	 kELGaeHoqVXuLDKUifrvzMhpds9+RSfnPNC+twRq91RGYGLwIL/v0ekhsku1qhBm3kZOu
	 f2QHyB+kxSXGxDX8zDREwcmUVmNOGY/ldtRJeblMwQ+HuP0BgZoaj0MDUDA7U8gVdRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=P2WcA8iue0+g6MH1gMtgRCUjps13pErWo1FxEnkyslE=;
	b=J3HvmuL/6HUtzpTxRcq4y97Z88pHSJ/4grI5ZUVYmYTb884nEw4xM70bVdLpsbDrnp0l
	 L/mU1Ryw0DIx3BAKD3hnjxTtFrolQSCJOheZdX0sfso9vi4xuE5/3/sjCm0CkNPOvjApg
	 ysw1ESEyrviK4XUOxGxOtTjBmx/Vtv6A9RZ+oPp+knmXtg8m5rocQV1JUD3y/YNmWiQG7
	 wXAEYKN8E7uaaUr8WQaQ4rkbjhlPQgFoGtmz4kiY6eT0mHiSsv14QF2zBBAM5iSymPQN1
	 2lYEa7a4+AJSN7sNqPFh98JpVrpkRJsksIVYDl1qqSPOeYKOmOoI5P7CT4dGWFPAeow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BO4tkY3k;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE77606A322
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 19:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CE77606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BO4tkY3k
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso6613459eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:24:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798399458; x=1799004258; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P2WcA8iue0+g6MH1gMtgRCUjps13pErWo1FxEnkyslE=;
        b=BO4tkY3kelBG2c+6mMnAy+DkYv1OdTvj1dee5zp61RkvM62I3sTsCoahtekWkPXaZE
         ubefJMKqMqaqSmPFMqgmeanlshRC3AgBJG2ptDXjgs6f4V59W5+zc3PVrq151dXw6+s+
         02y8yqedbT9vNjs/Y6jl4HiveBDplgVDh+G8fbTgtx0rrByLg8P6XxRYya1VDl7R8MnD
         G00b9SeDhE6c2Y9TQmSZGE1pJIWb8QadabcOYsGrZCGIv9G8DI4Ni8dVJnPy50ihlZj8
         MIUUFQPnAGnlBL3BCF4Ox8qhpZv90OcnVKbIK14mDxhsfuVjzESdXvFoKSVa10DufpAR
         SnJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798399458; x=1799004258;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P2WcA8iue0+g6MH1gMtgRCUjps13pErWo1FxEnkyslE=;
        b=fShPJ+zEWVtlWmig6cUCWqf51ZreAqVDPfqeygzqnUBsYNQdxbjPRigS+S3Lpg+KFd
         INgrpIvH3nJesPGA54f1bhyW+qsvC6jb0gV4ZTOGdSQk+rGPyr5j9AWWMwrCssALBMOE
         3hO3A94SxtCrvOPkPbQRZThgBJ76giA7Fkhr0XE/tLbwg67WGDIdvYi/pZdwymxBnssZ
         E2coa1LMvnTEfr5pYFeKP4G0Kp8L/mcHIYcgdfB4KSlQUh/whyBxBC8+ivtzOdg2kGzT
         eq0A+WjHxlPr0BCEXpNxohtWn/JvuGG4FTUSOsfOSdJ5DPiAwkvPmqNMS4xOJcvtcpzk
         GePw==
X-Forwarded-Encrypted: i=1; AL+hErEb+Vs1itEVKD4dd5Jc7Xl1eCaWrlTPBcjN48tLPBYXHAa1h7OkY2/ppXBp2BNHtMdZqwyHXuP3kPtzbec=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkP2T45delm/gx8p8gZ6lgOqH18u/rcxt+HlOF+P7lquKAYK28
	X6Y+Ldv/JJPGskWCoS/bsHo4NdqByDe3liC3Ghdk9JqUGA3mMothkVAej8QdiM1lZCDi/hL21fr
	cCQKfww==
X-Received: from dybpk22.prod.google.com ([2002:a05:7301:4296:b0:385:6092:b1e0])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:30c7:b0:387:2fe5:907b
 with SMTP id 5a478bee46e88-38b2783196amr26137300eec.21.1798399457370; Sun, 27
 Dec 2026 11:24:17 -0800 (PST)
Date: Sun, 27 Dec 2026 11:24:08 -0800
In-Reply-To: <20261227192409.3379080-1-surenb@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261227192409.3379080-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227192409.3379080-3-surenb@google.com>
Subject: [PATCH v2 2/3] mm/percpu: allocate obj_exts only if memory profiling
 is supported
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, vbabka@kernel.org, dennis@kernel.org, 
	abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, 
	surenb@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	SJ Park <sj@kernel.org>
Content-Type: text/plain; charset="UTF-8"

need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
enabled, so every percpu chunk gets an obj_exts vector even when memory
allocation profiling cannot be used at runtime. This includes:
- when it was disabled with sysctl.vm.mem_profiling=never;
- when it is not enabled by default and was not requested on the kernel
  command line;
- when it was shut down due to an initialization failure.

If kmem accounting is disabled as well, this vector is never used and
its memory is wasted.

Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
instead of the compile-time check. The early parameter is parsed before
the first chunk is allocated with pcpu_alloc_chunk(), and support can't
be turned back on after boot, so profiling can never get enabled for a
chunk that was allocated without obj_exts. If support is shut down later,
chunks allocated afterwards have no obj_exts, which percpu allocation
and free hooks already handle by checking chunk->obj_exts.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Hao Ge <hao.ge@linux.dev>
---
 mm/alloc_tag.c | 6 +++---
 mm/percpu.c    | 3 ++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index 2aa860c2fa6b..730ffdfab79c 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -43,7 +43,7 @@ static bool mem_profiling_support;
  */
 bool mem_alloc_profiling_permanently_disabled(void)
 {
-	return !mem_profiling_support;
+	return !READ_ONCE(mem_profiling_support);
 }
 
 static struct codetag_type *alloc_tag_cttype;
@@ -784,7 +784,7 @@ static void shutdown_mem_profiling(bool remove_file)
 
 	if (remove_file)
 		remove_proc_entry(ALLOCINFO_FILE_NAME, NULL);
-	mem_profiling_support = false;
+	WRITE_ONCE(mem_profiling_support, false);
 }
 
 void __init alloc_tag_sec_init(void)
@@ -1500,7 +1500,7 @@ static int proc_mem_profiling_handler(const struct ctl_table *table, int write,
 		/* User can't toggle profiling while debugging */
 		return -EACCES;
 #endif
-		if (!mem_profiling_support)
+		if (!READ_ONCE(mem_profiling_support))
 			return -EINVAL;
 	}
 
diff --git a/mm/percpu.c b/mm/percpu.c
index 3a42265a79bf..60439d34040a 100644
--- a/mm/percpu.c
+++ b/mm/percpu.c
@@ -68,6 +68,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/alloc_tag.h>
 #include <linux/bitmap.h>
 #include <linux/cpumask.h>
 #include <linux/memblock.h>
@@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
 #ifdef NEED_PCPUOBJ_EXT
 static inline bool need_pcpuobj_ext(void)
 {
-	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
+	if (!mem_alloc_profiling_permanently_disabled())
 		return true;
 	if (!mem_cgroup_kmem_disabled())
 		return true;
-- 
2.98.0.rc2.307.g244b56dba8-goog

