Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933970;
	b=iV0JrvSUEI6QK7u5FLwSG66BSiimomoHeSaVPS3+Th+f4bNvmGGS+Tyb0HZfS/ISbGWv
	 W4s2OKE2TiYDLKjdmssB6fXZVoZYbM0U1TmytesHICVk2uaMib54EBlEuPEwacgOUYD2z
	 WOV6So2cWgjbOfAq9zewVdy1cQ6eIHbF2+xXQM7/K73zrhpcZ9qiULn0v6/vvbxQkdxOA
	 Gd2YIOvzmbWCc3oaJG3OBwBkCJd1viV6K5e2lFXeV95bFxSfXFzS9eDFcaPmxwwZcCBnG
	 9Brrj/Fcy7vZAY8Jkxqu5Qqmj2ZZxPuRNCE9YjCyI/eu0RmNUauU1V6EN97IJoJr9KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
	b=5UJzErYeWf3Oz2NeuuC8jrli/rUJZRxXLjS0lnp9wr8AXtOmlolXwhovZ27bcd8bPjnc
	 Zib39F6vpcVee8DrMgKI7p8DDHDKGXITA/AgNq93pk1YqNSNAHCYuFqE9WorEF4gJ75XG
	 O5TmWT3MfhI4q0DOrCcD9wqAz1l24AxSrEC9xBft8eSO4zKzXrfQ0Mj7uG3rm7PQnyL3B
	 I94juVQl8GTKI39NRGMFzKlsiI3k9gOqTJjnF1D2dX4mVGaIVbPGq5rz4Xu7Am+RHQBrr
	 y43taS2xifpI1BX+OO/+fciyJRkoFTvs+x5chf1CAjnf3pjKudhHFYuCFcNUxxhUrdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiFmV7V0;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF434606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF434606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiFmV7V0
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso4582065e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933968; x=1798538768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
        b=qiFmV7V0QxKfoUpGsWs3oAXi1z5Qf3Qc5KtnPVXn0RS7w0KlTTk1LpVTMXYzuSkSO/
         A60Paosbpt2om0X+uWwf1r6GkIGOi/AUrQ74+HzzRr3JqRA3CCB7tx3Nws/qTdRlsFJV
         NAh6TLc1pNJ/8w2Std50JumP3yUhnRQTai2hxCAkst7mmuA6hvgIMAKrPYq095TuWrKt
         zivyRWMbxmxmROXchWQDjwKBESoHCmKswIIIu62xIWOwfH5mwH33lA1jViwcHwyhpRum
         PHPVe2WaUc0Avf2Yn+utyT+3AaN8fLsdbM9T/2wNW5tpUcGCiVcbwgYuD0ywRAB1jhoq
         uCQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933968; x=1798538768;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
        b=aFomY1S2cri/JXi6STr2NXtxdUDHTpFnjBUNk7e8pHajGkDAIfjVXG7HrjCxTN/Ck/
         iHTEmvd/gGlXJ7MC2II2pLFKYXJygNRdWNy9CtKgjsO6hkzlwkTaDqos7dqbSHkk4p1d
         Tc2jgPAEvUBFZJvH9+CJ/7QY2Ca/M5TKftrRjoXxsLlUP0qj4cGPNjAFpeP+aJYqgpEU
         ym699nqqvTMAXAK/y1akabtid7fqYk99zLqcHGg4WgrT/5/HFQ65sgJGHxg68455DH5Z
         rUvjwa3KhDfzm+nu4xU1Eg8DrkI+jRCUYr87HN6m/Vl9/WRl50XYnqGqvfD2iWuDuTrL
         ZixQ==
X-Forwarded-Encrypted: i=1; AL+hErHPAsix7l7ALoJnExd6cmIFgHUYozvib05qbLFHgX0LgZv1FTew6r99ZItUTkWlBA5rUlpUlnsZcpNBl6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeFAKbm5Ijr0f7d9vKEI0v/AI0+iR0wWMbtvKYXxskc3m+C7/v
	yJvWBNqecpRzRW5w0y4i88oNvorD4J5KxzT7IaUOb85akDyXUm9j5LMJ
X-Gm-Gg: AZFdTZcStFHBtXqb3/PpKEdTe8t+wOM/Y1hJacioi715KdICf1Y1QUVRyKex1XU2m/r
	+k//D87KQB3MHpJItcXfWmdDCteeHdT0mqihe3LPTxiVlIdD9aaurW4SO9+qcoBZubMOKmXXAMC
	a2Brh3yEwTrO1hzxQPxnjOeM9cgnPvAG0fB3VsFyGfD/j7h0TseDNIkrNNNDXZhkjgyFd5Ua+XH
	0UbIkp+dBDG8MS7XmJAyKOTeqhLh8LIkF4y3BsGB30irYWbXSEJKb1qfTMniDfJjI03Nd7UxqA1
	/gK3Otdb5Otxfk7EtIGuRNN/YLlwQQj0d6mTy5ZGVwu1vnw0CYTbLrHNZPKotR4T7Vs4hWk8lxi
	O2AnzYnIzav9MXuqTk2KsjvqAeLcoC9a2nzxYB0b5Q0tlnPmyqEaIym9gH7jIL/sxHatDCj9rM/
	ImxwRMVaqjw8fGipVhx1OgqofiHYtBAO54ns4HDSRCEI78mCZIcMM7q/N2GCcSvsknxqZdyZcQb
	ZdtI+N0Jy8BDD3MSFl+V5mGO6vD1CXb+pWO25FI7Xg6Gg2nBGeojhL6RNvmJEZ/fAP/U5x9sNlc
	e1wQbWr5QYuj1GFbkXTdsOvKzAYKzSTQxFxsQnqcAVZy7182h0/zc854CzxfRS4HZ7xW2xIKGgJ
	+dME=
X-Received: by 2002:a05:600c:37c3:b0:4bd:cc46:8669 with SMTP id 5b1f17b1804b1-4bdcf8d62f3mr29882915e9.22.1797933967894;
        Tue, 22 Dec 2026 02:06:07 -0800 (PST)
Received: from DESKTOP-V28CTA4.localdomain ([37.111.138.171])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm288139995e9.5.2026.12.22.02.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:06:07 -0800 (PST)
From: Arbab Haider <arbabhaider649@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arbab Haider <arbabhaider649@gmail.com>
Subject: [PATCH 6.12] qnx6: fix divide-by-zero and silent magic check in qnx6_mmi_fill_super()
Date: Tue, 22 Dec 2026 15:05:56 +0500
Message-ID: <20261222100558.87636-1-arbabhaider649@gmail.com>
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

