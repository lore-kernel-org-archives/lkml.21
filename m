Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719293;
	b=DQ+AGsMiafKBGuEu6JAc3sOlJs5Z/D61hzwofnqegTz+15Y4p1RtExcWxDA/AnvgMwyx
	 Y0561jki9I+jcJTG/c+JpcphbEaAcKs5s5i4EMcMIbFlhfEBY9u9wQ00Y/AX2AWtc0oIx
	 Bbh+G3wfGXAXzd25C/8KL/xS30Ugg70KWeE/bavLOmw0WTGkvojr9Tz0c+uX6+MIDS0PM
	 koCm2jiFTzcnn9/3o/h7/bibzMNH6kBCFQcjhg3y0s5WdufrMFeama10kypnzRFORZ7iG
	 nodrb281rTkzNtWSB4l5XObdNMeZwSbkAipBYFV/8VjjzjJcHCWF6tIWANNyh/tIADQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719293;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=phgbszTBFrwA87YTil3nWBMcjBXv+R5VULdkZFcq+q4=;
	b=2ahYRNyWlgpQU1iaprcQl4/yFGcts+zhlcAI3eR47hh4NW8OkxuAubVu9L3MET8oCCW1
	 OUclz0WFU3CPl5+H2lC9ESdwohebOljPscOeqAdT0sCsOV0FqhH/5P4khPtTXL6hZJas2
	 /FE6L3+H3qpwi79zi+w8WbfYNp1ExKIjKdwzj19NHAz/8kFRTdocBl+xaJ/4YjBa0Hnz8
	 mj3wITGCY4a8oFoFc7/hPExSajieNGNr2/oFENm8fy4nvC+AzQSTbWDoeFCwoQksAngBe
	 WjiTQjG+YZ+aTbSpRd1ve0oEmPCYRyGJFIz6RbqulX2P0vV5kZhQBbLfirfjecq5jLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=fXmsVkKY;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670A4606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670A4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=fXmsVkKY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797719290;
	bh=wvAXGWngYUGhimmnEdRQrbFS2HNiSf9+nr9NDnN3Wns=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=fXmsVkKYYf1vt8HbNQJkWIkQs5YkqFJzTBlt1k6XzzHs28eTtauKA+7Ee7JsM2op8
	 Eg/LYJ7RZ1ID8SUpAPLsBxWXz69Fj2OP55F/B3agVEXlmd1MWmTzGZ21eNuSWmBKvg
	 c72XcuS+axD4UPYrOV00z9/IQYcMl8Z46/Fl2T28=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 19 Dec 2026 23:28:05 +0100
Subject: [PATCH 4/6] selftests/nolibc/test_file_stream_wsr: Close the fd
 when fdopen() fails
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
Message-Id: <20261219-nolibc-test-resource-leaks-v1-4-8152e297c9ab@weissschuh.net>
References: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
In-Reply-To: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797719289; l=872;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=wvAXGWngYUGhimmnEdRQrbFS2HNiSf9+nr9NDnN3Wns=;
 b=fNmOltpThDk/BzmQAnX7AKhzdPcIz7IIPw9sFkMFkUhYkpsZ9gjs4cg3dE4UkgYqyMeHoRHXg
 pR1zRvu19pUCvPa6qjSpQstMsyXQNVYNXb/BbQAO2sssTpGBKhkoWvg
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

Avoid leaking the fd when fdopen() fails.

On nolibc this can never actually happen, but treat it like it is
specified.

Fixes: a5f00be9b3b0 ("tools/nolibc: Add a simple test for writing to a FILE and reading it back")
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/testing/selftests/nolibc/nolibc-test.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index 81979021e2eb..b3bdde487c0e 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -1032,8 +1032,10 @@ int test_file_stream_wsr(void)
 		return -1;
 
 	f = fdopen(fd, "w+");
-	if (!f)
+	if (!f) {
+		close(fd);
 		return -1;
+	}
 
 	errno = 0;
 	r = fwrite(dataout, 1, datasz, f);

-- 
2.56.1

