Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637782;
	b=TAjJTbjLsX7N0x48xMLaDm9v4FjcGr0yGM6/7TwAVTBlzcJAvQhVIkYXg9EdmMY8wvxi
	 JP3fOf/xfiJYxELim3CgnPcehNGZEUjO+BDFQ3HWXJrGXlJpYH+u4td9MaDRNLHFG2sm0
	 NsCoA2fmg/UJcT4pM/N46+8TDKM8iSAPC1QH2kERISFICAiWDL6Q4xOM1sCuGQugkxtpr
	 yFSsy0Q1o+GoP320A17jWb73L30+3d3IHlLs/TCIP36twGdKvOK3h4YKF8ZCbL/jYl0JA
	 vVzGzQxEvatvvnEK+AfaSHhdaXou8v5vT29F5ZfAKUSuE1zBffJ2L7V3fZUW3L7R8ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637782;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=ioQaEd9OgyCZqRXCX6n+1u5SDE7DSLLa56YAjCV2Q9Y=;
	b=GYZkFt/fCL0HOQwmrphr9Z4M2HsLlnN6fKXXjqG/WydX244fyu/9QwU7nJyfByxzarGC
	 DPooVfKwcRqiUpBINXHV+dbjaOD8eHrnhKw3o/rUv7DWQT0Nm/lgts10SbwS2W8TllzyD
	 /4O80Z/3/+Ms3PRcTPIfBFxdI7++jXMAuKdL/ZPBPARjNkxYGov5vPq4MPO08xhVArBDU
	 mDaA/iLA/kbLQva9vgNxrg0Mn0s22vMF9DgblzJ1KmEJACoZsmtranasgm0GH4eF/Nvyp
	 6a0zU8E32RMmI8nH/uKrIeJEcTpYtYtAE6DGpIKlr2gghag0aFu2HCjaLZ5miXgllDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BavnhaBD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hWmGoM0U;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C401D606A31F;
	Mon,  7 Dec 2026 10:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C401D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BavnhaBD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=hWmGoM0U
Date: Mon, 07 Dec 2026 10:02:58 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796637780;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ioQaEd9OgyCZqRXCX6n+1u5SDE7DSLLa56YAjCV2Q9Y=;
	b=BavnhaBDaH0p5K52++l3pt8lzYrM63su6lEnPbm2Ro7LrZlRlUNVFVjDccTZZe6F7j35Pg
	9Rne3Vh9EGFv4M6oFl7EowWJVCd9srdxx1E/dlkSvk2KVOAsqLGyJYQ03z8arOUiHMv4zf
	4xz0HebZXrasnWK52IqjgXpXQ/dDC+WQ9occWCQ3Pq9H3G6jnIGJcoYJFy1kdkaI1luGu2
	/SnmanJeUXXDvbwThzDTTKU6dTuP0vINo2esNDyF4kYOHYLXtxVCINnk4tNlxVOt6C8azE
	xNY8Dbzt22yDEC5fM+ofs4QpCC866Ex731jp+YCQBxM+s0WAfDaNnGd2Dc5U0Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796637780;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ioQaEd9OgyCZqRXCX6n+1u5SDE7DSLLa56YAjCV2Q9Y=;
	b=hWmGoM0UvxdbbjVvJifmlbq/+7pcpIXgrd0WLqHdsf8Rn7snRDnFwg3kxbfgmsj90RpkLq
	HOZ2IQKIuATPL+CA==
From: "tip-bot2 for Bart Van Assche" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: locking/urgent] locking/rwlock: Report lock acquisition in
 non-debug do_raw_*_trylock()
Cc: Bart Van Assche <bvanassche@acm.org>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To:
 <191260628fd9444b1e3ed202cdd1ef52eefe4ec5.1796421357.git.bvanassche@acm.org>
References:
 <191260628fd9444b1e3ed202cdd1ef52eefe4ec5.1796421357.git.bvanassche@acm.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179663777852.2286038.15224367124329156602.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the locking/urgent branch of tip:

Commit-ID:     ba420d5fc5d3d43d62272b3075fee3ac5d89193f
Gitweb:        https://git.kernel.org/tip/ba420d5fc5d3d43d62272b3075fee3ac5d8=
9193f
Author:        Bart Van Assche <bvanassche@acm.org>
AuthorDate:    Fri, 04 Dec 2026 13:58:07 -08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Sat, 05 Dec 2026 00:44:42 +01:00

locking/rwlock: Report lock acquisition in non-debug do_raw_*_trylock()

Report lock acquisition explicitly in the !CONFIG_DEBUG_SPINLOCK
definitions of do_raw_{read,write}_trylock() instead of using
__no_context_analysis. This allows the compiler to verify that the
function bodies match their __cond_acquires*() annotations and matches
do_raw_spin_trylock() in include/linux/spinlock.h.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/191260628fd9444b1e3ed202cdd1ef52eefe4ec5.17964=
21357.git.bvanassche@acm.org
---
 include/linux/rwlock.h | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/include/linux/rwlock.h b/include/linux/rwlock.h
index 396eb02..beae43c 100644
--- a/include/linux/rwlock.h
+++ b/include/linux/rwlock.h
@@ -39,17 +39,25 @@ extern int do_raw_write_trylock(rwlock_t *lock) __cond_ac=
quires(true, lock);
 # define do_raw_read_lock(rwlock)	do {__acquire_shared(rwlock); arch_read_lo=
ck(&(rwlock)->raw_lock); } while (0)
 static inline int do_raw_read_trylock(rwlock_t *rwlock)
 	__cond_acquires_shared(true, rwlock)
-	__no_context_analysis
 {
-	return arch_read_trylock(&(rwlock)->raw_lock);
+	int ret =3D arch_read_trylock(&(rwlock)->raw_lock);
+
+	if (ret)
+		__acquire_shared(rwlock);
+
+	return ret;
 }
 # define do_raw_read_unlock(rwlock)	do {arch_read_unlock(&(rwlock)->raw_lock=
); __release_shared(rwlock); } while (0)
 # define do_raw_write_lock(rwlock)	do {__acquire(rwlock); arch_write_lock(&(=
rwlock)->raw_lock); } while (0)
 static inline int do_raw_write_trylock(rwlock_t *rwlock)
 	__cond_acquires(true, rwlock)
-	__no_context_analysis
 {
-	return arch_write_trylock(&(rwlock)->raw_lock);
+	int ret =3D arch_write_trylock(&(rwlock)->raw_lock);
+
+	if (ret)
+		__acquire(rwlock);
+
+	return ret;
 }
 # define do_raw_write_unlock(rwlock)	do {arch_write_unlock(&(rwlock)->raw_lo=
ck); __release(rwlock); } while (0)
 #endif
