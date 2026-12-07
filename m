Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620508;
	b=a55tB/Zc4cwLhEL2ClNm69XeqSBNZhYqu6OEMszLReTeMy2FPM0vnTg0GBbu0ia8ZQfD
	 gmHRutIR3TkigQvbBSshYUj5zq/wihIgDS4SmT2bqIl42ZqGNlAepInKOIoytFAX6OJtr
	 zMNBtvgY4Vwv95yWbsMF8hesRyBkeQKNify5yfIQLFntyKzkasTe8mfSsEsezcVFuu0pc
	 4+KORHknj9pDdBSzhO8fEIWXcdEcyY85M82N3VWfF42zrrq77Yq48k+OGpVvBMwJOwB4S
	 jWSbFYLW9eNob+N15XzWn0wGv+bx4Owg9AF7hrgWpbqiH8ra1IRqPSad3bLl352bQLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WXcKY2cZ41+q1H2htt1qlntM4AkeA/nKfEYXxtE+aLA=;
	b=3K3yML7ApPMvPLVHTXNVgRyyZB+otDzDE/S2BgOdZNp74dxq8zoSgX546e9BbF3sPL1r
	 GbFGPhoSk7UJUXlKaxUnNArqglWJQ/d+nf8W3+jeNEaPx48RfDc/b21S/U/USi3+/zxLA
	 7qLxieKkIRYx26LI5VX/RSggqmlMwMvP5YQtQjgkcmJoZ+yw7CJmbH1raXWCUwGuE31mT
	 iJEpivQ9IIVOoIiAa99H0rE24Fl69Hizzqb8hebTI0IHiGQrN8M7taB5easWvOXxVjrDh
	 /gK+yCRn8XRSm3veauFBbQGPyd+h49AWyiiifXLEtSXV2PNvVcHgWFiUPWYr5RvRL9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unc.edu;
	spf=pass smtp.mailfrom=cs.unc.edu;
	dkim=pass header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=J+ysdIq3;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832F6606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 832F6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=J+ysdIq3
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4cd576f2aso20887527b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:15:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1796620506; x=1797225306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WXcKY2cZ41+q1H2htt1qlntM4AkeA/nKfEYXxtE+aLA=;
        b=J+ysdIq33M2HQzelByeLOM/Z29Ts5kJB82cv5SzJjsp/IbhN/1pErIa5L/Nw6ULp+z
         bd1BP1UmA2C9f7cmXYVzkQLsx/wBZBuCfyrJmJ5O/GjLKEOdYYVFDB1mfhGhwDkp9i1H
         YTiJYK+UQIx+nzzGrGUiyRV+bxRcxjbsTqeACpWFNmhDdtsHbhFQb1FxHfFiVD9/f02T
         jeQxstX+vFeAXNRrOMkjoropqED2PojkraMEMlQWvOy0JEZ0X9l2e+Nlurbr6p3kV6N8
         i5o0DZVzaGvawhWt5Gx5Ln+T05xq71AmTZS6MAhfcTOU4/wrNF6N/vk8hHW6Y31HVWtw
         20Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620506; x=1797225306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXcKY2cZ41+q1H2htt1qlntM4AkeA/nKfEYXxtE+aLA=;
        b=Wttcs4+PslH4NBO57utVFjNZbSkz9HCgArla9zPq+zTXmqofiSbEzWmaoVrVt+fZ/T
         LFAz9dS0Q0APn5JHIazbSddlienWvrYv5wezhj97c25FE1bKLiG2lWKEFa4rNNuwYFQp
         O98r6EpWFrDQInoAQfkR5akJi3C7VWE3a13pKMBom7gJU+TlICa60H0WCgGgDp4WN6sS
         uFBtNcHkqhvHAu/NvSxv9Y9NyzyxDRYZv/4PeNh4g1PL6QaAQyFX7EwHWx6Wm9Ej3xKF
         rKZDP+ReNwXIKossIN0K8UV1GL6q4sYFFuUxKBpZpXzf3EOwXMONg8Lyyg4D1tLVNbei
         7Uqg==
X-Forwarded-Encrypted: i=1; AL+hErH/u1bA71FJaHoFfkRS0qOmMs9Ax5nD8GY6LJ7FMjWOSwehn5cfnsXEzELK6eG6kw9H5/I3bCarrZCCcnE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCva8Re6ANXH5Azo/i4FnA0ASLwxdBYlYlInQlkUv6RpTx3R2O
	gOqedEb8xlPjpYATRXEEyEWCksEuT1Fo0uAKMWMuIFneQe5muEgxKawL/baMqUPVzw==
X-Gm-Gg: AZFdTZez0SJPDC2CKuhA6fOSCp+OBSBxyvBrw+uVytBoFwrSOGa0YS3S7NCfDlObaja
	wDHYN9MKQtuYOTtR6TSCc5ibA5358b/UE3/vSerWLay4s7uL89cn6h/t3pSxxkeQz/isP6MUVKy
	Z3Kq+lhbotkxjs2CYNFwNkNdQTxTD1ZdTsuOrw6fhE2Co6dAAmW8Guef2NmIRJwZmUICFaeZsYj
	Icy2swbNn1ZcYqDX1M+xU5WQ3TsK2QUAEzwVNzqm9vGPnnvq5qXncZ+tizCSeMGne6cr8OrH9uY
	Yr3nHXogPUZcCdhSIxLuEqvtv9q3lGGQCL4Dg+8tIWNTq/o2hp/iiplN4tmuEO0hMboD1AzvNzL
	Yfuel43u0y2z2LSEjEbnR0HbnkJlZTzq5F68IfB7F5zryTQ5mCqOicYLnOIIpfn9NwdSnaOgCIK
	3HM/Jvh+1KHfHvkLDltkOydg01hMzdAMhWe9RsZleL/8THwfqaVW3uHsPbnudoW6smnlc2wly+U
	w0LP3aWJ2QssdjMwMW/Sy/D00Vi1OLLSOlde86yvcKvaMIkVySQIHE4bzrFYVHgKxqw3wyEQBuH
	xHXpaOKdYZZB7Go6aS6GhJ6Vy+duYTQS1+iOcj98U0I4DYKkhHEK
X-Received: by 2002:a05:690c:61ca:b0:8b4:f787:a170 with SMTP id 00721157ae682-8b660637f8cmr46375077b3.13.1796620506441;
        Sun, 06 Dec 2026 21:15:06 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050e5sm41218937b3.1.2026.12.06.21.15.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:15:06 -0800 (PST)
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
Subject: [PATCH] ocfs2: do not reject an inline punch that ends past the inline area
Date: Mon,  7 Dec 2026 00:15:00 -0500
Message-ID: <20261207051500.949104-1-hengyul@cs.unc.edu>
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

This patch limits the range to i_size and returns early when nothing is
left. Both ends then fit in the unsigned int arguments of
ocfs2_truncate_inline(), so the syzbot issue stays fixed. i_size of an
inline inode is already checked against id_count when the inode is read.

Fixes: bc0a2f3a73fc ("ocfs2: pass u64 to ocfs2_truncate_inline maybe overflow")
Cc: stable@vger.kernel.org
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
---
 fs/ocfs2/file.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
index 82c88fa8e98f..08f701b3f34f 100644
--- a/fs/ocfs2/file.c
+++ b/fs/ocfs2/file.c
@@ -1824,16 +1824,15 @@ int ocfs2_remove_inode_range(struct inode *inode,
 		return 0;
 
 	if (OCFS2_I(inode)->ip_dyn_features & OCFS2_INLINE_DATA_FL) {
-		int id_count = ocfs2_max_inline_data_with_xattr(inode->i_sb, di);
+		u64 byte_end = min_t(u64, byte_start + byte_len,
+				     i_size_read(inode));
 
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

