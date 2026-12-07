Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676562;
	b=365o/0LdbH1V0H7vqKM8IBN0OfOI25j+YhcVAsQOih7WpFhJVIOR8+CoPk+fHhuD1Pud
	 glk3TxD/zt7vi7qdCS6et28Hpf37nlvgMC5RdvayE7/x45Sw0Ki4gos4PU2GxG2LjTJMs
	 wDOGVGmlJMpBMPoiwtdeY0Vp0N8GWtZ4hUr7GBjf+4D3kLbSalg6AiPZN1g/oHLaagaok
	 jsiHFl9YlvJJPB+XoC02EliXuxK518FDuIXw48rXq7AcoCznoo0E7jAZMriKShk8iYVlt
	 Aerjne6yu3jhJdhOs8lYxoZwywRoqo0VllBZIbLV71O45ayxRaQs+uQwf9S2BV9GwGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676562;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pKAVYh9cqaGDDxVbbXvOTS3kWGq+w3Tq55wtXCv36kg=;
	b=gpe/FWa6dY5FSJUsfW9pRpeJ3L5uQ56Yusywc3njZ+JKphsmlIomNcGiaVcOQPLIXYcv
	 +YI+/yXQTdxlvTkHvFi/EJFA7HeWeteZjzt3IsLZBFGXUmY/xyCn/vqEUnGDj116fgGU1
	 nAzODPJJ1P5ydoAZJtGS8Vku92kkkIKbu7bD7HjQzlFtruDWeY2ih2b9unkbi+USNHQVL
	 VIFeKRCcinPBCvG6BZkOL2nf/Uiu8Nxc1bobfSjSi/cZvfMEjiRmzLt6/s2vL1hCuqdVc
	 9LXOZrcGCxZV2TyDRpeM9UeBxxJyltVj7gG8cspbBml/K6ysf1QgNBroseWlFcJXW8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=aijL0Na6;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A20A606A6A1
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A20A606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=aijL0Na6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796676553;
	bh=82+iYR8h59OlDRedrNmHg6g9dBlM6mOrRTZmA5tQKSk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=aijL0Na6rnRoPDeSw4soIeAJL4mf5/ELZcLID4eqi+pT3VcSgorCdhdgSslySQ97J
	 g3MfgdaZEXLNIPM9mtA4rksaelxvpVaJdUCjRzhBLAYSc7XvsNLvHpgGN67TcP/2yw
	 Bv8tuTQq6nG5LVulIXZYRjS/q5xYgSVgyhwI3k2g=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Mon, 07 Dec 2026 21:49:10 +0100
Subject: [PATCH v3 2/4] selftests/nolibc: split out the structure member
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
Message-Id: <20261207-nolibc-fcntl-v3-2-71bcb94f63e8@weissschuh.net>
References: <20261207-nolibc-fcntl-v3-0-71bcb94f63e8@weissschuh.net>
In-Reply-To: <20261207-nolibc-fcntl-v3-0-71bcb94f63e8@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
 Danish Khateeb <danishkhateeb03@gmail.com>, 
 David Laight <david.laight.linux@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796676552; l=2227;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=82+iYR8h59OlDRedrNmHg6g9dBlM6mOrRTZmA5tQKSk=;
 b=wOfnFkljJ1yHUIzibQm1U9sxr2UQE+MrF4a8uQ3wS+AZ/zjGwtycklcDyHpNqsErev9ZDtp77
 ybcjEdEEowcCXGZeQNt7P+RBL57YlTbw7zw+137d2fs9yNjNnOZ/zu1
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

A future test will add more similar tests.

Factor out a helper to validate that two structures have compatible
members.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
Reviewed-by: Willy Tarreau <w@1wt.eu>
---
 tools/testing/selftests/nolibc/nolibc-test.c | 30 +++++++++++++++++-----------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index a924d53260fd..7ed1a70668bc 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -58,6 +58,18 @@
 #define SINT_MAX_OF_TYPE(type) (((type)1 << (sizeof(type) * 8 - 2)) - (type)1 + ((type)1 << (sizeof(type) * 8 - 2)))
 #define SINT_MIN_OF_TYPE(type) (-SINT_MAX_OF_TYPE(type) - 1)
 
+#define struct_members_identical(_member, _left, _right) ({				\
+	bool _different = false;							\
+											\
+	_different |= sizeof((_left)._member) != sizeof((_right)._member);		\
+	_different |= offsetof(__typeof__(_left), _member) !=				\
+		      offsetof(__typeof__(_right), _member);				\
+	_different |= !__builtin_types_compatible_p(__typeof__((_left)._member),	\
+						   __typeof__((_right)._member));	\
+											\
+	!_different;									\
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

