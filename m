Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934004;
	b=Jyxp2QUYa23aDagKUxXbaMYp2ptqkJol7NEuLtr+eRLt4K97xYaeWwcHUNwVoH/j5qEA
	 ClzTd2qGhcNHDYe04JJfcLQf29Ce6EiqsDmfeujNyKl6vOqKvSX0UnV2uRBF9TULkuTQH
	 5jKVmgsL05hZ8L7wwbbhOLlSBXmuMesP/8bx8hCputwvNFWegXsJDps6TwTLUmHFwfoY6
	 aIpnmDMX4lUYxgAH8tapblfvBw+6QGGpQNr6UJWFnHBjkpVLK417F6JTDjQ34IwrDAjK7
	 Vbhm1BrPE8PrdFZ1TYExxCEkpNaJHpjcj51PMtS/Y7B6jnHsiYsWG2qiTlmYKWNKQ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
	b=M7338fQ4PpkSrAg3Arc6T2t5XQ7YreuM275E+p/hoMJnPb1JbDjqjp7DlAfEA5N1wFrg
	 SuYo3i9i6bxJZmpkR9ymvtdn6CpGACmOz2S3kEsiZ1y5/fvDMvwoNp6VeOfAHMwh1HalD
	 D5ZkenPi98NKSzNyR1Dl2JYF1yyIo0TrinAd1412Cfndk2oZCmXo9aESrqX5A5YM8EDbB
	 oiPABkfiiSbMYXBZtRFjkTPCua8q6aIPZMvLCeioYmhMfNA6ESH4EdBRQwaxQsQnRKSnp
	 d6kVNedEiL24BNE/q5BaEasXtn6LA1PcdaP4wUh6d2BCcQF26AL5kRVVqvLixy6xQxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wG5WakJW;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517C1606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 517C1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wG5WakJW
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so4290575e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934003; x=1798538803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
        b=wG5WakJWFE3Fvc7IXN0wrma9Uoh5kGc1cir+xN9ofT3onMsrmKme6cZk8YLAmgZNPo
         aQzwZPtOWenbmWHinXpGoX/SdS1TOq6a3hzns0mKdf2LOU34hDDVRfPbhPTiirmaSv1w
         5nFfJX4/yc2dGBw593E7+CrUHHEiTMnTHZoBKeXkvKwBoLuWuaTiN5llH/ToJVyujcI+
         TSNjA38RDSge+l78OaApqQH6+I1EPblKiwLXpbk1HZa0Z60cy3Z+jCJu7VJR+x2gAOwu
         0KAovTtaYmwqp+71HVh8poF6kTYcFPdSOF+Vx8Gnd9zA0nEBRDtenJ1vNEkVq0E19z9Y
         UkRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934003; x=1798538803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ENFqNOHRpvLCn2HH+zUQrDVR430bMTZkPn3CGD9MMA=;
        b=SqeW6Sx+mPLztrY3l9rIpmbH6Stbbsd1VkZjrJ6jVpZ48x+z31FqnZ3ZonPyzAQ8tn
         Y1B8ZychEXnODO/NxAksDZaQPmpTgjbamkMugZKmXTn+Ik2zNtbBsExmISOfnw1OnwJu
         ivekleDqJr70FKmwPSEFEBfbsjD6U/K4RU7Y1hxa+d42EzeBXGdvxY2yxI5wHuBiEpyz
         bQ7xi98mk45pe0tlJi1ff5OGzi8Bm/YWEr6HAFZ1Nige/vWlDGIOUHYy32DTKoZiDZ/k
         +semIGNqljQKla+aPHPmgKIZLwx6H7c2k8HTMtnsnGm0/4Mu+U2h7IMQfb/hv4KQDUg1
         Jq3Q==
X-Forwarded-Encrypted: i=1; AL+hErE08V2cwIzjifN2ubVCHnyItdlP/aUB3Z5omiymbnm4YVF0vwdp3q3KZVSrhiw1MsaUH3OXUUpPsoLpLTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWJFLQfo7v6YKVav1lJtRVs89YW6j1fXwXEQtZt2eWlUbEs8WA
	jVrUwIW3//QuqqrEkKCkaWhoq/vDL5LltxqjKpR1laIo1iVdoDLerTzH
X-Gm-Gg: AZFdTZdk9X+M9kNcdhMV35gqp2GXSn/aYGhfxu2/6kGUS55CW2GF6eIWgy4WKBI6H7G
	A8hWc+nVaniXvIWnZTs/VXhLhNfwI0nmQNC1t96qwUEtBud/qC0k+YMERpdBb3O7k2Z0qfclWxS
	6NKD+9np47GSPBHLB8WfMBNNPBCuZjkoZnnahId9gpnoX6XUS61llISJ4BPUzAsL4vdEZNAdIrm
	WYX4bPIJoCX6MAsBKR1foVzWYmx6X6hUZsq8wgvarMRSWBbupnOxJuiOOwKWJJs9WS1rXYiqINx
	7R6dSHziH85D3QSl5xVIiuSionTJ+xauCU1hYUozLJPyhDhYQM5Ft3oopT3Cy1kSfOr0Iv7Kc6E
	WfBreq6irxg18ISpgxxo/jKVmPKifT5PDeP+fi4AsFuCYBcrlYB/ZfThBwh1mgFNs2pwqsxgzQg
	n8cshAXtzis0nJT1ADf9QJlZ1KlVThkbVqYKS0KrfTg2mncenxoKK1MsXz1crWHUnRy0utkPVE6
	DaVlKzK0pzN0bik3mF/9tsd9z6ujXgFfKowMf8mrxdl+e8TP7p/NZgcduUXLYf9UjF3M+6fPLvu
	14p6yoP3+Zj595jZaMQu392H+/GXUcTcvF/Z8P7Rc39pp9P5K2IDOWWsURBLgBlem3DsHP5XG6u
	+ueg=
X-Received: by 2002:a05:600c:6287:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bdcf80a2f5mr29464085e9.0.1797934002575;
        Tue, 22 Dec 2026 02:06:42 -0800 (PST)
Received: from DESKTOP-V28CTA4.localdomain ([37.111.138.171])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm288139995e9.5.2026.12.22.02.06.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:06:42 -0800 (PST)
From: Arbab Haider <arbabhaider649@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arbab Haider <arbabhaider649@gmail.com>
Subject: [PATCH 6.1] qnx6: fix divide-by-zero and silent magic check in qnx6_mmi_fill_super()
Date: Tue, 22 Dec 2026 15:06:00 +0500
Message-ID: <20261222100558.87636-5-arbabhaider649@gmail.com>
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

