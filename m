Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707781;
	b=ZTz+Bu5IRvfRJ/snsOyM8UCuQhK4/QGGzphcHHDdSqcq2NluTOtEoc5dNcL4PY4PZuDs
	 KOUUeL3bcPnhZPB/0QnWdnVXSDqEf6h26wsRJnX2kQVCNpMktVEHvlIrXvrbtssgqu4PF
	 00FLfxrK7toxvsu0v9GuLe4Tdp4ggGQ9JffOnMy4qtRMazN42DavlapallukaLViaQUFi
	 H2aTHJ4Xgw4v6372Lez4hLKGkm77Ymp5ILIL8eFFI6Yvov05+/zIMP4J3erKxc8GV1Jgr
	 ikPUgHL1BU7I+Rsic5TmHgTDRi/gzM/t7gr5/FiuYBWaGz4+Tjng05go/KCGjkI2TNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NqTKi9/FtLDg+qADSWPKrpe20SUN2H6JAlRPhcTdMaU=;
	b=Yvp0K78SjLKMoctkpcCIJ2bozjY7/6mKCsT72S4tKSLRzwRMOKuhCahDitJ366h4m6Ap
	 nJIUTAFsJJtZexx7lSQVpZbzgFae0pK0g2u/TNbF71vUxrsviq96qNkdbpAmhkETBspUm
	 J0sY5+m4N80f8/ykdRTe3D61fi8GBSOeH21ZbmLJptFFcztbYj0fQmgLbNH5Kl965DX1H
	 yB1Te99ZUst2yyEn6UPhPFJtXySFJtMRNC0naLh+2MviI783dW6DxWMT4ZOnvpgFQPM6J
	 wNQY5duH0mrVjEQ1wtauArd83swD47cXfRCj7KaECvnT4DdnV+DExWrGgAIiLJ7I4Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=heapracer.io;
	spf=pass smtp.mailfrom=heapracer.io;
	dkim=pass header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=djiEBZ5V;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DFE606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 19:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3DFE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=heapracer.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heapracer.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=djiEBZ5V
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92480dcb0b9so233346d6.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=heapracer-io.20260707.gappssmtp.com; s=20260707; t=1797707780; x=1798312580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NqTKi9/FtLDg+qADSWPKrpe20SUN2H6JAlRPhcTdMaU=;
        b=djiEBZ5Vhrr7QVqrud8K4KyXAMQz638hTt+rIz+nOg5j0XRCcf4Wn+c8EsNTumht/w
         rNJYCicqjKXrDzMxuP/Mwn4CCHTNwpaEioJpP6NJcQr6XSnYZhaTZax6SOIrkXQGH7wR
         bNA3MjrTOpeQQQb3JPeHLt6aIK+n3uN3Zb9ZWIdhtvuV5sJJxteC/IiZnwjyXBBjMA4g
         LSAyPFS8YEzK9OVestBr0smNFeS7Yu8PQagq3NaZXhNq8CCs0ktfPDxUbDOxvIVlbdHq
         zd4v1aHdh96Goiq9/e1rxZpOOW31eecjxjMspqF0D5GsWfrnvHNeLyg3hxsplUW1/8Cc
         gE9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797707780; x=1798312580;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NqTKi9/FtLDg+qADSWPKrpe20SUN2H6JAlRPhcTdMaU=;
        b=am2ByZVoxophVaO4baR1Pj0TwRoMtPdDiW/cDoqL7ZLmi6oqG3CdlGiWAsxYPJGI+f
         2rXkBP6NXh6ZaiBjgiBpXlG4AoY/2BqCDAD8Fb6E/Tlx0YcYlWxMW4HnzEZuQcTbahKN
         wdOGXb8zwjI2x+w2WsoMe/pXWMCKeU1ElMDzHPo5Qoh67eyZ730XjAqe5Aq33OxU5FRA
         f8wI4xKpqfp3LQaa5dvh7D4v2IRXNOQQ9lhWqA8tV6Rn8znQDhYqUwvPFB5Db8cnlBzw
         JEN0tCIdkUxIW26lQnYiJ1+bLJ35ZWbqs/CV2v4l9auxoVITy9XLTiK5PWEk39qsZgPw
         lWfQ==
X-Forwarded-Encrypted: i=1; AL+hErGGGwWNuW4NJiOmNuK5XPjYiottB5O6gSI1sPZcOSM5ssEIsgxWjioXPZt+V8mAW0t9QtyaI17cKC0Wio0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTg8qALOKktisfYdu8G1nfiVQPqQQLWVehnLOcH7lMFEDtHH2r
	qil4tUiyyjMmjOlIBoR16uTtvHWKrs0IW9aVU+QeRzq2VfFt5sPyeImDy+cTXq2jFqg3
X-Gm-Gg: AZFdTZe+4l1dA459E1G59s80BND0t4HBaLJPvTZTUT5EaB0RpB2bH9/0688cMYLYx6A
	aufgcyJikggH52h5px2o9DxJnLO1EE86Jr5noJ9h2VouFm2x62aY1dFIfUhRXY7tdoMm5dcbU9F
	4pHGCMUGX6f6Ww40ZP35kcHIIRSmEXhBg7AJDjBpWe5/2KeTgG2nAI/DGtbNqAvIKkVoF1lVqG4
	OxCmId7MJeYbjE/z4EI4pGvHkigimFIYGp2J7HqvVriepfEugL1ksdWfd5mjJCSnszwHpLDjFk3
	376O+8REzx5W8SgPytfU3lWC/cPSHZ++AjQl/EtukjbsSrbZbniTsvE6QPbWD334Lb8uVHbgIq8
	96LCA/S08iamhPU+6xwxZPA0RoV0wDub8GsoJjOf/7+NVO+P6eFMInv/HeUExg+sWR54uswQhTx
	LGOW6ltShizdtl4RtiFcJZuaRewKPrT0srOM1EKwXDQVZPSxmMYXxG1s60JpaFx3tevAEHaMZw5
	6uFTN7v8KuJAvf9OLCsTJCWFxHXnuqaV2xE4UjQaM5QGLSvCLNkloTJB2/BKIN5+RZMILcEZCvZ
	ZYCnu0rSr5x39YtXjtgHyyOqOHHpsRuX5G97EHgyFcud+3OP5DUl
X-Received: by 2002:ad4:5cee:0:b0:921:11d5:cb93 with SMTP id 6a1803df08f44-9246edc1409mr56234656d6.4.1797707779645;
        Sat, 19 Dec 2026 11:16:19 -0800 (PST)
Received: from heapracer.io ([152.232.133.162])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92479c8e698sm10190016d6.39.2026.12.19.11.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:16:19 -0800 (PST)
From: Xin Yi Hsu <xy@heapracer.io>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net/sched: taprio: start newly created qdisc deactivated
Date: Sat, 19 Dec 2026 19:16:18 +0000
Message-ID: <20261219191618.163132-1-xy@heapracer.io>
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
Content-Transfer-Encoding: 7bit

A newly allocated taprio qdisc starts with __QDISC_STATE_DEACTIVATED
clear, yet taprio_init() calls taprio_change() which arms
q->advance_timer in software mode. Before the newly created qdisc is
first activated through transition_one_qdisc() -- during qdisc_create()
error unwind, while the device is down, or while the link has no
carrier -- advance_sched() can fire and call __netif_schedule(sch).
Because __QDISC_STATE_DEACTIVATED is not set, __netif_schedule() queues
the never-activated qdisc onto softnet_data::output_queue so
net_tx_action() runs qdisc_run(sch) -> taprio_dequeue() ->
taprio_dequeue_from_txq().

This causes use-after-free races on never-activated taprio instances:

- On a down device (where qdisc_graft() skips dev_deactivate()) or, by
  code inspection, on an UP device without carrier (where
  dev_deactivate_queue() only sees dev_queue->qdisc == &noop_qdisc) and
  during qdisc_create() error unwind, taprio_destroy() calls
  hrtimer_cancel(&q->advance_timer) and qdisc_synchronize(sch) before
  freeing q->qdiscs[]. Because net_tx_action() clears
  __QDISC_STATE_SCHED before calling qdisc_run(q), qdisc_synchronize()
  can return while taprio_dequeue_from_txq() is still walking
  q->qdiscs[], causing a KASAN slab-use-after-free (8-byte read in
  taprio_dequeue_from_txq+0x7e8/0x920 on kmalloc-2k q->qdiscs[]
  allocated by taprio_init() and freed by taprio_destroy()) and a
  subsequent NULL pointer dereference once q->qdiscs is cleared.

- By code inspection, on the same down or carrier-off paths,
  net_tx_action() -> taprio_dequeue() can also race with unlocked child
  replacement in taprio_graft() and unlocked child resets in
  taprio_reset() called from __qdisc_destroy().

Set __QDISC_STATE_DEACTIVATED on sch in taprio_init() before
taprio_change() can arm q->advance_timer, pairing with the
__QDISC_STATE_DEACTIVATED check in __netif_schedule() added by commit
d6f81fd6abe2 ("net: sched: prevent scheduling deactivated qdiscs").
Since taprio can only be attached as a root qdisc:

- In software and txtime-assist modes, taprio_attach() installs sch on
  dev_queue->qdisc_sleeping, so dev_activate() -> transition_one_qdisc()
  clears __QDISC_STATE_DEACTIVATED when publishing sch on
  dev_queue->qdisc, and dev_deactivate() sets it again before teardown.
- In full-offload mode, taprio_attach() bypasses sch and attaches the
  per-TXQ children directly; sch is never enqueued, dequeued, or
  scheduled by advance_timer, so leaving the bit set on the root is
  harmless while transition_one_qdisc() activates the children.

Discovery, validation, and testing:
This bug was discovered by an AI-assisted static/dynamic analysis
workflow (Kestrel) and reproduced on an unmodified Linux v7.4-rc7
kernel with KASAN enabled (no injected delays, kernel patches, or error
injection; 5/5 runs hit the slab-use-after-free via an unprivileged
user/network namespace reproducer on a 256-TXQ down dummy interface).
This patch was built with W=1 (0 warnings) on v7.4-rc7 with KASAN,
PROVE_LOCKING, DEBUG_MUTEXES, and DEBUG_ATOMIC_SLEEP enabled, and
verified in QEMU/KVM across 30 rounds of the private unprivileged userns
reproducer with no KASAN or lockdep warnings (tc-testing selftests were
not run).  The patch and changelog were drafted with AI assistance and
reviewed by the author.

Note for stable backports: this fix relies on commit d6f81fd6abe2
("net: sched: prevent scheduling deactivated qdiscs") in v7.1+.  Older
stable branches require that commit as a prerequisite or an equivalent
__QDISC_STATE_DEACTIVATED check in advance_sched().

Fixes: 5a781ccbd19e ("tc: Add support for configuring the taprio scheduler")
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
---
- Reproducer: An unprivileged (CLONE_NEWUSER|CLONE_NEWNET) reproducer
  is omitted per Documentation/process/security-bugs.rst and can be
  shared privately with maintainers upon request.
- Stable backport note: This fix relies on commit d6f81fd6abe2
  ("net: sched: prevent scheduling deactivated qdiscs") in v7.1+.
  Backporting to older stable branches requires cherry-picking
  d6f81fd6abe2 as a prerequisite or adding a corresponding
  __QDISC_STATE_DEACTIVATED check in advance_sched().
- AI disclosure (Documentation/process/generated-content.rst):
  Bug discovery and reproducer development used Kestrel (AI-assisted
  static/dynamic kernel auditing); patch lifecycle analysis and commit
  message drafting were assisted by LLM code review.

 net/sched/sch_taprio.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 79c00be6358b..2a1d0af6b247 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -2157,6 +2157,15 @@ static int taprio_init(struct Qdisc *sch, struct nlattr *opt,
 
 	taprio_detect_broken_mqprio(q);
 
+	/* Start deactivated so advance_sched() cannot schedule a
+	 * never-activated root via __netif_schedule(). In software and
+	 * txtime-assist modes, dev_activate() -> transition_one_qdisc()
+	 * clears the bit when publishing the root on the TX queues; in
+	 * full-offload mode the root is bypassed and advance_timer is
+	 * never armed, so leaving the bit set on the root is harmless.
+	 */
+	set_bit(__QDISC_STATE_DEACTIVATED, &sch->state);
+
 	return taprio_change(sch, opt, extack);
 }
 
