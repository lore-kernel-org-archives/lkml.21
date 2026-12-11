Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016171;
	b=eF3kbYVgWkg71pT84s53OB8a79z36oup6bsVJDjGpTXLap34l2iQrqLG2Dmlif2J//91
	 Qa82a7XNLROWxe2U0Rg6yKAcSNDACGWe1FjNre/4uTVgorruR36jqQffz6iRB3F7kHcgp
	 vaecHGrFmcX1rWRSbgQph5g4xXBY/8090pxWNOthsjfdRorrJXx5sy+x8gpUZ5/8DgJ46
	 ey4F1F06PWSTB61sgk7KTsDLc+hUv5QKnlC2QVbAiuL1OGpfuktBJfL+NqXXcTuPw2y3G
	 2Go512xUvvP57Fb+1ZApzLdfIbaqof8KCpDQITGzIqs1ffMWu/snP/k/01qd70Q2kKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=VmzdM/2iTgqz/7zJ/YuFQHVS98R2SIn8uFo/FStNkNY=;
	b=Ek/+VnU3/mwXaEIx/TFpbz+zudRlYdbbbkCX3hHwjxH6Oo9hzu/rMXxM47EoTFscj3GB
	 daRfjVvTaJgfKvONyM4tJ0IgVhgmcOJGfdGjYxrTI2OZ7PqJhSDfApDSmfiD452VGM2Fp
	 9ka4XYnagEJ9N0bQUYzS+cVPloWmYZ18Pk5xr87gN6o6tWejgFHBWqL5u/bjcFIcAiN6c
	 yvLme5ZovbVrHsyHMYpXwIbfdZNsNk9GqLM3Db6ekQItFUDwCBfwT6i0SPWOPo1xpWQNz
	 rMW6Ir9Qfmsk6A1iZ7KKbjZFGo/6N8mMNBkBbXeKZFr88+OjPZ2mKijIrFLi3ZVK8ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fajbuOhi;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 980FF606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 980FF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fajbuOhi
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so931866f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016169; x=1797620969; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VmzdM/2iTgqz/7zJ/YuFQHVS98R2SIn8uFo/FStNkNY=;
        b=fajbuOhi42jDkbPL009aLjWaL8VtRY3SYsshx5m1BW/bTCKcaV/LHwS8Caw0B9xYgO
         ibHo2Alh23gwhtBWCi/8HXDSYwVEY1VB/3mlgrz/GTuI09gFizb4z9IVI5tXmBVaMnjX
         ZGyIZTnRmSHvkPo9C80ROk/kuiK4B520dPXApbNN8Qjvo/vJJZVtfV9eHkxFcVegldmC
         dBwT9jEzAy7ESrLSKH4NRHFj0JXscZrDX/LIPN5jIM92IXfCyf02k1KkAtOB3T0+aSzj
         PN9Z2428cInrlt6qEpwwTojf+VZZUq8FKLf9/AtLus9kZuOrU75gkT7rO/ZcPF2g6bNK
         LKQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016169; x=1797620969;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmzdM/2iTgqz/7zJ/YuFQHVS98R2SIn8uFo/FStNkNY=;
        b=AgyXuKLDr3wajAXUfPK3ZkPjw7c7NECDL80k+4ty6CYAZnoj5yKVPvQnnlLrMv3gcl
         AtciS5Zxn5/w9e6+0HOfqvTI1Rhy46EfSnIgdAnCMWA7rQxNzy3pMjLrX0n6k4kSj1ZB
         RuukHm7/QTeTKVDW8meIDiD4z0OGb7QYAoivEJDqSbFWNIn75IDp2Ik4K0EIE5cp8eXf
         /+YpZ7SqiG4Z7B0l/StXvHQCDYN5YF8vhG0ctVHLOSszow0VLVk6+3sFuatkc4EMUG9d
         sDKwVWN/HoxM9OUlz0P0BzB4Pu9ndJZVbWAlEjwpsIUX8FYmC7NhIPN1vmU1i/0OVjmo
         RzFQ==
X-Forwarded-Encrypted: i=1; AL+hErF0IjaaXXl8kGg4Q4cJaW7Ge/Fwg6gtAb0YMczpeAyv2D3dT318NMIUVnsExNPBhk214ezO8s/yCgL9hZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDzzoDbXKEBZavP7/RJTLrsNBjLQHnjtgWpTOxP0LSyHO2aDim
	rnK80rTF0TsM8AasatZbfr+slAUKZLYRqZQ6Wul996DB6kWjXjAnCQ9fgNhAOghudM8vdinOXIW
	VT8K5UZ8PUVMG6g==
X-Received: from wrmk6.prod.google.com ([2002:adf:e3c6:0:b0:4e4:b328:97c6])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:2b8a:b0:4a8:1b63:215d with SMTP id ffacd0b85a97d-4e33e3b41famr4430174f8f.27.1797016168861;
 Fri, 11 Dec 2026 11:09:28 -0800 (PST)
Date: Fri, 11 Dec 2026 19:09:24 +0000
In-Reply-To: <20261211190756.2674089-1-jpiecuch@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211190756.2674089-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211190756.2674089-2-jpiecuch@google.com>
Subject: [PATCH 1/4] sched_ext: Allow kick_one_cpu() during dispatch_one()
 regardless of donor class
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In __schedule(), rq->donor still points to the outgoing task throughout
pick_next_task() and dispatch_one(). __schedule() calls rq_set_donor()
only after pick_next_task() returns.

If dispatch_one() drops rq->lock while switching out a higher-class task
or during ext_server_pick_task(), kick_one_cpu() sees
sched_class_above(rq->donor->sched_class, &ext_sched_class). It then
drops plain, SCX_KICK_PREEMPT[_LAZY], and SCX_KICK_WAIT kicks. By
contrast, kick_one_cpu_if_idle() allows kicks while SCX_RQ_IN_DISPATCH is
set because can_skip_idle_kick() checks that flag.

When SCX_RQ_IN_DISPATCH is set, allow kick_one_cpu() to kick the runqueue
even if rq->donor belongs to a higher class. Slice zeroing and kick_sync
waiting remain gated on cur_class == &ext_sched_class, so kick_one_cpu()
leaves the outgoing higher-class donor untouched.

Fixes: a9c1fbbd6dad ("sched_ext: Don't kick CPUs running higher classes")
Cc: stable@vger.kernel.org # v6.19+
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/ext/ext.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 3a69100e47f7..6872d9e30d93 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -9726,13 +9726,17 @@ static bool kick_one_cpu(s32 cpu, struct scx_sched_pcpu *pcpu, struct rq *this_r
 	/*
 	 * During CPU hotplug, a CPU may depend on kicking itself to make
 	 * forward progress. Allow kicking self regardless of online state. If
-	 * @cpu is running a higher class task, we have no control over @cpu.
-	 * Skip kicking. A sub-sched lacking baseline access on @cid has no
-	 * business forcing a reschedule there - skip. This is the authoritative
-	 * cap check: ecaps is read here under @rq's lock.
+	 * @cpu is running a higher class task, we have no control over @cpu and
+	 * skip kicking, unless %SCX_RQ_IN_DISPATCH is set - in that case
+	 * rq->donor still points to the outgoing higher class task while SCX is
+	 * actively dispatching for the next pick. A sub-sched lacking baseline
+	 * access on @cid has no business forcing a reschedule there - skip.
+	 * This is the authoritative cap check: ecaps is read here under @rq's
+	 * lock.
 	 */
 	kickable = (cpu_online(cpu) || cpu == cpu_of(this_rq)) &&
-		   !sched_class_above(cur_class, &ext_sched_class);
+		   (!sched_class_above(cur_class, &ext_sched_class) ||
+		    (rq->scx.flags & SCX_RQ_IN_DISPATCH));
 
 	if (kickable && !scx_missing_caps(pcpu->sch, cpu, SCX_CAP_BASE)) {
 		if (preempt || preempt_lazy) {
-- 
2.56.1.987.g2ec0ab4260-goog

