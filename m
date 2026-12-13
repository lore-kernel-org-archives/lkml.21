Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797167254;
	b=pes/KP7ke1eyPDa1cRLiynuP7YhvUGCpapPiBdE4cad0sqNomfbpBOh9apYG+i3yBNkP
	 rOkpub6/p7pahixc/seIL086yT+bEi7RqoFy22eYMj19Hs6Ws+2j7MOd/DDC+aB97/O8F
	 ien/ynAGwBe2IqBefLZD+MSmOceDNjb4lyYIGmZBD0mTJTLDP4Q+X2YA4VfFu3IzpZL5o
	 xvyqr0tAItYM6WnASQIRbSuMmCFC4NtuaSOV304PvJ9pOKrOq7zSCGDlM/gG9htXl9gWF
	 BqBGjOdudsKv/soxpL8KQRf3m7P12fRZLChdU0eyZhXzKvPQg9ylT72dZ2TZu78exVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167254;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=sbGKoEo2rZep4EnTI0m4aVqO6VnQcgPP9lrN2liF1TI=;
	b=xU5ABYIDQxmnKGUwR0/VxtB4mQ9baxI8SfUGjwEek83cBeZ16VqU0lrWXJXhwRxhGIH8
	 doDDFeF6K+eveCHYtrvdBzaBi/AiulAXj0bQ9Yj29dSCuugub0gERlTdw1XJipyFWaCz5
	 wHBU7tnG170ejcZrVQ6JWphHEr4ngTF7DDppsK5xdgySfZdMhg3TuPIMG5kamOon/e7KK
	 xFAWK1CcX55U8VGM9KUzePUOsPh6vCDK0F+chzLgO6nD8ePQD8MuAaU9zOX2QrAV411Qp
	 yUe0H4fpD6164CaMncSTtlYnGHGhPCGFInH+tstA5w4Ny3/ag28a4hTAQS35brcn/WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HO6fIfSR;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF675606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF675606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HO6fIfSR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=sb
	GKoEo2rZep4EnTI0m4aVqO6VnQcgPP9lrN2liF1TI=; b=HO6fIfSRL2dYCrdJRl
	SsDOJ2zpFT1ggFLKDlYK0TVFdVpZ7oMOEagmGA6rTNSWEvaLXQzwLEaT1gL9oeeR
	q9SGsrESPQsjsKfZCm/hgUlOEc2sh4qUMfdJawKjxTp2pTwzKJfGQz1RN02yzibC
	eXi6/XkCjUPNbNM+68C99z3nU=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDXznpzmB5r+g6BKQ--.49163S2;
	Sun, 13 Dec 2026 21:07:00 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: kees@kernel.org,
	tony.luck@intel.com,
	gpiccoli@igalia.com,
	gmpy.liaowx@gmail.com,
	colin.i.king@gmail.com
Cc: linux-kernel@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] pstore/zone: Free the old buffer in psz_free_zone()
Date: Sun, 13 Dec 2026 21:06:30 +0800
Message-Id: <20261213130630.1195741-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PCgvCgDXznpzmB5r+g6BKQ--.49163S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtw1xJw4fWF15CFWDAw4Utwb_yoWkJwc_Aa
	s2qr4xuw4DA3W09a4YyrySyry7uw4rXr4fKrZxKrWDJrWkXwsIqr4YyF95Z3W8Xan8XFWD
	Cas7Jry5Xa47KjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRAwI63UUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7RSlFGsemHR-tgAA3Y

psz_recover_zone() allocates zone->oldbuf. However, this old buffer
is not released in psz_free_zone(). Free it in psz_free_zone(). Also
make zone->oldbuf NULL after failing to allocate zone->buffer in
psz_kmsg_write_record() to avoid freeing the same buffer twice.

Fixes: 0dc068265a1c ("pstore/zone,blk: Add support for pmsg frontend")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 fs/pstore/zone.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/pstore/zone.c b/fs/pstore/zone.c
index a3b003f9a3a0..06184daae121 100644
--- a/fs/pstore/zone.c
+++ b/fs/pstore/zone.c
@@ -764,6 +764,7 @@ static inline int notrace psz_kmsg_write_record(struct psz_context *cxt,
 		zone->buffer = kzalloc(len, GFP_ATOMIC);
 		if (!zone->buffer) {
 			zone->buffer = zone->oldbuf;
+			zone->oldbuf = NULL;
 			return -ENOMEM;
 		}
 		zone->buffer->sig = zone->oldbuf->sig;
@@ -1118,6 +1119,7 @@ static void psz_free_zone(struct pstore_zone **pszone)
 	if (!zone)
 		return;
 
+	kfree(zone->oldbuf);
 	kfree(zone->buffer);
 	kfree(zone);
 	*pszone = NULL;
-- 
2.25.1

