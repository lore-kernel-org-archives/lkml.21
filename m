Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618487;
	b=KTSRJdBX6RjbKQEgKEqg5n8Rhu84TeW6BUDFZAopPvFCXd7b5OYRBVRr3+oD6J0GMqEt
	 z6yG/r0S0lBChQI2iJTne26RSZmcw8FGPn0dt89we6TifQASXsiP03Fs92zC/F9Tn8QiN
	 9hOuVYnct6mUnKBdjiLo/Y830r4n1k03645fA9EaKYbcGoK8VlqASa2IxvNiom9BrFTaD
	 KsX//0G1Vi7jEcjYA+18Dq/c7EVAOlbInKoW98PP64dSrfIDtlr6lAUn8t0gQFV7gxoWM
	 Hbsdf4R812m8G6V4sHgvZthJEwPIcYj8xukxcIn0jPKYivd1gKwVojQGlEc7A1XqO1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h4rCnT0LxrJ6Vkma/joRh8NZ+EV86Qrb+EwCEK5dmHg=;
	b=affpKkSCDS9KMXuEb2ns81Svx9VYwzLYkmZLvcSNXwWKTknkvW6tineTSnioFejQT8GJ
	 6tbcZ7+i/MIcuaHWqIXEXnM1ZCLf4PgitdWdcLpJL2BbYcYnyCat7DBCXn9PpgOz69qVH
	 5gIgmZ3O/2g2u5UM1Lak2jOPRk9T4ePlnC8HcN18/IuJ0Mjb3vEPPc/A1U6Xbb2oXUULC
	 7HGjcOfQIp4G/5Rnt/0cieRrE6oN745ccBy4Dvi+6VOw+1q8w34mtaKngB65jAsuK79Vp
	 6dSaf5bKxihu9pjSJObgETCKNFebgIhPvkvcoMTWRaA8oH7707kfpv6Wm9ScHIXSd7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T312zSV2;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D299606A681
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D299606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T312zSV2
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f2f2edb19so196831785a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797618486; x=1798223286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h4rCnT0LxrJ6Vkma/joRh8NZ+EV86Qrb+EwCEK5dmHg=;
        b=T312zSV2RX977KtNaIf1W1fkUHlyoPyAaaOpk5L2OKnmHz9mWAVnMFJnYgnkY0EEmB
         5yagPCi+N1p3UPXJELbKkT9R/Cp57hooudDNtG9VmsbSxhZP/CX9ThHd3coDuXsaYEfB
         tpJ0D6WshCfXmq+y4oxBSBnuVJIaaUt9YFPnfThsd7+2uHZkArmlc/bRXpf3xZz7PUE8
         t9393iqKJd1UUS+R97GZkVuhU9M8uS2D4zCksbDw2yzJtnj1MGD4OQBdejfDRwCKj72N
         u0rIItNVOEDq3lkmVjgcZKRt8NxdDrGv7n03AGZotHGjYuqa1Vecx8D878qvkTwgj5t9
         hQyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618486; x=1798223286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h4rCnT0LxrJ6Vkma/joRh8NZ+EV86Qrb+EwCEK5dmHg=;
        b=2mWxG1qnlkVN2cfIZOjsV7aurVvzPDXVx5ohwCxmlL/yaYF6AwT8AseGGGfJfx7+cX
         AdYIC8zXCRH59aVW/AT0pdqb//lVtVWPam0WwJUUjjQJzTXVcNVYbGTpHHLttrQ5HoLt
         CX/A3+ip4MQVBXAwtvdH5fS8FmpXY9p1oCEMD4UR+AoDM0g1lYIlxL4WZslAOw52voT/
         C7GFrMmOqaLd6FIKTH4F0q7v0UYRjE54Sh4+WtSQAG/8w4ebSYyIMCPxFgLsPlSNCCbi
         x8NP212TII+IKEP99cnSe7XndOj49WT734tQU9SmH+/azBLyAxqTchPSv0d+tdLZTlsc
         3B8g==
X-Forwarded-Encrypted: i=1; AL+hErGsKXHOkkld5miCBSWX426pBGDHlVWjb2krVv2T0uS23sERXprSt484exQahawTUIkskTg3HK49cfTdp9Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYbAZIBwLiEVslsS5BLNwrExaGC+hT7Dospnx3GuqRkNdKhZD0
	UESPwQ+ESI5MCV74Rc3p8bG3wLRWFw36AiW+HUtbyL3bOvGInvGp/XGJNvYp7q90ZOY=
X-Gm-Gg: AZFdTZekH1UrudNX9ne4fEB+i9VI9IEyWusacPqmizeJJCJ5Ek0/wnFhRmNTguYEszV
	D4pxmwJ8nhdKvadSpbqYimFnE+xMa0veadG1d8NeVPp8g4P/ZuK+NSBggMd5qQ8HBE9sRPKO/kG
	SVGEOJNcKbL6JAuW/cWSqM2pVuF/HQEAij2JYkTbILYJboi5BZhKtuhupGgbBp9t8cHwU0M0dVO
	MEPCETAN0A1BxuzSlDZL+X18wrDGrjdpzE5bZgd0MNPesJriCDPJxcJhaCCKd6c6Jx+muGzJlG1
	mPQtE+1cOT/3uw8Cu7Z8tSasqyIEtJzFRkR8AGFYgB/HINYVEUed+saFzCwf6E3GGtI2fQPktkJ
	ppaiSzejLr5JaFn/bRhooutHcNrBN3EtrAbtyIiGDwbors1m7OkH5yo2xxKqI8j74VLHYdgtx8S
	9eXKksVUwmB8zecHvmG+ESi6mxLl+284bUuAtRzW7gjpb+9cRB3+/bQRmjZjOVNgpaKkJlQCOlR
	XMIomjCBgNlOxPXsZ1GfP/nOtRKin+QzMo/cxAHvPkdi8Vnjo6ymCZIE9rsfdAiXdLJRLr8Az/u
	0ZW0RbOrOAyxBTp7zYRBuwxalwdEnU1CJMkRuoQxxZYLcM8z5rH2wAB7xrm8lcnjk0581p805ls
	Lvj4/PO5fNVGMosPCNXNL2Go=
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr855574285a.51.1797618486069;
        Fri, 18 Dec 2026 10:28:06 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3846:c538:3783:4275])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f7a35b1sm703375285a.43.2026.12.18.10.28.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 10:28:05 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] SUNRPC: Add a locked cache flush and purge helper
Date: Fri, 18 Dec 2026 13:28:04 -0500
Message-ID: <20261218182805.61393-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

Add cache_flush_and_purge(), which advances flush_time under hash_lock
and then purges the cache, for NFSD's netlink flush. Make write_flush()
use the same locked update, because a netlink flush could otherwise
update flush_time at the same time as a procfs flush.

The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; I reviewed both of them.

Suggested-by: Chuck Lever <cel@kernel.org>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v1: https://lore.kernel.org/r/20261216151901.83988-1-bugs@stellman-greene.com
v2: add the SUNRPC helper and purge files after dropping nfsd_mutex, as Chuck suggested

Tested on nfsd-next 6753463c9840 (arm64 QEMU, KASAN): a mask 3 netlink
flush advanced both clocks and emptied the file cache only with the series.

A reproducer is available on request.

 include/linux/sunrpc/cache.h |  1 +
 net/sunrpc/cache.c           | 34 +++++++++++++++++++++++++++-------
 2 files changed, 28 insertions(+), 7 deletions(-)

diff --git a/include/linux/sunrpc/cache.h b/include/linux/sunrpc/cache.h
index 2735c332ddb7..db3b3906503e 100644
--- a/include/linux/sunrpc/cache.h
+++ b/include/linux/sunrpc/cache.h
@@ -236,6 +236,7 @@ extern int cache_check(struct cache_detail *detail,
 		       struct cache_head *h, struct cache_req *rqstp);
 extern void cache_flush(void);
 extern void cache_purge(struct cache_detail *detail);
+void cache_flush_and_purge(struct cache_detail *detail);
 #define NEVER (0x7FFFFFFF)
 extern void __init cache_initialize(void);
 extern int cache_register_net(struct cache_detail *cd, struct net *net);
diff --git a/net/sunrpc/cache.c b/net/sunrpc/cache.c
index 871ba9562684..213ffbc7a969 100644
--- a/net/sunrpc/cache.c
+++ b/net/sunrpc/cache.c
@@ -546,6 +546,18 @@ void cache_flush(void)
 }
 EXPORT_SYMBOL_GPL(cache_flush);
 
+static void cache_advance_flush_time(struct cache_detail *detail)
+{
+	time64_t now = seconds_since_boot();
+
+	spin_lock(&detail->hash_lock);
+	if (detail->flush_time >= now)
+		detail->flush_time++;
+	else
+		detail->flush_time = now;
+	spin_unlock(&detail->hash_lock);
+}
+
 void cache_purge(struct cache_detail *detail)
 {
 	struct cache_head *ch = NULL;
@@ -574,6 +586,19 @@ void cache_purge(struct cache_detail *detail)
 }
 EXPORT_SYMBOL_GPL(cache_purge);
 
+/**
+ * cache_flush_and_purge - Advance a cache's flush time and purge its entries
+ * @detail: cache to flush
+ *
+ * Serialize the flush time update with other cache flushes.
+ */
+void cache_flush_and_purge(struct cache_detail *detail)
+{
+	cache_advance_flush_time(detail);
+	cache_purge(detail);
+}
+EXPORT_SYMBOL_GPL(cache_flush_and_purge);
+
 
 /*
  * Deferral and Revisiting of Requests.
@@ -1508,7 +1533,6 @@ static ssize_t write_flush(struct file *file, const char __user *buf,
 {
 	char tbuf[20];
 	char *ep;
-	time64_t now;
 
 	if (*ppos || count > sizeof(tbuf)-1)
 		return -EINVAL;
@@ -1523,7 +1547,6 @@ static ssize_t write_flush(struct file *file, const char __user *buf,
 	 * Making use of the number leads to races.
 	 */
 
-	now = seconds_since_boot();
 	/* Always flush everything, so behave like cache_purge()
 	 * Do this by advancing flush_time to the current time,
 	 * or by one second if it has already reached the current time.
@@ -1531,11 +1554,8 @@ static ssize_t write_flush(struct file *file, const char __user *buf,
 	 * that ->flush_time, so they don't get flushed prematurely.
 	 */
 
-	if (cd->flush_time >= now)
-		cd->flush_time++;
-	else
-		cd->flush_time = now;
-	cd->nextcheck = now;
+	cache_advance_flush_time(cd);
+	cd->nextcheck = seconds_since_boot();
 	cache_flush();
 
 	if (cd->flush)
-- 
2.53.0

