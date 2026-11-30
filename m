Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072823;
	b=V1un0fqfEd3xUI0jZV2FuJ4xU/s8PQBmK1kJF0g22nHYsYjlP6TDq0wVcDsN9fRW2UUU
	 R0zH3Wk02ohYmXVYPDPgA7KDY2DQrD92AIc0R5L6jmcNnfuDWlsZZ6YwheNFo6UIZUh21
	 WQyIoo5KVjA0WwobtUPwe3Vk9lRtaFYbPGx6R0NcdIbz32uBLhmQD2Pmd8lq4WTOtw6ML
	 HDJfe2QZRXTQ3JNWPoArtWYjBoewD8z22INmkuJgHqDcF7bSYy6CXHcMTodyQYG9QsQZG
	 85c/5UfTTwP+dYLIttSP/HiL484NgVC/mAzT92aGBssxrKzqyvBKLDPL2wlGDKOxy8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072823;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=yREhkqI2E6eDG5WTDxixDoS8r5X81v4WCHofEhOm3bA=;
	b=t13T+JNt8co+o+edgXFfiLaQKBfzuwtuD8e8talQjdKrOqalNFAEZCgiD1kx3BHoYXzp
	 Z2+/uL4vu+p3Pfl9a/e8zoBzC0yyyvETMQR/mNINuGX/aFRSX/KD/H24sAMAnhQ/sIBTP
	 aenJsGdT2ysOt8mQO1uqOq5DoK1YVsxeOx5fZaf/7Oun9Z6pOwqCE5cuhiYP5TllAV85E
	 m1kbfD64qy7m6dmEcb4IduT0d/vY6aQt0ICmGceH/hPIg2RGbQb0ss34jet8O5NfTZrkD
	 bq69SxDIyKzhkHMkpMa89zlFWXbpltx3Xs5kqW7BOCZr0ssxUU0Dbs+ruX2TqwjSSUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ck01i49q;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=HH8GHytF;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C73606A31A;
	Mon, 30 Nov 2026 21:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14C73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ck01i49q;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=HH8GHytF
Date: Mon, 30 Nov 2026 21:06:55 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796072821;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yREhkqI2E6eDG5WTDxixDoS8r5X81v4WCHofEhOm3bA=;
	b=ck01i49qlO+eFu2VxZEzZWKOlAuR5WbOOqd1IfmYssvOjQbGxS7dxgXFLF0jRELx7qjGYY
	d1jdW4R/XWes5tzeywTtPhioB2AjR5XPkqOSx4by3qBRgG90oePjDZADtEGwuqaDpuaOLW
	ZLH2fnY4WVUitXfgveI9YBLY5VSd3t+d6MEo6nG5r11sEn+yOlXXk5fdhdBWq6PfueYhro
	6DC23+fNp7G7zpTA/zZV21/oE7M5nCx4+UR0paVzpl1/Pm1e2LzgFFeQVwuOgTretXCgHg
	MEuSMIhlEeNf5VzwyzGKyh33wlVjqAXoIpHpvGazpvtHjDsNTTbBuBruYI95nw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796072821;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yREhkqI2E6eDG5WTDxixDoS8r5X81v4WCHofEhOm3bA=;
	b=HH8GHytFu4o14ivyf0haGY26Fu0jLCGMy2bLrkPa0G8y/RFsWTn3o8324EESSi7XkIjcgG
	YE0mcHLk/UA7zWCQ==
From: tip-bot2 for =?utf-8?q?R=C3=A9nich_Bon_=C4=86iri=C4=87?=
 <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: locking/futex] selftests/futex: Skip futex_requeue_pi on
 unprivileged thread creation
Cc: renich@evalinux.com, Thomas Gleixner <tglx@kernel.org>,
 andrealmeid@igalia.com, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261104150546.1041422-1-renich@evalinux.com>
References: <20261104150546.1041422-1-renich@evalinux.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179607281591.1190409.285521746657421792.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the locking/futex branch of tip:

Commit-ID:     61c909cfdc2b3a3da6b5e6ab1b2fb65b292b9087
Gitweb:        https://git.kernel.org/tip/61c909cfdc2b3a3da6b5e6ab1b2fb65b292=
b9087
Author:        R=C3=A9nich Bon =C4=86iri=C4=87 <renich@evalinux.com>
AuthorDate:    Wed, 04 Nov 2026 09:05:46 -06:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 30 Nov 2026 22:03:34 +01:00

selftests/futex: Skip futex_requeue_pi on unprivileged thread creation

The futex_requeue_pi and futex_requeue_pi_signal_restart selftests
create threads with the SCHED_FIFO real-time scheduling policy to
exercise Priority Inheritance futex requeue operations.

When executed without root privileges or in environments lacking the
CAP_SYS_NICE capability, pthread_create() fails with EPERM. Currently,
create_rt_thread() asserts that ret =3D=3D 0, causing all 24 parameterized
variants in futex_requeue_pi and futex_requeue_pi_signal_restart to fail
unconditionally. Missing execution permissions should be reported as
a skip rather than a hard test failure.

Handle EPERM from pthread_create() in create_rt_thread() by invoking
SKIP() and returning -EPERM. Update callers to check the return value
and exit early so the test harness records the test as skipped.
Privileged test execution with CAP_SYS_NICE or root remains unaffected
and continues to run all test assertions.

Fixes: b7d837c2d49e ("selftests/futex: Migrate futex_requeue_pi to harness")
Fixes: 7fe733f11215 ("selftests/futex: Migrate futex_requeue_pi_signal_restar=
t to harness")
Signed-off-by: R=C3=A9nich Bon =C4=86iri=C4=87 <renich@evalinux.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Andr=C3=A9 Almeida <andrealmeid@igalia.com>
Link: https://patch.msgid.link/20261104150546.1041422-1-renich@evalinux.com
---
 tools/testing/selftests/futex/functional/futex_requeue_pi.c                |=
 17 ++++++++++++-----
 tools/testing/selftests/futex/functional/futex_requeue_pi_signal_restart.c |=
  7 ++++++-
 2 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/futex/functional/futex_requeue_pi.c b/to=
ols/testing/selftests/futex/functional/futex_requeue_pi.c
index 2530e69..4bc721e 100644
--- a/tools/testing/selftests/futex/functional/futex_requeue_pi.c
+++ b/tools/testing/selftests/futex/functional/futex_requeue_pi.c
@@ -143,6 +143,10 @@ int create_rt_thread(struct __test_metadata *_metadata, =
pthread_t *pth, void*(*f
 		TH_LOG("pthread_attr_setschedparam failed");
=20
 	ret =3D pthread_create(pth, &attr, func, arg);
+	if (ret =3D=3D EPERM) {
+		SKIP(return -EPERM,
+		     "pthread_create failed with EPERM, need CAP_SYS_NICE for SCHED_FIFO");
+	}
 	ASSERT_EQ(ret, 0)
 		TH_LOG("pthread_create failed");
=20
@@ -358,8 +362,9 @@ TEST_F(args, futex_requeue_pi)
=20
 	if (third_party_owner) {
 		blocker_arg._metadata =3D _metadata;
-		create_rt_thread(_metadata, &blocker, third_party_blocker,
-				 (void *)&blocker_arg, SCHED_FIFO, 1);
+		if (create_rt_thread(_metadata, &blocker, third_party_blocker,
+				     (void *)&blocker_arg, SCHED_FIFO, 1))
+			return;
 	}
=20
 	atomic_set(&waiters_woken, 0);
@@ -368,12 +373,14 @@ TEST_F(args, futex_requeue_pi)
 		args[i].id =3D i;
 		args[i].timeout =3D tsp;
 		TH_LOG("Starting thread %d", i);
-		create_rt_thread(_metadata, &waiter[i], waiterfn, (void *)&args[i],
-				 SCHED_FIFO, 1);
+		if (create_rt_thread(_metadata, &waiter[i], waiterfn, (void *)&args[i],
+				     SCHED_FIFO, 1))
+			return;
 	}
 	waker_arg._metadata =3D _metadata;
 	waker_arg.lock =3D lock;
-	create_rt_thread(_metadata, &waker, wakerfn, (void *)&waker_arg, SCHED_FIFO=
, 1);
+	if (create_rt_thread(_metadata, &waker, wakerfn, (void *)&waker_arg, SCHED_=
FIFO, 1))
+		return;
=20
 	/* Wait for threads to finish */
 	/* Store the first error or failure encountered in waiter_ret */
diff --git a/tools/testing/selftests/futex/functional/futex_requeue_pi_signal=
_restart.c b/tools/testing/selftests/futex/functional/futex_requeue_pi_signal=
_restart.c
index 4933612..69de807 100644
--- a/tools/testing/selftests/futex/functional/futex_requeue_pi_signal_restar=
t.c
+++ b/tools/testing/selftests/futex/functional/futex_requeue_pi_signal_restar=
t.c
@@ -61,6 +61,10 @@ int create_rt_thread(struct __test_metadata *_metadata, pt=
hread_t *pth, void*(*f
 		TH_LOG("pthread_attr_setschedparam failed");
=20
 	ret =3D pthread_create(pth, &attr, func, arg);
+	if (ret =3D=3D EPERM) {
+		SKIP(return -EPERM,
+		     "pthread_create failed with EPERM, need CAP_SYS_NICE for SCHED_FIFO");
+	}
 	ASSERT_EQ(ret, 0)
 		TH_LOG("pthread_create failed");
=20
@@ -111,7 +115,8 @@ TEST(futex_requeue_pi_signal_restart)
=20
 	TH_LOG("m1:f2: %x", f2);
 	TH_LOG("Creating waiter");
-	create_rt_thread(_metadata, &waiter, waiterfn, _metadata, SCHED_FIFO, 1);
+	if (create_rt_thread(_metadata, &waiter, waiterfn, _metadata, SCHED_FIFO, 1=
))
+		return;
=20
 	TH_LOG("Calling FUTEX_LOCK_PI on f2=3D%x @ %p", f2, &f2);
 	TH_LOG("m2:f2: %x", f2);
