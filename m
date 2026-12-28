Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490076;
	b=iLMVqxaAGzxpD3g7X+B05L39ToBjZTbqeHUXzIlxRzXcFx9oZQ11iWEc5LbasC3Xqv5y
	 H0C9Kq6GYYg+3JIGD+5vVXQ4kLItxnfV5tqtnrjoLt4PT1LBwA7Tmc9iDcblAcHrBRNl2
	 Tai0wGdNJLtavWIsHMegJC5eFWDpAo8s/XMjLpVLY507VT5rELBj0922JIaxIBeHWeGjM
	 8FT5qK8V+ZlMtUQQfDrjBlrX8EcBM8smo+xzJXireJMSlBZElAMNadQduaqSIMklwFyOz
	 vjfvHNHZoA217UjMF9N4qqSO79ki14GV+wItcSNVk6gGv7owQZ0Dzv/4Etb9k3xZjbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+2aZSDde9V65sCEwpCMHNJQuLKBNaaCKq9mDwydyPPM=;
	b=WxZFJWOwixhG2OTzgaRP6J8eXzwbK3GkdALyRYRnMHwi0LQrqxOMdmEUXWBZggPAzbck
	 6DBXAcIEdoVunO8Wd7byh281xxF/7QbhlJpiAqqhhVHEgLHT55586zHSdyk3mczSTVh36
	 96bA7Eu0E4Uh+6XlkpRO57UWhv+exG5tdPyb62f9/NT5S+oTQ040C2FCyRreFB27ytaKw
	 DKkmDUGXoYC+EwxEIVYZSoEdGLEkU3o5ODxPjA/bUPoIDohBsET3W0eNFxXA45bZESd5r
	 nWkHni7QWlhA+RR4QF9onCjoTwvCjKkk0t75eYM0+C36iY3kvo1a7VYfem/lj8kxUzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLKEdxIQ;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6BB606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6BB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLKEdxIQ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7656669f6so32249645ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798490075; x=1799094875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2aZSDde9V65sCEwpCMHNJQuLKBNaaCKq9mDwydyPPM=;
        b=xLKEdxIQlHGuKTwmc1gUfakcR4aqSdQtTS4BsUDLeEch5sU0WGCtTbJLE+SxFoym9g
         lyLwlMFjbBOl7umKMeLMGXtlXMlxeZDEdio5+b1jvZBOjpxW6VSGC4ZB+q88fQdsq+jf
         gdOdutxMDvP2DidQDvUjYc2hL1iYYlCzPPsjoxUq79coQzqCMI4NB6io9R9+C8WwCpoP
         jhADlEz0nYsZJsKdUy8QladoWRNqRwfN/O/bAlkoHAVb6KnOdmC3PQgT+GV0zIoOFtRo
         mBOFvAyKLUW/wOOTF++NpKdg5DkxKHhqAR2AaoCIe8ASJTSJIYQf54Hq5B9gNlIPCzYl
         ViZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798490075; x=1799094875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2aZSDde9V65sCEwpCMHNJQuLKBNaaCKq9mDwydyPPM=;
        b=0JguScRTLn1w2malKQBoR0cqAw0Ek5UQeBbYWyFH81OYJgTRBLDiE9SaETJQwKB9Ub
         OkqnQdbRszILWr5hjvTBewBVEXSENE6Hspu7iQFUW12xAC3BqnICDfaaTvxlc5ST79jc
         vx7wiuaMsseXGPzksdsHylD0oohcXtYOAEEBpDd/WxD0Pl3iSjSjpAiIa8Olwxdysctz
         3GYFqI81vPjVsh6wfLeGmRPdnZoATLJee4jwKguYJegtrU9CKlDWC3eXotMOKTTzIOCH
         6ChB2OkVXW4baGu2CSL+pDH7wlwRBq/Mk3UjkoNdVwLCWq7ORH218NiUMt0fiR6rbgC/
         ARVw==
X-Forwarded-Encrypted: i=1; AL+hErG94ChIyxBy5IQZ14ubMafXUQJfJyTUbW9yaQOSm9sc/iIX+7SStOBin8n3pQRELpp5bRdS5e+cHNNH0LA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgQHaiKK9ShcP6fFarnQeGW6w1JEwGKs1iM4Dc1GdeWncmx1zR
	xfyMYwPk6KDtMenBEWy8J5v56ZNO/1cvvgOsDnKb5AIDEzWrpbr/etLS
X-Gm-Gg: AZFdTZdNblddSOL+nBkYjMD4SeXbb51ct0xssQK8oD7ELfIuROV2RthE7ryrd0f6nhG
	vNzG5GfOUFJEnuXKYSwxdIUTQjjfuM/+fy1rUYOYtzbdC2GsECm6WbDth60e3Srzk4Ln51sBPKN
	rgSi3USEpz8FJkvaMidpQvy1/81LHUADBu8kOX3K5NK+5hIRuzAel9Uw509JwawO6gPZzf2dPJE
	2Gis4VXMe5xrMWFq8vTjwbpT1W+IRr0nBIr39vQsEVu/g24Ym7DlGPFqCnUqS/6MRfUm0Vl6MHt
	e4q8B/lTu2y/2icOCzI5I68tyTD8r5EiE2hYjRyexR8D+wL0s1FCgQZ2AkyeFtp1iKOqq5GU9sq
	vXNUqZDNJ14Gie7SCg7jJvR/tmvsCO/OpYVvo52brykFF7E70tShIdUC1gw0WGbzBuabynUySje
	ZsS425iciu3E1je2mfcZHQ3fn3D6dkCtjYZjb+tErGmLDL4XK+tRYFcKB/CvUIBCfM8Sh7nixV4
	s5FjIzsQ2MpiMLKcP4RF0mK2rIRegF6m1VAG5ptqvT88zAMNiuN+lZak+v63PzM8VOsxvjEvUYJ
	eS/lU3894TcmDyJLQHoyGTcKMcZhjQ7taRC73iMVNhAlp2Ok9pi+oNgWiP/tvPZJcX+hWDvfNKp
	gUGrx7iwHivYScOP/kRccEG4gIiQjX80T7me1+tpTVgVKAZ3K77sIrb4=
X-Received: by 2002:a17:903:2f8d:b0:2f7:349f:a766 with SMTP id d9443c01a7336-2f772395afemr161264635ad.33.1798490075246;
        Mon, 28 Dec 2026 12:34:35 -0800 (PST)
Received: from aayush-windows.localdomain ([49.36.189.51])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7d62760dasm68389695ad.45.2026.12.28.12.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:34:34 -0800 (PST)
From: Aayush Khanna <ayush25khanna@gmail.com>
To: mikulas@artax.karlin.mff.cuni.cz
Cc: Aayush Khanna <ayush25khanna@gmail.com>,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+73a381cfd08e614ed5e2@syzkaller.appspotmail.com
Subject: [PATCH] hpfs: validate fnode EA bounds even with check=none
Date: Mon, 28 Dec 2026 20:34:28 +0000
Message-ID: <20261228203428.282331-1-ayush25khanna@gmail.com>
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

hpfs_map_fnode() validated the fnode-resident EA area (ea_offs,
acl_size_s, ea_size_s) and walked the EA list only when sb_chk was
enabled. With check=none, hpfs_read_inode() still walks the EA list
through hpfs_get_ea(), and hpfs_read_ea()/hpfs_set_ea() use the same
loops. They trust on-disk u16 offsets and per-EA namelen/valuelen, so
a crafted image can make fnode_ea()/fnode_end_ea() and the
strcmp()/next_ea() walk run past the end of the 512-byte fnode
sector buffer. syzbot reported this as "KASAN: use-after-free Read in
sys_mount", with strcmp called from hpfs_get_ea during mount.

Validate the EA area and each EA entry in hpfs_map_fnode() regardless
of sb_chk, because the EA list is parsed either way and its bounds
have to hold. The entry must fit in the remaining EA area, its name
must be NUL terminated inside the entry, and indirect entries must
have valuelen == 8 before next_ea() advances. Four loops walk the
fnode EA list, in hpfs_get_ea(), hpfs_read_ea(), hpfs_set_ea() and
hpfs_remove_fnode(). They all use fnodes from hpfs_map_fnode(),
except one hpfs_set_ea() call on a freshly allocated fnode, whose EA
area is empty and whose loop therefore does not run. The extra walk
is confined to the EA area inside the 512-byte fnode sector.

Before the patch, mounting a crafted HPFS image produced a KASAN
report in hpfs_get_ea. After the patch, the same mount fails cleanly
with "bad EA info" and no KASAN report. A valid EA entry still
passes validation.

AI tools helped with the code, and I reviewed it.

Reported-by: syzbot+73a381cfd08e614ed5e2@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=73a381cfd08e614ed5e2
Signed-off-by: Aayush Khanna <ayush25khanna@gmail.com>
---
 fs/hpfs/map.c | 49 +++++++++++++++++++++++++++++++------------------
 1 file changed, 31 insertions(+), 18 deletions(-)

diff --git a/fs/hpfs/map.c b/fs/hpfs/map.c
index 9cfda4321..c903e1da8 100644
--- a/fs/hpfs/map.c
+++ b/fs/hpfs/map.c
@@ -157,6 +157,17 @@ void hpfs_load_hotfix_map(struct super_block *s, struct hpfs_spare_block *spareb
 	hpfs_brelse4(&qbh);
 }
 
+static bool hpfs_ea_entry_valid(struct extended_attribute *ea,
+				struct extended_attribute *ea_end)
+{
+	unsigned int remaining = (char *)ea_end - (char *)ea;
+
+	return remaining >= 5 &&
+	       remaining >= 5 + ea->namelen + ea_valuelen(ea) &&
+	       ea->name[ea->namelen] == '\0' &&
+	       (!ea_indirect(ea) || ea_valuelen(ea) == 8);
+}
+
 /*
  * Load fnode to memory
  */
@@ -168,9 +179,10 @@ struct fnode *hpfs_map_fnode(struct super_block *s, ino_t ino, struct buffer_hea
 		return NULL;
 	}
 	if ((fnode = hpfs_map_sector(s, ino, bhp, FNODE_RD_AHEAD))) {
+		struct extended_attribute *ea;
+		struct extended_attribute *ea_end;
+
 		if (hpfs_sb(s)->sb_chk) {
-			struct extended_attribute *ea;
-			struct extended_attribute *ea_end;
 			if (le32_to_cpu(fnode->magic) != FNODE_MAGIC) {
 				hpfs_error(s, "bad magic on fnode %08lx",
 					(unsigned long)ino);
@@ -192,24 +204,25 @@ struct fnode *hpfs_map_fnode(struct super_block *s, ino_t ino, struct buffer_hea
 					goto bail;
 				}
 			}
-			if (le16_to_cpu(fnode->ea_size_s) && (le16_to_cpu(fnode->ea_offs) < 0xc4 ||
-			   le16_to_cpu(fnode->ea_offs) + le16_to_cpu(fnode->acl_size_s) + le16_to_cpu(fnode->ea_size_s) > 0x200)) {
-				hpfs_error(s,
-					"bad EA info in fnode %08lx: ea_offs == %04x ea_size_s == %04x",
-					(unsigned long)ino,
-					le16_to_cpu(fnode->ea_offs), le16_to_cpu(fnode->ea_size_s));
+		}
+		if (le16_to_cpu(fnode->ea_size_s) &&
+		    (le16_to_cpu(fnode->ea_offs) < 0xc4 ||
+		     le16_to_cpu(fnode->ea_offs) + le16_to_cpu(fnode->acl_size_s) +
+		     le16_to_cpu(fnode->ea_size_s) > 0x200)) {
+			hpfs_error(s,
+				   "bad EA info in fnode %08lx: ea_offs == %04x ea_size_s == %04x",
+				   (unsigned long)ino, le16_to_cpu(fnode->ea_offs),
+				   le16_to_cpu(fnode->ea_size_s));
+			goto bail;
+		}
+		ea = fnode_ea(fnode);
+		ea_end = fnode_end_ea(fnode);
+		while (ea < ea_end) {
+			if (!hpfs_ea_entry_valid(ea, ea_end)) {
+				hpfs_error(s, "bad EA in fnode %08lx", (unsigned long)ino);
 				goto bail;
 			}
-			ea = fnode_ea(fnode);
-			ea_end = fnode_end_ea(fnode);
-			while (ea != ea_end) {
-				if (ea > ea_end) {
-					hpfs_error(s, "bad EA in fnode %08lx",
-						(unsigned long)ino);
-					goto bail;
-				}
-				ea = next_ea(ea);
-			}
+			ea = next_ea(ea);
 		}
 	}
 	return fnode;
-- 
2.53.0

