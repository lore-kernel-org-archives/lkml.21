Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653412;
	b=e46BoBfYA0atj7KFdcgM9IyAvyLHfGBI+GOVxzTlyohAM21q/Dqa5F3dj3480JzgHfzV
	 8+wqeYWZzu1y6iZm2373d7A7jk312co516msRxPrk3fJbf6O/Rl3wQMxrnhEvdcreNUMN
	 ijNCkDizO3BpXTQs2SElKlUMROffF5I75twpuCv2gvo0R5oQ7O52spzboIvcMKEYzIsry
	 lNoutvrOme7thr8zNGBXaNq83OUakFZ7cZAMN9ovmFxwnNtD+pCH7nfJYo2/Dfb1H13Kx
	 /nkq+ZHOFIhyOn8NWPH2C4FElazCWW1cA0ksdJ6OzA83aPeUHuxwHiS4t1Hwx97DvkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X2Jw06FClPJgk3iWtH2O2o52w2c6JyLpa7sid6CPnEg=;
	b=ho0cyakvcH57eOQwzJDs1KaPPGo99Rj2seVSjwlKI8IhXcaywfLyEMrGxn2Re+3/edmP
	 to/nt+GCkEyZrUOXCIyYrdLFoEOMoi2jnglNglnqI7+LzKqt3r5R5RbnKET3ViEymy8+g
	 hreiyX5NXJwS+ncwNDeBXG2N6FbrFV5F/yLZXR9AtClL0pWzBQ9ZAOmZmdg5kPC9N65TY
	 ToxXpHUMBQkEhxY81aqdeEy58yFIStsH4dXFYAJQlIgAAHUzkUDjCS227T7yXOIERAp5Q
	 ihWeiAuO9Ctwwaglt65lN751PzR4RBiXwhKqo4cDGJvQ1lqRomtxHkyMfpvyMPjyHaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unc.edu;
	spf=pass smtp.mailfrom=cs.unc.edu;
	dkim=pass header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=fouZpijI;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A6BE606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A6BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=fouZpijI
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4d26094beso26214177b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1796653410; x=1797258210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X2Jw06FClPJgk3iWtH2O2o52w2c6JyLpa7sid6CPnEg=;
        b=fouZpijIlvS0JR1nJUZcPln5SuM7/SGLqunEmS6mwsvthT2HdB9anve4gplzqjqwHG
         UjzBDZvaKK/cnrvGAXhSXDEqDI8kU6ttCd4aLx5yk38a5rp3WqG5ONPluBeyjW5vPYgD
         kGb6xajWHITCOZypfgPxKrFkAtGdwBZrT28+mC9LYJ2iRYOTEjrxsuEGwDeuCB3NkzmB
         a+yQBaq1tE3WPsfxPWtNea1pl1t6DA2Vpa33ENkEpfg1V0avZG7cX/LkLVyHnq5/bmMm
         5KSFDCb5Y4wuyzJ6e91LiuM8EOF5NQdFUubxJe18K/bH6sPjCDDUpsT4ADipB+2DIk5/
         Hsew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653410; x=1797258210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X2Jw06FClPJgk3iWtH2O2o52w2c6JyLpa7sid6CPnEg=;
        b=DHACFkjL/oLoxUhH5+tttAgOpW4d2C/ZrelF0xWuayqYhbgvOmWotLc7+wCsSciWFu
         IN4xHVK/eChRXBzxTR1llMJCmPbZD3H+EHykjDAHz+84znBJzIGBz79FPsf78SnF/vIc
         gb+IOG8qrXPVZMnx427gZnsJ1ct0ziPRg3xK+HKV3/DpqH5x8jNmGQ39sgnDNU+nm0nV
         kv0/FNDNW82xQ8C/q5EcsgSBfHx9ebcW2LjHXUSQL+E4azGjPbrRmakraAABYql9ELc+
         BS6fU5TY+SbPnF4gV8aPYSNBm2XU6KxVxeb8y2q2fzD8LjLU6cZqyWFcHfBJkMmiVhXg
         oCNQ==
X-Forwarded-Encrypted: i=1; AL+hErFkxYedPYu6gJpyjfQV8G0kkdRAKSs5xYNUWpBsEelPVy+ZLjIAjZoSxGIdxCMamc/r36YTDQVVVK5cRbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeB+W7Wbg7ZLQWFqIN9hhwgrqEopxyOA9uFO6pIIoYcBPLdRYq
	k0wxpKnZ/Yr5eCLS1VH3cvhH0NfL0vr5JPV5GPxux2fmAVqPzcupiKzYoCweowvkqA==
X-Gm-Gg: AZFdTZfkeb8Qhg1PBCot6/t2SkDujwPxDM4bUHDTSwpT+oEiI+Dc1jiMV4Vt+8ng4xq
	LsAoUsxUM0SAf99ogOA/QPrdmDvf9qmt8HN7JaCVQ+bPZO02C996h73c+AU2U7u9AcZSBE4505Z
	YXlgRyjZUYeGTJk/XNeZZkUMSBVMA8oU7Gi48zGOuePNBPdGMI948vsh9izbFP03BmSwtEKZzFz
	uUjCj0LWr+1CNLK027EXkTHybWDqV61jkl8dsz0z/fnaH1soLyXe05rsDPxNbBrqxDMWl2Gz/cb
	7rHktvZELxwJrmzOGCJdNpS5OAoPhiPynd1U3rL8jB60F/rdgIL1CfH/NLITdU1G6kUO0pObt3H
	dvPisEMtmXHl1uIqat+bBApv08iy1cPaFnd4s4FDGE8tQr26zt/InPIQrT7rdgI6tKVZb4VAADO
	qX3syeChcbd++bdL+dW637QLROqs0+L4Rf9GUM85A1hXC/tM0aIdgshMI00JCc5kD71EWKcfU9k
	0/i4MtY59XeibB9OGacm7J9lGJYK2sj3M+AlGPSRKti/TcgY9pPOZw2pfjJ684u69A7wTqCfK6s
	mZMpmm46Eoe0McD4NJuECYTAhIfOi4jg/sgnxHDab9jksHDhDsvJ1g==
X-Received: by 2002:a05:690c:e3ca:b0:8b4:fc74:a00 with SMTP id 00721157ae682-8b660d480bamr53240227b3.27.1796653409958;
        Mon, 07 Dec 2026 06:23:29 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660db4df7sm46026727b3.32.2026.12.07.06.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:23:29 -0800 (PST)
From: Hengyu Liang <hengyul@cs.unc.edu>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Edward Adam Davis <eadavis@qq.com>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] ocfs2: do not reject an inline punch that ends past the inline area
Date: Mon,  7 Dec 2026 09:23:19 -0500
Message-ID: <20261207142319.1356204-1-hengyul@cs.unc.edu>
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

Commit bc0a2f3a73fc ("ocfs2: pass u64 to ocfs2_truncate_inline maybe
overflow") made ocfs2_remove_inode_range() return -EINVAL when the range
ends past the inline capacity of the inode. However, the data of an inline
file ends at i_size, and a range past that is normal. It works on extent
files and on the other filesystems.

As of now, fallocate(FALLOC_FL_PUNCH_HOLE) and madvise(MADV_REMOVE) of a
block or more on a small file fail with EINVAL and leave the data as it is.

The issue can be reproduced on a default 4K volume with:

    xfs_io -f -c "pwrite 0 3000" -c "fpunch 1000 4096" /mnt/f

Before that commit, the call returns 0 and zeroes 2000 bytes. After that
commit, it returns EINVAL.

This patch limits the range to i_size and the inline capacity, and returns
early when nothing is left. Both ends then fit in the unsigned int
arguments of ocfs2_truncate_inline(), so the overflow fixed by that commit
does not come back.

Fixes: bc0a2f3a73fc ("ocfs2: pass u64 to ocfs2_truncate_inline maybe overflow")
Cc: stable@vger.kernel.org
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
---
v2:
- Also bound the range by id_count, so the fix does not depend on
  1524af3685b3 in stable trees (Joseph Qi).

v1: https://lore.kernel.org/all/20261207051500.949104-1-hengyul@cs.unc.edu/

 fs/ocfs2/file.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
index 82c88fa8e98f..0448d157cacf 100644
--- a/fs/ocfs2/file.c
+++ b/fs/ocfs2/file.c
@@ -1825,15 +1825,15 @@ int ocfs2_remove_inode_range(struct inode *inode,
 
 	if (OCFS2_I(inode)->ip_dyn_features & OCFS2_INLINE_DATA_FL) {
 		int id_count = ocfs2_max_inline_data_with_xattr(inode->i_sb, di);
+		u64 byte_end = min3(byte_start + byte_len,
+				    (u64)i_size_read(inode), (u64)id_count);
 
-		if (byte_start > id_count || byte_start + byte_len > id_count) {
-			ret = -EINVAL;
-			mlog_errno(ret);
+		/* Both fit in the unsigned int of ocfs2_truncate_inline(). */
+		if (byte_start >= byte_end)
 			goto out;
-		}
 
 		ret = ocfs2_truncate_inline(inode, di_bh, byte_start,
-					    byte_start + byte_len, 0);
+					    byte_end, 0);
 		if (ret) {
 			mlog_errno(ret);
 			goto out;
-- 
2.53.0

