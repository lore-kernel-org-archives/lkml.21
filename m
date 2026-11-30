Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051531;
	b=h5t879VRwRSFUfWpt1naQ6JK664ImGSvfQFnk7q1M57sqxIyzxjjqjSXlx520KjRi52M
	 4ryT3iYMk0eN8stkgZ3cnsM6kHE5fjj31kUmM6PGOKDpL047dhgfo/y6PVKCMNHcMXUL7
	 AHwBceCVSDTC9a7Swg56/1cHQYRFQJVcPNE3Km1SqbCePfjf77UQ0GUfP+PZ92llwWZsO
	 xdB71mk4jLpyNDbzgFAVDCRcBjUCC5P48Ix8jtJjKkJV2jwq6iEIsL9E5f15Yx43OmEo6
	 41naVxezCXkq0T78hRb8i2NqK/5pvgGxIqrYqfXHQeGRl8QQFPZY3cLPkPzQVmZ29UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051531;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=zrCJy6sXMTlNVY4ITh0xIKhJdQncyrkyub/1DZe/i7s=;
	b=baUP3mI4m347A9/9Tq5sOes7Z/GA42+GypJ4JN/mUGRj/Muu0QM5E/PvOuk3rCP8WUPt
	 Vc9qZqTYQm7JWEurB6uZEkumBYmahw//09ZZR6VOPBY/OVDna1KnbJ1Xb+zsCuyIBana5
	 62cKffuDE6rpCGNtV0EN35vGkxpwdiyHDDu2gMBqapcjO26xVenzgGR+BRkuGZtw00fiu
	 eQAkbs6IV0baPhWl+ixK1Idap2E9bQ74BUiZIdP8PExA77AKCnZFAbsJ0owB21K+Ks/uF
	 LEVhHnKghnrQz9WJuggIgGlWQV7w8amCaXpYlF04+c/kVe6peyoikkhc5siSW/a8zmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UZfvxmEl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=AB+5tIcO;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D681D606A327;
	Mon, 30 Nov 2026 15:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D681D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UZfvxmEl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=AB+5tIcO
Date: Mon, 30 Nov 2026 15:12:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796051529;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zrCJy6sXMTlNVY4ITh0xIKhJdQncyrkyub/1DZe/i7s=;
	b=UZfvxmElu/zwwd66WMeHstzpR1doPlMb4dzVhRAJJXu9KCkr9sPU7ErIdXY3u3W7lEaExk
	0ijC+UteF3DdJ7edrhePY1yiDZVu8CRBe9HXKweEpFO18ZFfCzqHyo1hie/mjyHZYP4v26
	4BwW/V4SdarGr/32JKtzz3gtQunML/TZj/lyGyvyOe+ov9IUndqueU0w4dmXArVnQwawL4
	M/GYG8iYd/Zxf0QyNITxMmweNNOWchXNI6RoefEtFYHqDjubvJ8UB6F2wKbyOzezLRbWPf
	GheY0Qrvt67+8nqrto8VksuFDtssqOlUtkwHKoO0F2iX0/rsXjde3t5WcaGYmw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796051529;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zrCJy6sXMTlNVY4ITh0xIKhJdQncyrkyub/1DZe/i7s=;
	b=AB+5tIcOl1DVYQR7sW6Nf05oS3bh8kMgMMcv/xFhGAeh9XvaEjLiNADoOfLVIpqZo9KmwV
	k/M+o1U9cpHJIzBA==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh_=28Schneider_Electric=29?=
 <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] rtc: lib: Implement rtc_time64_to_tm() in terms of
 time64_to_tm()
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 Cassio Neri <cassio.neri@gmail.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130-time-time64-to-tm-v3-3-f68748ad4118@linutronix.de>
References: <20261130-time-time64-to-tm-v3-3-f68748ad4118@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179605152784.1190409.2689286891011542161.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     affaf41953d377c969e70cb35f48a18ec3e2e2a6
Gitweb:        https://git.kernel.org/tip/affaf41953d377c969e70cb35f48a18ec3e=
2e2a6
Author:        Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
AuthorDate:    Mon, 30 Nov 2026 15:20:49 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 30 Nov 2026 16:08:42 +01:00

rtc: lib: Implement rtc_time64_to_tm() in terms of time64_to_tm()

The core timekeeping code already provides a function to convert seconds
since the epoch to a 'struct tm'. This can be reused for a the
'struct rtc_time' conversion.

time64_to_tm() can handle a larger range of dates. It is also
20% slower, but this function is not a hot-path anyways.
On the other hand this saves ~600 bytes of .text.

Signed-off-by: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Cassio Neri <cassio.neri@gmail.com>
Link: https://patch.msgid.link/20261130-time-time64-to-tm-v3-3-f68748ad4118@l=
inutronix.de
---
 drivers/rtc/lib.c | 117 +++++----------------------------------------
 1 file changed, 15 insertions(+), 102 deletions(-)

diff --git a/drivers/rtc/lib.c b/drivers/rtc/lib.c
index f705159..ce7dec1 100644
--- a/drivers/rtc/lib.c
+++ b/drivers/rtc/lib.c
@@ -46,110 +46,23 @@ EXPORT_SYMBOL(rtc_year_days);
  * rtc_time64_to_tm - converts time64_t to rtc_time.
  *
  * @time:	The number of seconds since 01-01-1970 00:00:00.
- *		Works for values since at least 1900
- * @tm:		Pointer to the struct rtc_time.
+ * @rtc_tm:	Pointer to the struct rtc_time.
  */
-void rtc_time64_to_tm(time64_t time, struct rtc_time *tm)
+void rtc_time64_to_tm(time64_t time, struct rtc_time *rtc_tm)
 {
-	int secs;
-
-	u64 u64tmp;
-	u32 u32tmp, udays, century, day_of_century, year_of_century, year,
-		day_of_year, month, day;
-	bool is_Jan_or_Feb, is_leap_year;
-
-	/*
-	 * The time represented by `time` is given in seconds since 1970-01-01
-	 * (UTC). As the division done below might misbehave for negative
-	 * values, we convert it to seconds since 0000-03-01 and then assume it
-	 * will be non-negative.
-	 * Below we do 4 * udays + 3 which should fit into a 32 bit unsigned
-	 * variable. So the latest date this algorithm works for is 1073741823
-	 * days after 0000-03-01 which is in the year 2939805.
-	 */
-	time +=3D (u64)719468 * 86400;
-
-	udays =3D div_s64_rem(time, 86400, &secs);
-
-	/*
-	 * day of the week, 0000-03-01 was a Wednesday (in the proleptic
-	 * Gregorian calendar)
-	 */
-	tm->tm_wday =3D (udays + 3) % 7;
-
-	/*
-	 * The following algorithm is, basically, Figure 12 of Neri
-	 * and Schneider [1]. In a few words: it works on the computational
-	 * (fictitious) calendar where the year starts in March, month =3D 2
-	 * (*), and finishes in February, month =3D 13. This calendar is
-	 * mathematically convenient because the day of the year does not
-	 * depend on whether the year is leap or not. For instance:
-	 *
-	 * March 1st		0-th day of the year;
-	 * ...
-	 * April 1st		31-st day of the year;
-	 * ...
-	 * January 1st		306-th day of the year; (Important!)
-	 * ...
-	 * February 28th	364-th day of the year;
-	 * February 29th	365-th day of the year (if it exists).
-	 *
-	 * After having worked out the date in the computational calendar
-	 * (using just arithmetics) it's easy to convert it to the
-	 * corresponding date in the Gregorian calendar.
-	 *
-	 * [1] Neri C, Schneider L. Euclidean affine functions and their
-	 *     application to calendar algorithms. Softw Pract Exper.
-	 *     2023;53(4):937-970. doi: 10.1002/spe.3172
-	 *     https://doi.org/10.1002/spe.3172
-	 *
-	 * (*) The numbering of months follows rtc_time more closely and
-	 * thus, is slightly different from [1].
-	 */
-
-	u32tmp		=3D 4 * udays + 3;
-	century		=3D u32tmp / 146097;
-	day_of_century	=3D u32tmp % 146097 / 4;
-
-	u32tmp		=3D 4 * day_of_century + 3;
-	u64tmp		=3D 2939745ULL * u32tmp;
-	year_of_century	=3D upper_32_bits(u64tmp);
-	day_of_year	=3D lower_32_bits(u64tmp) / 2939745 / 4;
-
-	year		=3D 100 * century + year_of_century;
-	is_leap_year	=3D year_of_century !=3D 0 ?
-		year_of_century % 4 =3D=3D 0 : century % 4 =3D=3D 0;
-
-	u32tmp		=3D 2141 * day_of_year + 132377;
-	month		=3D u32tmp >> 16;
-	day		=3D ((u16) u32tmp) / 2141;
-
-	/*
-	 * Recall that January 01 is the 306-th day of the year in the
-	 * computational (not Gregorian) calendar.
-	 */
-	is_Jan_or_Feb	=3D day_of_year >=3D 306;
-
-	/* Converts to the Gregorian calendar. */
-	year		=3D year + is_Jan_or_Feb;
-	month		=3D is_Jan_or_Feb ? month - 12 : month;
-	day		=3D day + 1;
-
-	day_of_year	=3D is_Jan_or_Feb ?
-		day_of_year - 306 : day_of_year + 31 + 28 + is_leap_year;
-
-	/* Converts to rtc_time's format. */
-	tm->tm_year	=3D (int) (year - 1900);
-	tm->tm_mon	=3D (int) month;
-	tm->tm_mday	=3D (int) day;
-	tm->tm_yday	=3D (int) day_of_year + 1;
-
-	tm->tm_hour =3D secs / 3600;
-	secs -=3D tm->tm_hour * 3600;
-	tm->tm_min =3D secs / 60;
-	tm->tm_sec =3D secs - tm->tm_min * 60;
-
-	tm->tm_isdst =3D 0;
+	struct tm tm;
+
+	time64_to_tm(time, 0, &tm);
+
+	rtc_tm->tm_wday		=3D tm.tm_wday;
+	rtc_tm->tm_year		=3D tm.tm_year;
+	rtc_tm->tm_mon		=3D tm.tm_mon;
+	rtc_tm->tm_mday		=3D tm.tm_mday;
+	rtc_tm->tm_yday		=3D tm.tm_yday + 1;
+	rtc_tm->tm_hour		=3D tm.tm_hour;
+	rtc_tm->tm_min		=3D tm.tm_min;
+	rtc_tm->tm_sec		=3D tm.tm_sec;
+	rtc_tm->tm_isdst	=3D 0;
 }
 EXPORT_SYMBOL(rtc_time64_to_tm);
=20
