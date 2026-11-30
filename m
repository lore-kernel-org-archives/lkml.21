Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051530;
	b=gfJuEL2vZ9261P528xFmyQP5rjcZbo8RS3Mwiquh36/I181o32zOAvWwHwIT2kT03F7K
	 Ahk2cu9XlEeo3j3N+fxbbmpLOIFtqk0U6srIwgwi6q56bfwrVRbu7ufQX3swNK94Kac+g
	 SPm/Im/CsslVhG8zcPaocX9932VWUGnC41RobNKLujLEXt1uVLyeBBMfa62edV/tqL98A
	 uLw8L8gagdDz2ddvMqVXI4IH2YizkpXoS6k1x/YTE42aqmFM5rhMkiIHB97lgo3jQ+KuR
	 3GTgaTYrVOkEHfOnBkDU5G97eqPTTIV67VcpQYDn+yHSCe3qatsrFQb1xpvBg+Ppw3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051530;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=WtkVrhs4R6oUpXDvDN0HNgoYR1ZvFU/AEZqfUM5RRic=;
	b=aAUfULTnsxQOWZkT5OkamGwglWv3yC/VRdyAnTGgLO8PpVwOXWfBpVBPqvPeu4sc6mdS
	 RBWYqt1a5xeNghiYZhdsFKo7VfUMz3YqZbqBdf8is+UXb+gp2J8I/2RMeBGPIoZWJg5iK
	 VAq/oQ9w0sYW9wbIjxWVZHCYXORz0OsZG2Z3oW09c1vu8AdCB1GNMgQ5Cb2XvhdYwPfc5
	 vU+5Ve6fywbXCDx750o60YQQjFozpehuZsdAgfRzqhLBK4bkhXtIehv8WJy7bC3hPDzv1
	 4RUzUdsvuxvONSfU3PG2Vb1K+gJat6BMaAB81cRwalBB+CQuJqwSfwxDyXxgYG4gQIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bCvdyW33;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=yERPxbbT;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293E8606A320;
	Mon, 30 Nov 2026 15:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 293E8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bCvdyW33;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=yERPxbbT
Date: Mon, 30 Nov 2026 15:12:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796051528;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WtkVrhs4R6oUpXDvDN0HNgoYR1ZvFU/AEZqfUM5RRic=;
	b=bCvdyW338h5CPfvt5FtnubO47Xxrh4620aPEz/cm7GCdQeZ2Rkgqv3MDPIoN81tui1NeXo
	si9wYbCHzAjIvE+j1UugpPgiqEWKhsvfi9rJxB7e+hGCCrDyWpkDofIoEVIbTGbDbMBLmK
	aA1A3tse+aLv9qD6kSSxNH/jx1AkwbGx0sCqBLi1JFPF0MleJUnERoi7NE6McYCcu7U9rH
	h2emWjNTpU/KPBA0h3CI91ZYX33Erg47XHaxITcxS3/m61Vr+nblF9A2ShsuMDf7p/6AVv
	2s8LC/3JfTuW5N5VUb/RlWhG0VifKO9Us0okQJX+66JUDZFdflVvuZTSaAmZrA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796051528;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WtkVrhs4R6oUpXDvDN0HNgoYR1ZvFU/AEZqfUM5RRic=;
	b=yERPxbbTKQVgdkrYsIDBJFyMUu+BAMQ2K6v4ZsXh6Ol2gpe6vf2REc/N6CzixXT0LzCbEr
	k2mF4/6S9IycP2AQ==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh_=28Schneider_Electric=29?=
 <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] rtc: test: Remove test_rtc_lib.c
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 Cassio Neri <cassio.neri@gmail.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130-time-time64-to-tm-v3-4-f68748ad4118@linutronix.de>
References: <20261130-time-time64-to-tm-v3-4-f68748ad4118@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179605152621.1190409.17334813964600271371.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     f21571ed8908094d4d1c15271487475e02864496
Gitweb:        https://git.kernel.org/tip/f21571ed8908094d4d1c15271487475e028=
64496
Author:        Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
AuthorDate:    Mon, 30 Nov 2026 15:20:50 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 30 Nov 2026 16:08:42 +01:00

rtc: test: Remove test_rtc_lib.c

Now that rtc_time64_to_tm() is only a thin wrapper around time64_to_tm()
the dedicated test is not necessary anymore. time64_to_tm() is already
tested with a similar test in kernel/time/time_test.c

Remove it.

Signed-off-by: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Cassio Neri <cassio.neri@gmail.com>
Link: https://patch.msgid.link/20261130-time-time64-to-tm-v3-4-f68748ad4118@l=
inutronix.de
---
 drivers/rtc/Kconfig        |   9 +---
 drivers/rtc/Makefile       |   2 +-
 drivers/rtc/test_rtc_lib.c | 106 +------------------------------------
 3 files changed, 117 deletions(-)
 delete mode 100644 drivers/rtc/test_rtc_lib.c

diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
index 73ec923..3fd586a 100644
--- a/drivers/rtc/Kconfig
+++ b/drivers/rtc/Kconfig
@@ -96,15 +96,6 @@ config RTC_DEBUG
 	  Say yes here to enable debugging support in the RTC framework
 	  and individual RTC drivers.
=20
-config RTC_LIB_KUNIT_TEST
-	tristate "KUnit test for RTC lib functions" if !KUNIT_ALL_TESTS
-	depends on KUNIT
-	default KUNIT_ALL_TESTS
-	help
-	  Enable this option to test RTC library functions.
-
-	  If unsure, say N.
-
 config RTC_NVMEM
 	bool "RTC non volatile storage support"
 	select NVMEM
diff --git a/drivers/rtc/Makefile b/drivers/rtc/Makefile
index 46f1a0f..51e2ca2 100644
--- a/drivers/rtc/Makefile
+++ b/drivers/rtc/Makefile
@@ -15,8 +15,6 @@ rtc-core-$(CONFIG_RTC_INTF_DEV)		+=3D dev.o
 rtc-core-$(CONFIG_RTC_INTF_PROC)	+=3D proc.o
 rtc-core-$(CONFIG_RTC_INTF_SYSFS)	+=3D sysfs.o
=20
-obj-$(CONFIG_RTC_LIB_KUNIT_TEST)	+=3D test_rtc_lib.o
-
 # Keep the list ordered.
=20
 obj-$(CONFIG_RTC_DRV_88PM80X)	+=3D rtc-88pm80x.o
diff --git a/drivers/rtc/test_rtc_lib.c b/drivers/rtc/test_rtc_lib.c
deleted file mode 100644
index 0eebad1..0000000
--- a/drivers/rtc/test_rtc_lib.c
+++ /dev/null
@@ -1,106 +0,0 @@
-// SPDX-License-Identifier: LGPL-2.1+
-
-#include <kunit/test.h>
-#include <linux/rtc.h>
-
-/*
- * Advance a date by one day.
- */
-static void advance_date(int *year, int *month, int *mday, int *yday, int *w=
day)
-{
-	*wday =3D (*wday + 1) % 7;
-
-	if (*mday !=3D rtc_month_days(*month - 1, *year)) {
-		++*mday;
-		++*yday;
-		return;
-	}
-
-	*mday =3D 1;
-	if (*month !=3D 12) {
-		++*month;
-		++*yday;
-		return;
-	}
-
-	*month =3D 1;
-	*yday  =3D 1;
-	++*year;
-}
-
-/*
- * Check every day in specified number of years interval starting on 1970-01=
-01
- * against the expected result.
- */
-static void rtc_time64_to_tm_test_date_range(struct kunit *test, int years)
-{
-	/*
-	 * years	=3D (years / 400) * 400 years
-	 *		=3D (years / 400) * 146097 days
-	 *		=3D (years / 400) * 146097 * 86400 seconds
-	 */
-	time64_t total_secs =3D ((time64_t)years) / 400 * 146097 * 86400;
-
-	int year	=3D 1900;
-	int month	=3D 1;
-	int mday	=3D 1;
-	int yday	=3D 1;
-	int wday	=3D 1; /* Jan 1st 1900 was a Monday */
-
-	struct rtc_time result;
-	time64_t secs;
-	const time64_t sec_offset =3D RTC_TIMESTAMP_BEGIN_1900 + ((1 * 60) + 2) * 6=
0 + 3;
-
-	for (secs =3D 0; secs <=3D total_secs; secs +=3D 86400) {
-
-		rtc_time64_to_tm(secs + sec_offset, &result);
-
-		#define FAIL_MSG "%d/%02d/%02d (%2d, %d) : %lld", \
-			year, month, mday, yday, wday, secs + sec_offset
-
-		KUNIT_ASSERT_EQ_MSG(test, year - 1900, result.tm_year, FAIL_MSG);
-		KUNIT_ASSERT_EQ_MSG(test, month - 1, result.tm_mon, FAIL_MSG);
-		KUNIT_ASSERT_EQ_MSG(test, mday, result.tm_mday, FAIL_MSG);
-		KUNIT_ASSERT_EQ_MSG(test, yday, result.tm_yday, FAIL_MSG);
-		KUNIT_ASSERT_EQ_MSG(test, 1, result.tm_hour, FAIL_MSG);
-		KUNIT_ASSERT_EQ_MSG(test, 2, result.tm_min, FAIL_MSG);
-		KUNIT_ASSERT_EQ_MSG(test, 3, result.tm_sec, FAIL_MSG);
-		KUNIT_ASSERT_EQ_MSG(test, wday, result.tm_wday, FAIL_MSG);
-
-		advance_date(&year, &month, &mday, &yday, &wday);
-	}
-}
-
-/*
- * Checks every day in a 160000 years interval starting on 1900-01-01
- * against the expected result.
- */
-static void rtc_time64_to_tm_test_date_range_160000(struct kunit *test)
-{
-	rtc_time64_to_tm_test_date_range(test, 160000);
-}
-
-/*
- * Checks every day in a 1000 years interval starting on 1900-01-01
- * against the expected result.
- */
-static void rtc_time64_to_tm_test_date_range_1000(struct kunit *test)
-{
-	rtc_time64_to_tm_test_date_range(test, 1000);
-}
-
-static struct kunit_case rtc_lib_test_cases[] =3D {
-	KUNIT_CASE(rtc_time64_to_tm_test_date_range_1000),
-	KUNIT_CASE_SLOW(rtc_time64_to_tm_test_date_range_160000),
-	{}
-};
-
-static struct kunit_suite rtc_lib_test_suite =3D {
-	.name =3D "rtc_lib_test_cases",
-	.test_cases =3D rtc_lib_test_cases,
-};
-
-kunit_test_suite(rtc_lib_test_suite);
-
-MODULE_DESCRIPTION("KUnit test for RTC lib functions");
-MODULE_LICENSE("GPL");
