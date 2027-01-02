Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880079;
	b=tyeKaDcd29WQsfiK6qGSZcFLyzqWqmL9kw0O3PiQDj1/deQZQUk9z5uhl6MeLa/RaYTg
	 jRTjG9nUyy/2c1o/A/tj+SwcGEYLCYac4G661Ou47HBiDa5AwIv9kuwH5jO+pGyvq82BZ
	 PT5IBC2zGcas/vv3gpsaLGbcIj5YQvLFgg4YP5y6iFzbxiniD90g8pNxlhSrI6DCIpqF4
	 KXu6v38mwaEDrrgXYqBlclL14HYEzO+NMju1jKfJecTfFBD0D3mTmvmO1liXrxtjPGlL1
	 pGVDZ0k7DM3nXYW/3FxoMB57Nt8UEk6HyCzOHadvlGe1MRjeexUc+/LfbzOzQ+MyO2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DrD4AtVVrOJ23O6Fcw2jYfcvZPM10zBRo7z9FyJVnMw=;
	b=v1noKwOGeZ2ZPVbSpuefL5TTNmA7msAgeKOgouuHqtqHMNquHMlKLaMkO78xWbzPqhkQ
	 ppPszW3YvBiv37pjpVYgCAgXi07KaHvr/Kgi/QjZUQa2CbcSD/Bl4N0eHCl2BcMdqMLWJ
	 N9wJwqGrwASIMGNFBZhvJuqt7vAot9d4eF+cKII1suUb09ONLAIC9WvSpJZFPHgIKGu2I
	 7tUIh1ScI8k94wcF0BjqkTDWb/AThgYa4W3cr+EPIMFz8ayQvEdspEOYXPfaHB57/OSNf
	 DwGfm2sxfijAupWR3Gl4d9n9sr26cNX8Q0wE5SWA33y16EcDNPHnRHCBH78jFCnWLcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qUxXMWtY;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB62606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 08:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB62606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qUxXMWtY
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso3963886a91.2
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 00:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798880079; x=1799484879; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DrD4AtVVrOJ23O6Fcw2jYfcvZPM10zBRo7z9FyJVnMw=;
        b=qUxXMWtYC58ej5YlTeaBPuHSWsTN4CO1sZAYj0beYD4yaRLKIMPNAtAB5Y0QuF6604
         T3ihFlmS4IExPMSay08tVNZrkR1FP8py0wgQ8tSRDvadydw68afMVvnYFDqavxqP34sX
         opMVfvNL0NxuCncSmtexk1J41GuQh93yjf+2RHU5E/YRR4rGaQt4G+a+ps0XMOwsqee0
         W56TDyv1cSCE/0ugfNLZdW0GLLkINwcQZ6K6YhQyFbR5gOzLse/lipn6QmAfXap3X3/d
         LbDv6mweRl0hMVXOtI7vlmWeQ6qxKuFCBOO6JDrf4XkhbAu7mXcKuazLnl2RICVmQmiz
         6jhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798880079; x=1799484879;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DrD4AtVVrOJ23O6Fcw2jYfcvZPM10zBRo7z9FyJVnMw=;
        b=keXCTJnisPbKPOFKHesCKG1jSfL1zoctndzvkDI3/pIylzd3O0i6X68f5pnkkTA3j3
         3dPPdxvtjONLWMvcgTJFEa/ffx92qGC+Qrvhssx1CNg1avD05paBKLhfEkRQmVSVf8kO
         OmizqRSl8aGt1iKvaxoCHUe5SmTVR8cdFoXj7VKY2Il1dkXRhf1NwW/GB39UQ+b0nCxp
         ZnN22H1JZCtPHIRbicT8fsHFupAGbT3TUMCRG/c3ids6eMZzxErHU2XjcDFUj7Md6Swi
         UJeSXGDkPGVORdLrotZ3P4Hhz3C8SDz5SRknh56hZ4R+hFWMrngqLw2Ji8rzJ4Ze6fSX
         2D8A==
X-Forwarded-Encrypted: i=1; AL+hErFH0hme23kKdzdHbuA5wJ0BJZupV3iXjHYpwhZZJMnAZjU5YpdszIafWtJ1dIIAYX7cQStcnJKVVPA3qf0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqcxDWhgwxv2OkzyEiBiogaed1CAD9/dSZJSFlpAQBZJTarUPT
	tbqC9uZLvD+8625vUqmX1AibGpgpbsIgNMJ9Nzh7t7Zu00baYLXkPol4mI65dG6mD9I=
X-Gm-Gg: AZFdTZc17xSzptv2dz48UT6L2PipEn9UTmmDysTFyei7GwY7yril8jfCJXIdmIW+3DS
	4GKWAOJndrDojVuDfam4lkOKu1goZAYuNLNbyj1ke64WbZpd0vJwykPR9JIv4aiagej7umQqLuM
	LIKePs7OhR7MpHF73ijSPh9vOoHC7lXflxUjsGRKauGybZCcKJQULnAE5h4kFGU0lQRNCjNDrHy
	kkHkR+rvInRWMjMwui0CA8Kbv2asIRFVn3CbSoiad1gahYH3wtHsJJRKK3pYbT0tq1oR0kliKZZ
	82VzkTqtREKxvGuZlIpxlYlXYea1Z5872vWxYq6WXL4SEUj1kNtmw98up3OV0VMKgE/gr/33Ish
	xJA/MSRBW+L6KQWU5HJpz6mKkMtjvf2ZhewbNK1KCpUtm/8x8IZbal39SkFxBk1S8sVYeSuYaM6
	Ohkh0GPa4vfh51rz2y5LQ2DuJ6HUSLh46mnZ1roMz3JMpxXOl0zRsbsp62N6r+3LeDeRC2HJfyM
	aPO0+oQOCUjt5NdoK67DrloAQ2MA3+o+u4T9yEBFEEt3X+X/8lajdYGhuK/CxE2CCNie5jsm1F3
	TSGMMJs1+Aj7v3VfIxW8tPtMbUtMdO/4rMHlDW0k2SToSMxpfaWbyu9zlDAF8HlNeyTKqZ3N9ia
	mlCUH
X-Received: by 2002:a17:90b:2250:b0:3bb:8a5a:f7da with SMTP id 98e67ed59e1d1-3bbbb4bace1mr25160401a91.36.1798880078704;
        Sat, 02 Jan 2027 00:54:38 -0800 (PST)
Received: from [192.168.1.199] ([167.179.65.117])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm30262882b3a.26.2027.01.02.00.54.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:54:38 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject:
 [PATCH] jfs: zero-initialize stack struct lrd before writing log records
Date: Sat, 02 Jan 2027 08:54:29 -0000
Message-ID: <179888006957.41408.9949400186254116613@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

lmLogSync(), lmLogInit(), lmLogShutdown(), logMOUNT(), and txCommit()
allocate struct lrd on the stack without zero-initializing it, leaving
unused fields such as lrd.aggregate and trailing bytes of the lrd.log
union uninitialized.  lmWriteRecord() copies the entire LOGRDSIZE
(36 bytes) into the log buffer and writes it to the block device,
leaking uninitialized kernel stack bytes to storage and triggering
KMSAN uninit-value reports when those pages are later compressed by
zswap.

Zero-initialize these stack struct lrd instances (and cd.lrd in
txCommit()) before populating and writing log records.

Reported-by: syzbot+a611fee16e627d7bf101@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b389d4e.6a70fc7c.20349.00b4.GAE@google.com/T/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the KMSAN uninit-value in QEMU x86_64 with the syzbot C
reproducer, writing the fix and changelog, and verifying the patch
before and after the change.

 fs/jfs/jfs_logmgr.c | 6 +++---
 fs/jfs/jfs_mount.c  | 2 +-
 fs/jfs/jfs_txnmgr.c | 1 +
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/jfs/jfs_logmgr.c b/fs/jfs/jfs_logmgr.c
index 306165e61..e69972b98 100644
--- a/fs/jfs/jfs_logmgr.c
+++ b/fs/jfs/jfs_logmgr.c
@@ -923,7 +923,7 @@ static int lmLogSync(struct jfs_log * log, int hard_sync)
 	int free;		/* free space left available */
 	int delta;		/* additional delta to write normally */
 	int more;		/* additional write granted */
-	struct lrd lrd;
+	struct lrd lrd = {};
 	int lsn;
 	struct logsyncblk *lp;
 	unsigned long flags;
@@ -1237,7 +1237,7 @@ static int open_dummy_log(struct super_block *sb)
 int lmLogInit(struct jfs_log * log)
 {
 	int rc = 0;
-	struct lrd lrd;
+	struct lrd lrd = {};
 	struct logsuper *logsuper;
 	struct lbuf *bpsuper;
 	struct lbuf *bp;
@@ -1628,7 +1628,7 @@ void jfs_flush_journal(struct jfs_log *log, int wait)
 int lmLogShutdown(struct jfs_log * log)
 {
 	int rc;
-	struct lrd lrd;
+	struct lrd lrd = {};
 	int lsn;
 	struct logsuper *logsuper;
 	struct lbuf *bpsuper;
diff --git a/fs/jfs/jfs_mount.c b/fs/jfs/jfs_mount.c
index dac822f15..9a2ee6ba2 100644
--- a/fs/jfs/jfs_mount.c
+++ b/fs/jfs/jfs_mount.c
@@ -489,7 +489,7 @@ int readSuper(struct super_block *sb, struct buffer_head **bpp)
 static int logMOUNT(struct super_block *sb)
 {
 	struct jfs_log *log = JFS_SBI(sb)->log;
-	struct lrd lrd;
+	struct lrd lrd = {};
 
 	lrd.logtid = 0;
 	lrd.backchain = 0;
diff --git a/fs/jfs/jfs_txnmgr.c b/fs/jfs/jfs_txnmgr.c
index 083dbbb0c..e4e7cfd11 100644
--- a/fs/jfs/jfs_txnmgr.c
+++ b/fs/jfs/jfs_txnmgr.c
@@ -1164,6 +1164,7 @@ int txCommit(tid_t tid,		/* transaction identifier */
 
 	/* initialize log record descriptor in commit */
 	lrd = &cd.lrd;
+	memset(lrd, 0, sizeof(*lrd));
 	lrd->logtid = cpu_to_le32(tblk->logtid);
 	lrd->backchain = 0;
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

