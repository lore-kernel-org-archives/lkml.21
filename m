Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525778;
	b=C/HXJH3kz3/QTfx3eLZJarwBObCf1punhvRSMgvF5K3lBPjf1Q8Up32J+n+lCy3R1mWL
	 mUFAP+ytb3M21si5mQW+17QRyOdtXtenQpTWg/3wpZ9qapXAiV0tQcrFPFbZJAzFOUmEe
	 nP0f//etusi4N/RWhpl0cHtVh3lfObjgje1byXqDl6bsqbeOA5XIFr5not7WHGM8oMpsD
	 IhMAo1TfIYo2Unme5K1DYkY6sEe/xwpeWeMQ63hLe8NnhnOjEiCx7Pc24rKw7kmNcQLGY
	 U9Q9TxbZz+smPcjCm0ESy90seiU9i3L4zNF16jqUWVy/4JzZ3tCSJg/N7XDd55Zt8OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/ifnFZwUlAEbTfVpH5vc8XmRnMrE6//9eV9uVtvd2IE=;
	b=SU2fniwE2cgamwgLhsNSjGsVBw1R94w2++/nSCw8/3WI1ezHSR52dPzKJ5Zjr6BsFUka
	 76p2BDZ9LpRpKBusE+TensvPt60gFMeWoH4np1hyf8rhvcA1kKVqKYNncAwfUTU1a248N
	 +H52syDmd+ODp0Tn4kYqiUfGUsFTTTT4SRgO4IJ+l786VFjAnowu7p+ZhzjUG4wk17ZEO
	 m13rDo4+t30VAWADmMZx77sVcLzVQDwmWUBb/8fdoDg6U1sIrUDB5c9DURbsE4SPSwNOx
	 z0LY4Nljsav0XUXRWOL1CcqpFxKOZzYXRkxRWp2ecg5QshYSnZgGWNBG5JEObeC9Z3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RQrLyKQZ;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C69606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C69606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RQrLyKQZ
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-490c1867460so646019f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797525776; x=1798130576; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ifnFZwUlAEbTfVpH5vc8XmRnMrE6//9eV9uVtvd2IE=;
        b=RQrLyKQZEZ5g9XAjgq1QKP2ceatlo7OX/M5c3FAa/5R1tTbLQZpXeY+gSWCHdeZxWT
         hxrLdft3CS1eR+H1q9p3N/zCqu7wZuK2e7Ov5fSNyEjI+//aA+g9JmAupmMcmVCTVTSX
         hNGjOr0UA35nxSZpIrnv3g/Gjksa1lBPkfBKGhyJU8auM0haEXokVvzfPWEhKVRMXmtO
         o+PfTdgGuKAEOVRfgfdcqssGsr97PvfaOcw3UIdUWjmGCtMQBbBjtFNxpKVSfj/6ZI+q
         r74BmabhDDhGHudykD/HeRm5omhKt2/QJlx4LDLtNmhIRalGInAPhW0iapEjI3htwUrY
         xW1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525776; x=1798130576;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ifnFZwUlAEbTfVpH5vc8XmRnMrE6//9eV9uVtvd2IE=;
        b=JvXLFcHLq0dn+CckAEXHjugs++al94euuQv/1cA1J+9FAMl2cS2hlm+gvj4igfoCpy
         Ci+eP8HKtwQsL9Pez+aTEbY3n4JNmHt2SyYG2qWvTS8CQ1iSF11D3HvzWVF7TVa54bd4
         dHOxsAxTvSUdHp6im6kI3G1k7XqclYmG8soET0Bm74thU6RSTBN5q+OXrQZXppbFrx5U
         TXy2GXspmpqQ1NCJuogu25AC/yJpJ1/IoKPSoKT3Be2p4eBN95wYaX26swvtW7XAasNU
         6agtYBdZV5z5Bi9fgzwC/IKx+NAToapkuMhI7EpW8Io/bWk0kIAUvcOl6oFijVAyrnw2
         64Cg==
X-Forwarded-Encrypted: i=1; AL+hErHEbipsL9wk3VcNkVIjnlX8uMpZ7KIKN/cPbxvri54sx74a6ULJ48BT7VgqJ/sYw4n66xhtwJlBjlSdDLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uENTrhF2AFeOCflXI/ve8cCOA1so1hxY5XKiM+jD0wy8wZ2a2I8
	Ip3ck0EqbZMQyXbFtF+uZmTmSITqT9IpUAk7mYx/NvOuLaiep4OT9Q3fxlZAzH17hqVlDxSIi1O
	wkGHRPFMuqEaGXA==
X-Received: from wrbeu2.prod.google.com ([2002:a05:6000:2382:b0:4eb:3e25:1c4e])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:310f:b0:4ec:b2f9:5378 with SMTP id ffacd0b85a97d-4ecb2f95c39mr2258808f8f.47.1797525775656;
 Thu, 17 Dec 2026 08:42:55 -0800 (PST)
Date: Thu, 17 Dec 2026 16:42:54 +0000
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
Message-ID: <20261217164208.3710940-1-jpiecuch@google.com>
Subject: [PATCH 6.18.y v2] sched_ext: Skip put_prev_task_scx() ENQ_LAST
 warning under core scheduling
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

This is a stable-only fix: mainline made this change in v7.3-rc1 as part
of d954004205c1, whose remaining hunks depend on commit 4c95380701f5
("sched/ext: Fold balance_scx() into pick_task_scx()") from v6.19 and
cannot be backported to 6.18.y.

Fixes: 2907e9d0f05b ("sched_ext: Don't warn on core-sched forced idle in put_prev_task_scx()")
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
This patch was written with the help of an AI coding assistant. I have
reviewed the patch and verified the tests run by the tool.

Changes in v2:
- Rewrite the comment for the 6.18.y code instead of copying the one
  from d954004205c1, which refers to do_pick_task_scx() (Sasha Levin,
  Sashiko).
- Fix the release of d954004205c1 in the changelog: v7.3-rc1, not v7.2
  (Sasha Levin).

v1: https://lore.kernel.org/all/20261214141447.2096622-1-jpiecuch@google.com/

 kernel/sched/ext.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 793a4e0e509a..dccf84d893d8 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -2452,11 +2452,12 @@ static void put_prev_task_scx(struct rq *rq, struct task_struct *p,
 		 * ops.enqueue() that @p is the only one available for this cpu.
 		 *
 		 * Core scheduling can force this CPU idle while @p stays
-		 * runnable. @p's cookie then won't match the core's, so skip
-		 * the warning in that case.
+		 * runnable. @p's cookie then either doesn't match the core's
+		 * or both are 0, so skip the warning when core scheduling is
+		 * enabled.
 		 */
 		if (next && sched_class_above(&ext_sched_class, next->sched_class)) {
-			WARN_ON_ONCE(sched_cpu_cookie_match(rq, p) &&
+			WARN_ON_ONCE(!sched_core_enabled(rq) &&
 				     !(sch->ops.flags & SCX_OPS_ENQ_LAST));
 			do_enqueue_task(rq, p, SCX_ENQ_LAST, -1);
 

base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
-- 
2.56.1.987.g2ec0ab4260-goog

