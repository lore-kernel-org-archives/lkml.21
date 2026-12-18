Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596751;
	b=XZykLd26Ixb5CKTVM4x0KtOvT7qW1oozwvz5j89FbTM2FRKj2JiGb4fc8MujTJCnhbFy
	 RVPbjmX9H5BZx52zY8uQuJ+xMGFXyHEkfF6h1/lpIIVcMYWfvxbuo2T55bwD5x03msqXk
	 TsT8mAEmrDfyiRSwgQyqBbwWD0j78ChW7/kezf3u9xXVUFQIGf6LVOoCKvLWzfuhW0U3n
	 wZgpTzi6mqWA6/rdwNT58+ygYqETx3B9xEZZOAeQJ/6KqPtGhDcN5AdfIfqgGlYFdIMjv
	 7eAGV0tCakcOIirHut7tuHr1WL3ucDHAh1DUeC4sLyvPLRFhD5yT11zN7XWqGMoqGWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
	b=gprUJDZRu+6T0jEsCqGjLdKL2mZsVSe5eKTio21BNLvjatR2QLck4YPwTF1mEnn18AIx
	 KpqmFd1y3QNUgv//8EaaxbPTOGCWquSF7eaVbz7w2g54f9QjyY1RwSnOG95LJd5DD56vg
	 ud8yTszaJdUoMtm2vC3dAa0BeFxOMeDYPeKS0optREc79q97gXvp//uyp0Ifkrkbp8RNG
	 KtBg169d1mD8u6e7QBCraC/R1an30S06LRJtqEzarO3w181DrJmj1lxQcKv/jWw7Jz/AT
	 +UcUSul/vR+gWeuKVkHCLDpEXghirL8GFD5qFmU5eO6tt2IW31NjgiDPQilzk+O4slw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZrBsbSjN;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1920B606AAEA
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1920B606AAEA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZrBsbSjN
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso5157455e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596749; x=1798201549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
        b=ZrBsbSjNOxUyVN5SvhNA/aJKGqZS/w4yApL7Hc/3kApN71mb60sh6Eo5h9Vqns4mL9
         R2QnRDADCzCFaJ+U2M0Gxzexio4oJOymxOxgMKVnY/X8M/OG3JGxX5cAyAqXZ4KZuMZB
         FbFtWJ6oO5jKE6bd/x0uCh4XFvoqcynfapZ/T42bKCcRqM+DWgcGgCCkit5bZHyo6r+4
         yEspGszZalZiEUc71bRLAURw7GnO2GRNfkDY2czNxT2kzV3FBWxwtKDiBBVBHgtMeghp
         plqKs70ZNtSmUWj0QwMAAVwPJmqinRbhYpLtf8LkhZRqcRlIHnl6KG/3yktjcQQ8JZTp
         HV1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596749; x=1798201549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
        b=CgMrUmpHDLF8/jcoiZ/zWlFyHlTyOZq6Z4QyYuMZHTPOD+3q7HNqvvla3Rl6uhU/9g
         rBv6WTReWbt+guQlCmzObuToIwACxxNczSpfUjbq4syttmfJoXAxbqHwaSeJ+YLmUNw5
         5QUxV9uVjjvRovfqUWvtBtdXKGAkGLHGgG2cuPvqg+UhWH0HeOIRTp0YFe+YissKE30Z
         jtdCx3dxXKp14K8cZAxqMzMNfWUAlg/XMFVnjZL29k+XFIQzTS79FQ2Kc8hRjRptrrB2
         AWZ3kJVziKBe1MYicZf+LD9S1IJde9v6tKbrZWHOyr/t/GunRlhMaalle5TgqJjNZ+gK
         yyMg==
X-Forwarded-Encrypted: i=1; AL+hErF4OmlL2ufm1mFKKEv/ErDD9Q6zqctCBBFM3foIAqLed+mrwD4CeKupVddR9xmj9lzWZ1a/AGHv+8e3fkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmDNnA5rTPPCXxjtFWudp8jRPiThahBlaemvE6QOwRWJW73TKT
	yDnInxEik6IpdHBT9ZpT0f6inWNiG5CQSaA7M1a21pQE436qfdTqC5H5ooluSN6Dh/4=
X-Gm-Gg: AZFdTZfQu+bd5d9+Z085CwWh1E8JB/lGnqZNR2GRQjwIjziDGxFa3TTvso3nTzXtv6H
	DsFKf7mj19W5wP2db6I+9ssHfi2/ELcQNGT4YsmKx5qSRGO4pUCBAaHY0+ZmDJDnedE7Iu5At+U
	sRoXb1xhy1I30acx/7JnI2hmQ4WcqOxZ9NXMcVHFMZx6y76XL+bCeBNEAs2kAk+7WS3/eDd6d8m
	ndoyvqfsPBfTz4F9pq51kDCfuYtHxNrvLCGok/bDsKLjANN9xOV2djST6xj4Elrv2CK3ibGvSE1
	ft1eLaywCsL8lUCMDGaer14Sg1AhQdc39JjCBWY4h02//OE/UJNkM3jgSLrVsK5HQdBACLGbVQ1
	uOv5A935XN9j7urCMXl6mBTUVx3gwOe7sryHYP3I1G7KxDee5hGPOQGM4gwTHQCHK7ieEBOmFn7
	hDWurIWYmKLBgJOoO+jmFEAZrJBe6D1EuQTLNoe06IRARM292h8JPwl170FpUGuwmUvHsfaSM/C
	LlDfKEHm1x42u6iVMl5tN7QotnQ4ghRpg2ZSxqnIAe9RybzUMiAgxbnqUgxaFTt8/sZEbdWoyBa
	Sf1Y7Qqd9vxqz/+oIGU13MicNj4braZjcn/356YDFTnhgrF3B38r69F7uOXu8KcGKqGRCjjmUUQ
	sAA9E1UKLIjL+CQo3UsiloVbWK9L71MA0qg1KnajaQh4tWsFXO0I=
X-Received: by 2002:a05:600c:6215:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bd9e11ba15mr82139415e9.12.1797596749461;
        Fri, 18 Dec 2026 04:25:49 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:49 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 22/51] ceph: use the target inode of a LOOKUPINO only if it succeeded
Date: Fri, 18 Dec 2026 13:24:56 +0100
Message-ID: <20261218122526.3429257-23-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

__lookup_inode() and __snapfh_to_dentry() take req->r_target_inode
even if ceph_mdsc_do_request() failed.  If the wait was aborted, e.g.
because the task was killed, handle_reply() may still be running and
release the target inode on an error, or the inode may still be I_NEW
and unfilled.

Use the target inode only if the request succeeded.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/export.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/export.c b/fs/ceph/export.c
index 1466c46f0691..7e32e35092e9 100644
--- a/fs/ceph/export.c
+++ b/fs/ceph/export.c
@@ -159,7 +159,8 @@ static struct inode *__lookup_inode(struct super_block *sb, u64 ino)
 		req->r_ino1 = vino;
 		req->r_num_caps = 1;
 		err = ceph_mdsc_do_request(mdsc, NULL, req);
-		inode = req->r_target_inode;
+		/* handle_reply() may still run after an aborted wait */
+		inode = err ? NULL : req->r_target_inode;
 		if (inode)
 			ihold(inode);
 		ceph_mdsc_put_request(req);
@@ -268,7 +269,8 @@ static struct dentry *__snapfh_to_dentry(struct super_block *sb,
 	req->r_ino1 = vino;
 	req->r_num_caps = 1;
 	err = ceph_mdsc_do_request(mdsc, NULL, req);
-	inode = req->r_target_inode;
+	/* handle_reply() may still run after an aborted wait */
+	inode = err ? NULL : req->r_target_inode;
 	if (inode) {
 		if (vino.snap == CEPH_SNAPDIR) {
 			if (inode->i_nlink == 0)
@@ -281,7 +283,7 @@ static struct dentry *__snapfh_to_dentry(struct super_block *sb,
 			inode = ERR_PTR(-EOPNOTSUPP);
 		}
 	} else {
-		inode = ERR_PTR(-ESTALE);
+		inode = ERR_PTR(err ?: -ESTALE);
 	}
 	ceph_mdsc_put_request(req);
 
-- 
2.53.0

