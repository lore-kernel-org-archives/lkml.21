Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081212;
	b=0bKoqHlqJ+vlSJkyaUka6+70+hCOA9OsNVqU702zOXMpLsGtb1xK1TpRWGmocdHg1G7x
	 kIvS1Qpo9DwUhShxRGT8E/Zlo2nn+6g0r9to6j/+4pXEzopatEUiuKi4kHvg6LphNjbVb
	 y2oMTerzNMTUJIm1kduW+ZI3eA5rLd9Gi8kv0lItq4fXRE3lE5fE8TSyi8dNApwuDThA0
	 U6Uh5VCkzFJj+AoyZ/cBtgFC/x3/CvISAKC7W+GGBo68XUWCzMBl3f9KoxRrDffYysG5i
	 jX8GDdMohNSLAzhQ1fDlFg37NAkKCm5JkM2lndjIH8FE29i0texsjzVnB2q71ewHWjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C7ZVa1j85RYgSa4eyNbVPQ+gHyfL5UPm+h15/mtlxxM=;
	b=RHmoX93EFj50x/Orml0XnRbsFMYFsDFdDq+4Ql8g9grQQfMOlvWOorSW++hmnipDcmKz
	 Cb/+6J8pOphBnPDTf9bx4/pBPEKMb6Ov6XCUna6MSdYhw+8+UC5JPd7VX+lDRn6X9jLy3
	 jONLmkibRvzmSfKu2rLgVwRQpuy65uAH8gYOdHCQ26Xp5jxsn8z1f7LX+wG/QOPUmg80u
	 GmniDfD37dkdhWN8lmArAsXTzzqwpmZPikFJGyBzx6qhOIhF9w9VXbZQkHUsS6NP9wEU9
	 Wi29Mw4Xowo9T3qsjjC2d2j6/UTnKxrPN7FgpQN/exF+mJWMOubanc4aB5ic2XkVqzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y32ez10g;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8A7606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED8A7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y32ez10g
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so2141356eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 19:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798081211; x=1798686011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C7ZVa1j85RYgSa4eyNbVPQ+gHyfL5UPm+h15/mtlxxM=;
        b=Y32ez10gDnywPKhINDRTPiOa1dhl/wBUYHZZ/VR74k4T99RAXNJ5Tkf0empRIQplpJ
         0w7lJT3jG1Sroz3dP+rXK5GzO79Vbp/Xxb/Ua7Ya7zNImiy7rPsZM/9VxmiG1TDhWOPU
         HWRc/BagbiwcqH65tQJ2HwTO/vDv2nmOjIlh5aD4rldJZmmNaSsHHkZ8JozEPuNOiVHa
         9sRF9FLYhBv3wgB0gSfRWAFMqlBWYRqW7sQLaEKqJx3T7OKgx1Cd3wd49DKbFs9J5AFS
         7iL1enESir7aQe9T5cX/IvBNlT5J8x8tOjRPtsBvV45KiDcguU2XaVSEyEkXXYylvBz+
         COsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081211; x=1798686011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C7ZVa1j85RYgSa4eyNbVPQ+gHyfL5UPm+h15/mtlxxM=;
        b=OFYryiuYSvbNzL26WySGSVYPuHlh7iNEw1QILBC9CIKn+1Yqzm7JZrAjaKkuyVJt4u
         WUEZAzNtFBJS63q9gelBzqx1hcG13+iJfQPLiQBqoLny4MtkgXYIzEzS+UAV95l9yswj
         i6CFxThFRM/pWOdyqs2hKhP2tyTngB07yCUAjzm0x+69deP6Wz+XXcphwKbtsYorof0F
         zLyrwF9hPFDGxX6WJC/IlOywah2J5J2t7Qk/3uhaRs50BpzVhBM8fz2ABBBkIiFVt6rx
         3Y6ZH/qvXBh7zTZXaA/VRHy3HbQad5d4DRXMhs4qjj9QEKuCViyN7TIWL1DKGrXL4dnC
         eiWA==
X-Forwarded-Encrypted: i=1; AL+hErFnkjK/yX7k25I1ufqj06zvnsdnRX6XQvNItqYydJgKKDUsZ4/5pcPZb1GDJgi/93JwLAEFXBNE3K1m3uM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvh4ibw3lSTHAru6sHKbYIHpukoEiXMcMzKdM6fsA8Qx0XS6r7
	6X4GmUOuprlKJz/P0QGoVu1syQGQUErzSvADu55VfZhx94K79C90xODN
X-Gm-Gg: AZFdTZeP1KtlEh2Tz2rUprQ2vMJYx5SUlUmSuhDJcvOjDGjPiQgFIXNwWxGJ8N+pNF9
	cV/E15Rqek3gQ2HV2GQ5n9YUzDy8RseLS954soNlFA1krnWHmIOxoePdbCm9DF73oOll+6tFatZ
	1ag4Hk7393I4tnHCPcSi2yYjXx68aVnLFvU3LX4liMT+TadsVdpYS6Z/w1gREuvP5cghwYtykrP
	AFcdWTVP7t2eJSPy9E/VFP2BOS1VgdL0ZjG/yuXRblQEr9WRX0rh+wVPdp+C6MQNTrH4/08Ke6r
	1DDIGNYgx/ngmUFQgldjfzoNBk54dVavm8lHbW6fKlt+pZJ5oOARExYdA1CU+sQexZ9QFqaFSOm
	so14OsyKzykRA4Zio13thiJ4diSyHlDl1Hf958UFy4n6kyf7lkHMXNV4bMklzdhD6GMex9v1IzM
	HYDjE1wTkaGc7AnTd5Cs3LXM23kAh/uTBwRm3XyKrG8hD2JCkrh1i9P6BmbeuhYqc7s+zQLu66z
	o//YdHwsPVn1psldieOMRfnUeKIFnCaxAjEFq+BMUBIWzOkmtG02HxoManBtfk4F7apnkIH/hv8
	77ZzOgLxJCtOwsjBYjt2wlIGZhdw9+ObazXPM9MbROdq/1QLc0KTEAC91NYkh9VtJA+/IqYp8vr
	KA28Q1xdhCeUthqwG
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38b2785b111mr11422154eec.11.1798081210966;
        Wed, 23 Dec 2026 19:00:10 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm49954874eec.6.2026.12.23.19.00.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 19:00:10 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5] xfs: prevent realtime flag changes while zoned writes are in flight
Date: Thu, 24 Dec 2026 11:00:06 +0800
Message-ID: <20261224030007.47168-1-zhuruofan.zrf@alibaba-inc.com>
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
the realtime flag can be changed.  Zoned writes drop their delalloc
extents on submission and zoned direct writes only record the real
extent on completion, so xfs_inode_has_filedata() can be false and
userspace can clear FS_XFLAG_REALTIME while a zoned write is still in
flight.  The zoned ioend then completes through
xfs_end_ioend_write_zoned() on an inode that is no longer realtime, or
takes the non-zoned completion path and loses the write and the open
zone reference.

Do not wait for writeback or direct I/O while holding the inode lock
and MMAPLOCK: doing so can deadlock with zoned GC, which needs those
locks to free zones, or with direct I/O completion invalidating
dirty page cache.  Instead, in xfs_ioctl_setattr_xflags() reject the
realtime flag change under XFS_ILOCK_EXCL while the mapping still has
pages under writeback or the inode still has direct I/O in flight.
New writes and page faults cannot start while the VFS inode lock and
MMAPLOCK are held.  Once the I/O finishes, the real extent is recorded
or will make the existing filedata check reject the change.

Fixes: 058dd70c65ab ("xfs: implement buffered writes to zoned RT devices")
Fixes: 2e2383405824 ("xfs: implement direct writes to zoned RT devices")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/xfs/xfs_ioctl.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36d..59427e0 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -562,6 +562,18 @@ xfs_ioctl_setattr_xflags(
 		if (xfs_inode_has_filedata(ip))
 			return -EINVAL;
 
+		/*
+		 * Zoned direct I/O submits writes before recording the real
+		 * extent, and zoned buffered writeback drops the delalloc
+		 * extent before submitting the bio.  Refuse the realtime flag
+		 * change while either kind of zoned write is still in flight.
+		 */
+		if (xfs_is_zoned_inode(ip) &&
+		    (!inode_dio_finished(VFS_I(ip)) ||
+		     mapping_tagged(VFS_I(ip)->i_mapping,
+				    PAGECACHE_TAG_WRITEBACK)))
+			return -EINVAL;
+
 		/*
 		 * If S_DAX is enabled on this file, we can only switch the
 		 * device if both support fsdax, and the zoned code does not.
-- 
2.50.1 (Apple Git-155)

