Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675391;
	b=5Mb9d1WAHmUkSVAgI74Ukdp/iM3Pef2rPftx+fiPCj9A/3C++ScY0odWHNJSTkh/6h2H
	 CN5wz8H+BU9eoBD1Dlnq0/LNfOryvycXGohDAQ5nqrFhliH6ClFB1Y9p5QAn1iA4RG/ni
	 q0d3CYi5W2kruBsiHB0GMLPREpCxgxqfs3v7An1djkWQqyveXKZ9tQ+YI3/P/rcnt0UoS
	 Kcc8RjA/w2eLYLAG19yh5o+nTRUw3/dtfsP3MG6PbUSXhAgQVk2bl24KD21WpwwpHFpzB
	 DZhFMzhhWVUOuj2LVFPeRw+ZzR7nd/BMLxqCYyulPynkIRlD2p93WVoMh4n1fiQu3mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675391;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pMgn/PZrGMaIhCGPs2ZJykUywEgPsH7qJQepdR2Hn+0=;
	b=JERogx+9gR/R6YM6O6OsEVEXjsv005j3Hybu9JJdScn/uFETcJnPmYusG0LaRlvgAnVq
	 uqgCc7ETwVPpSPnzJd8h6k54NsgLJNCgVVH25mRB09WMVN1i1FfhzUFpy63g3mOIyS0Tb
	 BpAna1NwJs5Lj03d9EexWqXeU9g0eMJ+rkvBrPH+sFM3TU1djMnEwYktpB36fCNPCBu9J
	 vF7I/kbXa6DxpKD/e5OsWYFbYhCreQcQNI6ECs33/ORGvCi+jDkKURpDqUxoUrGmfonS7
	 dAsL0lucLCX/3AIZQ0IsV5CB1xkexfQKaNRFd8A3UEbLe+Sm/BRui2pvsNwzNEIc6FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=E+rCGQcH;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB92606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB92606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=E+rCGQcH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797675389;
	bh=BforXE5Ek/ow1XUVN9fQz+TJfSqWz1L3hRdBwOF8WI8=;
	h=From:Date:Subject:To:Cc:From;
	b=E+rCGQcH7b+kgNDekpU9nvxC9DPv2qgpGazVjO5/85nLIKyLmcXYEuxjQmoIwruPG
	 KOaptftDYcM4jS0sQcx9AiTryOmcBz6SRRmRDAL9vpcB3mqJIapGSWbtIB1VF2uJhZ
	 neElGRUdV8EUip/BnQwIDdHuZy/n6lZScCtUsjZk=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 19 Dec 2026 11:16:23 +0100
Subject: [PATCH] tools/nolibc: allow NULL fmt for err() and friends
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
Message-Id: <20261219-nolibc-err-null-fmt-v1-1-44fb8ffe0e65@weissschuh.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBCF4auEWXcgCVWpV5Eu2mSiIzGVSSpCy
 N2Nuvzgvb9CJmHKcFYVhF6ceUsdZlDgbku6ErLvBqvt0VgzYdoirw5JBNMeI4ZHQX+aRhqNPvQ
 J9OdTKPD7V73Mf+d9vZMr3xS09gHx66HgdwAAAA==
X-Change-ID: 20261219-nolibc-err-null-fmt-d794e4105612
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797675388; l=1292;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=BforXE5Ek/ow1XUVN9fQz+TJfSqWz1L3hRdBwOF8WI8=;
 b=7TVMHkIYPGkL98Lt6yeqAN6COMUbrvvvh9uUSzfSH4C6X/l7U4ZTeZin7ZcIfNh8dv+3oAcK4
 pn0KIDAU+IZA3nXpXXPi44Cz9ZkWPisK1MxE9ek9sZok3w3Lzn58Zao
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

It is allowed to pass no format string to these functions.

Handle this as documented instead of crashing with a NULL pointer deref.

Fixes: 9da0f529c089 ("tools/nolibc: add err.h")
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/include/nolibc/err.h | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/tools/include/nolibc/err.h b/tools/include/nolibc/err.h
index 61978d537ed8..7f9bdf5f1896 100644
--- a/tools/include/nolibc/err.h
+++ b/tools/include/nolibc/err.h
@@ -18,15 +18,19 @@ static __attribute__((unused))
 void vwarn(const char *fmt, va_list args)
 {
 	fprintf(stderr, "%s: ", program_invocation_short_name);
-	vfprintf(stderr, fmt, args);
-	fprintf(stderr, ": %m\n");
+	if (fmt) {
+		vfprintf(stderr, fmt, args);
+		fprintf(stderr, ": ");
+	}
+	fprintf(stderr, "%m\n");
 }
 
 static __attribute__((unused))
 void vwarnx(const char *fmt, va_list args)
 {
 	fprintf(stderr, "%s: ", program_invocation_short_name);
-	vfprintf(stderr, fmt, args);
+	if (fmt)
+		vfprintf(stderr, fmt, args);
 	fprintf(stderr, "\n");
 }
 

---
base-commit: 7f77437e795bbaed6de60fa8b8bf1290eefaa5c9
change-id: 20261219-nolibc-err-null-fmt-d794e4105612

Best regards,
--  
Thomas Weißschuh <linux@weissschuh.net>

