Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588964;
	b=ME0A9LR7Eacf2FK51BkzsGlkd8bf+Ydb/ddo1/9HHKuCtjYnfapt3U9vDaIw0BkAh9ts
	 R0Fy9iEJC9rkMfqD3U6KvjsfMm6+kPXPwdQc0ynrQzTPAwJX4tTZKosezUU8bkImn/31G
	 Q//6rV+p996qUyD4jxRFPZ+0XJuPc4KvRLUqn1CDL35hPLTegDJ4uX2HiaADwS6BZTWgE
	 EkASmyLOnOqxNNy1zsfupkbG0WKF5aUrGNx294j32OPfqIVjCY9Q8yUJC3hEjCputUV52
	 Y/JXZ89BPWQx+qyNsBR6HqDbR93PRnH0zHB4Vxtcs+Y5LnYiY5hzrF3aeUERnWzjhxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
	b=HxTITQd42xRL7try8R8pjLgYwy6kslAfIa7S3BL+PZQZujjj7aKKUJBYFPDsi56Wm2OM
	 X/jcPHd7cWfa1KPgI6z4zbTLKrr1fOADB6vaF2N33DvGpnSHZOTF1TwVm+8nHf7HUWdkP
	 vhau8uh4K+GVlC4BZIxMtibCT8bLYnOIBryTlpKstTDzZiZpeushrYrnGcrnupo06j8k/
	 8YxXpW+BtRPnJ1w8OKueyaGSTTb6C4VyvTUA+mub2OHHCdH7QAZ6zqCK7JGUQuJZZFRUh
	 r8Z6cdSNKn+n7S4W34HXdLrStkyVBaYG/Y9icUEihoTRejzCYbKhd0RihhvL5xPVxcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wjwxoyft;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BEF606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91BEF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wjwxoyft
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f560026eb6so1403005ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588963; x=1798193763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
        b=Wjwxoyft3+MIXFjFEL3xJNLQZbBSWh11445ZnqdfBVIuetOVRignIPrvMGTFhsEAa/
         x6j/LjevDIPyCL8Ciex+DyMjCrActfdEvUWiQhBX/QvhmuLt6qNJc8umVF9gc2YtLzgh
         jKFnLrVGD/3mPF4FfPb1syZpB32O8yYgaGkYCbVT8b+wJuSXZisNo2hDk3LvGkDn+CCC
         Ohzw8r3xm0L4MS62aEz+9QzMYJt3G0fgUK/57HiF9x10PTxsl9GkeTkE4eyRMqLu+QoQ
         0BnHVzyZvN6B9rEeAHNi9CMgXPY/x+YPDPwWGYgjnn4dmMog5xuTkxmvcThD9M6QiFAv
         qiFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588963; x=1798193763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
        b=Rk68wWaTR4G00LUlA5q4SNgUpTGugb7IE2CNF8C0zFiS3J0Q12QR4Zvn5D0+p4GOL2
         nvkLvb1qJtG4h9slaRLCatHw9S1VUlMow1wh3NeE5fbcJmh4LZJnjsDMv86bk07OHr2a
         Os1r/pQX3Eoldnw/ewWz56dhiWWDgiflELQYMo1xSTaGO9T3nmtAhBuYSR/8Lf1djpNY
         WSQ/jGoEco9K6QLVzHwsDlIQRZFkEeRmo34hIZoh+qmqqIbf5OyOeTsXKPGkj1Q9d/Uo
         fij/a75MyN8sQ5jQvTjYAxRPzE7nsozVk7KUtp9EoWgDMBIpE47lFRCRzuJbNpVmeu9H
         TTAQ==
X-Forwarded-Encrypted: i=1; AL+hErH78425mgOdWQx4jcRiZZ1v7cZQa0cmyaOB146EeXk40IWQ9qW1g+zVR6xIj+xKOJN7LskchdVXSp5wmFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjzzcgMBS5swQCMgac/wXkIiF+jtfWDAnnSjwIOAwrMFAAJLie
	G4Rv50yznLps4aWDDf1xapNkQPgSrQbdCKri13EuR4mYJCr9TQOFXSDD
X-Gm-Gg: AZFdTZe1LawxFcyyeUdOPB3xIG90QTRXTAcJrfqjr27kwkEvU33WdMOYWGcB0wPSeYi
	JhrFuFFU6focj37W4gjWB5xb4eZr2IlWQc3ZsWopXXpATadftuuRYSAqs6KZTckqmmLv/TYZmCh
	3CzH1o6O7ndVsfDIze0MxLKsVslPitSfMiHVvg/osTmSlP2NaIT9ixaVLajLnnB2Zyj07R5y3eQ
	PhOAdq92KZljvHWZKgirS/CqogaQ591vdSIAmVhYmppEOCFH60ZhLZmQmpIG/AFHZRip5cCHbfI
	ts/mHOkagu82I2PSxnIIbp1xnidfj4BxrUQinYm50JB1OgU9WyB24A9q3jIwCKHlbS3U/PlEVpa
	q69Qmuxo2iEheOjrptLE21nPAGo3HrcHvh25uY1NRmZ6SVFlW3cma3gp0J4IfXoTG5gMZAZP9T0
	HL+t8QNthahw5sbOSpkOD07uGaQoP6NlonpOUnpVry1wA1VkRJb7LemDIeSlIJVHcbBfiP5qjQR
	ZjiUI1ssJnh95LM3gmlnUr4cS3QVT9wOufwHBtpA0ZEGXz64916IEINDC+aIlB6Jfek4psq6Uh8
	0/CPaFBePJ7ooAWigJebA4UWPrhLCpiHmo7tVK7u5jeGtoHurIYfXaixdlXGPt+bMkCq+nhty0q
	3SJZ1YsBMmJc+VAQblkTifsMSn/k8CaRw6s8y
X-Received: by 2002:a17:90b:3b45:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b96f5b0d0amr6806287a91.2.1797588962879;
        Fri, 18 Dec 2026 02:16:02 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.15.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:02 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 03/11] exfat: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:54 +0800
Message-ID: <20261218101202.241119-4-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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

exfat does direct I/O with iomap to the block device it is mounted on.
Report the alignment that needs with generic_fill_statx_dioalign(): the
DMA alignment of the device for memory, and its logical block size for
file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/exfat/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/exfat/file.c b/fs/exfat/file.c
index 435bbef288b8..cc6baba4fc2f 100644
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@ -388,6 +388,7 @@ int exfat_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	stat->btime.tv_sec = ei->i_crtime.tv_sec;
 	stat->btime.tv_nsec = ei->i_crtime.tv_nsec;
 	stat->blksize = EXFAT_SB(inode->i_sb)->cluster_size;
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

