Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719296;
	b=gzbZ9DFODCzcaZ+zWpolqHl9B8dvTFz7/s3gBkzJel6TPXxd7msFULeQiAEWbwUCZBHW
	 dWeoehvAgaEXexjBAbP60lDf2BnZM2TKU3oXMDO5cIyWDHxPq12F0Adl3gbyKb3wCiZ13
	 zrD4rPyKyaqueFkSMUKcftdjYfGu49+aWTbEljlAF1gXbxYGqInRpA9clrSNBblMuFn5U
	 RhxjaFOEE0TB1mD6HtEU2OSaeHrwl0vR0+w+nbahxiJ5MMMQtSmkgEt5a8uiKAcSvY4f9
	 NDhiX0UQUdQyROXzv1FLgKPpkq5YDVtzPgaM+5l4JUNtpKQyGbqHZI40rlRos4fT+5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719296;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Rrt2fTI2ON9A2+WStk6UeG8JnTiGk7yEBhCt479D7q4=;
	b=txZxtTRlZwp8Gy1bYUrLn9flnTK4VSiLs76CV2UiNYy7P7tMVeEyVbRLzcYcteIkNcBK
	 SKiwDVeP+tQqTbSqw8pp7BEaLhZlJJxq1DBtTysThdsMk8YptublIMbkhadEW9T5UOHrv
	 1EUf9T7E2tvkD9GBQeJwEV3zCnKlwMXJ68pBjg213S7Eu7xId7ZOz7qrjBBTKv5tVgflW
	 mOt8mTxMXFqKLOHOph8ytsEeL0r/MHInT3EBaZU1WCpqo+hYsQ2peYQEqjUeAXkhedWFd
	 z9PhhN0j/Ho/CLoJfrVU4A8t3HPcic2X31LYaVpEWQy8T/FrM0sUwruh6V5kZF7dvmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=e47A5zA0;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B05606A685
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B05606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=e47A5zA0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797719290;
	bh=RPxJsfkSgbKLk4znSiO2OT6v0zE3YVQ9lY+PIsJu5Mk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=e47A5zA0s2eoy0ellNZIyC7l9m/lSYQ/LKuF3byMCcTUzgV4IrLYqnjOEF29qGyRm
	 g8sQ+o9fnlvS3fuvu8UW1POgxw/F2NdgetbBeo2XgS1/gq2QbPmt3NYLFFWovzgyVh
	 ko89Bc5KKJ4EaSpCNfZKbLk9pP5UAdkPbbbUOkJg=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 19 Dec 2026 23:28:06 +0100
Subject: [PATCH 5/6] selftests/nolibc/test_file_stream_wsr: Close the file
 on all error paths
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
Message-Id: <20261219-nolibc-test-resource-leaks-v1-5-8152e297c9ab@weissschuh.net>
References: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
In-Reply-To: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797719289; l=1546;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=RPxJsfkSgbKLk4znSiO2OT6v0zE3YVQ9lY+PIsJu5Mk=;
 b=xOsp7iWHVtqHS+FUEmicSaJIiE/0jzoIbfzi5AZG90ze5FIurHePxRUM7ZhxP7+PBN+ME6Lqx
 zr7Oix45FG/D/tXyJ26z9Cx/qnC8XXuvYFPmYJjSAIBnlMi443uosqj
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

Avoid leaking the FILE when the test fails.

Fixes: a5f00be9b3b0 ("tools/nolibc: Add a simple test for writing to a FILE and reading it back")
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/testing/selftests/nolibc/nolibc-test.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index b3bdde487c0e..2db25a62cd20 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -1040,19 +1040,19 @@ int test_file_stream_wsr(void)
 	errno = 0;
 	r = fwrite(dataout, 1, datasz, f);
 	if (r != datasz)
-		return -1;
+		goto err;
 
 	/* Attempt to read from the file without rewinding,
 	 * we should read 0 items.
 	 */
 	r = fread(datain, 1, datasz, f);
 	if (r)
-		return -1;
+		goto err;
 
 	/* Rewind the file to the start */
 	r = fseek(f, 0, SEEK_SET);
 	if (r)
-		return -1;
+		goto err;
 
 	/* Attempt to read back more than was written to
 	 * make sure we handle short reads properly.
@@ -1060,17 +1060,21 @@ int test_file_stream_wsr(void)
 	 */
 	r = fread(datain, 1, datasz + 1, f);
 	if (r != datasz)
-		return -1;
+		goto err;
 
 	/* Data we read should match the data we just wrote */
 	if (memcmp(datain, dataout, datasz) != 0)
-		return -1;
+		goto err;
 
 	r = fclose(f);
 	if (r)
 		return -1;
 
 	return 0;
+
+err:
+	fclose(f);
+	return -1;
 }
 
 enum fork_type {

-- 
2.56.1

