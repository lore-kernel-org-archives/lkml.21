Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433670;
	b=Lx0jblEArHcCjF7lbYJizbRpyAH+2gTo8ztGWPVKT8/cS+RL6n8v+HmROMQCw/Yw5HLn
	 f3njbFvobxrzkzDrrg05myv1PEjzEk6+hyJqq/FPnrr8nYcTOOx1YBCDYJZH/tPSh9gCy
	 2oYTKgLi4PZOu7VwSVA6oacZDkUZ39fnZ2s1Mu6cw8AztbnspISeht3IkH72bQKtNWIjh
	 WArt6UpYYEnVr7fi5+JPGahpV1jOWwsuBPCDRABfjZe3hEu5JIWa3awTVyg7AU/Q32fY9
	 LaKZjygGSaoFkVkAYyE9D/eoPid+hN/D7n6/EnNITByIM9VSIO+ioQ0HQY/WpOFJtnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
	b=ApO37XEE/tRDG0eS20H11ZV6TgPUzDH5rNsuG1zDJrc5w4UzqAg5e2rGBBHbv17qz3G+
	 old97iP8XhIVIlOORjNf/wMtD941gaW6nGhXe24NnLC4GO3q9mrxaTLZLy9ze0xui7aZ4
	 Gg+D0W1ZzIUP5X5JF5YqiiBsc/Ls5yg/wJwD4xKAAzw6a5gGjOFBA+dviZmaBDxz0a17O
	 QLaEPFT4MHkRIwN4BkOzIko3adtIyqIfVhCnq08eLUte9bgwG8KCWPqan6PMXB8sRGA0q
	 Vz28I+jpYo2S3CRPWN2mbfWgu68u2aJ5A6pw85x5hDrjjUFsDpn2yrrJVdB0sHqK1WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfTTTxCb;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB3A606A695
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB3A606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfTTTxCb
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-389ac2a1c91so265647eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433670; x=1798038470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=FfTTTxCb8wK37GPLfIY/aoPFbBySuho4fuWr5Q35OmnkkYL+BZY1RonrCzjyypB1BG
         R8imAqEGEYPLMr2+qEl907pomfBSTpUV4jW0x+TCDRsRmApCUUm1UnFv4K7ay9SSzneC
         xLiskT+wZkxMoQmEMcjnCVoLsgm71HbqM1rD4XGyFkVwToLxi0ityXDDnwnAdyFODvkq
         BWuWXHEkM87SpXmcYDpb2QxJLNdKe5yvdeUwgP1q4vh4pwHJDB/zXXgfj/EzmwJCiL+b
         IFT6b5oelDEGhb3GR3pSUOSgXKy6NkcEnkfO2zUjivYRGViz53tkmMXupqu5n9Bgrdyp
         ig6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433670; x=1798038470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=w6F73LKx0tNrXT0tu0ub6Uhzb57OrmG1akCx/K29KC9JceTaHd39LV+FbMQw/VSKm6
         6BExb0hpu0r9AQxCrMdR6AtF7jgsgX8YmJ9guBmZhZToXaszgoc7iNFjXDoKsEvN9y7D
         p0Vn1Tb15R71B7KF/qtxPOUdgynZAA+2KwpzML1Xqb6w8ilX4dMispP2RC1fB9wWFH1a
         sPfQPgUkk98t+GV+l59kZQfcsPWbdOWPWxqZ6P49EV5Z9h6sXSteeV8RBLIgpdg2kVac
         FA4hh06bs8sMjyyMhSGV28lQVmyyRjJPhz8QQqarvbPZ69md9gvi2Wiz06FBN0nqCFci
         S4dQ==
X-Forwarded-Encrypted: i=1; AL+hErGub/yP/KxGz2cy0qPCRZgUmJieBUUXhm5V6Xh6WnTf6ZBkeijG8eS9NTA+lDS+lL1lLqtQqY8JpyaenEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+9DQW2BQ6YyBH/h4Mh3LgTXe9lN4rTRy+oBKWt/6jb81bLX+r
	fbfV/VOwlTplZMlftmgyshj1iqx8CmXO+oQ4rHIkR3ZalJGqxndAXnDS
X-Gm-Gg: AZFdTZf1s1aLn8j1te/xdP+b41+mgnSqNIGHExt5K8VxSXVzrHEKbUjMT0oP1Oj2EBy
	53aIbkNHjETZem4sIuJC5I58DKoi59izPjthjafu91BJlZSJXqNS0mpvLySlpgh/UmDkA1uwN01
	0Z98VGQr8hXMS0m6XMZOzfA+DQpzYy77za4G/Mufx296GC2RwB2sF6lXuLwenlbPAqxvL76k6n3
	zOTBYXuOdiHaE+PPnVpoH9nPaocRzJNTdEJUthEPjMKctLVzBGDvrS5rxqtO4IVXDqf6lWlaU9W
	QIZMi3VbgfQ5Vxst3bCdZ7biC0szNuK9VT4pRa7hZELUWqzPQe7eMH7AZHCIJBUB/VPE1BNQZxN
	10yF7cNBnacP2FnmeEMk2Mqit0feeS6+bPSsXc9yV1+niy4lBd/hH7VQarocVRYkDGGTFR+k02p
	I5msKaYi5MJBoXBPwq8sMf92yL1moywSKPgEEBLDukShzyVjlplpqjZraELFu+vvgN3WNTsGMq3
	1yNb7NEG2lttQZn+7cKTUXclDwQXfJunnHCy1bk3jHJ9IJ6hbI3oDeE8cTRp0/VvEvIFjNMHpyR
	jw1n41X+W9kGfkZXhVsGNWfQCF8HE1aGomzvO5Ty1mlFhva746AjfPaoI7H4YcQhJgwDTV5ZgjW
	6AAqEGfcXVUV7ajCbIhuLUOsvZvQ7qB6niuy+escAN+uN0sMMDNSKeRJBWa6w
X-Received: by 2002:a05:7300:72cd:b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-38a542e7b44mr4916948eec.20.1797433669644;
        Wed, 16 Dec 2026 07:07:49 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:49 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v6 07/10] ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
Date: Wed, 16 Dec 2026 15:07:27 +0000
Message-ID: <20261216150730.96063-8-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

EXT2_IOC_SETVERSION lets the owner of a file change i_generation, which
is part of the key of the delegation bloom filters. Set it with
inode_set_generation(), so that an inode that is blocked from new
delegations after a recall stays blocked under its new generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext2/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext2/ioctl.c b/fs/ext2/ioctl.c
index f2218455fa47..13011533399e 100644
--- a/fs/ext2/ioctl.c
+++ b/fs/ext2/ioctl.c
@@ -17,6 +17,7 @@
 #include <asm/current.h>
 #include <linux/uaccess.h>
 #include <linux/fileattr.h>
+#include <linux/filelock.h>
 
 int ext2_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
@@ -78,7 +79,7 @@ long ext2_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 
 		inode_lock(inode);
 		inode_set_ctime_current(inode);
-		inode->i_generation = generation;
+		inode_set_generation(inode, generation);
 		inode_unlock(inode);
 
 		mark_inode_dirty(inode);
-- 
2.43.0

