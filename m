Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583601;
	b=k7rVDfDRg+fAku0tfUCMb/79jy8z2AADgOcup1hSJz0ADIYb4rDer2gpdrjhil72Z3cN
	 B3DcMdQRrwy1wYaFnGfXGCYKTJwS71pGoLYe5qxQf32fxuE5iVR4F3HXLLm9CgSWUaZvd
	 VzdN+HCd2/zRJD55/iiWlzio2WGf/QniGhqHiFui1ZNJMd5Ew/DOsMMPjnbsZW63mkO/u
	 WECvq3zOuFtUwt8qBjjCE+hT0i9L0WYcCXSpYyMI6nmb4E+Q/1MSbNz4TupQgnQlOlBPH
	 2v2QR6eyk1uivnI8ytm0BGRjgY6la8vYRMao6W6VA5m3yZPGWvsdkPCWJnbzYgDSPNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583601;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=JpmHEXBHiqrDZaFWXUkKMlGVvFmUYsxxJOcsRCnHZhc=;
	b=vxKXOwo0s9ibo5PqCfOBbx6cfisABzdPkW8+uYhHv+RkQS4NewPmeRZwjPEdeA7G6cc0
	 2+u9cV1nvGSb8n27reaxJl0jBGPxx1+Wfh1K1vsDTYa2UFEXQ/iChy3i/cm68ymoC+mOB
	 0P2AESIF7Nv5mCPy7qE2tY2zamQ945H4kwJQGa9PN323ughsYb/WrpIEt+nQNzQ4r+GUv
	 4JkNfvihVF7D+QpHNHrVBa5gHfpRD3L3vA33K0ZjKENhoMqNaX3dnBB16g7RojsN7fJwg
	 YD8Xuw57+5VWJPKb2i8VNEVt+CbjmbeaP5yOmpVMp8Td14n7eyZvVhS3Hxi67wzs8MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NxGuRP4R;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZQdjbW8H;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B948860A2622;
	Sun,  6 Dec 2026 19:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B948860A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NxGuRP4R;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZQdjbW8H
Date: Sun, 06 Dec 2026 18:59:57 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796583599;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JpmHEXBHiqrDZaFWXUkKMlGVvFmUYsxxJOcsRCnHZhc=;
	b=NxGuRP4RhOlacn9gAYS+hIkvdPhSDFgWVWkTqebBpoCOJ7WVYeri5JHyvKzqlfP1Wat5t9
	Vy7+z7oW3X3a7kUP6byg2uvbzGb/kAc0XyHw5OFItanO7CkaCE5lqKLcPxCiC8rKWmLoEg
	6KOqM1e9xq/H1NLdipLtgHUtEvWn1eh5AAAKqEUgUr7vOJAx3oJuuAWvYW7WtrKvO3C+Ok
	DBjbXK2mw4J+kJ6FbEZTJes4MYuzjLdWNBdY7GE1U9Nt3kW4vZmDMSUQMRV4AMAknZthKs
	/uBbnmj3IeapEUUAimTbQqzaeGl/mFvQGlVjruOqAtd2GSJcyfB8mT2SDTIoJw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796583599;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JpmHEXBHiqrDZaFWXUkKMlGVvFmUYsxxJOcsRCnHZhc=;
	b=ZQdjbW8H36+D6R9WEboQ+RRetAfDaJOKtdUyDjj0PNKK2jrTd63oIbh3BuFGg+7yu4Wo04
	Pno64vuoffvy50Cg==
From: "tip-bot2 for Chris Down" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/core] selftests: timers: Add a test for CLOCK_TAI timerfds
Cc: Chris Down <chris@chrisdown.name>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3Cbf93ffe454e1992c583e0c5823688f7ed0f80304=2E1795855?=
 =?utf-8?q?037=2Egit=2Echris=40chrisdown=2Ename=3E?=
References: =?utf-8?q?=3Cbf93ffe454e1992c583e0c5823688f7ed0f80304=2E17958550?=
 =?utf-8?q?37=2Egit=2Echris=40chrisdown=2Ename=3E?=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179658359732.2286038.13650274868614139303.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     babcb5cb4754bdb86f990ff0b47f301d58feb4b5
Gitweb:        https://git.kernel.org/tip/babcb5cb4754bdb86f990ff0b47f301d58f=
eb4b5
Author:        Chris Down <chris@chrisdown.name>
AuthorDate:    Sat, 28 Nov 2026 01:37:02 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:28:33 +01:00

selftests: timers: Add a test for CLOCK_TAI timerfds

Add timerfd-tai. It checks that an absolute CLOCK_TAI timer expires once
CLOCK_TAI reaches its expiry time, and what setting the clock does to
timers which were armed with TFD_TIMER_CANCEL_ON_SET:

 - A step of CLOCK_REALTIME has to cancel CLOCK_REALTIME and CLOCK_TAI
   timers.
 - A change of the TAI offset has to cancel CLOCK_TAI timers only.
 - Injecting an offset of zero has to cancel neither.

The test steps CLOCK_REALTIME by a second and changes the TAI offset by
one. It puts both back afterwards, but that still makes it a destructive
test. It is skipped where timerfd_create() rejects CLOCK_TAI.

Signed-off-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/bf93ffe454e1992c583e0c5823688f7ed0f80304.17958=
55037.git.chris@chrisdown.name
---
 tools/testing/selftests/timers/.gitignore    |   1 +-
 tools/testing/selftests/timers/Makefile      |   2 +-
 tools/testing/selftests/timers/timerfd-tai.c | 183 ++++++++++++++++++-
 3 files changed, 185 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/timers/timerfd-tai.c

diff --git a/tools/testing/selftests/timers/.gitignore b/tools/testing/selfte=
sts/timers/.gitignore
index bb5326f..ef56c8b 100644
--- a/tools/testing/selftests/timers/.gitignore
+++ b/tools/testing/selftests/timers/.gitignore
@@ -20,3 +20,4 @@ valid-adjtimex
 adjtick
 set-tz
 freq-step
+timerfd-tai
diff --git a/tools/testing/selftests/timers/Makefile b/tools/testing/selftest=
s/timers/Makefile
index 0e73a16..7a97806 100644
--- a/tools/testing/selftests/timers/Makefile
+++ b/tools/testing/selftests/timers/Makefile
@@ -9,7 +9,7 @@ TEST_GEN_PROGS =3D posix_timers nanosleep nsleep-lat set-time=
r-lat mqueue-lat \
=20
 DESTRUCTIVE_TESTS =3D alarmtimer-suspend valid-adjtimex adjtick change_skew \
 		      skew_consistency clocksource-switch freq-step leap-a-day \
-		      leapcrash set-tai set-2038 set-tz
+		      leapcrash set-tai set-2038 set-tz timerfd-tai
=20
 TEST_GEN_PROGS_EXTENDED =3D $(DESTRUCTIVE_TESTS)
=20
diff --git a/tools/testing/selftests/timers/timerfd-tai.c b/tools/testing/sel=
ftests/timers/timerfd-tai.c
new file mode 100644
index 0000000..803937d
--- /dev/null
+++ b/tools/testing/selftests/timers/timerfd-tai.c
@@ -0,0 +1,183 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Tests for timerfd timers on CLOCK_TAI.
+ *
+ * The TFD_TIMER_CANCEL_ON_SET tests run on CLOCK_REALTIME too, because a
+ * change of the TAI offset has to cancel the timers on one clock but not on
+ * the other. They step CLOCK_REALTIME and change the TAI offset, and put bo=
th
+ * back afterwards.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <poll.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <time.h>
+#include <unistd.h>
+#include <sys/timerfd.h>
+#include <sys/timex.h>
+
+#include "clock-helpers.h"
+#include "kselftest.h"
+
+static int tai_offset;
+
+static void set_tai_offset(int offset)
+{
+	struct timex tx =3D { .modes =3D ADJ_TAI, .constant =3D offset };
+
+	if (adjtimex(&tx) < 0)
+		ksft_exit_fail_perror("adjtimex(ADJ_TAI)");
+}
+
+static void step_realtime(int sec)
+{
+	struct timex tx =3D { .modes =3D ADJ_SETOFFSET, .time.tv_sec =3D sec };
+
+	if (adjtimex(&tx) < 0)
+		ksft_exit_fail_perror("adjtimex(ADJ_SETOFFSET)");
+}
+
+static long long timespec_to_ns(const struct timespec *ts)
+{
+	return ts->tv_sec * NSEC_PER_SEC + ts->tv_nsec;
+}
+
+static void check_expiry(void)
+{
+	struct pollfd pfd =3D { .events =3D POLLIN };
+	struct itimerspec its =3D {};
+	struct timespec now;
+	uint64_t ticks;
+	bool pass;
+
+	pfd.fd =3D timerfd_create(CLOCK_TAI, 0);
+	if (pfd.fd < 0)
+		ksft_exit_fail_perror("timerfd_create()");
+
+	if (clock_gettime(CLOCK_TAI, &its.it_value))
+		ksft_exit_fail_perror("clock_gettime()");
+	its.it_value.tv_sec++;
+
+	if (timerfd_settime(pfd.fd, TFD_TIMER_ABSTIME, &its, NULL))
+		ksft_exit_fail_perror("timerfd_settime()");
+
+	pass =3D poll(&pfd, 1, 5 * MSEC_PER_SEC) =3D=3D 1 &&
+	       read(pfd.fd, &ticks, sizeof(ticks)) =3D=3D sizeof(ticks) && ticks =
=3D=3D 1;
+
+	if (clock_gettime(CLOCK_TAI, &now))
+		ksft_exit_fail_perror("clock_gettime()");
+	pass &=3D timespec_to_ns(&now) >=3D timespec_to_ns(&its.it_value);
+
+	close(pfd.fd);
+	ksft_test_result(pass, "%s %s\n", __func__, clock_name(CLOCK_TAI));
+}
+
+/* Arm a timer which is too far away to expire while the test runs */
+static int arm_timer(clockid_t clockid)
+{
+	struct itimerspec its =3D {};
+	int fd;
+
+	fd =3D timerfd_create(clockid, TFD_NONBLOCK);
+	if (fd < 0)
+		ksft_exit_fail_perror("timerfd_create()");
+
+	if (clock_gettime(clockid, &its.it_value))
+		ksft_exit_fail_perror("clock_gettime()");
+	its.it_value.tv_sec +=3D 3600;
+
+	if (timerfd_settime(fd, TFD_TIMER_ABSTIME | TFD_TIMER_CANCEL_ON_SET, &its, =
NULL))
+		ksft_exit_fail_perror("timerfd_settime()");
+
+	return fd;
+}
+
+/*
+ * A cancelled timer is readable and the read fails with ECANCELED. One which
+ * was left alone is not readable.
+ */
+static bool check_timer(int fd, bool cancelled)
+{
+	struct pollfd pfd =3D { .fd =3D fd, .events =3D POLLIN };
+	bool readable =3D poll(&pfd, 1, 0) =3D=3D 1;
+	uint64_t ticks;
+
+	if (readable !=3D cancelled)
+		return false;
+
+	if (read(fd, &ticks, sizeof(ticks)) >=3D 0)
+		return false;
+
+	return errno =3D=3D (cancelled ? ECANCELED : EAGAIN);
+}
+
+static void check_clock_step(clockid_t clockid)
+{
+	int fd =3D arm_timer(clockid);
+	bool pass;
+
+	/* CLOCK_TAI is stepped along with CLOCK_REALTIME */
+	step_realtime(1);
+	pass =3D check_timer(fd, true);
+	step_realtime(-1);
+	pass &=3D check_timer(fd, true);
+
+	/* Injecting no offset counts as setting the clock, but it moves nothing */
+	step_realtime(0);
+	pass &=3D check_timer(fd, false);
+
+	close(fd);
+	ksft_test_result(pass, "%s %s\n", __func__, clock_name(clockid));
+}
+
+static void check_tai_offset(clockid_t clockid)
+{
+	/* The TAI offset only moves CLOCK_TAI */
+	bool cancelled =3D clockid =3D=3D CLOCK_TAI;
+	int fd =3D arm_timer(clockid);
+	bool pass;
+
+	set_tai_offset(tai_offset + 1);
+	pass =3D check_timer(fd, cancelled);
+	set_tai_offset(tai_offset);
+	pass &=3D check_timer(fd, cancelled);
+
+	close(fd);
+	ksft_test_result(pass, "%s %s\n", __func__, clock_name(clockid));
+}
+
+int main(void)
+{
+	struct timex tx =3D {};
+	int fd;
+
+	ksft_print_header();
+
+	fd =3D timerfd_create(CLOCK_TAI, 0);
+	if (fd < 0 && errno =3D=3D EINVAL)
+		ksft_exit_skip("timerfd does not support CLOCK_TAI\n");
+	if (fd < 0)
+		ksft_exit_fail_perror("timerfd_create()");
+	close(fd);
+
+	if (adjtimex(&tx) < 0)
+		ksft_exit_fail_perror("adjtimex()");
+	tai_offset =3D tx.tai;
+
+	/* Setting the TAI offset to what it already is only checks permissions */
+	tx.modes =3D ADJ_TAI;
+	tx.constant =3D tai_offset;
+	if (adjtimex(&tx) < 0 && errno =3D=3D EPERM)
+		ksft_exit_skip("Changing the clocks needs CAP_SYS_TIME\n");
+
+	ksft_set_plan(5);
+
+	check_expiry();
+	check_clock_step(CLOCK_REALTIME);
+	check_clock_step(CLOCK_TAI);
+	check_tai_offset(CLOCK_REALTIME);
+	check_tai_offset(CLOCK_TAI);
+
+	ksft_finished();
+}
