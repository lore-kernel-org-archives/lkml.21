Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933989;
	b=v6HPCMB0/S7bQV1kQFRJU0CVALW/eVYQRgt4vnnmlOxSfXLinanG9VouNTzHORroHxk/
	 3fQbPL2DKK2nM5w5jLTc2U4cI2w2rMJjd16835bnqL3DTTQBstgWoNKFSdHNCWrd4SBcZ
	 UyEE9WhKE9nVR/uZLYHu+1WVQNlibxcMxJAUJIDleh788XGMUQTTaQVhYA357yUq2diev
	 VsETCGjcRZKPjbIyfHRsjmPFoT3lTJParzOl8LfougL+y2lTasBBQtzKwie2od+OVPbUV
	 BHspX0zDRCmhOCoTiQNi0vnsMI2fd7YMMYdsTDYwVl+ZfL8VQYmO8bk/BXNMoSm5Zbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
	b=b0h2OQZZ42HV3zPQV3CML77JdSzaZBMUlAadyspO56CGSZnEVtc4lIM6ugocjmL2tx0/
	 PleH9qs+dy8EMGbXc7nvQuiuANaq5N/wRtn2hMKr2iuMGCixrXUkK73XCoDlk5fSwoXB3
	 3avt+tQ/Vti1c2vYPDBdb5MxUlerbiexJu/S6qVo6QXVz5XDHBCEra4Ftk2t11iFgZ4Cz
	 zsS+pZlhH9b8xHh+1JPoeQLhO8mXQaVJUNg8fq5ZE2PdKNOVi/v6hYyA23Ben+mZnKayX
	 4VDLqCRzBZEepDGoT8NkDf54DPSVPhD25Ftq7IYG9AV84xkg1qbgA9bfS8244uptldQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ki7l6noS;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC758606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC758606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ki7l6noS
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so4893245e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933987; x=1798538787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
        b=Ki7l6noSMCa+MeU8fRrhLadKGCWt0nO3kHr3/YSMF9QYVuf312VYBsyDaqV3Y25ijq
         WXyN1vyK69Ao/3V3Wj1Oshn7P0gbKd01kQStqRJCewedBWXuwfHBg3t30xPMhxBhfKYG
         QIhROE9cdYc7k2hmuqoNiWjvLqDAINGh2xatLkEzOErWSRN2YjepNwghHtSG1NG5gPx/
         CPsaXFTGzAe4VARc1c9xqfLEZt33/2TjhjTje41laXasLpJ4C+rb3k5nH9M6Nvl57WAZ
         B5OI+d5ha5w4jqSjrNtY+8KNrCnVFCBG/MLknPb3SiVVvVQ1Ji8x4ZP8R4zcY6RpV28H
         Ft6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933987; x=1798538787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
        b=UXTSAUaRGl0wqypYQJAZxPIiI+Ca+ai6x49SSSOYqMMTasAlxvZwKDy+zsRpMHNckz
         +YSeJckwMr24gvdy523wwsc7GT3d4HXNs7hLQ3/Q9i4Th75dQiYul9jZbh0wPbQgOTVz
         RxdA6b5q+QQT+TlRfHWWXoRclk7G3ev2c8EGa+U4C7yXBQlBds2nG/+mdMxygBNSGx2l
         6Bs4s/T+No7OVedn+nt4nNDCa3PqpMrLscwMDB8TfiKn5ubXsDlclNWcKzfGnn7xoySh
         6E2sfHt+k7eOciuo4bYjx18DahHRZVxrVmFuDOCx4t5vdANvVNx2U6+ObTQOtOADafkg
         Xy9w==
X-Forwarded-Encrypted: i=1; AL+hErFfSThDxxUYWebdtl8p1sEhHfnySiiVk3ZzaLkR3FAFBOvLT12ELYGd/AzuqGCega0nxn4wbIbSgh3iv/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4I58ymRcIwIGJ0GPE4wjeJL1StQU73PgfkLTSRNMcYyFQiorf
	OXyczL8E+SRu/SAl8jRWxxVF0FpcTdDCR2Ikbx8O9Ks2BOnZdwHvrO5R
X-Gm-Gg: AZFdTZc+U5PnsIlUSiBMqcJ92W6z01qldLG+HDqKn6+RaCGWJYzZcmi9MLg8kCtjGtP
	fGK3srhQka1erA8PEZB5TTWOlvruVfAbc32RV+cx0TZZNobLvd8PwkIXBvXkx1mcxgz30VGFEvW
	xdx/hSCq79iDvsUZB2y8sT056OVfoCH64kmAxl/hg5aLitz7FFk83rUADXB0iHAg/pzrclw8DiP
	65XHnYPgjEqbYrOIGPQYqYaoY8U6z7NADrYyewvjmdK3i79TvEBF1yl88hBCZ3R4SVOsQE8jpJ2
	qyqWd3/MMjxCNprpqKikgugcaVdMbzhF2M6VEz5rGRBS9KMLAYEta6gBUbkwlaL9rGFfa7kWXb3
	WkKpSxDL2FgTlHD6UCGVwFB/+fzSV3eNa8FAuOD59cqDYbdYHy2pZdVDz64/oqZ1T+UO7+yu8Sy
	Z0EV4K9jgD76Hjfzvuccalf6273rVhZDpM8j9SDmLQtTxqkHChSaYcTSa7Bp2q5GctBU9Qk0SEX
	EIkwKa2xQ4oaC7NN0uj8f/5Vb3T2CF0c4xCYETTEQyRjYxWzHzW6lKjBABHyvEvOtIWFJshSBqe
	UG7owGePUdc6o7rROjcTz3mHntLCTMXBi1KjdHFy2yYWuLNlD2x3U852mtdp8tCU5LddMl6ld1P
	3ecd+A8XXLVeylKRfNx+g5qt0
X-Received: by 2002:a05:600c:46c8:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdcf8b8a63mr28182985e9.26.1797933986903;
        Tue, 22 Dec 2026 02:06:26 -0800 (PST)
Received: from DESKTOP-V28CTA4.localdomain ([37.111.138.171])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm288139995e9.5.2026.12.22.02.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:06:26 -0800 (PST)
From: Arbab Haider <arbabhaider649@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arbab Haider <arbabhaider649@gmail.com>
Subject: [PATCH 6.6] qnx6: fix divide-by-zero and silent magic check in qnx6_mmi_fill_super()
Date: Tue, 22 Dec 2026 15:05:58 +0500
Message-ID: <20261222100558.87636-3-arbabhaider649@gmail.com>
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

commit c882cfcb917c5e203207821297cd920a83bd39bd upstream.

syzbot reported a divide error in qnx6_mmi_fill_super() when mounting an
all-zero block device with MS_SILENT and the "mmi_fs" mount option:

  Oops: divide error: 0000 [#1] SMP KASAN PTI
  RIP: 0010:qnx6_mmi_fill_super+0x228/0x870 fs/qnx6/super_mmi.c:68

Two issues combine to trigger this crash:

1. When sb1->sb_magic does not match QNX6_SUPER_MAGIC, "goto out;" is
   nested inside "if (!silent)", so mounting with MS_SILENT falls
   through instead of aborting. An all-zero superblock then passes the
   crc32_be() check because crc32_be(0, zeros, 504) == 0.

2. The second superblock offset divides QNX6_SUPERBLOCK_AREA by
   fs32_to_cpu(sbi, sb1->sb_blocksize) before sb_set_blocksize()
   validates the blocksize, causing a divide-by-zero when
   sb_blocksize is 0.

Fix both by moving "goto out;" outside "if (!silent)" (matching the sb2
magic check) and validating sb1->sb_blocksize against
QNX6_SUPERBLOCK_AREA and sb_set_blocksize() before computing the second
superblock offset using a 64-bit addition and s->s_blocksize_bits,
matching qnx6_fill_super().

Reported-by: syzbot+6a0633f11d3fb88860bf@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6a0633f11d3fb88860bf
Fixes: 5d026c724220 ("fs: initial qnx6fs addition")
Cc: stable@vger.kernel.org
Signed-off-by: Arbab Haider <arbabhaider649@gmail.com>
Link: https://patch.msgid.link/20261120220355.137600-1-arbabhaider649@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/qnx6/super_mmi.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/fs/qnx6/super_mmi.c b/fs/qnx6/super_mmi.c
index d282c2c734..cab02d61c7 100644
--- a/fs/qnx6/super_mmi.c
+++ b/fs/qnx6/super_mmi.c
@@ -51,10 +51,9 @@ struct qnx6_super_block *qnx6_mmi_fill_super(struct super_block *s, int silent)
 	sb1 = (struct qnx6_mmi_super_block *)bh1->b_data;
 	sbi = QNX6_SB(s);
 	if (fs32_to_cpu(sbi, sb1->sb_magic) != QNX6_SUPER_MAGIC) {
-		if (!silent) {
+		if (!silent)
 			pr_err("wrong signature (magic) in superblock #1.\n");
-			goto out;
-		}
+		goto out;
 	}
 
 	/* checksum check - start at byte 8 and end at byte 512 */
@@ -64,12 +63,9 @@ struct qnx6_super_block *qnx6_mmi_fill_super(struct super_block *s, int silent)
 		goto out;
 	}
 
-	/* calculate second superblock blocknumber */
-	offset = fs32_to_cpu(sbi, sb1->sb_num_blocks) + QNX6_SUPERBLOCK_AREA /
-					fs32_to_cpu(sbi, sb1->sb_blocksize);
-
 	/* set new blocksize */
-	if (!sb_set_blocksize(s, fs32_to_cpu(sbi, sb1->sb_blocksize))) {
+	if (fs32_to_cpu(sbi, sb1->sb_blocksize) > QNX6_SUPERBLOCK_AREA ||
+	    !sb_set_blocksize(s, fs32_to_cpu(sbi, sb1->sb_blocksize))) {
 		pr_err("unable to set blocksize\n");
 		goto out;
 	}
@@ -80,6 +76,10 @@ struct qnx6_super_block *qnx6_mmi_fill_super(struct super_block *s, int silent)
 		goto out;
 	sb1 = (struct qnx6_mmi_super_block *)bh1->b_data;
 
+	/* calculate second superblock blocknumber */
+	offset = (u64)fs32_to_cpu(sbi, sb1->sb_num_blocks) +
+		(QNX6_SUPERBLOCK_AREA >> s->s_blocksize_bits);
+
 	/* read second superblock */
 	bh2 = sb_bread(s, offset);
 	if (!bh2) {
-- 
2.53.0

