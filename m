Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196600;
	b=5e68J2qcm0L8cTNjBaGRN92u2zCwZtlUpiLNbS16VzlYIPn8mQHweONElyaRXKjisEWP
	 0I1vjjhBajquWd6oJNP/4Hq1xnTV2zYP1XUKCwXuVtYQ8docewZzrd86u06jUxueViH+5
	 JJlxaN02mjLnvdhDsCWHpjezcueasmThZ18A+yon6dV8SIhs3L4vmQpmxone1Xi2ks0Km
	 k7h/I/cCuK2AK3gipssLgJejiqvUuLcBQFJqnD7Dso5VbYi6xyTIH//ghGwUkmDoTi+3L
	 AuxH+A9vL0zbFEg+BfgzU3F0eLCQcqBavT1d9GgmtcC1E3LXqVO3N2av+DS2r5xUy6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196600;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3klJMtFLvT+9kRjKcb4krg+yrz3KXLeI3O82I19XgA4=;
	b=cxBWjkyR/HGiY2rPgmtnKhRhXsga62mmIwwUzX8x3ctoTMIRS3Y5BoJ6gSCpQbnBAkjO
	 gcLDEw5Pt0yNICLZHfNwAVLgJ4InKOhdzwmzOu5ZXdwJUF7gQO3ZmbcT6/Dcdw8HQlMSc
	 KXnWQVzW6BdfcwldkB4a4rsNe7a1qE9wwJnSayNRDnnLkyRCNAiXwncbh6lh9w9oX4HUg
	 DVdOBjQ4iY/pSqG/1xjE87mKfpn4M5eLH0geE8zhzTXP+RmQLWPO2Mx4H52MzKt858pVA
	 +YFRlSs4sbMT9bVl+wWdd4XqbckN10kUgtBQ3QZ0KIYfZhniyvFIC3RaiMCIFLpELfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=qmNOWZ3i;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A46D606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A46D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=qmNOWZ3i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796196597;
	bh=nT/PBjvVcoexcF7aJaqDH35zvoU4+n2jJ629q3i0BhI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=qmNOWZ3iQMg1RhDtj/JAKWqp/iQO+YVZ6N7k3re9P//7yjrSVWcLlCAAslUNZ0HJ8
	 Ru3gF5yKaaIF6w/QC68PbCA1Zc58hfLRWJGNHTO1S1BWlKlP5tpw50KHWuh3nq9Svx
	 APDyQ4Vn1ky+zo/QePGCuD0JCnlLhjU7ZTYoEywA=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Wed, 02 Dec 2026 08:29:47 +0100
Subject: [PATCH v2 2/4] selftests/nolibc: split out the structure member
 compatibility checks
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-nolibc-fcntl-v2-2-651ff5781baa@weissschuh.net>
References: <20261202-nolibc-fcntl-v2-0-651ff5781baa@weissschuh.net>
In-Reply-To: <20261202-nolibc-fcntl-v2-0-651ff5781baa@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
 Danish Khateeb <danishkhateeb03@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796196597; l=2184;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=nT/PBjvVcoexcF7aJaqDH35zvoU4+n2jJ629q3i0BhI=;
 b=5itLFdRbjuStw7HfWpiTRrq/ciX3VUB7PaT4UA/egT+jDnXtyYUqBOY3PrEeMx6hnrhV03yb0
 HV/qGZLVGwJDsoy7cyeH+P/78EJ+Rij+qHsHQ/aoChVRjo2bnX1oH3i
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

A future test will add more similar tests.

Factor out a helper to validate that two structures have compatible
members.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/testing/selftests/nolibc/nolibc-test.c | 30 +++++++++++++++++-----------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index a924d53260fd..fce755ffed14 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -58,6 +58,18 @@
 #define SINT_MAX_OF_TYPE(type) (((type)1 << (sizeof(type) * 8 - 2)) - (type)1 + ((type)1 << (sizeof(type) * 8 - 2)))
 #define SINT_MIN_OF_TYPE(type) (-SINT_MAX_OF_TYPE(type) - 1)
 
+#define struct_members_identical(_member, _left, _right) ({				\
+	bool different = false;								\
+											\
+	different |= sizeof((_left)._member) != sizeof((_right)._member);		\
+	different |= offsetof(__typeof__(_left), _member) !=				\
+		     offsetof(__typeof__(_right), _member);				\
+	different |= !__builtin_types_compatible_p(__typeof__((_left)._member),		\
+						   __typeof__((_right)._member));	\
+											\
+	!different;									\
+})
+
 /* will be used to test initialization of environ */
 static char **test_envp;
 
@@ -1903,22 +1915,16 @@ int test_time_types(void)
 	struct timespec ts;
 
 	if (!__builtin_types_compatible_p(time_t, __kernel_time64_t))
-		return 1;
+		return __LINE__;
 
 	if (sizeof(ts) != sizeof(kts))
-		return 1;
-
-	if (!__builtin_types_compatible_p(__typeof__(ts.tv_sec), __typeof__(kts.tv_sec)))
-		return 1;
-
-	if (!__builtin_types_compatible_p(__typeof__(ts.tv_nsec), __typeof__(kts.tv_nsec)))
-		return 1;
+		return __LINE__;
 
-	if (offsetof(__typeof__(ts), tv_sec) != offsetof(__typeof__(kts), tv_sec))
-		return 1;
+	if (!struct_members_identical(tv_sec, ts, kts))
+		return __LINE__;
 
-	if (offsetof(__typeof__(ts), tv_nsec) != offsetof(__typeof__(kts), tv_nsec))
-		return 1;
+	if (!struct_members_identical(tv_nsec, ts, kts))
+		return __LINE__;
 #endif /* NOLIBC */
 
 	return 0;

-- 
2.56.1

