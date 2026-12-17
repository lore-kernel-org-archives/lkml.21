Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525035;
	b=wtwTA7AhbgxHM5ynw9BTLV5Pn88ThwnMcsVU1oh9ojmcDXV9XHdrjPKGsA8/2u/Llt92
	 0DyCLUkqeALghhsZlPglbGPvZogP+/2onNf6FvgR3g/A46DuGL/IfgWgBjOGn6hwFcHj2
	 ROSiPMCTiYLUc2NxKiteSuIJEbfgoaM4nRYT8Je4xVv0aSSP1l831KwZB3Z3hAT9CW8h3
	 +SESMWKbMlNpnhyHl9uDTEpS0HT6lvLOOaw3OE5yZtfTgfyVj3RaNS0gQwOxi6e3jkPW7
	 I3uHwkVNY0GOlBxzeUFARCSrqRUi1WiSnt+MhkSxMc1PHSnzUiR8DFzZs0VNfo6Bjfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=sDI2/O94GoKR/bKHfZ9jrWiAOZToTju5Bi7vmVeGvXw=;
	b=AcmJYqUieU7soqDCvk684jfwEDmfCGEl1meof9uNx1M0nnd6a6CLYFuTFW5YW8U2uqv/
	 87/JuDeFmMnuaXwcLFr6pJ4zyEBV/AfrDjEMFESxNLgjLRSAG/Dlqp22jNayNvOXTLp//
	 gjS2GcO+Ry6eALg+2qg/ACmIUaSTIuSFWV0c9yi6ccH0KXe57mTSVd62fQdowdp4RNAek
	 yF+5Kbv7pz8wa72HG1CMudtDDa12Ef+je52q2JUHS1ZXKt8kmkOrZFPDcmtPv4GQphFfn
	 q/DvcDXBoMRrGJWhj+TslkKw0fNxZ5jVclvUQ/Tx6xdONq/mhLLS4rSnoDT0rpRb+1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pJkqN6U8;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4E1606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC4E1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pJkqN6U8
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso7994645e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797525033; x=1798129833; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sDI2/O94GoKR/bKHfZ9jrWiAOZToTju5Bi7vmVeGvXw=;
        b=pJkqN6U8rxL0OIDsGq5+2CnT1zSl1NQlH0TnapEwi8PPqi6OCzYIZQuq9A0PQaOEMK
         8qYQdtCgtECV4RVXcepc7wqtD9ptka+n9kq5vJR18cGPooBPWBHjvsYoZPwoNhXfcGqJ
         MPE4H8zktgbkVMqr/oSM5cD2x71sqLb4tBokw0C+K97G508XGKc6pXVGODLTcfjfNnC5
         n7fBJLhuRdITgywWwxn9rilsi0j/HT/Rd1VBy00OxxANgJgCVuAIDz2psF9Zktl31KRr
         VwkO7NOTYjm3ox38hWdjUxgRtWi6ln4abEduHc5UX0ne8w4s53nKsWNWaExMJG0jJPzu
         peGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525033; x=1798129833;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sDI2/O94GoKR/bKHfZ9jrWiAOZToTju5Bi7vmVeGvXw=;
        b=YevdyjbAla2bFfxOSiYpZtDuZf40A3K22U3khfsUnqho5YLi2EW3pHBK7DJECBDOgw
         lJE4Ix5sVCUfEE/IxwYZzmfk7OoWB8zBhow6snYyN9gu7UA/QrTc0TCDfInRuO/pP3td
         EC8cFFQ8P7R7zDtBjdt32sZE4UMOh1m9TaewEUU+/NW06BqQtEj1fmK9So6fRqS6g6fe
         VbuKrCKicem8EYl8JWL/6fnUVi0LCSyFCaADDVh3xKPuqHdr+llhO1VhphxplBrYDSKM
         yGx93Fkahmvk4nVXQyjCW4NE4zsJsvlCJ11OMHwLzqj64aLdCLBYaD98r6AzZO2HVoe2
         Tuzw==
X-Forwarded-Encrypted: i=1; AL+hErF2eUlgpzQZQVuPt/e0dT80/jQLP57+47DwKIkUpyyjz391WHP4AAL5hi4X+YF3ez66BMfx147mBQ28lNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjhX2WhErgXYq7R3PBk3N2Q3Yw3Z6IJEvuaVMt2A0kakl9gUQM
	BGN4Sep0jiZowGBPbvXXy1SLkIPC/7oo54gmAgKRbRZ6Keea/1FwT6aNKuJ7ucF1vORV1DgipLm
	nSOOtiZaFhZ3aZw==
X-Received: from wmbz18.prod.google.com ([2002:a05:600c:c092:b0:4bc:1d3f:4e3a])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:e553:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bd9e069903mr41935905e9.1.1797525032911;
 Thu, 17 Dec 2026 08:30:32 -0800 (PST)
Date: Thu, 17 Dec 2026 16:30:32 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217162921.665049-1-jpiecuch@google.com>
Subject: [PATCH sched_ext/for-7.5] sched/core: Renumber WF_MIGRATED and
 WF_RQ_SELECTED consecutively
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>
Cc: Kuba Piecuch <jpiecuch@google.com>, Ingo Molnar <mingo@redhat.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

__ttwu_queue_wakelist() and sched_ttwu_pending() propagate WF_MIGRATED
and WF_RQ_SELECTED via the adjacent task_struct::sched_remote_wakeup:1
and sched_rq_selected:1 bitfields.

Renumber WF_CURRENT_CPU (0x40 -> 0x20) and WF_MIGRATED (0x20 -> 0x40) so
that WF_MIGRATED and WF_RQ_SELECTED (0x80) occupy consecutive bits in the
same order as the task_struct bitfields. This allows Clang to fold the
flag extraction and packing at both sites into single shift+mask or
bitfield instructions, while keeping WF_RQ_SELECTED at bit 7 avoids a GCC
code-generation regression in ttwu_queue_wakelist().

No functional change.

Link: https://lore.kernel.org/all/20261217144841.GK2160990@noisy.programming.kicks-ass.net/
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
This patch targets sched_ext/for-7.5 since it depends on "sched/core:
Preserve WF_RQ_SELECTED across queued wakeups" (77a227669756).

This patch was written with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

 kernel/sched/sched.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index d14e5d776b3c..3ccf890935b5 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2567,8 +2567,12 @@ static inline int task_on_rq_migrating(struct task_struct *p)
  * preserve CPU locality or make the wakee run next.
  */
 #define WF_SYNC			0x10
-#define WF_MIGRATED		0x20 /* Internal use, task got migrated */
-#define WF_CURRENT_CPU		0x40 /* Prefer to move the wakee to the current CPU. */
+#define WF_CURRENT_CPU		0x20 /* Prefer to move the wakee to the current CPU. */
+/*
+ * Keep WF_MIGRATED and WF_RQ_SELECTED consecutive in the same order as
+ * task_struct::{sched_remote_wakeup,sched_rq_selected} for better codegen.
+ */
+#define WF_MIGRATED		0x40 /* Internal use, task got migrated */
 #define WF_RQ_SELECTED		0x80 /* ->select_task_rq() was called */
 #define WF_TTWU_RQ		0x100 /* Wakeup completed through ttwu_runnable() */
 

base-commit: 822f7ebbcd14c02358029ac72d5a2f1cedcdaab4
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

