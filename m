Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048766;
	b=w41yjBrV+YkcXzHlnjDx7OgOPrxzyg0Tya24s/QTFaiH85y9S6m/PIc0TfNVL6C0QyKr
	 itQm56IFwVkjgUqjgfYMDMrUnwhyVTkIFAACPI6An7ZjjrAIUZM3KjZnkC4CnE3RlGNJM
	 0uCSvVO/iixlw5Jc/scIYwtOD/r+3uLgtgEOV9K2Y+RE8NLkwc4uA93BUx1HwRSy6bUar
	 uM86TzrZimY5JEiUX2Salzvmv4zuoWJqG0aj5ir/FrBbFmZ38knVC3wFmWM69H4Vz1qtZ
	 E+2M17zVMh86OYE2dclYkpyj+BexMWAjwPvGiITRVoDCni+U0Jas8O3CXYigVmxv38Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LMusWRsivHD03eojSAviqlsweyvGkTlnbUoKVMB/OMM=;
	b=ryxiVrEd9RwJU6Jze7T+QtT6X0HmVlKFPl4leNxMLAyhNoH1AChrCJOvowWT0eUIiKtK
	 r5bi1ooRrot3DGbbpl2Q5j5hJ7uS1T6cYwmdeET79dm9acUELytH0+1v1dor+ww/rsKK8
	 7/JdF56BvWIZy4E2tNLD3idhw6sWqbubt4xArhhZtgAZkPzULrS6dDmQMtgjS7WKv/c3r
	 /IPh72kKsWr4c/5ZNp+AGd71iG0Ah8EenpB67gDPKWgiaMRZnYo0nE+9HdlRAuBW6hZhR
	 BuShxiWPDG8GJJl8RxFwRTS71iZ4SeqykqeadWpkx8wZ4ZW+yV75GwrB0jFwx7ToFAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8fx78ka;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2E2606A338
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2E2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8fx78ka
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38abd922fc3so3322236eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048766; x=1798653566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LMusWRsivHD03eojSAviqlsweyvGkTlnbUoKVMB/OMM=;
        b=R8fx78kaGB6vI80Qr01ByHLYnS1KkxGQhTANNg9X94lLA3Jfo0wf1GxIVqx4+nykQl
         tv7xmrna8uUdfqn0MFVudgd0N9sQ3ROk1LQoJHZtERd7czYjYxnsZ2F+1Q9qMoCGET4t
         /rVMZsZ2w2HKHk6ra8ch1x6pXxXM0REKDoFX1yPO+KSd5JGHhnJ7LygHlIyNVV7AwBwo
         ZpfOlwiGhjXW1pOfhNJeHMKwDkOF2dNgXgSDcrb3E1UnNhi0Yx00cFZG0+/+xblzXG+Z
         ifcAgEentKBTuYIZ/PwbiFIxw+dbZHdrGiTqmcG3nyrhRRrKGZ0DFQYFSSgSkPHio1uG
         q3Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048766; x=1798653566;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LMusWRsivHD03eojSAviqlsweyvGkTlnbUoKVMB/OMM=;
        b=XwYs8Zr/AbMrZ/pzTdCirLY9wBfe6hQBRvTntsMRshMT3i2sLq7m2Lne9Jckj1yojh
         K2AGNmOFSC1ppJWEQ2yCK67ZTxe+BzrNyDN2lphlc6wYvVj42h8DsXa4H7JLJlXUWEJw
         gmpuNsTXxO8CWepFC8Ljrnt/Zx04UlnLlWFKI7OkKtOyLUATba6oZhlY1jfZ6mboQ/30
         bFrUSA51yl5JBw8q5X35vaT6z7uQEWgwqZYEbJ8aomkUbKp50zwCdx+7wsjBMJoyk/Fe
         ABlZzKqPX5M8Vq6xrdioLTdZder7jXb/NcjX4RZKKtBfdlgdXWrgC7b8eq9BRd25HPeb
         77zQ==
X-Forwarded-Encrypted: i=1; AL+hErEZR2Z1l6t5WFGXiCrGxz3R0yKY1IU2oHWY0qhGRcIYHf8wusqRyur7CL/UJ8qzAK5WRnDOpBNyyz4SnL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLwYp0iaWrD7C1Z5Maxz4O28+ftCpv4iaO6DAMb0A5Ku/KB//p
	zpW+OyrgvjVbtq05QLek8A2U+jAPoRLrDo24/iPcLOA8NJPi/FUoZ9bC0jmesYlExAbDVl3N
X-Gm-Gg: AZFdTZddrLJLreD/2U9sYRIF4e7aJqpsJIlEFF097ZXGMOyRxRSDFgmqBjQH/OdJmln
	WFQ9q/h/6hHB5n/w8Y3J+N/Dq45+sLVMhDWjmqBny+eduzRaqisfjV6ufY/3gbwFNZoI+u9jYa3
	fqgds26eXewzvZ7/3ETv76j/Dju/MdmZN1epgDOVwslSyX4SFOskkGKQhTVbiZzHlIkTslA0Tdx
	NkEK6Tg4KskpATUisNf6dbqdiU/t3Bh9ooWcVrk12Q8LuM4xRyQwOXWQVCGMOn9Gu2wYg7pAdP/
	nywP9PNOSm5WZ/zYSeD971+RI/xvcA4NwNZIaQATCT4fy2aSMP4KQtFgIFoywqNmHLfKt14Ltbd
	bjWgMh1zC9iDYBV5jje+TgqkAyyYfdjWLPWjNZW3myZegYgzhJ0KOlhda5LBdNEmUHHhlNkYBX9
	5z2TkoGSWXVRNCnQ/ejZCos3kqTVmtHqn9fnVCQz4t0EIkzKGxf/fQaG1zhy9IaVr+7LyRp3b8E
	vdDHTRjsjWt3ScP7tKaLjcxc4Ho/FQF14oT8jT6icwWHi3x4gw0U3FpGqNL/rggKloim0w/tf42
	thR9nCFERsJWstJO97ntdaWMF2fTglk+IVFdULmPhl2E/G3Wmn8ohE13Du/0izwI/V3mn7Bn0Jl
	+tmIdLowS/Q9mOYI=
X-Received: by 2002:a05:7300:dc11:b0:38a:3cd6:10f7 with SMTP id 5a478bee46e88-38b181e6befmr7397230eec.4.1798048765556;
        Wed, 23 Dec 2026 09:59:25 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm46524603eec.26.2026.12.23.09.59.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:25 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] xfs: drain zoned writes before realtime flag changes
Date: Thu, 24 Dec 2026 01:59:22 +0800
Message-ID: <20261223175922.94711-1-zhuruofan.zrf@alibaba-inc.com>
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

xfs_fileattr_set() checks xfs_inode_has_filedata() to decide whether
the realtime flag can be changed.  Zoned buffered writes drop their
delalloc extents on submission and only record the real extent on
completion, so xfs_inode_has_filedata() can be false and userspace can
clear FS_XFLAG_REALTIME while the write is in flight.  The zoned ioend
then completes through xfs_end_ioend_write_zoned() on an inode that is
no longer realtime, or takes the non-zoned completion path and loses
the write and the open zone reference.

On a zoned filesystem, drain buffered writeback while holding the inode
lock and MMAPLOCK before changing the realtime flag.  This waits for
all in-flight zoned ioends to record their extents and blocks new page
faults before xfs_ioctl_setattr_xflags() checks the inode.  Empty files
can clear the flag once their data is drained.

Fixes: 058dd70c65ab ("xfs: implement buffered writes to zoned RT devices")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/xfs/xfs_ioctl.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36d..ded56cc 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -815,6 +815,22 @@ xfs_fileattr_set(
 	if (isreg)
 		xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
 
+	/*
+	 * Zoned writes drop their delalloc extents when submitted and only
+	 * record the real extent on completion, so xfs_inode_has_filedata()
+	 * can be false while zoned I/O is still in flight.  The VFS already
+	 * holds the inode lock across fileattr_set, and the MMAPLOCK blocks
+	 * new page faults, so drain buffered writeback here to let all
+	 * in-flight zoned ioends finish before checking the flag below.
+	 */
+	if (isreg && fa->fsx_valid && xfs_has_zoned(mp) &&
+	    (!!(fa->fsx_xflags & FS_XFLAG_REALTIME) !=
+	     XFS_IS_REALTIME_INODE(ip))) {
+		error = filemap_write_and_wait(VFS_I(ip)->i_mapping);
+		if (error)
+			goto error_unlock;
+	}
+
 	tp = xfs_ioctl_setattr_get_trans(ip, pdqp);
 	if (IS_ERR(tp)) {
 		error = PTR_ERR(tp);
-- 
2.50.1 (Apple Git-155)

