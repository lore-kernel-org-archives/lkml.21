Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421510;
	b=kd4ebyn0AWmGPrDZnJeLNobeLmDeK+h/iqi6pGL5pZSC7U/a6bfE43AU1z6PtFWKPpSs
	 BgWE8TYjeTTtMuJ6CCnVlF2YCaU4z+rbA/IfLe0TxNTI2jKXS8OKgfzazGsToszUsWiA3
	 DDqy77Rw7TfAaZvIzalRjYPJ6v/wZmdWMdA4Gbq9x6PJ7qevPwEOqsTpKWd1H4CphwZGy
	 Je2Idn5p7E11HOt45jeewYvE+EV7HZRYinUxJGO5BGjLtk8slHGiyzfo420z1VXmO19WP
	 o2VhMscOFeNOYPO2BKlshbj5cPRbrZKMKsSVIVfrPq/9/b7fwRc9y/CLs93fhrcvRhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=blc1LfoZD/AVbstf+nbapomj5uMe/o5LByuJ8fGWLj8=;
	b=DpkCUsQ+18rPavEij04b6z7n+1b/xJssKkYxt0scBpZEhesAgSkbK1bRXlBihDFAG9J7
	 Z0oZ3OEGpvKRi8W38mPQq9l+EHB/tOaECPFiIGl+HzIpY8IpOl27r5r5f9WFAQRbEh3zt
	 XY+dfowYc0guN7ONvfjlZ58t04aqk0yphJTlwmTv0T0YZIHQnnVOmM6XauncO2s7c5ZYY
	 21CgjVQVj5alxGHqOU354mQPp/Vz3uXz6HDxUyemgpbSPoCX2t+kHwUwFBubwQVdLonlv
	 tymfoN2Uqsecna5gh56ZMTFqexKeAecOYyUp01/MjbqM7dIOpcGBRWDSn+DDddfLpxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="ht/F/kn1";
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50184606A33F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50184606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ht/F/kn1
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jh53N1bDkz1XMYJn;
	Fri,  4 Dec 2026 21:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796421499; x=1799013500; bh=blc1L
	foZD/AVbstf+nbapomj5uMe/o5LByuJ8fGWLj8=; b=ht/F/kn1Pktpl3V5q8Tpv
	AUpZM2upl10ESBnsrRHFFP9Gwh/zDsR3zGoM2GgCTJaqk6a0ST0rmi+4VXsDP5x1
	xw/YOOtUKahBqlE1MQlaPtAXu9sHyIg+Oo+c4wwRejzuQpKt3630nf9EmA1XwI2r
	+lYVZQYuV6Xr8u+1MfsaLJy49u1deAPNKxbRbULeP42veJUtAvL8kHPScJX/Zr8Y
	+jaWgX4X9McvzDoR8DdIzIkrif7Xu1/Xa7Scg3Xbs03wIwrWkoILN3IzN62Ar/ZY
	oZfOEGf8h2McGXi/8U4ZD//ccj0QjpDBTfl5AX07hmuLnYSEs/XWW63VqTy08VAk
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Ax_ZXKr05V3p; Fri,  4 Dec 2026 21:58:19 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jh53G5FQVz1XNKv9;
	Fri,  4 Dec 2026 21:58:18 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Waiman Long <longman@redhat.com>,
	linux-kernel@vger.kernel.org,
	Marco Elver <elver@google.com>,
	Christoph Hellwig <hch@lst.de>,
	Bart Van Assche <bvanassche@acm.org>,
	Luca Barbieri <luca@luca-barbieri.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH 1/2] locking/rwlock: Pass rwlock to __acquire*() and __release*()
Date: Fri,  4 Dec 2026 13:58:06 -0800
Message-ID: <bab365b09cb3f7da69aae4e92f20e4129c647533.1796421357.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <cover.1796421357.git.bvanassche@acm.org>
References: <cover.1796421357.git.bvanassche@acm.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

The !CONFIG_DEBUG_SPINLOCK definitions of do_raw_read_lock(),
do_raw_read_unlock(), do_raw_write_lock(), and do_raw_write_unlock() in
include/linux/rwlock.h pass the hardcoded identifier lock instead of the
macro parameter rwlock to __acquire*() and __release*(). This compiles
only by coincidence when callers name their local rwlock_t pointer lock.
Pass the macro parameter rwlock instead.

Fixes: b97c4bc16734 ("locking: Make sparse work with inline spinlocks and=
 rwlocks")
Fixes: f16a802d402d ("locking/rwlock, spinlock: Support Clang's context a=
nalysis")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 include/linux/rwlock.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/linux/rwlock.h b/include/linux/rwlock.h
index 4e67cd934d8f..396eb022bbd1 100644
--- a/include/linux/rwlock.h
+++ b/include/linux/rwlock.h
@@ -36,22 +36,22 @@ do {								\
 extern int do_raw_write_trylock(rwlock_t *lock) __cond_acquires(true, lo=
ck);
  extern void do_raw_write_unlock(rwlock_t *lock) __releases(lock);
 #else
-# define do_raw_read_lock(rwlock)	do {__acquire_shared(lock); arch_read_=
lock(&(rwlock)->raw_lock); } while (0)
+# define do_raw_read_lock(rwlock)	do {__acquire_shared(rwlock); arch_rea=
d_lock(&(rwlock)->raw_lock); } while (0)
 static inline int do_raw_read_trylock(rwlock_t *rwlock)
 	__cond_acquires_shared(true, rwlock)
 	__no_context_analysis
 {
 	return arch_read_trylock(&(rwlock)->raw_lock);
 }
-# define do_raw_read_unlock(rwlock)	do {arch_read_unlock(&(rwlock)->raw_=
lock); __release_shared(lock); } while (0)
-# define do_raw_write_lock(rwlock)	do {__acquire(lock); arch_write_lock(=
&(rwlock)->raw_lock); } while (0)
+# define do_raw_read_unlock(rwlock)	do {arch_read_unlock(&(rwlock)->raw_=
lock); __release_shared(rwlock); } while (0)
+# define do_raw_write_lock(rwlock)	do {__acquire(rwlock); arch_write_loc=
k(&(rwlock)->raw_lock); } while (0)
 static inline int do_raw_write_trylock(rwlock_t *rwlock)
 	__cond_acquires(true, rwlock)
 	__no_context_analysis
 {
 	return arch_write_trylock(&(rwlock)->raw_lock);
 }
-# define do_raw_write_unlock(rwlock)	do {arch_write_unlock(&(rwlock)->ra=
w_lock); __release(lock); } while (0)
+# define do_raw_write_unlock(rwlock)	do {arch_write_unlock(&(rwlock)->ra=
w_lock); __release(rwlock); } while (0)
 #endif
=20
 /*
