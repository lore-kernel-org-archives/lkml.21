Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719293;
	b=rCU/yzIZyLV1ZOIaIgsYBxlcfmR/xR/x4Gas7CgFlfd+VeNb0y31gDywYeqaFh6Rz/Bb
	 3AFnYEBPr2Xo+0jKh1hUM/O7S3mFWNDA9CWfzvs4uZZowx6ZR3qh35R4fmKLwH/JBRcQW
	 w6Dm3rd3ee8FwlE2hEE4uT49C/gIr1mUIw1pFU6BfrzRS8Qp8dY666pj3ruwfAnVy8O54
	 7NjAubc8l8NMtmLCZlJxOiLxuPWJlXWFrYrz6+vfVaVnQgPl3WDUJBKZusX9unQPG7dmL
	 nXORCvr+h1NNDJiej1+mlDEHlHykxfs+OWZKM9sVQbo6GG//8CSFCoPNEiEO71TMUMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719293;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=drWYaCEm5ihoE7I/hFF8qBYWTMNJ8tmhi6epHDmupsM=;
	b=Gb51piTaJQ5bEL5PDk5vu+1lVImG5p3JrzPy8sA2SnntMQ2yt7f6yF+c8Le5LHTQGogY
	 rUTbqTawgZwUmCS1MvkoGNHX6NwwZVXItNCX40W6QDg3Xwl5cRbScRny0IYLNlhbjC9k3
	 q6ElA7aHM8qV1lWnXCTkaV8TNIRDLFtDOSJaOrvBVD7dO4junWwD4bXqO+o18cxthAxwG
	 0xiFGnFP3eGFdzB+IwGsL/79/m6LFztVhytcObAmtsUmrUVSDv25J2XMBgtYZpmTK7GNb
	 KWPbe+zS0hxv4z/tiDy6oo/pFyXQC+SiUCUquLZEdw30lHsKBmwDx1HgAF9J0wMiXqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=C1HzACwT;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691F4606A680
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 691F4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=C1HzACwT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797719290;
	bh=vFR9es91TDAfSB7cGP2QjCCOVxzTN5WmIyyluiTLVYc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=C1HzACwTBWdQxfBjHLGtHaa+jF+GweGeZrzhW0T4LqbHSlCC31OknFbyNohoI2+j3
	 k6XFDM9g1VX/tdvPR4/peIgpYqNGvHejkMDKaXkZtd4UnhrNYjGQMRxZglEnuzWWTX
	 DfUw8vX+HXsojoO+GeO+UXC9onNWogQ/Z3GtvXMc=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 19 Dec 2026 23:28:04 +0100
Subject: [PATCH 3/6] selftests/nolibc/test_uname: always close
 /proc/sys/kernel/osrelease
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
Message-Id: <20261219-nolibc-test-resource-leaks-v1-3-8152e297c9ab@weissschuh.net>
References: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
In-Reply-To: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797719289; l=813;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=vFR9es91TDAfSB7cGP2QjCCOVxzTN5WmIyyluiTLVYc=;
 b=5HpdvGactCo1NPs4Qs3VAUGF9VbG882VHFxoeKsDsOaQ3C0RiOYufaKEJE9piREielIX7s+/t
 YKB4B0jdOwjDhUeNRrROIQnJ/2Vl/tMUJdxZYwWSfgJVaY+TVXZiVx5
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

When the read fails the fd should still be closed.

Move the close() up so it always runs.

Fixes: 0adab2b6b733 ("tools/nolibc: add support for uname(2)")
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/testing/selftests/nolibc/nolibc-test.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index dffc531c09cb..81979021e2eb 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -1299,11 +1299,10 @@ int test_uname(void)
 		return 1;
 
 	r = read(fd, osrelease, sizeof(osrelease));
+	close(fd);
 	if (r == -1)
 		return 1;
 
-	close(fd);
-
 	if (osrelease[r - 1] == '\n')
 		r--;
 

-- 
2.56.1

