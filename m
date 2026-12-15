Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.0
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322375;
	b=p8IM3wZw6DeJRqh6NruXyJksdfa+Ln/yKP0UNMUAaoZdTPgIre422mv+ZQxCQoFL9XpX
	 dnj9mEBTPe4CMibJQ1lvJTrLJC/xX+MyYEkS2bHG2P7U3gzdmS4z3a+2hOEFxBbNgFL14
	 +v16iHlfe9OpibR9qj80uMivfmzCcpyCiyLKS6E+rc8cRbcebBIFoOdpPq/4RU/VVMgvD
	 GARJo7s6gK3cx56SwbH+hwL9XYGKXuNPJGE3rsuWgsvzX3ZUQt0BLA9MmRBvADWkBMlbN
	 YyEcIZR4+8ZxNUXB/1wSobfsYCJTAmH+XyJvnATT1eJUjm0yvYaQ6N9UriKbZ+cj1Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
	b=VaD07+cPySiMgUBY4exPZ2fEuIp/Z9zmZMHi8KwjOuj60maMywFCH9UFZ9e4HlR8gyiH
	 z00FPngnUl5J+Sf213xWYa1j84zKJenVnGgnlW2QP4oPvZRpI9LeL1lkYJ3seDKFXpDs/
	 pYLC6SdWD1T6x2K7Cw1M0Gb46bxiKcTIP+0LSL/b7CDlyGvxI9gHpUvIXTvL4OUcj4vrG
	 qsZCA4m7wqiW9KL8kkC/ugqvkxK/zTg+aW+yvju+0DAxuAVUorO8VR+DvD0r1nip9ZCDg
	 9s1Dara0ZR1ER/QBN/BqIa7G/lxeS3sEt1AoUmyHY0yTNLeYzmAgsPlzAgD+mPcDomg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3Ie06mi;
	arc=none smtp.remote-ip=74.125.229.0
Received: from mail-dy2-f0.google.com (mail-dy2-f0.google.com [74.125.229.0])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A9260A2639
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A9260A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3Ie06mi
Received: by mail-dy2-f0.google.com with SMTP id 5a478bee46e88-3117f9b9e64so19222eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322374; x=1797927174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=G3Ie06miD8Bc9OdwsJ3OsoBbOTXw4wB5rbIDr223Xz6O6OVhDDttbXcidqMEq/6F3Y
         CGVDoEdgUaPqVkjwc7Y325wJPjofssWD1PS0Ri0ypKEgPcjcAnsXZjy6ZmonycylFxoy
         covjaVJe+WSZmJNQxAvaQFoKWYMzkMYv8NLzPhSrcqJrpeTb+ib5xd0Udo44OYPzQmIJ
         j4L3nohrctB38exEw3sVUp/dJNXWExI4RX9JlvTtFZ81ZDH8q41WQDn6Xq2f23sI7Mt9
         XBXeKExgqGN1kGuCUCJQgPlUVfy0JXppibUf+hiVgI2UkAu9V/UtsXP383+PCo70Ar35
         Sk/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322374; x=1797927174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=BzyItwdu5R614qvTubnuai9RXBlFdkzerFXhovEsoMzbz6cx4p3A/GmE6hNCqH72jX
         AaLMEHBEtaYJCB/CbkzS3lGzoTINtDq+JHI09YAG402wNRJCusU38+9cPM9jC31/CPiL
         SEWo60YTQSqZj/OIHN5pnWmeJ7bgx2h/oTMfXcPVQdc0vYPIFjVKo/KGZtM35jsy81/5
         tTs3V3a+LdGlbzpVbhdf4G7LL5dYMFWENv86E7Rn20LJKS5ACF2i8d3N7RSCEYfFAr2D
         bqcO9y6u5rB57ccLJ0UxOdxL0XJqNrliDuRLrChAHyc6VRCtJCREMCZd8NGdFo08tNvr
         j1vw==
X-Forwarded-Encrypted: i=1; AL+hErHIPQJfXa76hmN1i+doBMmlfunVzowVl/aozrIxJKHvoFXY4eXXfqGJrijxhl/tnNLoFG8HoyioYwThdz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT4/K18ocghgEzZJ4XnpNOEZATIb5nihyvp5SbkxBMpaRPXm1/
	HgsEgnTIhax8k48vk8rjOI8j3L6EE/XCRg6gnrcpgzPwY098b3wtTaty
X-Gm-Gg: AZFdTZe3wRHERsFP2/Fby2Jh8vYYo5CMrBJJTtXiU00qgbLX0DOXWsQHWlo22DPP6jm
	rWon9pffHjSOHZRJz3nyXGvZjpo73eZ7dKiqaTq3Zf0ey4/E2NN/i7CuPwb5s4VKJNekwl4A089
	eudMKUHi3Jaa+y7JOggvIIQRg7WnQrDoER1Lc9jZLoUNa0/IaJHGS8EDsVQFZ9RWqLBOEhny6U+
	xEq8M0/jselXe3Y0Of9gbUfc9cxGub3D6sbNoGDPsluTI/weSYQncJ8DcZqSy8RxVcduLiIbxpe
	KUyvxikBJSfGZFUBW4cJo4koQNdhX2MAwyP0FzzIYsr6YAjfKM84RmM3AfrYSoMeKZ/jSQcH1dy
	zGnovmMaVDmb1BBVd4o6+LU9UihWs57oBdvvk+NYf8iiGgEePPh5IqLn+gD2/n9KFWhXsrnLpTg
	zQg7mFt3PLplVXA25lBP6/c3+rRY32Tm01oxq5jCNUF8PK1Xa2oT+YAzF57uSsFMDlQWuOBUkKo
	WUTxN2XkLxo+y+oqkeBYyG6CoarDz89PS/usIx0QepfBRGhioHrt9sAQsXOdY/aWF8cAUgH7W04
	t7P/Z8umfoHGJf+U8xlpMsxPzkQeYEV4C5XYtKow7m8oZjjY437/sq/KAmhhqgHL/Th5B4ooLVF
	6BtCtp3fjVXalYKD+sN0OPBEqLQk28bBtVZsmr60MMYdP+N2ANm3cDsW+NSs=
X-Received: by 2002:a05:7301:410c:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38a44914403mr1273478eec.7.1797322373564;
        Tue, 15 Dec 2026 00:12:53 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:53 -0800 (PST)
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
Subject: [PATCH v5 7/9] ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
Date: Tue, 15 Dec 2026 08:12:29 +0000
Message-ID: <20261215081231.96219-8-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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

