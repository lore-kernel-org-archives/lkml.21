Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719293;
	b=CpxrT3by6Yl48um1rePuqzrXACr95ex8KriVlL9BAaRHKG+ZNaUaCMAxJHdzRESXD6Pj
	 hYhG9josE6p9HcnenKf2ak51SJnyVzAQc5dkSG2KGjKOAdkV9pG5LT4SNtJ8vGhC+SUiA
	 UU1VCLEnuVdld29FN38am5sm84ChLW1Jzs1O4nIlEnGwBUa7zJp8cSzQ7xtvQXgu3isNl
	 ndFKre62feaL4q3w6A/O79WUinq26+GCfLh6upmXn+9TQjPOpYLq9LxfYn3HS4CYvVeN6
	 qMVUI7J1vavIzj19fs7niADsUjcc8vmHXauNnQ91+kzWpgdopph9+diGhIyNKFprDag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719293;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/fJ7fkzj2gpiQi1tf3BR2iIxET+DMzvj2oOECRvBrfc=;
	b=p/dTxCX+nZaVIrOObPmWpH189fafu3isU/QLSNLrq1Fe3YF/5yPsnR32J5PwFcsew237
	 55ulQkdvTPCiIf7cFepITcz+rQjKUlyA+SVjvn19zeCNkvUDJGLPc+jpDJZZ7qxVhRqhi
	 mSRcZr1Kv0OeV5aS7owtOKD+/5hcWnR1yaW2ViTlwWVQNEDx35uoQJ+GCRb6HxbkBI7/D
	 x0jHGeTMU+oFaFVwFyhmbQjmCYrcJmmNlE76lzbAn2lYpaYonwjUyX8TcQaVbWjmrx9Oq
	 abzOlNWRoEPZf5GoGUuDOfgNiHVWpD5qN3cUFc9O1AtH8uLKGLKikfc1wsOStm2seRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=RovnBXfP;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670F2606A33D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670F2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=RovnBXfP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797719290;
	bh=0016j3X3Ee9FJzANwSmOKIi0Hz3iGb+XJExsxqu+sKs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=RovnBXfP9n2uvUi/ZSsk0L8yNrtjNizkPgY94ek4eFTVQFNhvYc8QeXxMdkWiuDe2
	 539cLU8FsIvkjdgixT0GLXmLBaYjYYuj4prb+yjxseKW8qlL/igikEfYtptQdbZqhV
	 CB9i2fFFi5DnmF9r+eg50h5zzGF4W7/Ch/U0kv1E=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 19 Dec 2026 23:28:02 +0100
Subject: [PATCH 1/6] selftests/nolibc/test_malloc: always free array3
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
Message-Id: <20261219-nolibc-test-resource-leaks-v1-1-8152e297c9ab@weissschuh.net>
References: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
In-Reply-To: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797719289; l=919;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=0016j3X3Ee9FJzANwSmOKIi0Hz3iGb+XJExsxqu+sKs=;
 b=76rpWku0tqxbddeZ7NnDMDLldLhDCtmybg4D2K13et7saykY7pcynnWANHhHEy2smjxofFpkG
 CKZqbuuxQe2D0MTVosrwdw7N52qX3HtRlk8sCnnPP5tyUHk8X8K0p4i
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

One error path missed freeing the array3 allocation.

Fix this.

Fixes: e70a7bb57559 ("selftests/nolibc: test the memory allocator")
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/testing/selftests/nolibc/nolibc-test.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index a924d53260fd..249a4e210cb7 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -1990,9 +1990,12 @@ int test_malloc(void)
 	free(array2);
 
 	/* The contents must be contiguous now. */
-	for (idx = 0; idx < sz_array3; idx++)
-		if (array3[idx] != (int)idx)
+	for (idx = 0; idx < sz_array3; idx++) {
+		if (array3[idx] != (int)idx) {
+			free(array3);
 			return 6;
+		}
+	}
 
 	free(array3);
 	return 0;

-- 
2.56.1

