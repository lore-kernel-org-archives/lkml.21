Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798891055;
	b=3hp7RHAYrPZnEfEcrY+WCykffJsQTIbLk2eFC2/hCoZn6mVrcGZu66qRbgv9bkbVLKIY
	 YSGILhSgKJtrcKo4tDltop2sff8BR+H5K4o0Cnalyaa2Mo7XMWgKZNwR/aSs+wOj2nBge
	 VK46xlfSVqKnV9+Vy4o0dI0XSDa9G0mTXKxccWXzebHbLmNXIJDy9BwUEbDbMilmZi76a
	 ePi+IENYQ3FT764jthA1GWAIakt1OkQYF4LM42rNTcC0PA96szjzju9SmfpmBdJhhcHXc
	 JitkMwCasMlVlaei62Vp55vFUox07My+efg+OfRDfMuooq1p2DmZXJ0gBrgJt4cQ5cA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891055;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yLdCe7Rwken00UIgKkpbj4HXmdccOfmWEyk4mWap8U8=;
	b=qUewv+mRjzYISaBkmYUs40oGOkZxxldA/pFNQH8cB+CZRtJT0OAX1qZf0QLR6zECMuEC
	 EsqHOfoclZAgO9s7++/hi+V6FauxzMfmkmbZfXuvpQYNPz/8RLJTc30pKCrEkr1V0qa7e
	 7UKBzf5kV92g0KHae8FqGgpUA81jeBC3tJKpVtPx6E5CCwLdAYWBsDP4cGNbOZP2cbwl4
	 g4TMR16i9x0fp71N4TXGRujrGsKBkKMnjKnIDvgSDdYHMdlUxIv7GoMQdKTtldwTwQS9l
	 oTbXjUazsh9bHPnmQeCl7BUn4EXPIs1ABiJue/j6JughaBrKNknpNluH8phEIA5ObTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NcAGFeiw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC977606A68F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NcAGFeiw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798891054;
	b=HieMHSNTJaofPCiI4S3pTxXPpT1eUdPa1wy/AW8hUQjeU8hY8GUOBAgIe2nayzXwaBvI
	 EN8YnaP9/FwDsj2JF9+BqyRXDfHf4z/8oBcRj9p9KggY30qPspAwSPzx55Rp4+/rs/Vdi
	 D2qKNZHn9qSOQr8Oo9e3yGCzmltl7GQiJrgv2GOyXiLgS42MYl/ki2pkt2/n/23GhBgg2
	 TjPVHMBIklroM3+z1lB5EXvK7ltvenbg56aFZVqzPheW+INGwvpIIhkwp5tZhPRkPaA9K
	 cY3RV7bNg14qSZURbJ6HmwI5sbqW1hy5rYhVqBgoaSNWEuVNrS9LxkMOWIcv6uWsINw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798891054;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=yLdCe7Rwken00UIgKkpbj4HXmdccOfmWEyk4mWap8U8=;
	b=OTGnefd5zl73zC79w1Gg5M5dSxLYt9MDY+mung2YcV7gDDQAyD0VvNxQ4QAyE8kilRx+
	 cxtNpyBpzic6PGHqlUEjl9kLra8cu9aUdKli2pcuh8+lj2XhC/lwPyIS4tdaSwHGdCUJT
	 a7sIoxzrLQdGvo4QBs3f4rVJoDJwB07fhJGdcICTdhUoGNirru+v5LxDlyeXAzxkhs3AR
	 v/cHJvEOpRUxWH6rYNb7s2KrdO1dyYlkj9MCfbezlamLFCN9eU+L/+NeyLMvvQQhpwqjZ
	 EPgAfdEFredf6AwCFbB8THq3JkmyGSmBV2kYq7panoajGqpmo/H5m8mUU8BxZzXhbCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 059581F000D0;
	Sat,  2 Jan 2027 11:57:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798891054;
	bh=yLdCe7Rwken00UIgKkpbj4HXmdccOfmWEyk4mWap8U8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=NcAGFeiwZ95PQgTNoHjLCA/GYUXZ8KDhmCBorDJBV1hkFfg64MYUaapdtB6BHvQny
	 xIX7jbgK1XAQS55S4hBDqCGRr4+wVb+mHWqyl9TJQsyuTOGtjyvK8SdeoupLeWM3fm
	 p76w6jAWCPFZRcMAWCPHfNrcdyK7SozbPk532gxq3rtyPMQ1MXawx88f3eoWa+Y5pv
	 bmTp+Z6vb5rwxuInWwbfyQNy4s2h97D8O7TpRhUNuiq36S0ikcf5zBJ/wENiO7hTaa
	 gyF8FzVVhDm6KS7ZBUJPCtvR0mlm2YwmhcdH2436bQhwTtpA7aSSiEVVWlZdWPBoON
	 94GqDoU1Pkadw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 82E1559547;
	Sat,  2 Jan 2027 11:57:33 +0000 (UTC)
From: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 05:57:34 -0600
Subject: [PATCH] futex: avoid redundant hash allocations while resize is
 pending
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-futex-phash-skip-redundant-alloc-v1-1-d959c7e7ab07@gmail.com>
X-B4-Tracking: v=1; b=H4sIAC3mOGsC/x3NQQqDMBBA0avIrB2IgzWlVykuYjKaoRJDRosg3
 r2hy7f5/wLlIqzwai4o/BWVLVV0bQM+urQwSqgGMmRNZwjnY+cTc3QaUT+SsXA4UnBpR7eum0c
 7PPonTVNvyUPN5MKznP/Fe7zvH4vCTOdyAAAA
To: tglx@kernel.org, mingo@redhat.com, peterz@infradead.org
Cc: andrealmeid@igalia.com, linux-kernel@vger.kernel.org, 
 dvhart@infradead.org, bigeasy@linutronix.de, dave@stgolabs.net, 
 Fedor Truntsev <ftruncev@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798891053; l=2999;
 i=ftruncev@gmail.com; s=20270101; h=from:subject:message-id;
 bh=79UBdn8jzPaRrVgxoTE4WgE/D2uq/s7aoUAdZyEvmnA=;
 b=vE69/C8XpzquARYDjVVKmAtLZOcEgsz1E4j8Wo0ypI5BwZuCjY9Rr2AlKBQ6Cy4eQrgSe0rxc
 l6qSJkQvs6KADJ7aewaDRLN5rxueKJa3pypwIHHAcqBHKLW3cHV5fLR
X-Developer-Key: i=ftruncev@gmail.com; a=ed25519;
 pk=gOiF6ZDBg7UvEnd2gP8u7/MWbBAQrRWPdd7GOrA51t4=
X-Endpoint-Received: by B4 Relay for ftruncev@gmail.com/20270101 with
 auth_id=2089
X-Original-From: Fedor Truntsev <ftruncev@gmail.com>
Reply-To: ftruncev@gmail.com
Content-Transfer-Encoding: 7bit

From: Fedor Truntsev <ftruncev@gmail.com>

During thread creation bursts (e.g. spawning a thread pool via
pthread_create()), copy_process() calls futex_hash_allocate_default()
on every clone().

Once a resize is initiated, the replacement table stays parked in
mm->futex.phash.hash_new until the old hash finishes its RCU grace
period and reference count drain, while mm->futex.phash.hash still
points to the smaller table. Every subsequent clone() during that grace
period sees current_buckets < buckets in futex_hash_allocate_default(),
enters futex_hash_allocate(), allocates a full futex_private_hash via
kvzalloc_flex(), initializes all hash bucket spinlocks, acquires
mm->futex.phash.lock, finds that hash_new is already at least as large
(or custom), and immediately discards the newly allocated table via
kvfree().

For automatic (!custom) resizes once a hash already exists, check
mm->futex.phash.hash and mm->futex.phash.hash_new under
mm->futex.phash.lock before calling kvzalloc_flex(). If an existing or
already-pending hash already satisfies the requested slot count (or is
custom / global-hash), attempt to complete the pending pivot via
__futex_pivot_hash() and return 0 without allocating or freeing a
throwaway table.

Tested on Linux 7.4.0 x86_64 KVM (AMD Ryzen 9 7950X, 64 vCPU,
CONFIG_FUTEX_PRIVATE_HASH=y, CONFIG_PROVE_LOCKING=y, 0 warnings)
spawning 256 threads in a burst across 5 fresh processes (verified
final hash size 256 via PR_FUTEX_HASH_GET_SLOTS):

  Pair 1: 157.85 ms -> 126.50 ms (-19.9%, 1.25x faster)
  Pair 2: 130.53 ms -> 107.89 ms (-17.3%, 1.21x faster)

Compiled with W=1 (0 warnings) for both CONFIG_FUTEX_PRIVATE_HASH=y
and CONFIG_FUTEX_PRIVATE_HASH=n.

Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
 kernel/futex/core.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/kernel/futex/core.c b/kernel/futex/core.c
index adf512aa9..5b76e36cc 100644
--- a/kernel/futex/core.c
+++ b/kernel/futex/core.c
@@ -1896,6 +1896,26 @@ static int futex_hash_allocate(unsigned int hash_slots, unsigned int flags)
 		}
 	}
 
+	if (!custom && rcu_access_pointer(mm->futex.phash.hash)) {
+		scoped_guard(mutex, &mm->futex.phash.lock) {
+			struct futex_private_hash *cur, *new;
+
+			cur = rcu_dereference_protected(mm->futex.phash.hash,
+							lockdep_is_held(&mm->futex.phash.lock));
+			if (cur && (cur->custom || !cur->hash_mask ||
+				    cur->hash_mask + 1 >= hash_slots))
+				return 0;
+
+			new = mm->futex.phash.hash_new;
+			if (new && (new->custom || !new->hash_mask ||
+				    new->hash_mask + 1 >= hash_slots)) {
+				mm->futex.phash.hash_new = NULL;
+				__futex_pivot_hash(mm, new);
+				return 0;
+			}
+		}
+	}
+
 	if (!mm->futex.phash.ref) {
 		unsigned int __percpu *ref = alloc_percpu(unsigned int);
 

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270102-futex-phash-skip-redundant-alloc-765482bb472c

Best regards,
-- 
Fedor Truntsev <ftruncev@gmail.com>


