Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074963;
	b=kBNpQj0mRy2mz9Rn9TvZA6gxQXpMUetYMZpjWZuM4CTpn+Oj97lguWi+MXuAqcFUOcPm
	 FIBRxwhwStIexz66JKG8jb5tkOGmK8L5CM/JJu+4U76XBa/2T1yC2jyvibZAJxfe6Ov6+
	 rFVijDMAzIXGx5fMdeO4T9Ln71K9xtQtGURHEekmHLP6EXGyVggyMEJ30KRWIZiJeCDUZ
	 0SN85s3g0HXQlMD+/eClOgaCyuqDDJNeoGIyp3L5e2tAHbLkCyc90aukcvMcVY8gp0nsF
	 8TLliFHB+z59c+roz1bN/VZQ7dTJc/wCcoUYQz7Bp7XSZc/Hou56vEb1s/UQT0vtoJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fOCuiH/EjMBb2z6qzXPP5NRcsJ8cnTOoIGUjUbjsX/I=;
	b=in59ZUZl3JbJt0/wr3Gh5apy/udIpbXoEfYoZq2LqYXaZ/0fHiSwgzFQM6mJ6QWApXvk
	 zXypA8XzwXcNuaZaz9B+T6bXTdkjUXaR9nrryfK3wbMZjrYoqM8xGTF6wyqtr433xIF6d
	 t3ze0/LpRtaG7Od+PDM6Fktxk2KCmY/8GcX7/93n1uLl/YJhauIuSnS+DWQKmjTU4UmPm
	 YVuwID5reN2OaMissE6NAzIBMReJk/o4wozT1x+bHvESWAMLWncoyp9LMuXMmCs8+OZA0
	 8OcgVuGwjxsHI/GTcmmn8UxPJjq93dKdlCX4GUfkUl5bIuK/i17+I3QiBiNjuxA4JEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qL372Nft;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF086606A33F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF086606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qL372Nft
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so2024957eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798074962; x=1798679762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fOCuiH/EjMBb2z6qzXPP5NRcsJ8cnTOoIGUjUbjsX/I=;
        b=qL372NftOHhE1ITCaR/4e+WGGTcETQ+dS7C/zQRiWkmP/8F/+oT3C/7JarpdWy9nQd
         PhZJ8pKT6w0WgKUX//saiR6CylcHiid/fUkNtPKYb6sa+Dxrvn+NJyuY9gbVaTWphfpW
         2LJBAMqQCpp+t6amMyForpn4j8WIluz9AjYhu/qQvboSBfeyisgtW+PjJnZKtjXGxXPJ
         pV/vG4rG4xVU294K4M3Od3PZLj/sKELOGZ7zllJumHEazLg4XXIPDPTpyhcZL9WcTu4V
         UhjVwoW1JjlS5DjvZGuSEv3GPjaKLKEyBcHeI5b4iyqwZwv9T8VW9pV6/m/0hREhI99j
         Q9Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074962; x=1798679762;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fOCuiH/EjMBb2z6qzXPP5NRcsJ8cnTOoIGUjUbjsX/I=;
        b=JFcOT3tN35z89suk2JCHmjhUC+D8CFnUEAIV5o63wnCxvLC96dwupBqnp3bpMy3eUq
         bUhv+XIgYo28Otu+7QA/tDMgetAKdX5A/txTnHR+jiyeX0Am8e/p67KVFxX1+bs0wson
         SbhBp9tC9kbfYYnzmkMQaOPMXbNFBkjQaS+s7UHzgbK/N8q5XA8JphCof3HQQdF0OuzS
         upWCQVySJYztATd5UOfRfDxMdbeaOLM4H4I3t+eniWGEeXhn3pgqAPMXOe9rxhRGi0TZ
         /TtVqjcgTwO9ZSRKybgjHR9CWyLk2QFTfeErglX4vwF7tAPyWbdFd/4hFSl9uf6PbJAp
         Cqyw==
X-Forwarded-Encrypted: i=1; AL+hErFiwXPRj3ZsQswI8kdJjw/1P+n6UEqOJigfZi9lSJQ9kFfW2oJAbdtIhJXOLymDaXdwDFtFYqQPJgOJjuA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE9B2Fuu7TK/WV9nq/fN+S73p8ZkI1a/7u63DniJ97CMOoNV9n
	TDDkoB04Z+1Y9sW44gOQTY0MFWgQlKa7mM7+Ai4IarIsvHsnrDap0Ts4
X-Gm-Gg: AZFdTZeYogLjNdQfhSqWFA54yg7WUklt8P22AAStfzlrQfkwXBck3nscIQmDFiVS633
	BVx5SJkqb3hZMXt5ZZfhmT0QbH4x9GzqT49c1k6GkMCml28gOAdsvgw8/D4owXako2kG+d+DCIc
	Zdwl7olxv0MOnqdmKm35BOU7mysxgjALOt+Gn4jIPM9MmgtpaFQxgedVIeV3EsiV645Lco/WtCD
	CcsGRs/IyoUCIZJVby7NJnD+S7DFDv4+zYvIITjlo9ESzXpBMVA2vFmHEYgP0Dwqz+Z/VlciYr6
	/4p+cXMj2W7IBhyTbfYndIMnf8vSkq+s0sE6iKfWjSOvLr7awQlHeCKtMJS+uHagvNrLFFmAW0z
	X7Imn9hjWUZH3+J38tcJDOddhwvpBNZkbomY1s9cJoiwUFeGVD0k3ILIyT/RZEkFxAcgAPBs1iY
	PS1n72Wtk0PfUWvgV5YLNZmKUlfjuB0OlaZiQpyt4jiKHvnZpzLzsEIS907clLFTx3Ro+iclp07
	DA3bH2QDTgyxod7UUBroOoAdXcqD+e1wWKCgRz98LnsPsZNS2vHhtrOtZfhVeK6PaqNm+paZyCK
	KnUaM1DASk+tfeeE6vZzcFuNrOQhq0mRUUDGh87zDeWDXHS6185nDWdBXcGLGWj73rH+QzlgXyu
	gu7VP9Y/wR6oVg6E=
X-Received: by 2002:a05:7301:1484:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38b278cb80amr10257008eec.19.1798074961914;
        Wed, 23 Dec 2026 17:16:01 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.134])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm46542996eec.18.2026.12.23.17.16.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 17:16:01 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] xfs: drain zoned writes before realtime flag changes
Date: Thu, 24 Dec 2026 09:15:57 +0800
Message-ID: <20261224011557.59398-1-zhuruofan.zrf@alibaba-inc.com>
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

When clearing the realtime flag on a zoned inode with no filedata, wait
for in-flight direct I/O and already-submitted writeback while holding
the inode lock and MMAPLOCK.  Do not start new writeback from here, as
the VFS inode lock and MMAPLOCK are held and starting writeback could
deadlock with zoned GC trying to acquire those locks.  Empty files can
clear the flag once their in-flight I/O has completed.

Fixes: 058dd70c65ab ("xfs: implement buffered writes to zoned RT devices")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/xfs/xfs_ioctl.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36d..ff5a116 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -815,6 +815,25 @@ xfs_fileattr_set(
 	if (isreg)
 		xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
 
+	/*
+	 * Zoned writes drop their delalloc extents when submitted and only
+	 * record the real extent on completion, so xfs_inode_has_filedata()
+	 * can be false while zoned I/O is still in flight.  When clearing
+	 * the realtime flag, wait for in-flight direct I/O and already
+	 * submitted writeback to complete without starting new writeback
+	 * while holding the inode lock and MMAPLOCK.  Starting new zoned
+	 * writeback here could deadlock with zoned GC, which needs the same
+	 * locks to free zones.
+	 */
+	if (isreg && fa->fsx_valid && xfs_is_zoned_inode(ip) &&
+	    !(fa->fsx_xflags & FS_XFLAG_REALTIME) &&
+	    !xfs_inode_has_filedata(ip)) {
+		inode_dio_wait(VFS_I(ip));
+		error = filemap_fdatawait(VFS_I(ip)->i_mapping);
+		if (error)
+			goto error_unlock;
+	}
+
 	tp = xfs_ioctl_setattr_get_trans(ip, pdqp);
 	if (IS_ERR(tp)) {
 		error = PTR_ERR(tp);
-- 
2.50.1 (Apple Git-155)

