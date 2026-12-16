Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415985;
	b=RT5iVMIsx3oXKFjW9mWgHHyT+Sus6/0a6WMCC8eUDYmHU2laVKulimGa7WIbOoFN0M7c
	 c1dli167KJm3InGt1GMnKIJun/KUELsE/TDhKomcsJWOg89zqfRrmuhJc6zegMGBZq8OX
	 /2Rd1viu+srjmyUHMdGd9QN/o2A2ezUvRkArsMEAO2lOzx7vufbgARI8nL+WHSwFhSCKf
	 th8SSKc/V7jjxQ4isBzwSwllctUNRaiWED70s27YC6lHIm5gEEg4qyrgRKZnaeAK41GwR
	 BLXh5e+FNlrDOLJNFrRLY/FpMvD/0bzoEeKt5WiQ65+xFmyBoFM4wYj9gw01z5Ms+wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415985;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=AZRIr9VdDZig7JEIgoSbWsY07epY3AtsgcvoXPDz/sQ=;
	b=X5GiVeAJJa49IUV8+k9vuvIxSButMpnI/Ryi3ZsTsTlSCRr2QuC8lO683u02bbF6DUpI
	 UeIZi/WouWAjI5OxxA1AudorEiSG5dpV6ZGxvMOUZykJPIkJpTDaxJALYxPRbUhs0TBpI
	 zPW1rjgtIGedUxKMR4xyK+g2p6FHg/nN3bLz/bh8BltoJj5tRauHhVMHThYN6lsmORtPR
	 nuYZ5AwZTWKC1qAOUTZwpRLNN8pOoyWDydVvMXvmfheQv9cXvjUAW1g2iVWSdYduIuugb
	 +l21qHqeiUE/uHbveuYB0H3/wiUO4yAMwXPT3iIcg9oyqbtIA90xT1FC1KdnLwTch+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BoTBwi8s;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Vi8Hf25q;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF27606A320;
	Wed, 16 Dec 2026 10:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF27606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BoTBwi8s;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Vi8Hf25q
Date: Wed, 16 Dec 2026 10:12:59 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415980;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AZRIr9VdDZig7JEIgoSbWsY07epY3AtsgcvoXPDz/sQ=;
	b=BoTBwi8s+dioZ6Q9AQBOQHvRSBeQAro9mJP/6tmgur3kqTYYcKEHsqwVnjIGbJSUJnpO7q
	8IYihr4YtyJ6VNvpRPtRJ3ktjNI65BFrrFRWB0LxrgcvT7QFx+dPx3KxrKHc+E+rGdwAqD
	si9g4krQKbYZUjs/yoHW0fZ9N1rSTtVEkICQpu4yH7tsrV4LBrln1/RlJ3KlF2plZjXRkE
	YPuhLeoryxQLA95aMhCPanIxyZItNTmW2dDqF0+kLSw3Cwj59jcDHB/8aq+VxkbUpzhKMh
	lnflawCV1Gr9AZjc1rzxnGnApkzmK/CvI+Kys8zI9sX9mVZry9463osCEgZpug==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415980;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AZRIr9VdDZig7JEIgoSbWsY07epY3AtsgcvoXPDz/sQ=;
	b=Vi8Hf25qqS3+Q/aEDSsSiH/d7aUDJbPVUrDXe+WQESnd+lytOpELYWrPuVNG06Xvtgyc2q
	undtZaWE/idx4tCw==
From: "tip-bot2 for Dapeng Mi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/core] perf/core: Don't mutate shared branch stack depth
Cc: Sashiko <sashiko-bot@kernel.org>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261118031453.1353625-24-dapeng1.mi@linux.intel.com>
References: <20261118031453.1353625-24-dapeng1.mi@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741597999.3929465.3481411415823084392.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/core branch of tip:

Commit-ID:     f0f87ca3f4cd9be35124396210c9a1ec3a904e29
Gitweb:        https://git.kernel.org/tip/f0f87ca3f4cd9be35124396210c9a1ec3a9=
04e29
Author:        Dapeng Mi <dapeng1.mi@linux.intel.com>
AuthorDate:    Wed, 18 Nov 2026 11:14:52 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:45 +01:00

perf/core: Don't mutate shared branch stack depth

perf_sample_save_brstack() clamps the branch stack depth by directly
overwriting brs->nr with min(event->attr.sample_max_stack, brs->nr).
This is unsafe because the branch stack buffer is shared by all branch
events in the same PMI: once one event with a small sample_max_stack
truncates brs->nr, every subsequent event processed in that PMI sees
the shrunken depth and silently loses branch records it asked for.

Add perf_event_brstack_depth(), which computes the per-event depth
without modifying the shared branch stack. Use it in the relevant callers
so each event is limited only by its own sample_max_stack, without
clobbering the shared LBR state.

bpf_read_branch_records() also relied on the clamped brs->nr, so switch
it to perf_event_brstack_depth() to preserve the same per-event limit for
records returned to BPF programs.

Fixes: c53e14f1ea4a ("perf: Extend per event callchain limit to branch stack")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261118031453.1353625-24-dapeng1.mi@linux.int=
el.com
---
 include/linux/perf_event.h | 13 ++++++++++---
 kernel/events/core.c       |  8 ++++----
 kernel/trace/bpf_trace.c   |  6 ++++--
 3 files changed, 18 insertions(+), 9 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index 77f8011..4be1a1c 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -1445,12 +1445,19 @@ static inline bool has_branch_stack(struct perf_event=
 *event)
 	return event->attr.sample_type & PERF_SAMPLE_BRANCH_STACK;
 }
=20
+static inline u64 perf_event_brstack_depth(struct perf_event *event,
+					   struct perf_branch_stack *brs)
+{
+	return min_t(u16, event->attr.sample_max_stack, brs->nr);
+}
+
 static inline void perf_sample_save_brstack(struct perf_sample_data *data,
 					    struct perf_event *event,
 					    struct perf_branch_stack *brs,
 					    u64 *brs_cntr)
 {
 	int size =3D sizeof(u64); /* nr */
+	u64 nr;
=20
 	if (!has_branch_stack(event))
 		return;
@@ -1460,9 +1467,9 @@ static inline void perf_sample_save_brstack(struct perf=
_sample_data *data,
 	if (branch_sample_hw_index(event))
 		size +=3D sizeof(u64);
=20
-	brs->nr =3D min_t(u16, event->attr.sample_max_stack, brs->nr);
+	nr =3D perf_event_brstack_depth(event, brs);
=20
-	size +=3D brs->nr * sizeof(struct perf_branch_entry);
+	size +=3D nr * sizeof(struct perf_branch_entry);
=20
 	/*
 	 * The extension space for counters is appended after the
@@ -1470,7 +1477,7 @@ static inline void perf_sample_save_brstack(struct perf=
_sample_data *data,
 	 * of events of each branch.
 	 */
 	if (brs_cntr)
-		size +=3D brs->nr * sizeof(u64);
+		size +=3D nr * sizeof(u64);
=20
 	data->br_stack =3D brs;
 	data->br_stack_cntr =3D brs_cntr;
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 7a517bf..4408a62 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8524,12 +8524,12 @@ void perf_output_sample(struct perf_output_handle *ha=
ndle,
=20
 	if (sample_type & PERF_SAMPLE_BRANCH_STACK) {
 		if (data->br_stack) {
+			u64 nr =3D perf_event_brstack_depth(event, data->br_stack);
 			size_t size;
=20
-			size =3D data->br_stack->nr
-			     * sizeof(struct perf_branch_entry);
+			size =3D nr * sizeof(struct perf_branch_entry);
=20
-			perf_output_put(handle, data->br_stack->nr);
+			perf_output_put(handle, nr);
 			if (branch_sample_hw_index(event))
 				perf_output_put(handle, data->br_stack->hw_idx);
 			perf_output_copy(handle, data->br_stack->entries, size);
@@ -8538,7 +8538,7 @@ void perf_output_sample(struct perf_output_handle *hand=
le,
 			 * right after the struct perf_branch_stack.
 			 */
 			if (data->br_stack_cntr) {
-				size =3D data->br_stack->nr * sizeof(u64);
+				size =3D nr * sizeof(u64);
 				perf_output_copy(handle, data->br_stack_cntr, size);
 			}
 		} else {
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 19e6b51..7870d3e 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -1563,6 +1563,7 @@ BPF_CALL_4(bpf_read_branch_records, struct bpf_perf_eve=
nt_data_kern *, ctx,
 	static const u32 br_entry_size =3D sizeof(struct perf_branch_entry);
 	struct perf_branch_stack *br_stack =3D ctx->data->br_stack;
 	u32 to_copy;
+	u64 nr;
=20
 	if (unlikely(flags & ~BPF_F_GET_BRANCH_RECORDS_SIZE))
 		return -EINVAL;
@@ -1573,13 +1574,14 @@ BPF_CALL_4(bpf_read_branch_records, struct bpf_perf_e=
vent_data_kern *, ctx,
 	if (unlikely(!br_stack))
 		return -ENOENT;
=20
+	nr =3D perf_event_brstack_depth(ctx->event, br_stack);
 	if (flags & BPF_F_GET_BRANCH_RECORDS_SIZE)
-		return br_stack->nr * br_entry_size;
+		return nr * br_entry_size;
=20
 	if (!buf || (size % br_entry_size !=3D 0))
 		return -EINVAL;
=20
-	to_copy =3D min_t(u32, br_stack->nr * br_entry_size, size);
+	to_copy =3D min_t(u32, nr * br_entry_size, size);
 	memcpy(buf, br_stack->entries, to_copy);
=20
 	return to_copy;
