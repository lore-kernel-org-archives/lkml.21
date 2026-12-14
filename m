Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257736;
	b=yOJRg4oSmsiXepRzYpohs7AW/7AhxdV0KeszJLa5SlC4hKCoxnEowbns4vWbHxdL11zY
	 wojqyQqyDA3+1j4MAr74uV9EUQWpxap/v3jWCAlYlLtuvOdpp4timMDqbZav2MBs5NtJe
	 C9GvdEpx5vGxMFsRIyv+JqFvVPk/5+l04b278AWo8LukUtlc8xz+CG+uJE6EVM/lInYkY
	 gANukhR10QYGP7pY2sGE3GB2QZbbapMO0YtTfrcikjh9d4JNKfdFOYR48u7jevzqRRW0Y
	 MaEss44EKzrdmCrMujXQGArkdZaSPrO0ywNWIorYgnAIbIDRS3NSI+OXfbBw2TIN35Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yFCLGs7Otth87ZPembDCX8cLBXUdZ2mcL3yfbs32dEU=;
	b=v8XfB2ZBClnPg3k35cz/S9/pJoeujdji6LaYGGDjSqMeIIb7kogpqQQOte4XvVfgNNcH
	 UWrh/mZoQnFaeW7wkUES0rhRNA+Kw3r8BXH9TsF01Vxuxq9zdd+ExJqmM60vwXvM9JOBs
	 6jmWKyyB8vFXf89ZYX97aChQLQS/dLUmpbGiYk6WrkpUnxMJBGWdB/JmmYXN179eeCUs6
	 frXYiDcO0iNRsSeE5N0CK/3NpDmF5ET1pmDLPo/V4ji1qYtiumDsxhFG3HArrTp/GZQ59
	 8MbYFia0Ul1CrHF0R3U3g8QIKb6A/vrbZUy1+NmsgB6CHJDdCJVmXM7Vcg6NfjXH/DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AKKxuvSL;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAC2606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CAC2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AKKxuvSL
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a17741243eso3909855e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797257734; x=1797862534; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yFCLGs7Otth87ZPembDCX8cLBXUdZ2mcL3yfbs32dEU=;
        b=AKKxuvSL8GtbrRFgawMCgij9RA03eVbitaNPbcRkLRRPhRq5eFwp3KH4XZkG3OsX7r
         H5t3YPVi1jmBLugQk8UN2rS1/e9a53PE/rCsZ7sfVgwVCvcjTL5wXocgouFmRo1ROsud
         ozXXyvFn+b0Ca2ctYSIZUE3WaLOs4Sy89zpfvmR7kpKwZQPJXOckTy0hYnt+6NYpAZZT
         OXAaQAkPBSjMv1RG9hJP8NDTVC+7mD8urysfYdMM8EDpMgiwG5QKWWisbxVLqbAIUh8A
         NhE5+c50ojNetoxqv3eJl5RFgbLKcjIZtF2fYvBwUQeMcc4AsMLCkIjA0RtPOkwSbCDU
         qHrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257734; x=1797862534;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFCLGs7Otth87ZPembDCX8cLBXUdZ2mcL3yfbs32dEU=;
        b=tJ3D7/NZ5KDQqcrGkEAY2pJ9y489wfXjTLZ7Aeto/EMMl+tN2YldseDeMYOiR39lJn
         pMDKeqoiSJ4yC98FWHRG1W21mrgffgbFWlIeTFwBLuiv5qrEI5HqtLx6TgV/3EmMS/7S
         yDPoQ802wETtwPma2ji4Sdl8vLCikY4vElGkBqs0xzOCElCiWNVrPSSmxGaK4wmwV9P4
         KPb+IVpdfgrWMuu+VmiEfHoX5UIwCz18lCjx3i3d4sgNpnAi7NdgsAxNDrjXXNquyG4+
         SwZST6b0VB8tFdZol5x+AfBlqBz25W82R3me+K48vT+LxdRwTK6r+nDIzdo/rPF8M93O
         wH7Q==
X-Forwarded-Encrypted: i=1; AL+hErE1VKU7N4Xi9UJAVxGHaj2dtpDo/ElVfQmKoKCF8AoWy2IjUjoeq8hUp2S+d9kXQsHinId2XPu41tZTRVI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TBUQvOgHOqcRWxSshbg0stUWFgxb/rlxH5WqangETuE7OcwMz
	3+4p441LMC9J7NLanxTVsy95ohiu5adk9PX/02v+zGBf9IuobSfOeGbpVER+ZMg7n6dTEHYIhM5
	n1mH+KaRlNhq19Q==
X-Received: from wmph23.prod.google.com ([2002:a05:600c:4997:b0:4a2:8b4:78e1])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:83c7:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bc368f4d1cmr101025905e9.34.1797257733230;
 Mon, 14 Dec 2026 06:15:33 -0800 (PST)
Date: Mon, 14 Dec 2026 14:15:32 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214141447.2096622-1-jpiecuch@google.com>
Subject: [PATCH 6.18.y] sched_ext: Skip put_prev_task_scx() ENQ_LAST warning
 under core scheduling
From: Kuba Piecuch <jpiecuch@google.com>
To: stable@vger.kernel.org
Cc: Kuba Piecuch <jpiecuch@google.com>, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Sasha Levin <sashal@kernel.org>, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Stable commit 2907e9d0f05b ("sched_ext: Don't warn on core-sched forced
idle in put_prev_task_scx()") (upstream b7d9c359e5cf) gated the missing
SCX_OPS_ENQ_LAST warning in put_prev_task_scx() on
sched_cpu_cookie_match(rq, p), assuming a forced-idle CPU always has a
cookie mismatch with @p.

Core scheduling can also force a CPU idle when both @p and the core have
cookie 0. If @p is an untagged sched_ext task with an expired slice, a
cookied task is picked for this CPU (from a higher class or the local DSQ),
and an untagged task on an SMT sibling wins the core, pick_next_task() sets
rq->core->core_cookie to 0 and skips sched_core_find() (core_tree only
holds cookied tasks), forcing this CPU idle. put_prev_task_scx() then sees
sched_cpu_cookie_match(rq, p) == true (0 == 0) and trips WARN_ON_ONCE when
SCX_OPS_ENQ_LAST is unset.

Replace sched_cpu_cookie_match(rq, p) with !sched_core_enabled(rq),
matching the relaxation in mainline commit d954004205c1 ("sched_ext: Fix
rq->core_pick corruption under core scheduling").

This is a 6.18.y-only fix: mainline v7.2+ already applied this change in
d954004205c1, whose remaining hunks depend on commit 4c95380701f5
("sched/ext: Fold balance_scx() into pick_task_scx()") from v6.19 and
cannot be backported to 6.18.y.

Fixes: 2907e9d0f05b ("sched_ext: Don't warn on core-sched forced idle in put_prev_task_scx()")
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
This patch was written with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

 kernel/sched/ext.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 793a4e0e509a..bf9063f0d224 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -2451,12 +2451,12 @@ static void put_prev_task_scx(struct rq *rq, struct task_struct *p,
 		 * sched_class, %SCX_OPS_ENQ_LAST must be set. Tell
 		 * ops.enqueue() that @p is the only one available for this cpu.
 		 *
-		 * Core scheduling can force this CPU idle while @p stays
-		 * runnable. @p's cookie then won't match the core's, so skip
-		 * the warning in that case.
+		 * Under core scheduling, a pick dispatches only when nothing is
+		 * locally runnable and can legitimately go idle with @p still
+		 * runnable (see do_pick_task_scx()).
 		 */
 		if (next && sched_class_above(&ext_sched_class, next->sched_class)) {
-			WARN_ON_ONCE(sched_cpu_cookie_match(rq, p) &&
+			WARN_ON_ONCE(!sched_core_enabled(rq) &&
 				     !(sch->ops.flags & SCX_OPS_ENQ_LAST));
 			do_enqueue_task(rq, p, SCX_ENQ_LAST, -1);
 

base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
-- 
2.56.1.987.g2ec0ab4260-goog

