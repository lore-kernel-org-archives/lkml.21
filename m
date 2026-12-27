Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798413240;
	b=wjsC3sIIAc5zW/qz4d1NbNjjmAyPrr37N9metQPax05HXprsvqL304kRA8M3OkzjnvVX
	 DuezS89rZWcu1bEyPRBmUMslZ7U1tRyP83w2wsR+6npn++XcQ0lvwHOVxUCc78I+0I/Zs
	 ffxx/Z3SOqkdV+8pME0oGe65BVIdveNFIN0REXtKuWZgYfIh77dVALoa3DiU4v9r9laP5
	 yoo9ghVO50AuMslViFToTIkJT+FK9da3NjfQOHOorgpqYD2wnHMd+u9Lf9cS7veW1qc7G
	 Qxbh9S7BWSjAnb/3jwyGl9ShWnPPz2TQ9cTk+CK8I2LVB0SCIhFGFk7x921KW9qydxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798413240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xExBUfsxdgkCZz/0rPnJPSR9ZjqmZU7N7ul4XMysFgw=;
	b=17COaGIsCqre21chdzHCMoAisZqtrV1uD5nt8E193VE0vCznwR2uvQF4Abf/w4Xmbg+M
	 XNpYF5xx5as5CUBSn+SXTB+VHxuw+WTvSVP4vy74nG8X1QvpR69jWv9q2lGBaMgrhe0Fg
	 y0MryhcezINbmpsf8YGGkIYejPts8GSPqK722DEqjUNnRyS8YEmHxZwLKspqPN81QW3r0
	 wd0L6Bn84Au1egss4yOjXH+8LvdfFXu+Wgu+skZEGgxX41aCVEwr+o3SbIeG6tDQglWyG
	 /O5qHPVcLS3fNYcqAQZzIEFxLTaKbQRC9wT9sDvWgPpi8MPI50Y1d5qGHscACc/8c1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crtjzov7;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA79A606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA79A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crtjzov7
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso3212252b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798413239; x=1799018039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xExBUfsxdgkCZz/0rPnJPSR9ZjqmZU7N7ul4XMysFgw=;
        b=crtjzov7oqFD+7apiE7PMwHE+yrFbo09fFTxDhHRkuYshjqtzfmoQHQtfjIWM68565
         DWINAcAndTvgS8OtEkluqB3lG8qkN6gOuou67jYoH+GOxpsRxQqFiGlV0mKmCnYab11s
         FkrDD40CVUdQkn/sg6xVoVmT1deB0hJvOdrWIu0HrthBIqzxY+W/xErTlwZ9DzLhmg1t
         JF2EOx1Lw5z1JQb7N5OPObtJderoCLOnE0Ycw0VMLiP+0SmdqpkjdGo/LDBzJiGq54X1
         rQjQRLcYQD7jpoPwqPmEmELG4c24+pcI2miULR3cKl3EaGcKnxXL7AUUJQIy3Vhy+THr
         2BTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798413239; x=1799018039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xExBUfsxdgkCZz/0rPnJPSR9ZjqmZU7N7ul4XMysFgw=;
        b=GZSie/TJDDyaJDkp8/O/7H0FNuszsy7q20Hv101OOIGKmEcDE8MsD+mBs2O/zOAPUL
         Nc7GbZBfX2HNfydgzmyMH7WjBZtkiZwUO+JNQX2hROl/5GvqmhPXSHADjnNkLv4mkLyY
         r74wl+LyJ9LYKY+g9K/NBd8UrLVKzLcHtndxbQSJDu1PThsz09ZIyki/7gx3opbFcpBY
         8v9CRAoDNTxHZQIWLLzme+oasJRuZrk3+0i/gxl5A2ctBjQ6RO8ug4/SaCfH0+e2Opf/
         qKUsQJC1SnezQYRvhOQJ3LgJRbCsvnxSDE6I1fUEa5EfLVRK0NSdyDDfAiBSy2AEkiXw
         f3Ww==
X-Forwarded-Encrypted: i=1; AL+hErE8o1nDBiS7JIEmtd5nf4GamtGIzvL1JQmqSgZneBcjF5wLUKm/4gSeVoFNLV+QQiLIWkP/UfNt1YqCR4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8nJB+oYc7gczRlgvm0bqMHaFsi1QObesTcPquA6VBUxC9M2k9
	TxqshCXKUsQHeKLB8nT1vhZk1urEdGqzFsewwvYNhLZ93HalGavJY3PR
X-Gm-Gg: AZFdTZfgVn4qrEBavr+9G5TS3MDHHVc+VUmLwCzbZlpebyQqEtVF+CqZ0KXr40Im44o
	KVNydUMCoPL1hiOXv4px2jm56JE5EdPcBF5KXbMhTK7DKnD0Nw1N3esyCWKreUlk1qWuG3FMh8z
	0bo0jwx76UkCEJcOKKbu8gKtr7xCIbm+G5y/2a18C7afmhWzC0v2EQ5bZo2IZWL2CmUxhvb7Rwd
	OZKIg9Yyyanvihu8cV20gDCPOXNx2DMpMVZz4UQyD9V98TPqT+17ma4toxY1UBxTBPXob9930+Q
	mGAF13qNdJBlbNZq22tCNcVv5+J3fzI/A/y9Pi4ZUujY1FZi4PBtpmgq4FZRAhf9txH3uWHe7tK
	DpTZ+oOMUAyCI1+KyTUF5vwjry9fSop5pA7kzNnSheHt+rpWwBCcO5620Ac1XKdQiOI0MlZx32l
	8dsBfvyHuLY59kGxWuiyhsuo/6Q1VsqpKxgnXPTcseOT8jdvciwahL4yIPRcsYjZdYT+CKBedcR
	IdWck+Lk2DuyrvQqI83sywGyAFo6Knuo3t0OlMJ3Ajr6U4RbPezIYOe1TzplnJ42RxP07xTTbQg
	TtxXuuRSs5CAeo3zHu5oY9DzhLAx1OFx0QaNqQ1/lBwWr+Ukyp13cRwYpjWMQ6LrwlaIhyyN6WR
	1fsV7wCO9ZhoX
X-Received: by 2002:a17:90b:4a46:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3bbbb48d143mr15350718a91.30.1798413238949;
        Sun, 27 Dec 2026 15:13:58 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d129e96sm18811083a12.6.2026.12.27.15.13.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:13:58 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: use ntfs_index_iget() for index allocations in fsync
Date: Mon, 28 Dec 2026 04:43:50 +0530
Message-ID: <20261227231350.1956508-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

ntfs_file_fsync() walks every non-resident attribute of the base inode
and gets each one with ntfs_attr_iget(). A named stream of a directory
uses the same file operations, so fsync() on it walks the directory's
attributes, including $INDEX_ALLOCATION, which must not be passed to
ntfs_attr_iget():

  WARNING: fs/ntfs/inode.c:258 at ntfs_attr_iget+0x1260/0x31d0
  Call Trace:
   ntfs_file_fsync+0x576/0x1290
   vfs_fsync_range+0x1ab/0x2e0
   do_fsync+0x42/0xa0
   __x64_sys_fsync+0x32/0x50

  ntfs: (device loop0): ntfs_read_locked_attr_inode(): Failed with error
  code -5 while reading attribute inode (mft_no 0x42, type 0x0, name_len
  4).  Marking corrupt inode and base inode 0x42 as bad.  Run chkdsk.

The volume is healthy, but it gets flagged with errors. With
streams_interface=windows and errors=remount-ro, an unprivileged user
with write access to a directory can turn the mount read-only:

  open("dir:s", O_CREAT | O_RDWR), write(), fsync()

Use ntfs_index_iget() for index allocation attributes.

Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 fs/ntfs/file.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 0e168ed34..ab3cf142a 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -379,8 +379,14 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 				err = -ENOMEM;
 				break;
 			}
-			attr_vi = ntfs_attr_iget(vi, ctx->attr->type,
-						 name, ctx->attr->name_length);
+			/* A stream of a directory walks its index allocation here. */
+			if (ctx->attr->type == AT_INDEX_ALLOCATION)
+				attr_vi = ntfs_index_iget(vi, name,
+							  ctx->attr->name_length);
+			else
+				attr_vi = ntfs_attr_iget(vi, ctx->attr->type,
+							 name,
+							 ctx->attr->name_length);
 			if (IS_ERR(attr_vi)) {
 				kfree(attr);
 				continue;
-- 
2.53.0

