Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048746;
	b=J8mRUP8/N7EnQA5dkA/VDrXgvuvyArCdQuUKxCfrxl3Aq0y2Kv8B/crtOXNtwkpZpbpl
	 ofD6oTowy8st5WoAb6XbFtTdIiXAoXE0KFY7lrzOgba5hm0qgzDXAp8c+QooAvIwAb2Kt
	 1jbPAT7r0NSWaN6bHROdm33Dbbxxjrmh0+UK7Itk105eSEqjNkXjMaAOgvuhCS3EDSMj7
	 BM61Lff4xDqPk4jNumPJp03UZLqLQxr8U1xUpq+dLKOx6uV6X5SmQp5qas/G+2cmMKf1A
	 noajZpYjJeaH3/ApGZG2QXiwcZToF04/nr8pTn513F0qcQkxnzrIG6RCfkowayRsnMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e4hDPR2dllZa9Z+S/4ZgPc6QCV81Q9Tee5iF0wpBITg=;
	b=IXH8OQTzo1T/ayAN6P4qT/e6pjSrJzIfzOPXOtKEwxRpWduNGBTjlZTLwO+xaFNyFQnz
	 xWj9FCnvG7WaJW6lxNuQgauHFNggeqz64LfRzyGn+r/Gy7z5IyaBAWWG0klwMfcaBUDtt
	 oYD7ALa/3EDEfkaC8Txh9AfeGHZpX0V/pe/q7v1cUp8Wla8jbIkFuny1ubs5qhFmrwuvq
	 8icKxkX8jfyZh0kAhjv1DkiD5aqkzDPyPTSZgt2oxaHcu7RwfzNM4TWYPDlbmObNncypN
	 LFeTxgKpy6PiECqGrzaBKvvgi9DrbxtzpphodEmAHT2uSHe4cW1gfZwY5uT3WJ6bYFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azCvQw81;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E7C4606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E7C4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azCvQw81
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso3753847eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048745; x=1798653545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4hDPR2dllZa9Z+S/4ZgPc6QCV81Q9Tee5iF0wpBITg=;
        b=azCvQw81QlCU0hXw9Bys3GvBDTw9JZ/qjpgiAAON/uWYUpu/wEFRFAaagV+RXzww4V
         7jCC1sgJ3H+lXLHrELRuP5anbnY9EwysArZkJt6lOP/S+vnyi2iZPBUUMA7pz9tJhAw7
         MAiN+N3pgBaRQT3vNAnRCunFaW+wqxNXTg7qm5wpclpE/YL+rfd6bd1Z5m0X4OZMyKYp
         XLc3IEc7dS/4GY7+TdDt1FHJDUuCVPZCPnzTe+wUaaQPrKTXksHMwK1wcdM4xpjNT71b
         CC8dXRl/l+a2owuecTjcvLvE46LgdA6riXcvbkzarL6ckOOg0U117BHKLtgKE7QzyF2N
         2JkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048745; x=1798653545;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4hDPR2dllZa9Z+S/4ZgPc6QCV81Q9Tee5iF0wpBITg=;
        b=njfGbma+2UORq3hJXthE3jZzPrXccZ9IZ2XxaHM8KLU0IFgMIEYe6bxfLyRb1ofa3Q
         GH3xckL+YH7wjMY+gi3TZpAsxJod8eDp8cFE447dvFoIBd+2ZJuozBuhfWEIPlauCAE/
         KAWZO2X7hlaWRCNHYXD7im601N7h2TvRSRf3Ld0ezIphzXk3Tf4VDMxOEpcvBQ4ySt8K
         Cpz69XanbQ8iRokGqefbaP1aaXvcX9/WuVXz02C1cXH6CgK9JVZb6KoICLi8FV4PnSpe
         3QzoA7tuCP6iBAq4n34kyZuQci5pXjzPeRzk3W1e7U3TNot8gO7qtGXbKbNp6sFPbC4n
         dAyw==
X-Forwarded-Encrypted: i=1; AL+hErFBkj6RcVjdn7SW9GAblZ1O26tSBwYcIUv5ged+uOBBAeaALDDxCRfvdLUplHpmFRnHED075bjByLbDXKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0sgDXGDbtZIm5pSKbUl2swclbkWptI5f4EZL7wP1sjtMS46uC
	HbBd/blRr3Kjcm6jn5SLwqXlAUTF/ARtzymxCSIRZzuqp+asiPXGsf93TBsfqXCN741j9S/j
X-Gm-Gg: AZFdTZcgbrap8eDniTDLmVPFjRSU9vNSldRy0KN1GGJPNo8tAW4QDlcGFgt5B4GyDIi
	2TdIeCLk5PnDEnb5J5op3rkkaAFQ0ur9qL8nKMDHItWoKk4rnefCdOHcj+2272HqBC/tqPKssjv
	IZZK75olxT42j4TgNDfzwj7gQa+4vy/++n4MJebmzZG1+qestuWuIGbhKhQgrzbnhd+wwV0RDHR
	1sP3RKrtgkfvJDCXArVc7WxiBCgd03Yb893dAfjLEN+KBUIX7NBPG2j6OJ1m8csGch21sMZ3jnP
	Y9VWd5KFWIti1GJazPGvMghbBqhKFadw/NrUNQdV8Zfn3ha8749gYx10RUKjNjLF2JFNKLCS75a
	QfUw7VTi8g9mU2YHdoq6C1ziIJPcBuPz4SCDBCFt94CY8zr9Ll+yS7g4soQRQSbkyDJdNXIOtk5
	cn9iy4XpYUgESEYIlC7uRYnpoCCDAlr1Ctq3Xp06mOH+JAeAWF7tsI3Sw0lpWQjJzT4dP+pHJhL
	xpLZCcD0IlGv/oAGsW0ApWLeMjSxw/Q27/c4dBaewv+0SOewLpqNa/oMnjduLj1o12hMgUZ4xqf
	NoFRYQ9EB0INgy03bh39dYJobxDUf22cOF6p8zXo5VNhqFdi2xvWVTZuLYGdgjR0I+ofPjqCqzk
	m1eh61cOnRIpp6wE=
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr8941987eec.1.1798048745168;
        Wed, 23 Dec 2026 09:59:05 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm43863261eec.20.2026.12.23.09.59.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:04 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ntfs: validate collation rule of view indexes
Date: Thu, 24 Dec 2026 01:59:01 +0800
Message-ID: <20261223175902.94032-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

The $Reparse and $ObjId view indexes are expected to use
COLLATION_NTOFS_ULONGS.  A corrupted index root with another collation
rule makes the lookup path call the collation function with a key whose
size does not match, leading to a stack-out-of-bounds read in
ntfs_file_compare_values().

Validate that extend_sys view indexes use COLLATION_NTOFS_ULONGS when
loading the inode, require the MFT_RECORD_IS_VIEW_INDEX flag for the
$Reparse and $ObjId system files, and reject keys shorter than a file
name attribute in ntfs_collate_file_name().

Fixes: af0db57d4293 ("ntfs: update inode operations")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ntfs/collate.c |  4 ++++
 fs/ntfs/inode.c   | 17 +++++++++++++----
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs/collate.c b/fs/ntfs/collate.c
index 5417288..8a7f168 100644
--- a/fs/ntfs/collate.c
+++ b/fs/ntfs/collate.c
@@ -100,6 +100,10 @@ static int ntfs_collate_file_name(struct ntfs_volume *vol,
 {
 	int rc;
 
+	if (data1_len < offsetof(struct file_name_attr, file_name) ||
+	    data2_len < offsetof(struct file_name_attr, file_name))
+		return -EINVAL;
+
 	rc = ntfs_file_compare_values(data1, data2,
 				      true, IGNORE_CASE, vol->upcase, vol->upcase_len);
 	if (!rc)
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index fb84328..1003753 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -1097,6 +1097,11 @@ view_index_meta:
 				ntfs_error(vi->i_sb, "Indexed attribute is not zero.");
 				goto unm_err_out;
 			}
+			if (ir->collation_rule != COLLATION_NTOFS_ULONGS) {
+				ntfs_error(vi->i_sb,
+					   "View index has invalid collation rule.");
+				goto unm_err_out;
+			}
 		} else {
 			if (ir->type != AT_FILE_NAME) {
 				ntfs_error(vi->i_sb, "Indexed attribute is not $FILE_NAME.");
@@ -1196,16 +1201,20 @@ view_index_meta:
 			 */
 			extend_sys = ntfs_is_extended_system_file(ctx);
 			if (extend_sys > 0) {
-				if (m->flags & MFT_RECORD_IS_VIEW_INDEX) {
+				if (extend_sys == 2 || extend_sys == 3) {
+					if (!(m->flags & MFT_RECORD_IS_VIEW_INDEX)) {
+						ntfs_error(vi->i_sb,
+							"View index inode is not marked as a view index.");
+						goto unm_err_out;
+					}
 					if (extend_sys == 2) {
 						name = reparse_index_name;
 						name_len = 2;
-						goto view_index_meta;
-					} else if (extend_sys == 3) {
+					} else {
 						name = objid_index_name;
 						name_len = 2;
-						goto view_index_meta;
 					}
+					goto view_index_meta;
 				}
 				goto no_data_attr_special_case;
 			}
-- 
2.50.1 (Apple Git-155)

