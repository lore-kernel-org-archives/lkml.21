Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078411;
	b=AC5Cbgz9vFGx8V2C+3kt1SwXviippz/qxRBvYX4JKbHUODdjuChn8QFk2ZosmXw02B7F
	 k8moytRp7FduV5g2Ts7SK61DkvkwHRR4PJBBaFhjez/WrhdP1TslXJyl4ncXjbb5WO2kg
	 jPzo0qQ3e6rFGWF970DvaDe25aKyadEcDBpBbATndZ+YcYM9c9Jzl7EQaya2DwsBDp9ia
	 MxJ58M9NbBXcopYy5y1QfDJCdL/HOkbqI7dNmlEg3vTZiqO13KHyyr2YunuWHxRPhVH3N
	 sfsXxXQDKACR0zGj3++CvVA0h2kg8HyhEpcMe/0YfFkxBBXApAPw5Km6w6sG7G9ko1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fneJohRJPXtlnrveK6+jI0wAcYVzoU9WqWCSqab0FSs=;
	b=E9zSUWGuhGDQLbU8XSpd4K9Clv+Zv0REet5roQRmNjT5Xj2gKqF48dubmKAfo3WLJaXj
	 z+MFJfndx+9Pj5y8XEZtdeSXVg71sgdLy9ebke4a6KgV5ZLMtLtBB0XS/XtYiWHeHfTsn
	 0kNtBAEZYJ5phC+SG3Ke6Kfl9x/Xr8VfEkKlX3rH3ij5rI82QsS/jqlqOB7jqIZLCzEBL
	 eRumx2D+JuyrQSVMdDb/hleZ3I4bSAVm87Z08mxOpt1qPMLBZaSmcAEFXSCOJrmM9N5Kq
	 w+k3ySEwYLpaPX6yYG0J3OH/UTSSTsvmW61JnT4BB3yUtfmhsQEHy9lbE7qmXbDXMig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iE06RKxZ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABA7606A337
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ABA7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iE06RKxZ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38af265f23cso4790244eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:13:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078410; x=1798683210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fneJohRJPXtlnrveK6+jI0wAcYVzoU9WqWCSqab0FSs=;
        b=iE06RKxZtbskuLNYwlIy3oTRc1UDk3g0F8nomXxuTVM8Goy9d3QdWPpLCZaQIzviUm
         2zgCfrZzdutYl2/R70R7b95uLxcVRpPU+vME9J+l45Ytqf+vD3hIhB3mni/zsxkNNju9
         LRr11U8YirrJHRr4zx6xhPxN1Dsda9ADzU8w0F+sSikcZr3Row7mPhfOOnpgWsYct2CQ
         r/9HFP7oaIsed6vX1mRZY8EvcgLKvHUWkkWW5/U2EFD5a1/vpqLdFh9V0Y0tXQKAlANL
         Ei3MhCgRwICy3hpK2ZIO86TAjS1GPSnWZk4cvzK3qDDouMx3jjUz4M19g9RtVLJqPn5P
         ntiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078410; x=1798683210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fneJohRJPXtlnrveK6+jI0wAcYVzoU9WqWCSqab0FSs=;
        b=yCt227LkZBDYDUZvW5jeosaIqBhVI6fpWgBIWz+QLt4bpAFug/QQY+C9gyOoB9kEl8
         laKxU0TqC5OihpcxwFicjDJ74F+5DFzOLF9rmJgvQXR6bQFfPGMVEzcQuvkQFNW9IbXs
         CmpjID6hjHBa+6dtZK5+2JqTF4pwNXuzdBOcOoxtkXDZD5EsaKuaYQWoPxRmKzT+7BLo
         7TyhvZQfTqkDYY0vwFV8PlpOQbAa99ULDBO4YtoE4/YWJuYITQ911tWCTWWx/Wq+CK60
         QUwLSRv9nZV8ru2QJGRRmKz1Z98PuTkNtIe/+TpQ5r/uVB8LwAq6nRR9/UBeeQK2nySE
         S3Dg==
X-Forwarded-Encrypted: i=1; AL+hErGIah3s1UiVMaXvhD96VbTtZgw3+JgnLHHmDEJq3no2wzjdnipdQHuwH16NZA4gPAMfqylbvU07W30KNaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEakjFZu9kvdR60C8Mj6iJxuKlmtazwDXnxhGtrW1/fhNBxZXS
	Jw14hs1NP5aOD55Iw3cKnUzCdPvZlahZT6ZfDBr+rwB97b6v8UVUl/MP
X-Gm-Gg: AZFdTZclFts8PPvFnbS+nHz7IH+gaexfmNvrunayM+hAG6usmkh3tx8urKeg59GjbxV
	B1qMi5dc1gorte5RA6JoxS/f46vXfw1PWZlUdAoDkZ4irSAi96I4WtHAPhLD0hd/2vIu8+psuYC
	LCPuPVBqGPqUHtuJ4BDlcoLDNK6/b6BHsX0ufW1+Y9CgpUyhd50WymAEvF5eKn27JGr7bWej/c3
	npEr/PRK0vqOYoMlQpstYOPzES8rlpYrd7f+7ZOazdyebLCHzN2pF8xLBX3MSJXHrKkJ/iR7sgm
	wYHQoCfRt+k3GF7xwf8uunWfpKVvuvJdPZhh0Ct2FHQw5MPQcBrtCAkRkd46Xo0136i4CqQV1Xb
	hdKi1nbc0k1HRjTCXt93nbdXgSGZ4AfX8RR3mhkJtHBvNZUSLsZ2f83s7EMxU/kb3NCWStEnp+x
	zVAJzgHDobT5K9xDznDBQHW6I5LZEU44QPhYd8x8bSEm/kdOJCxFqYWhKrsqJ5Fz9V7P3z7LIy/
	ojFd7NH82+yctHqeKQeyr9our23nQdnastpmXrFeKsCkItHtMyQPHddS5bFutvH5qcbp7QFfxL5
	V//Gv4pOlZP+rnEOGag50XYUB3UlQoS3czyeRPQASztpa7NS0P25/MjX0fRTMiLaM+oM8O/DI2k
	7ah6AtM75qLdP2lo=
X-Received: by 2002:a05:7300:6da2:b0:38d:d75:c300 with SMTP id 5a478bee46e88-38d0d75ce71mr5264255eec.32.1798078410335;
        Wed, 23 Dec 2026 18:13:30 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.133])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm57846101eec.24.2026.12.23.18.13.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 18:13:30 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] xfs: prevent realtime flag changes while zoned writes are in flight
Date: Thu, 24 Dec 2026 10:13:25 +0800
Message-ID: <20261224021325.57820-1-zhuruofan.zrf@alibaba-inc.com>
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
extents on submission and only record the real extent on completion, so
xfs_inode_has_filedata() can be false and userspace can clear
FS_XFLAG_REALTIME while the write is in flight.  The zoned ioend then
completes through xfs_end_ioend_write_zoned() on an inode that is no
longer realtime, or takes the non-zoned completion path and loses the
write and the open zone reference.

Fix this without starting or waiting for buffered writeback under the
inode lock and MMAPLOCK, which can deadlock with zoned GC that needs
those locks to free zones.  Wait for in-flight direct I/O when clearing
the realtime flag on a zoned inode with no extents, and in
xfs_ioctl_setattr_xflags() reject the flag change under XFS_ILOCK_EXCL
while the mapping still has pages under writeback.  Once writeback has
finished, the real extent is recorded or will make the existing
filedata check reject the change.

Fixes: 058dd70c65ab ("xfs: implement buffered writes to zoned RT devices")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/xfs/xfs_ioctl.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36d..ff7679f 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -562,6 +562,17 @@ xfs_ioctl_setattr_xflags(
 		if (xfs_inode_has_filedata(ip))
 			return -EINVAL;
 
+		/*
+		 * Zoned writeback drops the delalloc extent before submitting
+		 * the bio and records the real extent only on completion.
+		 * Refuse the realtime flag change while buffered writeback
+		 * for this inode is still in flight.
+		 */
+		if (xfs_is_zoned_inode(ip) &&
+		    mapping_tagged(VFS_I(ip)->i_mapping,
+				   PAGECACHE_TAG_WRITEBACK))
+			return -EINVAL;
+
 		/*
 		 * If S_DAX is enabled on this file, we can only switch the
 		 * device if both support fsdax, and the zoned code does not.
@@ -815,6 +826,25 @@ xfs_fileattr_set(
 	if (isreg)
 		xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
 
+	/*
+	 * Zoned direct I/O submits writes during submission and records the
+	 * real extent only on completion, so xfs_inode_has_filedata() can be
+	 * false while direct I/O is still in flight.  When clearing the
+	 * realtime flag on a zoned inode, wait for in-flight direct I/O
+	 * before checking the flag below.  Buffered writeback is checked
+	 * under XFS_ILOCK_EXCL in xfs_ioctl_setattr_xflags().
+	 */
+	if (isreg && fa->fsx_valid && xfs_is_zoned_inode(ip) &&
+	    !(fa->fsx_xflags & FS_XFLAG_REALTIME)) {
+		bool wait_dio;
+
+		xfs_ilock(ip, XFS_ILOCK_SHARED);
+		wait_dio = !ip->i_df.if_nextents;
+		xfs_iunlock(ip, XFS_ILOCK_SHARED);
+		if (wait_dio)
+			inode_dio_wait(VFS_I(ip));
+	}
+
 	tp = xfs_ioctl_setattr_get_trans(ip, pdqp);
 	if (IS_ERR(tp)) {
 		error = PTR_ERR(tp);
-- 
2.50.1 (Apple Git-155)

