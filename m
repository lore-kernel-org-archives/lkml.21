Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774249;
	b=2RXFmAG9HJBmLFuKkDmqQV+8RCbHF4mxlqHthUC33QeAjxhEgAQ2CpQEe9aZu8Arg5Yu
	 glaLaYGgAVCfkozwG/73MNtFkIFLkQifoiAX33OlVckNhYgKZYKUl/4f10mtfg/GBFyDe
	 F1rrcFjkuX7H95pjJWQROhc9gy4RYbBp32zhP0iotFZzLcmb/0c1YcqcYoGv70qDA2kOg
	 i+jvzCPxZoMEANvt8pI3SbqMOBcXjUe3vuPrSMJ10Kz/2a+icl0S3ZpAGCUCfRbZbGdW+
	 innzJl7jewdn76ETD/mTQ0oeBSQfdoVMJxNfzYEqnFbhfTNgB8HCEKHvOgTcJoVBs8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=zPzaaLIbbqfKst/IBV/dS3tenEIJhkfZ7GixJCCxZeo=;
	b=GFDZiBLXvUiUkBpwJSwzHPCbYyhDejM6Md5SV99oshMcUwZdtNLU8Zl/00p/PHn6T9Ni
	 4PwSPE6FJHCi+PXQLohDyXy4ZgICYllWnYKDHVPv4E8fNbBbQc8JFIl5xpUo6NjGTGYYP
	 MQ0pz2FnCsUed6jlTHk7qbuZfygFaFw17JCnI1JFAB7pA/ohaqKxcq406D4HxQSXAXinm
	 +T44ir4Rmwvhk4fz+/JJqMpE59s2x3P3jHgV4zG5HdeCVVFPn1qzBg1UnpXfYg6DT7zlC
	 /3k6TUiyYBogJewV2TWfREPOmqhrWFmOedpU6TehugXj+AdmijZRfh1lCMhGm6h40cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--glider.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o9FLAjBB;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A54606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A54606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--glider.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o9FLAjBB
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c59aaf4f37eso34762166b.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797774247; x=1798379047; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zPzaaLIbbqfKst/IBV/dS3tenEIJhkfZ7GixJCCxZeo=;
        b=o9FLAjBB944vdYBu8az1kvjs36QrPIfmJkSDL7d3zQTug650WIPVD3AaEJIpwn0e94
         cfotnCutJXTuG9RRACBQU5RS0sSBtEifR4cILdhHHRun6cQNFdEajvsh6aQbErf3UmwI
         kTW0CVN7DzACWWTDrx67xwjR71Kg/oefGBBRV54I76f40I+5tvN2sMp/1r+bJqidqUYX
         2x8/batSCumdw6vHsedvOYhsJAinjFODpnY9uaL0TYG0Fvnh9xynyc87E6SNU94V1kmi
         Eys9RPgeXFsT/ZGZsqEKFMPAy+duyBd1J2meg36GbgXco9JGStG4uUEtZi1KIif1GNgU
         Opkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774247; x=1798379047;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPzaaLIbbqfKst/IBV/dS3tenEIJhkfZ7GixJCCxZeo=;
        b=jDQcPf6dKnrw9wnk+Tadl4gyEs5n+cRMj9ku8fYmJHe0GYIOvttTSxh4nvAnoZJerH
         lvW+tcQAlyGmi33ue2tSwizml8lz4BTJ81iVIMUbB+wnuO1uZg1Ru20YsWfl/luE+LV4
         V0RBJcasKFymWTTSoLzxxoa93iaK50/2Z/9spN5Z9h/vVVmW2FnQmvtHfV0jABfPD0cP
         94yAdq+9+tS7HHsLPN0yNUZFDdxfugISkqhtqy3v/BHNqqaBhP9ZcEm/PGMLNHu5vVaJ
         TBFZYTsnkgnrNs5OIURi40yVo3r2FBthQES1plcEiBTnceEu0HJ299zeCc2Iutin1V8G
         mVOg==
X-Forwarded-Encrypted: i=1; AL+hErFdkg2q/QIBkatL4aNBhSt0AaR4SUrzJtkWcCEC5i8zWszWwhSvxIs9rFbZ4FyxyRk66XuTVtcYTUAvd48=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwObbKbSoZIn4o5cj5MHA5uAgDYImV1I81SfXp4r6yHwJwwMKo
	7iIRQNFljGqKrvA5TImozgVfyrhxAcfSNF7MsuNFiYlzv49FGFYKjf4e0OYnEHVsYS9bLkjXyuB
	ZnWWelA==
X-Received: from ejchj20.prod.google.com ([2002:a17:906:9fd4:b0:c59:b900:8c67])
 (user=glider job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:962a:b0:c55:4409:71cc
 with SMTP id a640c23a62f3a-c599c68f1eemr222421866b.24.1797774246987; Sun, 20
 Dec 2026 05:44:06 -0800 (PST)
Date: Sun, 20 Dec 2026 13:44:02 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261220134402.1021531-1-glider@google.com>
Subject: [PATCH] maple_tree: fix out-of-bounds read in node_finalise()
From: Alexander Potapenko <glider@google.com>
To: "Liam R . Howlett" <liam@infradead.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Alice Ryhl <aliceryhl@google.com>, Andrew Ballance <andrewjballance@gmail.com>, 
	maple-tree@lists.infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Alexander Potapenko <glider@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

node_finalise(node, mt, end) treats end as a 1-based count of populated
slots (in the range 1..mt_slots[mt]): it zeroes unused trailing slots
starting at end, records end - 1 via ma_set_meta(), and its callers pass
counts such as dst_offset in cp_data_write() and cp->end + 1 in
cp_is_new_root().

However, the max-gap scan loop in node_finalise() uses an inclusive upper
bound (i <= end), so it reads one element past the last populated slot
(gaps[end]).

When an internal maple_arange_64 node is filled to capacity
(end == MAPLE_ARANGE64_SLOTS, i.e. 10 on 64-bit or 21 on 32-bit),
gaps[end] reads one unsigned long past
`struct maple_arange_64::gap[MAPLE_ARANGE64_SLOTS]` into the immediately
following struct maple_metadata meta (and tail padding).

This escaped KASAN and UBSAN because mas_pop_node() zeroes newly allocated
nodes (so the out-of-bounds read observes 0), KASAN does not place
intra-struct redzones between gap[] and meta, and UBSAN's array-bounds
check loses the fixed array extent once ma_gaps() decays node->ma64.gap to
unsigned long *. The out-of-bounds read was caught at boot time under
Safe C (-fsafe-c) subobject bounds checking as part of the work-in-progress
Safe C Linux port (https://github.com/ramosian-glider/safe-c-linux), and
reproduced standalone with the userspace maple-tree test harness (72
sequential mtree_insert_range() calls into an MT_FLAGS_ALLOC_RANGE tree
reach node_finalise() with mt == maple_arange_64 and end == 10).

Change the loop condition to i < end so only the populated slots
0..end - 1 are scanned.

Fixes: a9c6716e088a ("maple_tree: start using maple copy node for destination")
Link: https://github.com/ramosian-glider/safe-c-linux/issues/6
Cc: <stable@vger.kernel.org>
Signed-off-by: Alexander Potapenko <glider@google.com>

---
Note: An LLM helped verify the reproducer and draft the commit message.

 lib/maple_tree.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index f7f51f1..2f7e4e3 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -2024,7 +2024,7 @@ void node_finalise(struct maple_node *node, enum maple_type mt,
 		unsigned long max_gap;
 
 		max_gap = 0;
-		for (int i = 0; i <= end; i++)
+		for (int i = 0; i < end; i++)
 			if (gaps[i] > max_gap) {
 				gap_slot = i;
 				max_gap = gaps[i];
