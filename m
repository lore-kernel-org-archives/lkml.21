Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045332;
	b=O6m97s11iKCURjtJl6FUK3oZZwsFv/JQYH7xghIDY6xA8gJ4URwSfq0FsLSB/uLdq2By
	 WJGnFXhKTJZxEGjh2cDyUJV/9BZfjIq+XYFONpWEPH3NWY+uT6CGF13wbI5k7QrbICyBq
	 r/txt1hCxSv+l1Ue2DEDTz8xX+sJKBJRqLL07cizogOxoTnfWbQ4kuArUzw1bJT6Lsl6K
	 gXtBZWVA5M4Ol4Cs10GOtHl8SP4NWq9dZT1rxVO9e0J6EjXu6+Srv+fAMksmpPSQHmOgT
	 NZpIfE1CMMfjx7O/Taie19J7OGXru+pqyhZnyHc0fM7B0K3/JZ+JZ/2c4puHnTPyYsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MXHE4NnGUMz1FjChxpwON3iZVZiLq1Z9CU0AKeY/ibw=;
	b=V00ujO1AJewH9MhM7a4o1JsEwmIC8inspKsqKz1KW3cTotB91CUB8ZkqqAcVhYDnHQQ2
	 6L6aq43eScNvrjgqMAGHJuKKdovqCcfuO66IVqcNsl6KjZG/L/qcHL0IH82HPus8cYVEj
	 tKFFFP5vsax8GULzHfLNy1hVol2/D1gPdzoLEvQZcrbNauzhRkJaJbir/LQJiLq1YRopQ
	 zYaE9Hvn+g0CGatqpn0DK4F1VTZVgvulJbuTK2c1QEttIe9PeuCk7EZ2L+/IlNM6cUYGY
	 Gdn7Qm5qtc1dRa75+X6GCxVl5D0V+4klnY2eb3d6417v5Ev+WdFppr3ORbthI9SXLzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAO10vnW;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7223606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7223606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAO10vnW
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2784850c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045331; x=1798650131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MXHE4NnGUMz1FjChxpwON3iZVZiLq1Z9CU0AKeY/ibw=;
        b=FAO10vnWMe+HXEz7b24IrXJVmMANsjPV7Zksmr6qmku8w8lYPUpq1QNAC4cBmvbkMa
         I3Oy9E6gP4r/cJxJknWSDAR8X+MRwWZlVcrup8q0q/m9VQF34BNpwPtmENGeyZdY9ZHM
         43MP8XswDaRJrFVePD7g7QsIeK8QKMF4rMjEalL01hyT2AOMU1xDMkYW3j2y8S+8JCMS
         5AW6CzJpxJTJpSsDMesK5tbHa+5LinHi1nghi+3i5bxqIhxghxCnIXi3Pn/VtiuMxQkS
         5naN4fN+iUOuD3zDdXGqW4ODTpIhojoOlqiE+OBjVFmHN1zyI5IHkbZMTPsYJe5hPrGu
         MIIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045331; x=1798650131;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MXHE4NnGUMz1FjChxpwON3iZVZiLq1Z9CU0AKeY/ibw=;
        b=s3Q5sAM0grX3VptfUHH4JfhFp3xvM+CURCVwEH3CJsdg4AMNzWmuT9GbTQM9G8DwB0
         ktFKTQFrary4dRBXM3byEQmY6MOjr9L85vRKpFBUXy8iTHtUQxlQQMrek66Tlxnfh2I7
         Qg2WNjkRh5Vx4N6G2E15IxHwWAb/zVt5ivyIAz0FeOasAek/xVWdHtEdvcpAdYO5rf3u
         8rDGOhzv3tUxCrFpyfB+6SWMT1xhVPoH9codVPxqc7PiRmqPdKYxd1vq6lh/3LZEKGRC
         Ty88s3iZocWwl4g6V4K58KzN/8qOtF8cnq25XXZQswt6DXSyl5FWVqosKEg6VJDCWFTc
         9TGg==
X-Forwarded-Encrypted: i=1; AL+hErG6fgjTLHiRnwoaNF7MfZ5TCOOJKsVkQlcsuDo9dSawMYxFbU5ok9AUb+fQFpubuQFnUHfRQ2Xit63lMBM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEd3p7H9aCQBxzg5q3DkulKc+K3H2WNeVsq8lco9zHtgzUikfP/
	yLn5ASO4wmOuNcUYMLukF/1TQGSp3TL+RjyIMJWkGdcAs4jghJCZKIlI
X-Gm-Gg: AZFdTZeieZEa01LrvveNcJgSeduXhsGmnZqEBKpRnGrdk62G78ampgvHOr6Re8qiN66
	ecvjdIpCCX8YTqqS61jeY2hXfwqfBnmEI4VmJMEhRz5oSyca3tgimgT2TXqJIa9IO14eHDvrFMd
	OxK1idzNR7dIuhlTxk6DKh+fOYJONZreCDM7G7Kl2ZXKPNhTqVH2P83cK9bLObXearkhNrlzmA6
	e5LSVtBLyRBUBBANfFwA0feUpWZANiira/1iJ0pFhFYk4GRg+3nN2Sb2yrv2lgimN/ZOyjNfX9a
	bfx9l/rJIjBk98WhtWDKohWv+gDQ2plX6IpC8g2VldjKbfIy038pWQpXuMXspLQ8euypJench6y
	FR8rRzu74LuxGOZAsFLpOYdz/j/sPyH2KZRgxd4kF9Cji3+Gt4aiYdEfXNOmW+e+I3gyFHbIDew
	gdfMj//R3u4rjyTUS4ePsTZ1HJ4H1XAxkritF7nXgpz6rA80306k881m8aPeZk4x6cLF2PnC8Ue
	bZkSGP+QnhNPCWtGA3dPqcERUVY8RuOtJhOdFtOHlPe3yhIok0U/aTQmQ4GdVB2xUlG2SU5MTj8
	ASKHn6pGGPr7E1/dHkO+Oy6GsISgi+tJB4p6Rke5TiErCRqgvXfyfiia9q8Q8KFoh5u0GR3AtUt
	AAlpMWJBjCH13mAA=
X-Received: by 2002:a05:701a:cbdb:20b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c9b8f0ccf4mr5658973c88.17.1798045330644;
        Wed, 23 Dec 2026 09:02:10 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm41530175c88.12.2026.12.23.09.02.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:02:10 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] xfs: dispatch zoned write completions from the ioend
Date: Thu, 24 Dec 2026 01:02:07 +0800
Message-ID: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>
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

xfs_end_ioend_work() decides whether to use the zoned completion path
by re-reading XFS_XFLAG_REALTIME from the inode.  A zoned buffered
write drops its delalloc extents when submitted, before the real extent
is recorded at completion, so xfs_inode_has_filedata() can be false and
userspace can clear FS_XFLAG_REALTIME while the write is in flight.  The
ioend then takes the non-zoned path, losing the write and leaking the
open zone reference.

The zoned submission path is the only one that sets ioend->io_private,
so dispatch on that value instead.  Also reject changing the realtime
flag on a zoned inode while a cached open zone indicates outstanding
zoned I/O.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/xfs/xfs_ioctl.c | 10 ++++++++++
 fs/xfs/xfs_ioend.c |  2 +-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36d..ea40d7e 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -562,6 +562,16 @@ xfs_ioctl_setattr_xflags(
 		if (xfs_inode_has_filedata(ip))
 			return -EINVAL;
 
+		/*
+		 * Zoned writes drop their delalloc extents on submission,
+		 * before the written extent is recorded on completion, so
+		 * xfs_inode_has_filedata() can be false while the write is
+		 * in flight.  The cached open zone keeps the inode tied to
+		 * the zoned device while I/O is outstanding.
+		 */
+		if (xfs_has_zoned(mp) && READ_ONCE(VFS_I(ip)->i_private))
+			return -EINVAL;
+
 		/*
 		 * If S_DAX is enabled on this file, we can only switch the
 		 * device if both support fsdax, and the zoned code does not.
diff --git a/fs/xfs/xfs_ioend.c b/fs/xfs/xfs_ioend.c
index 900e959..03c6ec3 100644
--- a/fs/xfs/xfs_ioend.c
+++ b/fs/xfs/xfs_ioend.c
@@ -284,7 +284,7 @@ xfs_end_io(
 			io_list))) {
 		list_del_init(&ioend->io_list);
 		iomap_ioend_try_merge(ioend, &tmp);
-		if (xfs_is_zoned_inode(ip))
+		if (ioend->io_private)
 			xfs_end_ioend_write_zoned(ioend);
 		else
 			xfs_end_ioend_write(ioend);
-- 
2.50.1 (Apple Git-155)

