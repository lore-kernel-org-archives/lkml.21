Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763311;
	b=msVPSt7r61hFi8WIMrJRpwTWgT9WjI3PSAXGXV5soOgZMOnPO5NjhZ5fkQYz6YWfCJ1E
	 CSx5V4dLJTGDhLlmw2MqJNa4UKMfeKScMThEoI7etp+qzcER1raFO7jclTi2xJMYTiuWj
	 ZB0/Kv+qNEzzIcb1hd/a6rb2UCdsL7L/DycjKy8pQ+G3IpgSRLVB4TSbVy/IZmCmYPT4u
	 2QwqHIMyyHQtkaZmjxuNk2bPDy4SKjIbF3XMZeh2Hjv0qLaFKut3cBxlEtGSJSbS39JCw
	 V0uyIJ/xuPydFNVa1KQQ8ze+20Szm/WZGZIFP0VJ3YS0atLA5Cpaib4i7y8tjRD8wbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763311;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mLIvemhyIPusSyYo5W/3ZhivUeTBhm4EbyaZnqVJw3c=;
	b=jSe5IO88dEu2puxAXBnUXW/6iJfML8DwbzOCpwViCCJ9pgA82BiIESTJ+FPYCcU/+A02
	 Xw90nFmkTm342SCmR9blx/jnMymOf0YFIDSx349m36ebFvv04UVqL1t7D8rQWUf2k0GEe
	 V+dKoLUsXBNSdFZY8yRwfZrqYr4BYBWJgXWpcRdjbwB8jlyG3Pcn6i58Nv5KH+++BLUWD
	 oiV38eAN8fdDhU/qrMo8eHuZSuobK2oRzXXcIa4vg3yLzw2mu09V2e4Hm3s88wenRRb8P
	 MsBsu4Gp90UV2K+q3LaayE2AiLYFdhdg0IN0Q6o9sIsYVU9pqEbVTMos6QFo9K7x5nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=Tqza7y06;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10224606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10224606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=Tqza7y06
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797763301;
	bh=xfjuO4/dO/5AzFM1ApoIqBbGTVUo6YsNXwnBEodT38Q=;
	h=From:Date:Subject:To:Cc:From;
	b=Tqza7y06ulqZKBKfIHxawM+7pK1UPG8XakYDGHI3GKsTfUAZ94Pu/TT5wr5mCb8Qv
	 E2hCJjydwGyUfUATCxXL2R2qXczqBFtmcnPIEA90obX2Wn2C5zjNlc9m+dvc1uXkW6
	 e0+5Y/Vf9sFRp3h72Sg6ZmbNcXQIppU8CEaUR6XI=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sun, 20 Dec 2026 11:41:36 +0100
Subject: [PATCH] selftests/nolibc: use 64-bit timestamps for libc-test
 everywhere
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
Message-Id: <20261220-nolibc-selftests-time64-v1-1-4420bec79138@weissschuh.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CMBBG4Vchs3YSWm7GVzEsoP3RMVhMpxgTw
 rtbZfktztlIEQVKl2KjiLeoLCHDnApy9yHcwOKzyZa2NdaWHJZZRseKeUrQpJzkibbmCt50XYP
 Kn2vK9Stiks//fO0P6zo+4NJvR/v+BTM6pbB7AAAA
X-Change-ID: 20261220-nolibc-selftests-time64-3ed1775e3d84
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797763301; l=1071;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=xfjuO4/dO/5AzFM1ApoIqBbGTVUo6YsNXwnBEodT38Q=;
 b=iuh0pkDlHWHli1dzbtoYKHiUUWrlaoAw73q+gdJD3qZp7jRc6QCpl2dT+Z52Pvr2pObN7ztvr
 nOzN4mrlkIuDIfQtIf0Ac7TSlFTieAfr5Om+j7vOjzKadWnYv8tdUL8
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

nolibc always uses 64-bit timestamps. But glibc may be used for
libc-test and that needs a special macro to enable 64-bit timestamps.

Make sure the selftests continue working after 2038.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
Somehow my / has an atime in 2077, breaking the fstatat() in
test_dirfd() on a 32-bit time glibc with EOVERFLOW.
---
 tools/testing/selftests/nolibc/nolibc-test.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index a924d53260fd..7f645f48e612 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -1,6 +1,7 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 
 #define _GNU_SOURCE
+#define _TIME_BITS 64
 #define _LARGEFILE64_SOURCE
 #define _FILE_OFFSET_BITS 64
 

---
base-commit: 7f77437e795bbaed6de60fa8b8bf1290eefaa5c9
change-id: 20261220-nolibc-selftests-time64-3ed1775e3d84

Best regards,
--  
Thomas Weißschuh <linux@weissschuh.net>

