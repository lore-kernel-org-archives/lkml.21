Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733039;
	b=CerMrd45N3HndjL/kM/J0bgunDVqjfAfVt7iSHmpjLd5UDXX8c9ok/jdkzC0Aygx8WR5
	 eJd+e3VOlbXvzlnBv29y1ONFXNSwe7YO51o6hnogrXVcVNr+5lcEIKnfbDzLIWxZDeE+5
	 2dfXdVhwjlqh8chUWQ0MUePjfGdzEjWISzd4ccBqJ4kMhEaDqQPgNLt3IDZSWq9sbDaGN
	 KSz9363g9b50VoMOUQVUKTvqQG5bo6s8FT9pwTESHQV+0eg+ryGJ4MuS+qq09yDQ4lSOt
	 6tSq1gnQbO7XdzWiHYTBluV72egx409crt4PH9lKeM89bqfIit+CYrqo0aq2Tgz5nQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733039;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=TRDQeVtIhA6uzyo6Sl3zv+zNqM8msyWXQNPZ0Ivkoi4=;
	b=QCc7DyVP00a6pICvKMpuji19JROUOU1TiHkrF7XtaAvs400jzSPed/0pRFBj4zPEYRoG
	 a/KzGWXw4PUKyTMcPKRKQRSb7JohtZDby61S4EOr3urKz3ivaoAw4aVCPLoE/YK6DdjIG
	 5BvpaX64CGZUPiJWLPQ+CGRSZwBe+CAvMqcCCXy/4VKlHU6c/Ul4e6g3va75sRD0iS/dN
	 b0WYnkxeq9HAVZhnYIFp26c1+jxAglgm5tnIu2A5p1TCb2FWZM9zaG0iZi6/O5Qu4o+Uc
	 H/1EdgzjEeRZROtmDlU64oAJyE9ATIfHeiO2hV9zx/9yPDWfnusHpz4FvlCB4HAib/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X2BLuOE1;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086BE606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 086BE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X2BLuOE1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=TR
	DQeVtIhA6uzyo6Sl3zv+zNqM8msyWXQNPZ0Ivkoi4=; b=X2BLuOE1+zVN8QwvhK
	YPzBaLAPud2IYSYmP9+ektZ8CBgUAAMtSyPRxZGz2UDrFd3PJZfkzSKvuGb6KQEC
	kPGBtYQ8RogZsuAxIS9D/IfAURRY/PZkX24qpp2+armrQ8TkTQWF+w+czm0CpUZR
	tVodxpwjb8IRNFgwo3cY5rheE=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDXn89Y+BdrdZIPNA--.60779S2;
	Tue, 08 Dec 2026 20:30:17 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ntfs3: mark the base inode dirty after ADS unlink
Date: Tue,  8 Dec 2026 12:30:16 +0000
Message-Id: <20261208123016.2067982-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDXn89Y+BdrdZIPNA--.60779S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXr1kAF18WF4DZF4kGFykXwb_yoW5trWrpF
	9Iy34rtrWUtF4Yyr1qgF47X3WY9ws2vay5Jry7uw4xAFZ0qa4SkF4Iy3yxZF43JFykWay2
	yry0qw40q3sYqr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UAuciUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzxn0A2sX+FnsKAAA34

Hello,

Unlinking an alternate data stream removes its $DATA attribute from the
base MFT record, but the ADS inode is not written back by ni_write_inode().
The base VFS inode remains clean, so a clean unmount and remount can
restore the removed stream from the unchanged on-disk record.

After a successful ADS removal, mark the base inode dirty. The PoC creates
and syncs two streams, unlinks both, and performs a clean unmount/remount.
On the unpatched kernel the stream whose base inode was left clean
reappeared, while the explicitly dirtied control remained absent. I tested
this patch by itself, without the separate al_destroy() change present in
the earlier combined control patch. With this change, both streams stayed
absent after remount.

Source version: Linux 7.4.0-rc5
The linked reproduction instructions pin the exact source commit.
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           qemu-system-x86_64 6.2.0

Console output (unpatched kernel):
https://gist.githubusercontent.com/shaos26/4cd066ec45c6b4f263f45949333c6a72/raw/b24fec4f4bf407f377216ca8e993783a5e49255e/unpatched-console-output.txt
Fixed-kernel control output:
https://gist.githubusercontent.com/shaos26/4cd066ec45c6b4f263f45949333c6a72/raw/b24fec4f4bf407f377216ca8e993783a5e49255e/fixed-kernel-console-output.txt
Kernel config:
https://gist.githubusercontent.com/shaos26/4cd066ec45c6b4f263f45949333c6a72/raw/b24fec4f4bf407f377216ca8e993783a5e49255e/kernel-config.txt
PoC:
https://gist.githubusercontent.com/shaos26/4cd066ec45c6b4f263f45949333c6a72/raw/b24fec4f4bf407f377216ca8e993783a5e49255e/poc.c
Fixed-kernel control PoC:
https://gist.githubusercontent.com/shaos26/4cd066ec45c6b4f263f45949333c6a72/raw/b24fec4f4bf407f377216ca8e993783a5e49255e/fixed-control-poc.c
Initramfs init:
https://gist.githubusercontent.com/shaos26/4cd066ec45c6b4f263f45949333c6a72/raw/b24fec4f4bf407f377216ca8e993783a5e49255e/init
Initramfs builder:
https://gist.githubusercontent.com/shaos26/4cd066ec45c6b4f263f45949333c6a72/raw/b24fec4f4bf407f377216ca8e993783a5e49255e/build-initramfs.sh
QEMU runner and full build instructions:
https://gist.githubusercontent.com/shaos26/4cd066ec45c6b4f263f45949333c6a72/raw/b24fec4f4bf407f377216ca8e993783a5e49255e/README.txt
https://gist.githubusercontent.com/shaos26/4cd066ec45c6b4f263f45949333c6a72/raw/b24fec4f4bf407f377216ca8e993783a5e49255e/run-qemu.sh
Proposed patch:
https://gist.githubusercontent.com/shaos26/4cd066ec45c6b4f263f45949333c6a72/raw/b24fec4f4bf407f377216ca8e993783a5e49255e/patch.patch

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 fs/ntfs3/namei.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/namei.c b/fs/ntfs3/namei.c
index f4286c642752b..b48c4965e8b81 100644
--- a/fs/ntfs3/namei.c
+++ b/fs/ntfs3/namei.c
@@ -202,8 +202,10 @@ static int ntfs_unlink(struct inode *dir, struct dentry *dentry)
 				     ni->file.ads.len, false, NULL);
 		ni_unlock(ni);
 
-		if (!err)
+		if (!err) {
 			drop_nlink(inode);
+			mark_inode_dirty(&ni->base->vfs_inode);
+		}
 	}
 
 	return err;
Thanks,
shaos

