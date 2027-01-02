Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798871077;
	b=CInDBZSaqtKsrJyi3VGcK46JesXzpzjMdKTRzWMxIpB6YEfEo6PusRCdGfa8TX1lgFZ5
	 mmlziHMscmR405yTP7zIwJC18GVoQ7PcSa/8xQFh9VEMaX2S4OH7kqLXkS2JJYZ87w9+9
	 0oJGJZj5abnzHd1M18eXpgrSJ0gYnj6TXvQ2h0UTzys435539kpgcZlBJZzjvrrrzSiKV
	 fI8TYPmcvPfk75ohlHpR+x54bsX0mH0GpbANeCxLNcTU1J6Qs0leR11TKrqQ8gVmygKgy
	 o+eax0+htF3iuS6fqk78oOeDxpmVk1saXJ6gHwyRjCLtVip4vEG4wgWcc4ubx0VG20Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871077;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T3RjhbrfAU24VuUKC/qVWrGQRLYrBzjLGVPxTYsgImc=;
	b=FWLWYABzXg0sDhDz6f1SfZvDZf5aalIcqkJLnMw+u0/SEsCUFKHVIGxxic41+aNljGK+
	 2tq0rrkAYWgevHM2mvefsKMuK0nonopulbKUdaX1GjNZyJLkLs81pSbOuZAADCXDjqx0m
	 Vz77aj/t9RDuw6YyXiJpFmUSwHqGO2FiBQeerL//6kHNxgV27fO1xA6K8whb9L2fg0J/5
	 DBDGTcAMhzZ7iV4qSPyDp81QFCg0oGmRnx8RVgAYpVECIHXne1Q/5VzFQQgk2JxPvWcZF
	 wf0M6oo1tbNe3jNIFpMwYh8EJskyNtlnRnDYwYLyf+BzitslrvFBGX9UKzRvqMPa2DQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=liv3uGbi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C957606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 06:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=liv3uGbi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798871077;
	b=y1r2TzCQ+mkbhjOZAneJnNvs361lmUoZR+l8JiKNEtOrfUwUJQ3cuQdG3Dc7qohpmzmN
	 nf+KDVdDlq4K6YaBom7OdAu2YMTzp6TylsWXcfnMC1e2mi4gmuTiYOGyGH1+Ow4nG0Ol6
	 vm34N29JQSdWeZpU98W7PVnbTT3q9NbNPvXeoZ1tz2isRQVuwBy6UYKZ+p3d7dJr4P8jV
	 WAY1+Px6Ds9bzlv6C9D6OE9FFhbsUy+b6rpQr42mwNOmeYSWMZFWY46JIpIInrMjL7A+v
	 cx1LHhDXoh8c2xxFOy3qmRM39gJe7u6HmC2+wu4GZ+ulWHEQebiWKNE0E3DrsL2XSyw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798871077;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=T3RjhbrfAU24VuUKC/qVWrGQRLYrBzjLGVPxTYsgImc=;
	b=Umf5302BY1LwdJs+upsGi2FSYE/3at4ZyOT4tQ/qmn7MP+GQfDIKEncZ8n8JNK6rRvlS
	 bPUWHY7q7sJcUorfe+qsiqmzyJH7RhRxdRLbxJK494Xx05dlgXhUYBrL5Dq+zjrmDioqI
	 PfHf2jXO2Hj21+tbveEagG6LTvFjCH3O5oRp6wJ/2Q0RdI1HYhCmJMtM+efv5h2kkfXUs
	 MgjESwtChYtJQ1viprJGA7XgEYytEsrpMT+pZpkeIQWqn7kk7bPK+wb0j6vLzjdJpEyAE
	 1HjlSdHXY4NWTNmx2cWZ95CTHMyc4s90lrMKX5UQseKd7+TSeGQuzn9dO+BWp8xDm8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA2D31F000CA;
	Sat,  2 Jan 2027 06:24:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798871077;
	bh=T3RjhbrfAU24VuUKC/qVWrGQRLYrBzjLGVPxTYsgImc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=liv3uGbi29Kw86Zn3YHCnOZvI6J37U2UF0XP9E7yMnLyp2JDxlJGrJDQgC8LhQiqR
	 NBP6KwJtaH0xO6PIe2SrwgRtE2QOo/xqb0TvPJ3vSnbAv+TdQVPJ4quGQoWBYd1hTK
	 hXAQYIV4C9cSIPPzCsB8uTdlZSYEViTyBQLyEsu5E8QRcG/9YPm+0FFCNrznR0Xfpx
	 Ritoo/LV+Of7mEX5OQmJ1hL8UAJqrfxiAREuUSyYOpJwrZtG9WSjzpCNecZMs5A1I/
	 IcqDNmauj94dO6ydG1kgZ/oy/V5EPFurNGxNE997VzZKe7rAvUQGzZvlvjFF2HDWHT
	 1xFqgevzVoIeg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4924859499;
	Sat,  2 Jan 2027 06:24:36 +0000 (UTC)
From: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 00:24:36 -0600
Subject: [PATCH] futex: co-locate hash and ref in struct futex_mm_phash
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
Message-Id: <20270102-futex-phash-colocate-v1-1-86f12ff0855c@gmail.com>
X-B4-Tracking: v=1; b=H4sIACOYOGsC/x2MQQqAIBAAvxJ7bsEkzPpKdDBbcyEytCKQ/p50H
 IaZDIkiU4KhyhDp5sRhL9DUFVhv9pWQl8IghexEIyS666QHD2+SRxu2YM1J2GulVbFdO2so6RH
 J8fNvx+l9P0xNxSdmAAAA
To: peterz@infradead.org, mingo@redhat.com, 
 Thomas Gleixner <tglx@kernel.org>
Cc: dvhart@infradead.org, dave@stgolabs.net, andrealmeid@igalia.com, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798871075; l=2028;
 i=ftruncev@gmail.com; s=20270101; h=from:subject:message-id;
 bh=s/1MUy1PDuhBypgqsNfOIxaJ6573QNC/BEpQM+4pWgw=;
 b=3hPWpSEcKAiNtWbE9JGuHdH20JzxtjARUeH2GAsTS45C8er0CayZbaw/7oSKkmn9eHkw9PKka
 5Cbwe0GdybqAIzT9qoVieZ6Fl1xfK2sk5jEcFnBT4y1u7exu7xvjz4A
X-Developer-Key: i=ftruncev@gmail.com; a=ed25519;
 pk=gOiF6ZDBg7UvEnd2gP8u7/MWbBAQrRWPdd7GOrA51t4=
X-Endpoint-Received: by B4 Relay for ftruncev@gmail.com/20270101 with
 auth_id=2089
X-Original-From: Fedor Truntsev <ftruncev@gmail.com>
Reply-To: ftruncev@gmail.com
Content-Transfer-Encoding: 7bit

From: Fedor Truntsev <ftruncev@gmail.com>

Every private futex lookup under CONFIG_FUTEX_PRIVATE_HASH reads both
mm->futex.phash.hash and mm->futex.phash.ref. Currently these two
hot-path pointers are separated by 40 bytes of cold resize metadata
(hash_new, batches, rcu, atomic), placing them on two separate
cachelines.

Move hash and ref to the top of struct futex_mm_phash so both reside
together in the first 16 bytes with zero struct size change.

Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
futex: co-locate hash and ref in struct futex_mm_phash
---
 include/linux/futex_types.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/linux/futex_types.h b/include/linux/futex_types.h
index 34b16f282..9db859dcf 100644
--- a/include/linux/futex_types.h
+++ b/include/linux/futex_types.h
@@ -34,22 +34,22 @@ struct futex_sched_data {
 #ifdef CONFIG_FUTEX_PRIVATE_HASH
 /**
  * struct futex_mm_phash - Futex private hash related per MM data
- * @lock:	Mutex to protect the private hash operations
  * @hash:	RCU managed pointer to the private hash
+ * @ref:	Per CPU reference counter for a private hash
+ * @lock:	Mutex to protect the private hash operations
  * @hash_new:	Pointer to a newly allocated private hash
  * @batches:	Batch state for RCU synchronization
  * @rcu:	RCU head for call_rcu()
  * @atomic:	Aggregate value for @hash_ref
- * @ref:	Per CPU reference counter for a private hash
  */
 struct futex_mm_phash {
-	struct mutex			lock;
 	struct futex_private_hash	__rcu *hash;
+	unsigned int			__percpu *ref;
+	struct mutex			lock; /* protects private hash resize */
 	struct futex_private_hash	*hash_new;
 	unsigned long			batches;
 	struct rcu_head			rcu;
 	atomic_long_t			atomic;
-	unsigned int			__percpu *ref;
 };
 #else  /* CONFIG_FUTEX_ROBUST_UNLOCK */
 struct futex_mm_phash { };

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270102-futex-phash-colocate-9868610274b8

Best regards,
-- 
Fedor Truntsev <ftruncev@gmail.com>


