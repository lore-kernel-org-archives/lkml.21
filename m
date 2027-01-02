Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798865784;
	b=ZJ88bUZz+VwXxTLM5thjaoi9n7GcmPD88DAxYiwf6fgdycwrnj8Kpqm4U1sqSphI4ULW
	 AZQVOeT4ce25+fF7KHWrrjTdHUcBSGp6ojSarEKCHcjTt80xdIe3C095ApsE+kRxxMFWy
	 v7VAiqvX3rvNqkiuvynL6e826eiG2vKlAwLtHMxIjAfg9dVlvK7jU9ZlcFaQkunKxSelC
	 pII8KAK6XqsWvjkeasG2tktwmFUEwG0iLtd+niTryQ9FXr4YCLavVDe6tbSJT6lZjPH3X
	 Mlxh4fqM7VTXzMfa1rf7HEF4EsHkBDSHhEiQmQfUteQ8LHvHIuJZKnulf75zfijiazQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798865784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jV0NYJE2Z4qg2q6bYjVCF4ZS+Ge8rTIv8u3Gn2KAg8M=;
	b=j16KMEU//EZavFvb/WfKmler+HACHh3o6ev/XKr5UhbpJMpWbus5aND+20wyOpne8zbj
	 a2uYt4l+BpuugqxG1yLvEtP0eStI3H5nnLEpxXfIND8zzwySqUbkWO8eWg5pbnLHMjRsy
	 J912fIi+3Xx6VHpRKjiosTW6CZmnrVcBk52Ef3ux/ecnYRJB4nzE0095ZiFXulSaj67u7
	 ZrCCEcEzdgo7SFTz/vFM1fqjBQSCmSLtwAqzuDlLnlrlJkRdnXTmI1G0D3sS5zhQzc2Zb
	 N21PSb+l8fWq35jPtSFuUfqvWno/FhiQhtcGNkwScMkMxSFgcdg4ph46NqFaXkj2FDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f+6/g5e8";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBF3606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 04:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FBF3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+6/g5e8
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1d6231bbce7so859204c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 20:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798865783; x=1799470583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jV0NYJE2Z4qg2q6bYjVCF4ZS+Ge8rTIv8u3Gn2KAg8M=;
        b=f+6/g5e8UDuP/YrQXZCsHK3y/VYWFu+mfv/D+DWrbhJ/RZjNaTeKDMoWLPWKx8qepY
         HPHWzVTFkrtiQIOuSaeCupbXyXC/tKgQOt9BkNfGt0vbQhV0L87b4TU7nQK8okQ9Q4uk
         ce02KRqnVODrH3/0wB+aMBny1jr3GwYJl69qQ4P9J9rV3dgA76+8M42uG8626h5E3uUW
         gkKP9OGuO9z33Lf+LBMcudaRhpKZyEVMlbx09V5/Pq9xOYeTblkLmMe9r/gcH/9Le0F5
         MJBpgdz+8Tf8PIH0tWzCcd1ZaIwHjsDg6QCA9e2rUL6Vc41O57qjHfYB1K03dOTH//yb
         qqMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798865783; x=1799470583;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jV0NYJE2Z4qg2q6bYjVCF4ZS+Ge8rTIv8u3Gn2KAg8M=;
        b=sI0DEGs5eqli3X9J0jqLVJ98FpDpP7Hdo99o9Il/6LeuoZ6YoOagIRn8sWdlG1eCTk
         oafi8RPLD0cg8ntQ9oWh77n1Gy6G5rfU80ralBWElZEMx8TmmRQ4dC2ZvMLeGGrWZ6Lh
         b3Noe1ZhQ6ODBVw3UfRQhRxI0xYB3dZ80L3zSxIrHb+iZAiJ8P0raTTU/Dr7cRnO1vd9
         pFeVcCKJT5A6+1kd5K7/E+AObXemR1U8U76RuokVSLnACOFO3bDabWlFxll9KizUtQGl
         w1UZuoXTPSI/k58OskkjCanacW+UN5fg1wSzoRAialIjx2CJlJhZFcNTq/U8o2QdblDC
         l9HA==
X-Forwarded-Encrypted: i=1; AL+hErEgz2/AXLyX5x4fIv7SmPSgxJMLwPC2VU12TR3SiqNON2S1mlCDedV7tKuD23qYJJNKuvn9Dl5xXj8WC4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa+3YiVKjO21VjUTXew2lUZD8vwdbRdYjLSvsjjErk1FuqQSQL
	yVrIV/zToqx/oXaPR2L99OvNW8WFKuEQtmVUPHxvrIkwaUR2GjLpe8WJ
X-Gm-Gg: AZFdTZecbsJW4LCzugFk4we3JunC3FvatLLxyi5W+H7Oo26LIzaI+wutUiGTXMPjUU4
	sON7Nh9ple0h3jWHAcl7ALQA/lw+qA64lbfvNOx9tTK+LmondHDRXfA6f5/SU9zSpS0CN0sug5b
	MzANQgSlA64cpNgqAnFNK6I3nVNHxdD3OFKcttlhItT4yE/8uVUDUVDeMnTxLt72u26SpOfQTaY
	Gz03YAd6/8qwevL6H0l/1beSCQVpsTmVeuP00U6SXSDcqWLTc75vb7sWgn8vYBJSL3wVj7DFZOL
	v1kIn1AXe3EQ21YrsWBIwE8iCMCosRv2oi2oQvWY95KqF4ryoQrYMmecIFePcZdDYY9nYYQ0b8z
	NrX8kJYRR6VGzntoeMlDIuNWd0Fetll4waPIMnUy73x++rgjqW2GOEXlC2zgKvz4Wfl+mANZW+E
	HPsMCZKaXPm/GmUU2gGHi4dcYBmeYN3WRjGQ3U4voUxNNy3ITlLW7TBKi2TRxF/E2dZgDE0MCNT
	ajPkPCdjW42DpBbpDHIF8PwWIj+g4AGx7uQ5f/fflTDYChBC04ciMdtGUQvxRqkm3xOX936JEgV
	+UmE8TgTkXnBreyfj0R9PMp4c27AeZZRE+R//Pj1/QPTjjOtbxKCJXGjoUw5i9CMOr5N3Xy80Xh
	WxLYFLMtPB2Ass+7DYn+0s1WZ9g2QfAOCsMZ2ne3q5gJ3YqVRK7w=
X-Received: by 2002:a05:7300:1913:b0:378:314:4042 with SMTP id 5a478bee46e88-38b27893b4fmr52623442eec.14.1798865782475;
        Fri, 01 Jan 2027 20:56:22 -0800 (PST)
Received: from DESKTOP-2E8F1OB ([2804:1830:35e:8200:2965:cbfb:57d0:4ce0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm88858511eec.8.2027.01.01.20.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 20:56:22 -0800 (PST)
From: Davy Felipe <davyfelipe34@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] hfsplus: release allocated blocks when extending a file fails
Date: Sat,  2 Jan 2027 01:56:01 -0300
Message-ID: <20270102045607.696-1-davyfelipe34@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

hfsplus_file_extend() reserves blocks in the allocation file before the
new extent is recorded anywhere. Three error paths return without
releasing them, so they stay marked as used and belong to no file, and
each further attempt to extend the file leaks more:

 - sb_issue_zeroout() fails on the new blocks.

 - hfsplus_add_extent() returns -EIO when the offset does not match the
   end of any extent in the record. Only -ENOSPC is handled.

 - On the insert_extent path, hfsplus_ext_write_extent_locked() fails
   while writing back the cached extent record.

Nothing refers to the new blocks in any of these cases, so free them
before returning the error.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: stable@vger.kernel.org
Signed-off-by: Davy Felipe <davyfelipe34@gmail.com>
---
Hi Slava,

you asked whether HFS+ needs the same fix as HFS. It does, and there is
one more path there, the zeroout one, which was added by commit
2cd282a1bc6b ("hfsplus: fix "unused node is not erased" error").

Tested on UML on top of mainline (4282ca8931bb), with temporary module
parameters forcing -EIO in place of each of the three calls, on a 100 MB
HFS+ image. For add_extent and write_extent, two files are extended in
turn and then removed. For zeroout, empty files are created until the
catalog file needs to grow, and then removed. Free blocks, starting from
24997:

                  add_extent   write_extent   zeroout
  without patch        23717          23717     20997
  with patch           24997          24997     24997

fsck.hfsplus reports an invalid free block count in all three cases
without the patch, and says that the volume is OK with it. Without
forced errors, the file test ends at 24997 both with and without the
patch.

I did not run xfstests, did not test on for-next and did not test with a
real failing disk. I used an AI assistant to help find, fix and test
this.

PS: I was supposed to be resting, but I couldn't stand the anxiety and
ended up doing this patch in the small hours of Saturday, Brazil time.
So much for the holiday. :)

Thanks,
Davy

 fs/hfsplus/extents.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/hfsplus/extents.c b/fs/hfsplus/extents.c
index 73c4107f8204..7a864187dd7a 100644
--- a/fs/hfsplus/extents.c
+++ b/fs/hfsplus/extents.c
@@ -590,7 +590,7 @@ int hfsplus_file_extend(struct inode *inode, bool zeroout)
 	if (zeroout) {
 		res = sb_issue_zeroout(sb, start, len, GFP_NOFS);
 		if (res)
-			goto out;
+			goto free_blocks;
 	}
 
 	hfs_dbg("ino %llu, start %u, len %u\n", inode->i_ino, start, len);
@@ -626,6 +626,8 @@ int hfsplus_file_extend(struct inode *inode, bool zeroout)
 		} else if (res == -ENOSPC)
 			goto insert_extent;
 	}
+	if (res)
+		goto free_blocks;
 out:
 	if (!res) {
 		hip->alloc_blocks += len;
@@ -642,7 +644,7 @@ int hfsplus_file_extend(struct inode *inode, bool zeroout)
 	hfs_dbg("insert new extent\n");
 	res = hfsplus_ext_write_extent_locked(inode);
 	if (res)
-		goto out;
+		goto free_blocks;
 
 	memset(hip->cached_extents, 0, sizeof(hfsplus_extent_rec));
 	hip->cached_extents[0].start_block = cpu_to_be32(start);
@@ -654,6 +656,10 @@ int hfsplus_file_extend(struct inode *inode, bool zeroout)
 
 	res = 0;
 	goto out;
+
+free_blocks:
+	hfsplus_block_free(sb, start, len);
+	goto out;
 }
 
 void hfsplus_file_truncate(struct inode *inode)

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.43.0

