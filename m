Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666317;
	b=drp2Zv0F3+JhPGvgXR7ZLXPRcsju8SulPVX0d32Tq6OE2K1g9UQGVXCJmdTh3LA/59gG
	 pbM2RVhpJVepulFCWM0yDDeWZadnYf9ulblSLaetE7c0vlDcwWl6UGVyk+/ejl8TSJB3t
	 rsQW8UzRNPwNMp5/dPwV0C5rAFLxr2f/Js9/rbn9B8Lr0Y46dnOlZ9SERDFD7qB3juso3
	 o4fAFjFD8dQIfglGNGNeYBJjQfC13kg8LSTF71kzFcd1x1hEhDg+QTumZ9UhfWnZUQWEF
	 6N/rS71R8Jt21h0/CsP56Lg5tokubJUCdrmo6hbvLPIYgZzbMwWBD/WKW9TNnOBFaTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8qJj7jK97NmGSfCyc2rnQ4uvrPxHySoskD/ZfGWSW+k=;
	b=Fw0+Rn4d7V37HB8NpOnL3Z66puyO8uAmx0blpiySWeIbJ3PdWYl7JT64y6lyVM9lnqZa
	 W2zB+DWLf9ND16t1urBscfuESN7w3QA+yGj/59tDsYPkjWvTeK8/rLihgTyKryvFmWiMA
	 flrOcYkICS3lwTBCAdwF61CEyt94o2/7My2hGFnIirR6qsVTQ6P5R00QCB57CY80gY+Ty
	 7NKAvd1QHKCyssUL2BzVJwGg+rWIVfglGwhShMny2SyKCI4s9jpWW4Jr+SfkzkKBDiDC/
	 YoPmhizVP2r2a/PQm0DDLUfXc4HmjIfAq7Nm1nRD/oB4h8qS3PxkKX4xRP/CTLjjZpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oDY13E98;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EDE606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2EDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oDY13E98
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so4084115eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796666316; x=1797271116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8qJj7jK97NmGSfCyc2rnQ4uvrPxHySoskD/ZfGWSW+k=;
        b=oDY13E98dsTFDM31jNIguHijhP9QsG1Je3QGYZDAq2o+Ro9L7nETc3/NEu00ciI6Ax
         HG+J+hJegQBP8C2E/vIj/5R8uYQxO1TQxoXAIk8u62he2FAvZPfJwituGO36gNAams8m
         1K9Y103ImSPoADWo52d/N+g960c6auAsrJQq0t6H+UljeSxHB0jDWoYzbIOh4C+bnQYL
         tp09WthjWGbM47kRDq9Bdf6Q8gmsfxrA/kL0UOHdug7XYFeEEUdVkJtaRnzAJ7A8FC+g
         2KoIsmtZSSZDRw/4DJ4IKU13cdOV2xjOqfluJUEnyfMOk7a2EEzGKe5dt9X4LvfiWyAl
         RpAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666316; x=1797271116;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8qJj7jK97NmGSfCyc2rnQ4uvrPxHySoskD/ZfGWSW+k=;
        b=nb0d5DWY3wmIE/bkQma7HpzCV4wLUDp7oO8S76Lb31UPebjbdRYmXRLymqleYcMsts
         iSWCnYkAhlkS442Hxc54jvx125ysPPKIlMF/O0XTOL8fPCSDntcYZ34Q7HwoN44I5chW
         k/UKXQ2pQ56X3HpdhYsAebr0nYNracgf2ibQ1WZJjfmRZlhDRSC+0NwUIDkAkqTNLAC0
         fTZND6FvW52daArUZtijdkw6efc2daT6F4SIIEyqUffVCKB1g9fajuwVPXgMUEYf/V4Z
         GoswOgGSWxBcX6ic8u5D7M98d3NeIbsZsXIU08tVjORwGs7NQaNQPjLXmhxxkVd+i7+e
         swZg==
X-Forwarded-Encrypted: i=1; AL+hErE7HKbA9Vv5L4sgmCGlPa0+E0GQEjUgAA+sc9JSP0tIpFYaXgznXkSMp/txdAOSybmI8n3DAM/u78s//5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTazydSOqi2HuRCGUljUgtD0OOwOjDg0FPysAmIpiFOqvcLwSL
	+7bgiM1mC04XKBHrODoWKaDltBaMhiH3q0DrkSYedLcwuvY9GvZ9GMiK
X-Gm-Gg: AZFdTZf9x1TqlgPKktA7himndOmIrXMsXaoyfw70Jh2KTC64s5MufJyBojRdncGj46z
	dAVH/5bJHdxqLq7lz3ctUqbXJu294cIo6zCmZBo9GpX0Hx+nYenFfBqiH5k1B10FpxFyp5RFlHk
	UcXOkAOW1lIwbELeRFTWOa5jiakh1DCyocjsJTSV0DbOk5C39UFlrsUWbfewwGwgz2lSC4Gt5XK
	7qaFP9J/SYSrfyFgO8lBAI9+BQ3hv9jkdCs2cT51qf0ed9VBfWGh7PfsWDaa+FBJ/0RUzK/45ya
	yvUOVqcZiIUO2mrKFjZZMA4Oj152str34GjHed1MDA4mNfOVeCTz6s80GwN6SYUPl/V28k0f4Ao
	SSop+yRzR4Qtm1UocOtwuy+ceAQ3Nn7ktx6/BOJdkGpEDkoiEDS9ijYWaDAS0htAqb+o2BmsV2B
	pR1BVKJwgqXRN/hGKesFOKzl8AVH0kRKCXdLDBU5z/i7ptv400T9JODuVpul63zZzgXzAGsVCA8
	yotkjKPJ9vMBNxnjL2l7n37mj8rrtZQqyswntcpC3NiwJOUdn11c30IdVPTQaDTEXs6oPhM2l1O
	3058xGsAygHXxsY8/nCohQijaNNt1YlzHkosc0qoccfHvZn1OD4G5rYwhlMCWgIybfWSrS0cKjP
	c5QAU2LCzRPHLxnlzRiIGN82AOrB7
X-Received: by 2002:a05:7301:606:b0:389:acac:40f1 with SMTP id 5a478bee46e88-389acac4276mr107547eec.29.1796666315670;
        Mon, 07 Dec 2026 09:58:35 -0800 (PST)
Received: from kanishka-Inspiron-15-3530.kiet.edu ([59.145.191.142])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm41238486eec.29.2026.12.07.09.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:58:35 -0800 (PST)
From: Kanishka Solanki <kanishkasolanki456s@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Kanishka Solanki <kanishkasolanki456s@gmail.com>
Subject: [PATCH] mm/page_owner: use per-CPU buffer for saving stack traces
Date: Mon,  7 Dec 2026 23:28:06 +0530
Message-ID: <20261207175806.82385-1-kanishkasolanki456s@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Currently, save_stack() allocates an entries[PAGE_OWNER_STACK_DEPTH]
array (128 bytes) on the kernel stack on every page allocation and
free when page_owner is enabled, increasing stack pressure in deep
allocation paths.

Allocate a per-CPU struct page_owner_stack buffer via alloc_percpu()
during init_page_owner() and synchronize access with an atomic in_use
flag. When page_owner_stack is not yet initialized or the current
CPU's buffer is already in use (such as when a task holding it was
preempted), fall back to a stack-allocated array via
save_stack_fallback() and adjust skipnr so captured stack frames
remain aligned.

Signed-off-by: Kanishka Solanki  <kanishkasolanki456s@gmail.com>
---
 mm/page_owner.c | 66 ++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 57 insertions(+), 9 deletions(-)

diff --git a/mm/page_owner.c b/mm/page_owner.c
index 02bb304b53cf..64d9b396ebd6 100644
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ -12,13 +12,11 @@
 #include <linux/seq_file.h>
 #include <linux/memcontrol.h>
 #include <linux/sched/clock.h>
+#include <linux/atomic.h>
+#include <linux/percpu.h>
 
 #include "page_alloc.h"
 
-/*
- * TODO: teach PAGE_OWNER_STACK_DEPTH (__dump_page_owner and save_stack)
- * to use off stack temporal storage
- */
 #define PAGE_OWNER_STACK_DEPTH (16)
 
 struct page_owner {
@@ -79,6 +77,13 @@ static depot_stack_handle_t dummy_handle;
 static depot_stack_handle_t failure_handle;
 static depot_stack_handle_t early_handle;
 
+struct page_owner_stack {
+	atomic_t in_use;
+	unsigned long entries[PAGE_OWNER_STACK_DEPTH];
+};
+
+static struct page_owner_stack __percpu *page_owner_stack;
+
 static void init_early_allocated_pages(void);
 
 static inline void set_current_in_page_owner(void)
@@ -142,6 +147,7 @@ static __init void init_page_owner(void)
 	if (!page_owner_enabled)
 		return;
 
+	page_owner_stack = alloc_percpu(struct page_owner_stack);
 	register_dummy_stack();
 	register_failure_stack();
 	register_early_stack();
@@ -170,20 +176,62 @@ static inline struct page_owner *get_page_owner(struct page_ext *page_ext)
 	return page_ext_data(page_ext, &page_owner_ops);
 }
 
-static noinline depot_stack_handle_t save_stack(gfp_t flags)
+static struct page_owner_stack *acquire_page_owner_stack(void)
+{
+	struct page_owner_stack *pos;
+
+	if (!page_owner_stack)
+		return NULL;
+
+	pos = raw_cpu_ptr(page_owner_stack);
+	if (atomic_cmpxchg(&pos->in_use, 0, 1) == 0)
+		return pos;
+
+	return NULL;
+}
+
+static void release_page_owner_stack(struct page_owner_stack *pos)
+{
+	atomic_set_release(&pos->in_use, 0);
+}
+
+static noinline depot_stack_handle_t save_stack_fallback(gfp_t flags)
 {
 	unsigned long entries[PAGE_OWNER_STACK_DEPTH];
 	depot_stack_handle_t handle;
 	unsigned int nr_entries;
 
+	nr_entries = stack_trace_save(entries, ARRAY_SIZE(entries), 3);
+	handle = stack_depot_save(entries, nr_entries, flags);
+	if (!handle)
+		handle = failure_handle;
+
+	return handle;
+}
+
+static noinline depot_stack_handle_t save_stack(gfp_t flags)
+{
+	struct page_owner_stack *pos;
+	depot_stack_handle_t handle;
+	unsigned int nr_entries;
+
 	if (current->in_page_owner)
 		return dummy_handle;
 
 	set_current_in_page_owner();
-	nr_entries = stack_trace_save(entries, ARRAY_SIZE(entries), 2);
-	handle = stack_depot_save(entries, nr_entries, flags);
-	if (!handle)
-		handle = failure_handle;
+
+	pos = acquire_page_owner_stack();
+	if (pos) {
+		nr_entries = stack_trace_save(pos->entries,
+					      ARRAY_SIZE(pos->entries), 2);
+		handle = stack_depot_save(pos->entries, nr_entries, flags);
+		if (!handle)
+			handle = failure_handle;
+		release_page_owner_stack(pos);
+	} else {
+		handle = save_stack_fallback(flags);
+	}
+
 	unset_current_in_page_owner();
 
 	return handle;
-- 
2.43.0

