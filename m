Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590653;
	b=XuSa3AWkyVOs9RMBwSICQy679k1SJLTNO+ezFHo0lP6LQXqo+fFs2aI+RqL96QIZx2My
	 JrunLrSyJiostV8VBIgDZaovjxUi11aio71yRlduJ1q6CqBvrf4kV8olZG9lRnodjzuDQ
	 U/EdYbVBFBbmdTJv38IXff64/Fn8Kv1IdJxoVxP9BziwzLaJIgV6PPGq2q2fcxJjhBi+F
	 vHmnIW3Dv2pf/ztI2ifZoZM2EShEQOedxBpzL7c9M3H6OUOdIyWf5qrxI2VLhgzPrb+px
	 KKUwN+gCbNI6atZdjfx8DA/KynBZaZLBov6q/zPqQgkEt1MLlGjzbtQKsBeJ9tJrFHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
	b=R/k6HysgQf7M2Lou1m2xxWaOzAL7jTFK8QtmPjDAcOB0stwEP/TEopbfwevPCt2nwlhF
	 I9NqcUdc/f6LrrijIhmHGI8aV46Ys1MGT5nY4NMHfWApkfO4bre2CnEwGZ8WHyD/2PFS2
	 +gX4nxGxaGCD1jtpQtpay9Ya3MtzFpUyX7VyPQ0D7bE4BpWRqjW1aB6jSEs6LJEiN6u1N
	 2b0LPHBbGirsQW0hkKh/w0z3LsvCy3U6iDva2X94MGM8ZOSJorejsoPl/qxZkWlBvi5uX
	 oxw45lU7C09InP5J+mM3DziKgH0hAK5PJ4oCAOuGb5pCZJNiaQzhE/EWbH+XbDhRgPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBrSeVhD;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2177160A263F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2177160A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBrSeVhD
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso454954eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590652; x=1798195452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=uBrSeVhDzADdoPnaoIBjnGqkWwbhkWGsniChQoyTLVeHv5XXJRDXQ1IW6J11jdJeVC
         DKYH4u01eLq2vwSrJnTL3qwZLD5Ew+P2y1f9+OAbF/pDVCGTbXfOJqxg2d5nhVOdoABH
         hpcLPrs6O4SWR4NHvb3BYBjNEvB9y3aaFkzgOlX0MwuCcog+CNtoqwGM7S13QXq5okGG
         mZtd5CmIlrF4whpgPBzyETxVPDWQnGr5r5cp6e53DQ0WSufzVoSaD2DM1kRf9TyLWY0M
         7UgQuiCLo8djxyHWvBDn7LpKGci7qdKti11eUmT2cp3hYV5Tj8YsJwDvIlE1ebiT1tFv
         irHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590652; x=1798195452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=IYFGKlNg+Dra1OSNQh3t8kccyUFxDEBYND4TwGBOJEjV8LFDOq6fjEirsuHfWg37ho
         wPEguMwy3ydcbhbf6qKhrSjsNxXqYcVz5oQ5FXGLB43m74zbuCAKnwQdQ4qVNbQBNTWE
         9cx1hpEz0qIve2ntPKrZB1Ggv/+q2sIJwzq9y/BI/ahfmZizIZ3REqODPoC38CJoF4PO
         NfYZqzuHZs9bhbwYioDXjdLWI+mneGRTkqTWdRAu26LrIdlA+HQPHCnzd2SLntbRo4g3
         w7h/k7mlx22rCIPmzzQpTqjQ5f++qCXJFja3Z3ymzhyw/FMTeA02CXIT4+CV80l6buz7
         vaFw==
X-Forwarded-Encrypted: i=1; AL+hErHp+3u2FzP3RApZOfYvs4by5qEtHSRkVwKtlX0uRM210AUsrMg6gpqDXHlLXKZwlYS94A3xWGLgu491PuE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/lupBK+SkoQp4/CvaYodTbPiw4XiDb1Zde7y82A4u/vSQ/k0P
	XU8vXPL+cMj148t3ZXO8UcV9ptht8ik0NCYo1yH0ljy5EbZKqfrpsq8U
X-Gm-Gg: AZFdTZchjQK2kFCr8GO17QhfhY0XYTFvszmuxqsQLfcHArys4YZM0EpXY4ndM1hp9M8
	1bDnZPmO7j/Lv6bedCC8ghzWMwv8Ar30wDbHteTF/+zth/hXvhxy3nut88EjCob843pJRN2EsH0
	5n+XqZIhRbGjSoOb0k36wv6TRNWmzPvjR0hyVc6xjRIyqRcYm8NkGHt/NxssaiC5uM2lPStxIw1
	tjRQ6DLIwdXOmCQlffInF0jYwERVln7g5B6vHtnaEFhN7UZKQw2a8tI6JjUkdSMudpGWlJKLlou
	llY3VsFUDQSSfBfecn6kgm0cedXi/bQb1UpaEuBMB/+AfgmpWgVPxl0nTWFSI1lXLQniLZGet5N
	4UUV6CDavO6AOKehVBgUkJ7HnWi9wWeKdm+NzALbazpkWUvN8RGYFyz5Ni7yzqYAaOYxO2aEhgb
	4tKOoep3UaZ0RNBWXHWnIt0xQPC3Z5aGcdAwT/LEzKq1tMVSJ0cUS4pWY9iikIe62CT30g+05sY
	k8EhZXN9v1bYBT+5bU7+TIjeXTWWNAArxEQDclKYmDuj7m5LeTNWuj/0P1BV72CnjZ3VgmZMnUm
	gnWp1oB0e70nz6J5tWDmvdhXbXbIYATfYHTBina2U+cRvq4BcpFrG/9G5P+mtNDE5wIjxY6Ciwm
	TJs9Zp52x8r43jb1A5+mROGKUhMlUBQEDnjNLhFPo75PmjKLSEckee1HAw9Y=
X-Received: by 2002:a05:7300:a59a:b0:386:b26b:d67a with SMTP id 5a478bee46e88-38a725ca4c7mr5505992eec.12.1797590652096;
        Fri, 18 Dec 2026 02:44:12 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:11 -0800 (PST)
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
Subject: [PATCH v7 07/10] ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
Date: Fri, 18 Dec 2026 10:43:52 +0000
Message-ID: <20261218104355.47010-8-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

