Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725212;
	b=zXOZhIFK4g4QwkvRN4MLbjUTjZIDo0yda6aevjg/aYUG1+pO1UmSaBewQKLIaX/kyeaL
	 8R3bk8llSTAzdptWtUNWu1ePyLPATanluHaX9VIPqcxcBQu5T1MPAlEXgTEevqiTgmbGf
	 udkXB0hlzntyGCZraRv0nwi6UzF0hQSbhIeM405OD5edKvdrprSch4+zNzr8GCbAelT2I
	 wXOr3Q/bxYURiyt/3FR6BHo257bjh+CUT12eO2P8G8O+8I2NdubpUb9sqDxZDaioivzch
	 0LEeUGEFzp71aMTAbv4Jb6xVOPOjJPRSG4XBJJqtlsdX2LC9xmOJ/h97LVpiLoUOr5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GOs85jKWCDRMAi4m8oT+9FCxiR2+xuFPJrxSZpa/AqY=;
	b=hpbi7GM9ODIO/NVw9soHSxLgUhbvJFKJQCMy3s9F4H7LBm5lSzIfZKsvnvpViWvUUWgN
	 iH/fMlnNZVwp2t8wkaPL8xMjaNrrnEpSTdIIo8fjuYniBRUOIR7x1n5Z9u+LAUig6kj4C
	 /KCk8fQPaq7s6iETizzAe+nsa0YtBePZGjZyLZKoWEDu/UO42eDxEZz3Mi4sfM9y/i1/b
	 0hRUbCI5tIpXngisvY+5jhdh/p80bjL7+cRT5RKsE+RdP+s1CmjBVlzySxkL/2GsIwRWe
	 gVYDzESa4B5L1LSqXK8IQyMj7I+3veSlTo4pqzGnurwGnJu0xMsTuNvpUCN3hvCt1vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q66RJPDP;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083B2606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 083B2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q66RJPDP
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso1794929a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725211; x=1797330011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GOs85jKWCDRMAi4m8oT+9FCxiR2+xuFPJrxSZpa/AqY=;
        b=Q66RJPDPY4K45auclH6w354XE8q+XVXbnlr9NPhitu0UBYXOn4Y7yAX6rMh5ijTFHC
         rEIo+3C1+aUdYRd866bk0gbaR3HsPKH1PqLf/foM3XNeEUi8tbjyge3LGlvl844qMQJl
         hnaAiCrctwq3ioHSKKxt9rUOX6B/cMclVWoA6kxbSNJFNNldPW578sj2xL9n+SGjkKxI
         cGT6sEs4LL9SiLZiAWhCzddB1zAoEaCqc7XEUG2CRC4vVStDeVFZUxM10sRZJHZKBauY
         FEMTjPkDem+0ertpNj2VgNiHGCIpEx9cqAFe/qg4LqPA9MOydoa2PKH3hG/MXnRRFjyU
         QieA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725211; x=1797330011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GOs85jKWCDRMAi4m8oT+9FCxiR2+xuFPJrxSZpa/AqY=;
        b=uQwZ9IU4TG/qd90HUBaunQr/w248e0Fqmzg6UqZpbKAY8NIbQ9xhumK1jE7V4JN5Gs
         YtMSPoYy4IGZkOUUzrrubWZTclSkdFy1XwOYYbm9j/kjnzRKfuA9sPtZLY3GgiSjHS1V
         m7WxJ4Eh/jsZPxwoVcL5n/tESs+D9BdxW1WuAaB7qWX/mPd5f34JB7EV5hOIWfn7r1Rj
         ZmmrAdOmCGUn0Uxot69j6XFUihY8ewEa0lKSb6hEBEukYE7vu0RNj5tQ9jwa8o0xY9oo
         XusO9vYJ0ORw8FwN1muOo2HWjB+YxzuBBcyqIVWd+XwHYM4GKYlh/Qd3rZrnSCxQnTbH
         GBxw==
X-Forwarded-Encrypted: i=1; AL+hErG2Jsujj4zKgXun/RdFmdooXhwoIqcIe6Qu9sL+lGF3P2obJOrC5jAQFHa7X+nCGRBYlHhJUV+VEnBlkJY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4wCJKyGcRGn/zoS/F442h3FwvNmBFuzJnmwTFgMb7/u1DROQ6
	Sc6HofnNkKm+oHrJBJl2g6LNB2ykcM/EEMr4kT8JP4ipJUQbvt1UF4yT
X-Gm-Gg: AZFdTZf5dr/1QWXfmN5n6wuOypdtkIWIZh2JCrixt5+nlTMDsIzb5dZwPhajoCQH/kt
	tXQriIJPNocJGcNL34uGd7teN6YDzJRAMqi5BJBO9GvmNiJ2UvmMbCS0sZGlDK4PnICU72Hjue3
	81f+DXxgkLpEGNlwALY8fnKtNc58QeMcYUUcR0dyK4CCXc1E7gwxw+2uTx2yJvs4ysNifUI8QkS
	4P2vFNfYa25xjgvJHP67sgh5IcSppNlf0h5zy0K2exG3UoU1fy0JwQ+Qtu59Q8XJZQ8jhRtxl6f
	UxNF3+dIl5rYfS6SptlviliGXBVrAR38QstJFL10yaXcELb7xQ+4LhMdj47DJd20n7V8+70lGQl
	dheeDGeSaeJMiHZ70cfTezAkIojLN3GulwBUv49Fw8SEHZD8dUm5iqIxkhuY+V1ADpUhWz5zsuv
	xo4xzMHkGixrVepPxa20FfWz1lidCD54IL8KCAg0I7xqfZ7UO9SskKPAsLKo/wjeYnwUOHBzBFx
	MAEN+tGB9xene0b2Z0JuGT+6M6k8Z0CsHRPmqzibmSCS9Bi5S8wNoR0+qufBO/w1HQTyAA6Z7rw
	hBrXvCbdtKOWoIKQ+QwLEEJCdrkAV2xP3OHZMye1aoQ7NOzlNgIFQnHUgT/vCOav8NPl4ICXgvE
	i
X-Received: by 2002:a05:6a21:3a43:b0:409:7f7a:2933 with SMTP id adf61e73a8af0-415614316famr14313374637.19.1796725211147;
        Tue, 08 Dec 2026 02:20:11 -0800 (PST)
Received: from online.mioffice.cn ([2408:8607:1b00:8:573d:fb9f:7505:615b])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce16711e4desm854714a12.14.2026.12.08.02.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:20:10 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com,
	stable@vger.kernel.org
Subject: [PATCH] workqueue: Fix stall on pending pwq with no inactive work items
Date: Tue,  8 Dec 2026 18:19:59 +0800
Message-ID: <20261208101959.2437317-1-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.54.0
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

pwq_tryinc_nr_active() doesn't try to obtain nr_active for a pwq on
nna->pending_pwqs. It leaves the activation to pwq_dec_nr_active().

A pwq can be on the list with no inactive work items. Thawing activates
the inactive work items but leaves the pwq there. Cancelling the last
inactive work item leaves it there too. pwq_dec_nr_active() drops such a
pwq when a work item finishes. It doesn't while the workqueue is frozen,
as nna->max is 0.

If the pwq is still on the list after the thaw, the next work item
queued on it becomes inactive. It stalls until a work item queued on
another pwq finishes. That may never happen.

Skip the pending test if the pwq has no inactive work items, and try to
obtain nr_active.

Hit on a physical arm64 machine while cycling suspend/resume. Reproduced
and verified under QEMU with a freezable unbound workqueue and
pm_test=freezer: a work item activated by a thaw and finishing after the
next freeze, and one queued and cancelled while frozen.

Fixes: 5797b1c18919 ("workqueue: Implement system-wide nr_active enforcement for unbound workqueues")
Cc: stable@vger.kernel.org # v6.9+
Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
There are two ways for a pwq to stay on pending_pwqs with no inactive
work items and nothing active. W is the work item. An unbound workqueue
has a pwq per CPU, so W has to be queued from the same CPU each time. An
ordered workqueue has one pwq, so any CPU will do.

A. Activated by a thaw, finishes after the next freeze.

   1. W is queued while frozen. nna->nr 0 >= nna->max 0, so W goes on
      inactive_works and the pwq on pending_pwqs.
   2. Thaw. wq_adjust_max_active() activates W with @fill. The pwq stays
      on pending_pwqs.
   3. The workqueue is frozen again while W is running. W finishes.
      pwq_dec_nr_active() returns early as 0 >= 0. The pwq stays on
      pending_pwqs.
   4. Thaw. The pwq has no inactive work items, so nothing is done.
   5. W is queued. The pwq is on pending_pwqs, so W goes on
      inactive_works. nna->nr is 0. Nothing is going to activate W.

B. Queued and cancelled while frozen.

   1. Same as A.1.
   2. W is cancelled. try_to_grab_pending() takes it off inactive_works.
      The pwq stays on pending_pwqs.
   3. Thaw. Same as A.4.
   4. Same as A.5.

Both reproduce on x86_64 under QEMU with pm_test=freezer and a test
module. It queues W with a 0.5 s delay right before the freeze. W runs
for 3 s. For A, the second freeze starts right after the first thaw. For
B, W is cancelled 1 s into the freeze from a workqueue which is not
frozen. W is queued again after the last thaw.

  v7.3 + wq/for-7.4-fixes (fa3089a04a4d)   A: stalled 4/4   B: stalled 4/4
  with this patch                          A: ran 4/4       B: ran 4/4

B on an ordered workqueue, with the last queueing from another CPU:
stalled 2/2, ran 2/2 with this patch.

__queue_work() calls pwq_tryinc_nr_active() only when inactive_works is
empty. A pending pwq never has inactive work items there. The pending
test still applies to the second call in unplug_oldest_pwq(), where the
pwq has them. The pwq is left on the list as before.
node_activate_pending_pwq() drops it when the work item finishes.

With this patch, a work item queued on such a pwq still waits for the
thaw if queued while frozen. It still waits in line if nr_active can't
be obtained. lib/test_workqueue.c runs through without warnings.

A was first hit on a physical arm64 machine running a 6.18 based kernel,
while cycling suspend/resume. Two suspends were 1 s apart and the work
item runs for 1.4 s. It is the only work item of a driver's
WQ_FREEZABLE | WQ_UNBOUND workqueue and it never ran again. The
workqueue was thawed. nna->max was 1024 and nna->nr was 0. The pwq was on
nna->pending_pwqs with the work item on its inactive_works. This patch
has not been run on that machine.

 kernel/workqueue.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index f5f5d2a942d..4d8d629a6ef 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -1873,11 +1873,16 @@ static bool pwq_tryinc_nr_active(struct pool_workqueue *pwq, bool fill)
 	 * already waiting on $nna, pwq_dec_nr_active() will maintain the
 	 * concurrency level. Don't jump the line.
 	 *
+	 * @pwq can be pending with no inactive work items, e.g. after @fill or
+	 * cancel. pwq_dec_nr_active() doesn't drop it while frozen, so it can
+	 * stay pending with nothing active. Skip the pending test then.
+	 *
 	 * We need to ignore the pending test after max_active has increased as
 	 * pwq_dec_nr_active() can only maintain the concurrency level but not
 	 * increase it. This is indicated by @fill.
 	 */
-	if (!list_empty(&pwq->pending_node) && likely(!fill))
+	if (!list_empty(&pwq->pending_node) &&
+	    !list_empty(&pwq->inactive_works) && likely(!fill))
 		goto out;
 
 	obtained = tryinc_node_nr_active(nna);

base-commit: fa3089a04a4d529b61d7749bd691d99f310e87f4
-- 
2.54.0

