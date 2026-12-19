Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719295;
	b=hvvgZ+svkfUtlrpAgjn3y+nG7RZNXC6RviCKWZHBeWeWR9r4aG3L9Nppyn+9APav8Lt5
	 uKFDZwe7wPicAN1gf/pN3TA8aAamqSRZAHqeXEqt7VgFN6fDJHoYNmTrIygTEHDyJLHD7
	 OpPXvKN7u5pNnKGl6aMRhmxbB/yxPxc/UY7NT+kcjK9WSMaSCgvhlz6UBDDXsenOrFv3P
	 2TW8ynFKvyIzj5spO2bJLrwhm6rdnQJ101UWVoZjUUUkgDxLgO+GBxzlzhxrTQFVBRVAA
	 qlJH5NbmW97+JzfnGgm2FlHmLOlQJloATxhMmR2P6bXYAL4lQxSDt22IYD+c0UNFBTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719295;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/jWZcXA0KneN/wTFU57aXqs31NCoCwYyatYo90BJzXY=;
	b=POlTrorx9sEQ5ZmKWsgcHoSN7uMpF6HNaK6Tsn3KNJiiFLThoglD0EamsVp88hJECLKu
	 WKIAfMv1AWsMaOkY9O0YkJJy3GOQ6xUQXnGjB7XbWfKHoTEBXntWc1czKqAa/+D19irhZ
	 0M8L88y+dHbfxAzz7Wk95iKyHs+ZIkRzIhT+OebSmOD/QerY0rrOKaEwDFi7iEyRcobuu
	 1LkiSE6u2Dp4YMFkKrRypWWFFWwJxub1Q80itwZyPo4F86apawl0THiJ3THl4V3aNLK8b
	 nX+RixMjU4q3wk0y1/n8QzxkrZTV1IMIvpKYQCbfXbtyVTWlNi5cy+oNX2ru5AHWDEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=J+kD1vVj;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B42606A6A8
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B42606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=J+kD1vVj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797719290;
	bh=pJw6/bqFvsa2fbRoZ3UDDC3oPbuUawe8pyiDtW3hShA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=J+kD1vVjv7tCsm9jMcOxKkIVK3aBF6t5GTLVUII4GijPGm8VcCp7/1PQ7R7l/yNy/
	 cdqptaCwAaJD+pReE+tTKktkoEKEk2BgGtWfml9mk38cOrdytmxPvSbTELRuF8U++W
	 CLz0L4UpdKOU45nyRCZ56tiVcDDWQpjw29TRdsSU=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 19 Dec 2026 23:28:07 +0100
Subject: [PATCH 6/6] selftests/nolibc/test_dirent: Close the directory on
 all error paths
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
Message-Id: <20261219-nolibc-test-resource-leaks-v1-6-8152e297c9ab@weissschuh.net>
References: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
In-Reply-To: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797719289; l=976;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=pJw6/bqFvsa2fbRoZ3UDDC3oPbuUawe8pyiDtW3hShA=;
 b=LU6a5bLFla92T4xU4PH7xuW92kGKDo5J5b3ZKN3sWKFL8CZsyNmfx9PhYtJdcmJ3OVNYqrL8n
 iWcbE+o8+yaCPBTwmLGAFL0+jm2FkC8+buclHxK2S2JEmWSRr0Mpo27
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

Avoid leaking the DIR when the test fails.

Fixes: 665fa8dea90d ("tools/nolibc: add support for directory access")
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/testing/selftests/nolibc/nolibc-test.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index 2db25a62cd20..a75d56880606 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -832,8 +832,10 @@ static int test_dirent(void)
 	while (1) {
 		errno = 0;
 		ret = readdir_r(dir, &dirent, &result);
-		if (ret != 0)
+		if (ret != 0) {
+			closedir(dir);
 			return 1;
+		}
 		if (!result)
 			break;
 
@@ -843,8 +845,10 @@ static int test_dirent(void)
 			cmdline++;
 	}
 
-	if (errno)
+	if (errno) {
+		closedir(dir);
 		return 1;
+	}
 
 	ret = closedir(dir);
 	if (ret)

-- 
2.56.1

