Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859196;
	b=oSG31VpIM5JNseedSbWEUWxPjKRiv7JJlmNACt8fwmQyBijYk579002PEH6fC89hA+yq
	 NWZNPoHLIaFeCtLehjz/A3Z0Op6j2vvaDRd2cOAH+eAJ1kRKTKVAq6aWMS3oBVtxo3nUc
	 ssEFl2+l+OmGWqoXTGIEu/1kL6B6IXy0ZEF1d55VvM0ft02i9GT7uQcP6+az/JM7xBwcR
	 X9fDcP4NkeupNY2AE5fwYoLAKT1g7bnJxWhCp5afV2vr4EfoYG+gmEPBLmI0zf5eCr8Fv
	 kCLwe/HmjWhI4Zg8+P2T19iLAgJm8MZJ+xOu+2PqJmQa6v8eYqSD9RmVdAhbdQOA4FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N4E7RL/bDisP/ATujHpvYmIQJxehfBwtXgbV4IGT3R0=;
	b=TQukOYP6Vz8syb3jY8kebq0tujYDcOqqg5pG/9Q7RyTWxKbmuWU1Yo/EAckS4/VC957I
	 ad0ihFN4AYiBhvCR9YjKDzs5o+8HQKvXevZ6kHmfVfZWTRUGCqxbKw5CmYfdhdlyK7Nvb
	 ZjlUpaOah73sQfzJ2EDk/KWVFJNGDcYHkZGHZxFVl2J9pUHYdcvUusnmlifFnoyBoBsh3
	 BjIrA2NgTgO3B1jTh+KlZgwmFI7w+z9suzgA5tCf1A8gZ0inVxWNsAiW+oHs6kOuRe2xq
	 55giua1heRjAi4KGd8fXPIk+RVSStzSkXC+i0HSeKvs/94SKdl7k3TS/ZcZ9yn7uO3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GULWQfPg;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C25606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GULWQfPg
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd999df950so30029285e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797859194; x=1798463994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N4E7RL/bDisP/ATujHpvYmIQJxehfBwtXgbV4IGT3R0=;
        b=GULWQfPgqGcfa01q6iAIizU0G/8rXFqXgPjr2Gl/1AbVoKjZZ18P7aOOZFfWnNMxBh
         2h1p9ulD67r/9ihqsTjlzdBA1pyNRrl1KqIXG4PPgH4pOPrapRF6dLvTXDLH+Fh3lo/s
         ht0fyD9MUpoAkkiVNgwxmR1TjAlB2MS2vT+ntacA6rFyCEF9lJPQ2HIu7s5S0czR/t2l
         NgqnBGOJlJfsZvsdzyB1I9RUYX+TQn3C0wDNLcaBYxp5vzTpGJxOWgo4XsclORQDWEKz
         EHv+CiRH1XV7mvSNupYVwPS1MFAAFxEiXiT4BspefubYuddVWHFipOtskqPyg7aGhwcp
         aFKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859194; x=1798463994;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N4E7RL/bDisP/ATujHpvYmIQJxehfBwtXgbV4IGT3R0=;
        b=MHNMdW47uxPKu+Em50aLuyeXeiiMoUJ23pI9Ntpmoueswl3RLtmbQu1UXp4T3iFQR0
         IDnRY32BCEROlpfSqQhl43xsuOjAi4ZQMrx9aNwJVeXRABJWjI8KBHw0Xg6qVuGFdkzU
         rWDa99wZcZRmRM9xR7EhMtxmFUx+w3bxb14m103osYnAsItH7Kv7JpGJXAaekaiwMpOQ
         VWqcqsaa5sHmtE1023WvLsv20pxABDWMPm9Egvlt4xc1x4C+ps7ITbFanaPUSciZwn2z
         cwPYu7oJbwvum7jczuiMQclosC002woGOkjwcTfdzS1BELWuHDxRpkVcAvi4XLUMZa93
         aPBQ==
X-Forwarded-Encrypted: i=1; AL+hErHD6udFPBv1SCMSmGSVn5/hXoKadDelkGlVk6lfJh7Uw9j0desLevevw/ZtQhW916hNnjZL99Q7KHLRc8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6ba4MT5UU4kw94+10idGrEPqogJFvxvM7yuSDXRrdnE0rUWoK
	zHmyRZb0o50MuD6HJZVTED4ErkBNtrckWSEENMLYLsRDDXdqqamAgs+fOunFI8qw5bQ=
X-Gm-Gg: AZFdTZfLZjDGZ87cM2KCFO5vGMQF5BIkBauaLr4vd6V/+s/aaYCzULNHxvf9f+nV7km
	ddFDCuLy5OI962eapTfxCI8MXA69+7eCm4PQ+rqleyElcVx9wUPYSgxaZXwiqfsdHJ7VhbNei7A
	A2zlHdDLQwQ6mDduP9lhaZte1MtFTRIijvh/FPvdAwrypaxqPW+kdzo8W3KslxvhQ/YD0+2KFIb
	o5YVzEt78M6ngKT2EkDaeTqSQEsdAIQQtL5KhWL3jfg7N33cJlEvnHz9y2djRnctHfbjcJXuQFO
	zOwwkU6uen857daC/RCXUWdetZ592fMg4TKm9VsNuOv4i5h1TiPIIrl0lxQvjs7BaMoqMJjFMHx
	pNHFdKQwDMdPpMcihf60EW8zq6gee9yCgVMFWCjTvfzNZcroQ/BEyXoXu1VPw5w6faYi9V4Gpry
	jYm92R9IsmK5vE7XopA6104qaIu6uLYebmcB57I2sS6BF62B2wBrtby01rblBiASLaPCntrCUHt
	Z6Ns4n99+L4glArC1dHdMDxlhzP+cJLKIVR/CSqz1j/ESY7NoiD4wRVJdTABzHy9jdRnaohNHBP
	38mgwl9Q4QQtpvMPgti4TCO9xoEkjhGzSes4C1FA629ZvgQcbYriVkk1NUttgV1dbJV/5MjuLWd
	fnrfOLLF+G/n6PMq+HK59AYfmDBAxZA73vSPUTBZibzEb+iD/oqs=
X-Received: by 2002:a05:600c:698c:b0:4bd:b787:3d6c with SMTP id 5b1f17b1804b1-4bdb7873e21mr91908575e9.12.1797859193935;
        Mon, 21 Dec 2026 05:19:53 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm203804935e9.9.2026.12.21.05.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:19:53 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v2 1/4] netfs: pass the kiocb to netfs_write_begin()
Date: Mon, 21 Dec 2026 14:19:47 +0100
Message-ID: <20261221131950.787808-1-max.kellermann@ionos.com>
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

netfs_write_begin() gets its folio with __filemap_get_folio() and
FGP_WRITEBEGIN, so it loses the IOCB_DONTCACHE flag of the write, and
an RWF_DONTCACHE write never marks the folio for dropbehind.

Pass the kiocb to netfs_write_begin() and get the folio with
write_begin_get_folio(), which turns IOCB_DONTCACHE into FGP_DONTCACHE.
It also passes the length of the write as a folio order hint, which
changes nothing for mappings without large folios.  Ceph is the only
user of netfs_write_begin().

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/addr.c           | 2 +-
 fs/netfs/buffered_read.c | 6 +++---
 include/linux/netfs.h    | 7 ++++---
 3 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 66aeb41d0a73..6eb1b88c4138 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -2501,7 +2501,7 @@ static int ceph_write_begin(const struct kiocb *iocb,
 			r = ceph_write_begin_noread(file, mapping, pos, len,
 						    foliop, &dr);
 		if (!r)
-			r = netfs_write_begin(&ci->netfs, file,
+			r = netfs_write_begin(iocb, &ci->netfs, file,
 					      inode->i_mapping, pos, len,
 					      foliop, NULL);
 		if (r < 0) {
diff --git a/fs/netfs/buffered_read.c b/fs/netfs/buffered_read.c
index 69e68ef0652a..3eb7e41e4ef1 100644
--- a/fs/netfs/buffered_read.c
+++ b/fs/netfs/buffered_read.c
@@ -736,6 +736,7 @@ static bool netfs_skip_folio_read(struct folio *folio, uoff_t pos, size_t len,
 
 /**
  * netfs_write_begin - Helper to prepare for writing [DEPRECATED]
+ * @iocb: The kiocb describing the write request
  * @ctx: The netfs context
  * @file: The file to read from
  * @mapping: The mapping to read from
@@ -767,7 +768,7 @@ static bool netfs_skip_folio_read(struct folio *folio, uoff_t pos, size_t len,
  * Note that this should be considered deprecated and netfs_perform_write()
  * used instead.
  */
-int netfs_write_begin(struct netfs_inode *ctx,
+int netfs_write_begin(const struct kiocb *iocb, struct netfs_inode *ctx,
 		      struct file *file, struct address_space *mapping,
 		      uoff_t pos, unsigned int len, struct folio **_folio,
 		      void **_fsdata)
@@ -778,8 +779,7 @@ int netfs_write_begin(struct netfs_inode *ctx,
 	int ret;
 
 retry:
-	folio = __filemap_get_folio(mapping, index, FGP_WRITEBEGIN,
-				    mapping_gfp_mask(mapping));
+	folio = write_begin_get_folio(iocb, mapping, index, len);
 	if (IS_ERR(folio))
 		return PTR_ERR(folio);
 
diff --git a/include/linux/netfs.h b/include/linux/netfs.h
index e5961450f3f1..c92f61d475f1 100644
--- a/include/linux/netfs.h
+++ b/include/linux/netfs.h
@@ -435,9 +435,10 @@ int netfs_writeback_single(struct address_space *mapping,
 struct readahead_control;
 void netfs_readahead(struct readahead_control *);
 int netfs_read_folio(struct file *, struct folio *);
-int netfs_write_begin(struct netfs_inode *, struct file *,
-		      struct address_space *, uoff_t pos, unsigned int len,
-		      struct folio **, void **fsdata);
+int netfs_write_begin(const struct kiocb *iocb, struct netfs_inode *ctx,
+		      struct file *file, struct address_space *mapping,
+		      uoff_t pos, unsigned int len, struct folio **foliop,
+		      void **fsdata);
 int netfs_writepages(struct address_space *mapping,
 		     struct writeback_control *wbc);
 bool netfs_dirty_folio(struct address_space *mapping, struct folio *folio);
-- 
2.53.0

