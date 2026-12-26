Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249470;
	b=kCv8t0WMjNd16MxRi2XOastU2ygJ0W8158IQqqGELYn2nlUxWazX/C8Qm+lhwM53yh2P
	 JGHlGSUG6AZZ3Rbh47eFoQ3iG2ZUcWVbZZbOduJLmhhRAffTNOSU8JvNtQM/8jYX3fkl4
	 1FSL+kp1aAdOkSsg2a4m0ctYdko0DJ3XoQzVwyBzRJBBQCKAnie12as4BxgQn/EJPtLvo
	 okx2V9FWQNFkyMVsoGfFELbTYrsABvxuF7Ev4gKXRp9xWZGesWRuidpGuAn6Gnp0+OC9Q
	 UozGKu0Q3nZVnj7Z5EPTTnzdLvsLT7ahGmryk3mDoPF7muDkcDCYfoOvUhcDhVoX0Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249470;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zSdkKERmEEfJnIKP4Es/AkhgIoZkPkKHzcRh/HJ92Z8=;
	b=ocBcVEkM/4WYCiPJ2/m5t0inScuiKmuU4FeECPeyAu6GKz/dvIQrh4QL536HyAcEgUAz
	 shCwSapn+FaFYs9Kkxus56iROByB9/JrNSYXq5JcM4SkGpNIahW/LD+Hfvis/L4qQRsJI
	 7bCluq/9fxnWFiw0w1oqEFGmgC1qh+S0H400uzQf3QtUALte4HbU+VVWQ64xyThx1fIM7
	 4i9CITMf+e0FhWlQwd8pCZcLydLC2FNzzF8ecVwNHIb0vtN3P7ojwt0dMnwAAygjPQgOt
	 dm8+Ahqkz499Ny56oNSJU7g1neaxkmmTI6M1fAthja18qAyQeOvsBAVfrmOg7/Ry3Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Yf3vVE1T;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691B1606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 691B1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Yf3vVE1T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798249458; bh=zSdkKERmEEfJnIKP4Es/AkhgIoZkPkKHzcRh/HJ92Z8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yf3vVE1T4BrSaf4rbVSXKWont/u+/ZXQPzSFCndLMDkUoCMTehEh8z6kzVy+VOSer
	 nRrDA33gqzRFY9wAE6dFoI9zhbKdR0hflIqao9v4n6Aqf22zBX2xyInzZ1Duiugjuh
	 DasSKyuTH6iCG3Q2HnQunxzHkDMK/H7YSrKTpZvc=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id B1086694; Sat, 26 Dec 2026 09:44:16 +0800
X-QQ-mid: xmsmtpt1798249456thwf012id
Message-ID: <tencent_B4623413B4EE66D27A2CFBF2DE4D95B81408@qq.com>
X-QQ-XMAILINFO: NC4p7XQIBeahrVTwBEPa81jWpYfgF3R3QgGudbDQ+gZreMzwAYK3Of02heu4NY
	 dR6F9AU4VSTrY5COTM2J+dq8J4Rz3kIm3qe4DlnjCb3G0W0yvFV8c9yewpbN9aJBRm/pD2vNkJWN
	 c0VaG24XgTt07w9PJy6insM1NYWX1VR960SYm/MlnwPRQwhg8Iethxl5l/JbU8yE0VOzzJ1fR78T
	 yxemKrNiTzZBsoWBPVIICSnM0sbdXxlBFbHp9S58YwsDKZygmpmmgG0dy3vES5OY2v9/v/6Ew1Hs
	 HaTu0p91vbBFFVrDx4F7QMD64mXfLev4mp0LW+l5SgFp/CqYSL+Uj4t3cML2VNKvtzmWvtG/diAT
	 rDFn9NNdXEXw1fEwgPuvUO4nNJOonyzlDnSn52+KviR40/HvwDLd8N3IdAhgiYEsz8om8KPhLA2W
	 onfqquoPWQEGhV+xMuncM1KJ7QwjlZj+4T/5PdioTeLaPh9lP/Yv8WPhZhv8FDq0IZB13kXrT6Ls
	 s88trcCRUCtovejCfU3ugY4lRKOJm9EOh7NnembqfnTzSu0h1mVuMn/ar3zNl9YoYNYa2n5dhacb
	 /Fb7pTAeux7yuzwMW3KhiG8JEj9p1bzIjUg/Q8klddH1YqQNxMNTwEKjKy6bjdy+6Ku9IOhAeiXD
	 hiIdkm+u7JVbk5MXl3tP8mIB1PxQGdvvUedzMEl3kn2il8Pt+GlpE/WeIit9/NqXiwe9f7hLbKVT
	 tB0N7wh032q1vseqeVAG/iUNDv3r9JOJhrulM4j7rWDqMwzfHt0gNJH+oVFMyb276W98O/VO8726
	 ucn41TCPqoKRQ4B4ReLv3i085sFg2c5m1267b4qV834q6dRv/mbXEvSWSbkQyg9zxckgV90h6FT0
	 JSrHEqd3hg45n0MVA8zyx5ASHmKy2rmeb8jsyPdm98UkU6UgSHq/TmVyNCk0W7SfW/RU2JXrLeZb
	 CCzuTFSWEBzGtSggZ64RV4oDQlCOYOwcwXRgMe6+j2px63V5l+kt0D7js9KzhbXUoAEJybgVvXZO
	 RdY3r0p7/j5GHVl2ylMa0V26IhMKrRmQXBVbWrf5UUOgyRnImaUs5k3fu50V9pD+Z5FXaw//m508
	 HX0uBSUfZwH0m678Dhe0M2Zj9Bcjun5cMEoTWX
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Shuai Liu <847807867@qq.com>
To: jack@suse.cz
Cc: linux-kernel@vger.kernel.org,
	syzbot+0969bfaa0d6994c4c43a@syzkaller.appspotmail.com
Subject: [PATCH] udf: Fix WARN_ON in udf_truncate_extents() when extents end before i_size
Date: Sat, 26 Dec 2026 09:44:16 +0800
X-OQ-MSGID: <20261226014416.944875-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b2d33db.c821cf8b.1dec71.0004.GAE@google.com>
References: <6b2d33db.c821cf8b.1dec71.0004.GAE@google.com>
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

A crafted UDF image can carry an inode whose informationLength is not
covered by its allocation descriptors (e.g. i_size = 0x2000 with zero
extents). When such an inode is truncated to a size which is still
beyond the end of its extents, inode_bmap() walks to the end of the
extent list and returns 0 together with a non-zero block offset.
udf_truncate_extents() then computes a non-zero byte_offset and hits:

  WARNING: fs/udf/truncate.c:225 at udf_truncate_extents
  ...
  RIP: 0010:udf_truncate_extents+0xd79/0xef0
  Call Trace:
   udf_setsize+0xa6d/0x1090
   udf_setattr+0x412/0x6f0
   notify_change+0xd76/0x10a0
   do_truncate+0x1c2/0x250
   vfs_truncate+0x4b7/0x540
   ksys_truncate+0xf3/0x1c0

For a shrink, the truncation point is always covered by extents when
the metadata is consistent, so extents ending before the truncation
point can only mean corrupted on-disk state. Instead of warning and
pretending success, report the corruption and fail the operation with
-EFSCORRUPTED, consistent with udf_extend_file() rejecting extents
past EOF. Also release the buffer head held by inode_bmap() on this
and the error path, which was previously leaked.

Verified with QEMU: the syzbot reproducer triggers the WARN_ON on the
unpatched kernel (twice), and on the patched kernel reports

  UDF-fs: error (device loop0): udf_truncate_extents: (ino 303)
  truncation beyond EOF (i_size 4100, extents end 0)

with truncate() returning -EFSCORRUPTED and no WARNING/Oops/BUG.

Reported-by: syzbot+0969bfaa0d6994c4c43a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0969bfaa0d6994c4c43a
Fixes: 7e49b6f2480c ("udf: Convert UDF to new truncate calling sequence")
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 fs/udf/truncate.c | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/fs/udf/truncate.c b/fs/udf/truncate.c
index 75151a59f0da..c7404a3e0b19 100644
--- a/fs/udf/truncate.c
+++ b/fs/udf/truncate.c
@@ -217,13 +217,14 @@ int udf_truncate_extents(struct inode *inode)
 
 	ret = inode_bmap(inode, first_block, &epos, &eloc, &elen, &offset, &etype);
 	if (ret < 0)
-		return ret;
+		goto out;
 	byte_offset = (offset << sb->s_blocksize_bits) +
 		(inode->i_size & (sb->s_blocksize - 1));
 	if (ret == 0) {
-		/* We should extend the file? */
-		WARN_ON(byte_offset);
-		return 0;
+		udf_err(sb, "(ino %llu) truncation beyond EOF (i_size %llu, extents end %llu)\n",
+			inode->i_ino, inode->i_size, iinfo->i_lenExtents);
+		ret = -EFSCORRUPTED;
+		goto out;
 	}
 	epos.offset -= adsize;
 	extent_trunc(inode, &epos, &eloc, etype, elen, byte_offset);
@@ -260,8 +261,10 @@ int udf_truncate_extents(struct inode *inode)
 			epos.bh = sb_bread(sb,
 					udf_get_lb_pblock(sb, &eloc, 0));
 			/* Error reading indirect block? */
-			if (!epos.bh)
-				return -EIO;
+			if (!epos.bh) {
+				ret = -EIO;
+				goto out;
+			}
 			if (elen)
 				indirect_ext_len =
 					(elen + sb->s_blocksize - 1) >>
@@ -274,10 +277,8 @@ int udf_truncate_extents(struct inode *inode)
 		}
 	}
 
-	if (ret < 0) {
-		brelse(epos.bh);
-		return ret;
-	}
+	if (ret < 0)
+		goto out;
 
 	if (indirect_ext_len) {
 		BUG_ON(!epos.bh);
@@ -288,7 +289,7 @@ int udf_truncate_extents(struct inode *inode)
 	} else
 		udf_update_alloc_ext_desc(inode, &epos, lenalloc);
 	iinfo->i_lenExtents = inode->i_size;
-
+out:
 	brelse(epos.bh);
-	return 0;
+	return ret;
 }
-- 
2.43.0

