Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731993;
	b=iQuwgJwv7X3EkcCby8MbSbLEkCal6zRSRNivZ8Neux2jlH8VWSYmCoD4D47JfjFk1PFJ
	 z/u62NJLJm8gwZkQn1ONDV2M94Si8wc3RSWzsglXouZYDViNghGwhdPgdTVQbJQDKCYAA
	 xJVjlKXUv0dYPXLTeP8UvutFUpCpE5CvGJKHP0tCrmK8oWubBq7ZFhBl8YJbyrjzbGb3Y
	 SjCcwLfZduLuX7dRqgyj70WXl2N0N7UbsFxzeMPic8878ZAz1LH/QYooxTO7GDzlI8DKw
	 bVjV2fDsKxLH+qJl5dTJSxOt2LrTjfm1SSnQS8MS+6JjBs9i71L/+OqZNVi+DG8kZfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=omwxxLdebMxI/R2PlkQadVXDe4hBTGVSOA17F+K5Mjs=;
	b=lYdnAcIzFKb0z8V6WBjfgqygG+NM/iPNaQ2MuaUBAV0NAvU6HQ0mhIznNiUehr1Mhip5
	 Phpjpk0nSo8/v3+q6MX0ZT+A3W6xql/z4kPVYxgO9V7n0fTfxEV2rZeGjNL3WhHJbGV96
	 ipLIztdsQo1cDnNnjlSW6iKDoQoYzGoc0kL31GWp5/2SIkTOxm5zl0Y0DuXKRVzrMA8KT
	 oHxUnq+8MihKJT9oAZuLruDPWiYJgl38BatTrrVlSjrBCvjmbEzlBhpKer7N/e7Ihvx3e
	 3E6BODbjHX7t/AGFnrFd5jwOl63c4hNlja9d3RCtGJ2/TDQPw8i9WKD+PBFRMGxew2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hxog4wDA;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6262D606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6262D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Hxog4wDA
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c554d7a3375so190143366b.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796731991; x=1797336791; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=omwxxLdebMxI/R2PlkQadVXDe4hBTGVSOA17F+K5Mjs=;
        b=Hxog4wDANsMa/S+kVap7hN56abrDv9M9Rypxpeu+i8cL7gQ0Nk5LTZ9Kr7IPMM0+1J
         Km+Z6q8bvjqmgO65A554ai3/StBAHEMWweBWLQRGSRP07WbYpC1JCeaewI4C+0UZO/7/
         IxgHkfnOXHGragOOLjoaqPnXDi3ZWEm8lRJH5+Wg/y3mpu7wBAgD7+1CCqJTL8YcuTTR
         V/shiR8NXRkPIBn6QhB/e8G+HPaxPYQg6G7RFmLQInR7H6pbBR8nmDQ5bXDdLJLfPt6c
         zdevUScEXOVDAo76P8reH7AlJwPMzCbUM32d3924Yn5lOms1MKvA/XWo8J/dUikw8m2B
         lnVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731991; x=1797336791;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=omwxxLdebMxI/R2PlkQadVXDe4hBTGVSOA17F+K5Mjs=;
        b=Q2rfDmnctE4OeBXFtTLuxyNq0Qezmz5ULVRBLgFc72ZhpTkVuFuibLUBrPMwvSVmQb
         PExzyZ3MzaPV3NJWgP9P0GRfvH12B9Dj7hQskL3W+arQZEj6nde9Jtq7xa2ovpJEdkMU
         fRZa4hVq0D+1SXnnLzLgVFbzqr+dv44nGGfPQUo95sY/xizzbR1vFCsHJUuApQzUo85Y
         fjglh4SETGpw6hULIRChHusvmVdV4CHut/i4owLz3sYfmReYpQfxRSpzwL1UlBJSBU5F
         Lo78qD7/af2Oc5rQNHuUM1nIImjY9uS8WSjO3dZ4Ck9KSZoO8iueCm2mqviQu+O1z11a
         s5nw==
X-Forwarded-Encrypted: i=1; AL+hErHeKekiNQpf6jdPJlUhxv84GXa4euf0bOyv00ddFLWsNiMKVijyjF7dhPlChI4ZLSztxS1kLVnxhJX40LA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AFLV7d0nDNHxYMaYF1xOOSj25e0zU3tw+WcmuoBngGYRDad2w
	xvlb5AHlpCTe2FxRGe2JiocYOc1h2/mF/NMSgHdTIEuvd2o3P8fp+ku8A60KfJMvrx1IlRwUaM1
	6exUfA5l2e/KcXQ==
X-Received: from ejb3.prod.google.com ([2002:a17:906:2083:b0:c50:614c:5225])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:3e1a:b0:c43:ae92:9ad with SMTP id a640c23a62f3a-c52621ca5ccmr802294766b.17.1796731990552;
 Tue, 08 Dec 2026 04:13:10 -0800 (PST)
Date: Tue,  8 Dec 2026 12:13:06 +0000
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
Message-ID: <20261208120928.224840-1-jpiecuch@google.com>
Subject: [PATCH 6.18.y v2 0/3] sched_ext: Fix this_rq() assumptions in
 dispatch kfuncs
From: Kuba Piecuch <jpiecuch@google.com>
To: stable@vger.kernel.org
Cc: Kuba Piecuch <jpiecuch@google.com>, Tejun Heo <tj@kernel.org>, Andrea Righi <arighi@nvidia.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Under core scheduling, balance_scx() runs balance_one(srq, sprev) for each
SMT sibling rq after balance_one(this_rq(), prev) clears SCX_RQ_IN_BALANCE
on this_rq(), so ops.dispatch() can execute on a CPU different from the
dispatched rq's. On 6.18.y this causes three bugs:

- scx_dsq_move() tests this_rq()->scx.flags & SCX_RQ_IN_BALANCE, sees
  false on a sibling dispatch, takes the unlocked branch, and acquires
  raw_spin_rq_lock(src_rq) while already holding the core rq lock
  (self-deadlock on the same core, or nested double-rq-lock otherwise),
  while also passing this_rq to find_dsq_for_dispatch().
- finish_dispatch() passes this_rq() instead of rq to
  find_dsq_for_dispatch(), routing SCX_DSQ_LOCAL dispatches to the calling
  CPU instead of the dispatched sibling.
- scx_bpf_dsq_nr_queued(SCX_DSQ_LOCAL) reads this_rq()->scx.local_dsq.nr
  instead of the locked rq's count.

Upstream fixed this in commit 3dd52416e44a ("sched_ext: Fix this_rq()
assumptions in dispatch kfuncs"), which landed in v7.3 and was backported
to 7.2.y (6d1890d3c613), but missed 6.18.y because its tags were
Fixes: 4c95380701f5 ("sched/ext: Fold balance_scx() into pick_task_scx()")
and Cc: stable@vger.kernel.org # v6.19+. The underlying sibling balancing
has existed since commit 7b0888b7cc19 ("sched_ext: Implement core-sched
support") in v6.12.

On 6.18.y, switching scx_dsq_move() to scx_locked_rq() also requires two
prerequisite commits because ops.core_sched_before() can nest inside
ops.dispatch() when migrating a core-scheduled task to a remote local DSQ:

  balance_one(rq)
    SCX_CALL_OP(..., dispatch, rq, ...)
      ops.dispatch()
        scx_dsq_move()
          move_task_between_dsqs()
            move_remote_task_to_local_dsq()
              activate_task(dst_rq, p, 0)
                sched_core_enqueue()
                  scx_prio_less()
                    SCX_CALL_OP_2TASKS_RET(..., core_sched_before, ...)

Without patch 1, SCX_CALL_OP_RET() clears scx_locked_rq_state to NULL on
exit from ops.core_sched_before(), so a subsequent scx_dsq_move() in the
same ops.dispatch() takes the unlocked branch and deadlocks on &rq->__lock.
Without patch 2, restoring the saved outer rq on exit after a remote
SCX_DSQ_LOCAL_ON migration trips lockdep_assert_rq_held() because
scx_locked_rq_state did not follow the rq lock switch.

Patch 1 backports commit 7fb39e4eb4c3 ("sched_ext: Save and restore
scx_locked_rq across SCX_CALL_OP") to save and restore scx_locked_rq_state
across nested SCX_CALL_OP*() invocations.

Patch 2 backports commit 18d62044cda7 ("sched_ext: Preserve rq tracking
across local DSQ dispatch") to introduce switch_rq_lock() and keep
scx_locked_rq_state in sync across rq lock handoffs in
move_remote_task_to_local_dsq(), dispatch_to_local_dsq(), and
scx_dsq_move().

Patch 3 backports commit 3dd52416e44a ("sched_ext: Fix this_rq()
assumptions in dispatch kfuncs") on top of switch_rq_lock().

Tested on v6.18.67 (CONFIG_SCHED_CORE=y, CONFIG_PROVE_LOCKING=y,
CONFIG_PROVE_RCU=y, CONFIG_DEBUG_ATOMIC_SLEEP=y, SMT-2 4-CPU VM):
- Custom SMT-2 PR_SCHED_CORE BPF reproducer:
  - scx_bpf_dsq_insert(SCX_DSQ_LOCAL) in sibling ops.dispatch(): fails 5/5
    on bare base (wrong CPU), passes 5/5 with v2 (0 wrong CPU).
  - scx_bpf_dsq_nr_queued(SCX_DSQ_LOCAL) in sibling ops.dispatch(): fails
    5/5 on bare base (mismatches), passes 5/5 with v2 (0 mismatches).
  - scx_bpf_dsq_move(..., SCX_DSQ_LOCAL) in sibling ops.dispatch(): fails
    3/3 on bare base (recursive locking deadlock), passes 5/5 with v2 (0
    wrong CPU, 0 lockdep splats).
  - ops.core_sched_before() + 2x scx_bpf_dsq_move(..., SCX_DSQ_LOCAL):
    fails 3/3 on v1 (recursive locking deadlock on &rq->__lock, verified
    on v6.18.66), passes 5/5 with v2 (0 lockdep splats).
  - ops.core_sched_before() + scx_bpf_dsq_move(..., SCX_DSQ_LOCAL_ON |
    remote_core): fails 3/3 with patches 1+3 only (lockdep_assert_rq_held
    warning in scx_prio_less(), verified on v6.18.66), passes 10/10 with
    v2 (0 warnings).
- tools/testing/selftests/sched_ext/runner: 23/23 pass (after locally
  working around the unrelated select_cpu_vtime.bpf.c build break on
  v6.18.67), with no kernel warnings or lockdep splats.

The patches were written with the help of an AI coding assistant. I have
reviewed the patches and verified the tests run by the tool.

Changes in v2:
- Backport prerequisite commits 7fb39e4eb4c3 and 18d62044cda7 as patches 1
  and 2, and use switch_rq_lock() in patch 3 (Sashiko AI review).

v1: https://lore.kernel.org/all/20261201173537.1103264-1-jpiecuch@google.com/
Sashiko report: https://lore.kernel.org/all/sashiko-outbox-243916@kernel.org/

Andrea Righi (1):
  sched_ext: Preserve rq tracking across local DSQ dispatch

Tejun Heo (2):
  sched_ext: Save and restore scx_locked_rq across SCX_CALL_OP
  sched_ext: Fix this_rq() assumptions in dispatch kfuncs

 kernel/sched/ext.c | 117 +++++++++++++++++++++++++++------------------
 1 file changed, 70 insertions(+), 47 deletions(-)


base-commit: 18432203ad73e7a43af5a25973d8c8f0746a8121
-- 
2.56.1.987.g2ec0ab4260-goog

