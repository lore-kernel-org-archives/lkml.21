Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588980;
	b=y1JffQHUEDG6VmOKguWJcGN99tza7Qoop9BSYAa3dwf5jQMvnRCAMQOOAt9ov85YAIKg
	 e1uk93h5JdhvfDUkqJkgZKZ3122tgIDPN1U7OEl5XwJ/LpNjrU/dYCqv0OSy7NrT+mVxZ
	 gn/Ke4apJco825iFJAO+vft7SbILbWdSqTnr1laUn2ngK4+uq8GAN4kRCHpXVaxzR0FwX
	 nSMk5bIiHg8Bn4Jq6SYDuZ+hKXiRcOYC051TnAN/r6pW5uj5E91lBER3Yns5rthMe0gcp
	 GIuIF9p+zBwWJn+GG+IapDan+uKHProrvuZQJq5vwuImQIAyKsi9yrW3k/U40iwLhFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
	b=ewd7c57lcZ4V5i/Zyaq5E2nPCh3e+3QVRlvWmPX0BGyFpjLSMdiYufQcYa8aanKTQntu
	 CSRciRYbRgJAnSBFEUPpNNdmFxVClKz/+l4yqO6nesXwpEL0fh7mlrV7z/ZBWAHROQww1
	 zaKFvca0mfTPS30fIb/2OUUGHOXKS1UJPzmB++yjJAOr+B0WZiOgOLZZJIsymi9X29gVS
	 3b3Ie+WSR4sRJRcG3NAH+bs+CoucfYagc60F6JLq8oJw9QakuxysaPEO4bC7JzxnDB9ob
	 jJW7fit4VOJdBSvYp3jQ1LQBXHNcwi1II6UmP+OvBmGpJn8/UdzZC2WTxmUC/xP+e9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bI99xfwK;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D18A606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D18A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bI99xfwK
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b812ca755cso198077a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588979; x=1798193779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
        b=bI99xfwKQ2nxibsliKRx5h17qT7vESN9hPc/yTHWlKjw493KrEJOq5cKPBjEhDKLqG
         rgkW0YoHJZ5ETTSBvvvVYwVoB8HMEYqKdFfNee0Bp1Gtdsaz10/YAzDbmv8O6wi2M4qC
         gpj9cdjW0IFfBEMFr4oEixqTiymoERXvb8r9u8+d/FgexivgXi11NQdF5ULx/ZssRfsJ
         ncNox6eC4QoRA+Z2p6OypHQBkZKROCg00B7n/llRjO8IWKsTEKXc6TQZeZKioILIWATg
         V3Fz6HVLLT+G0OAL6vf++1lVXbnw6u+EqlS4CLTqyIoy8dQjeDXvkl7WT8uSysXqE6p3
         hlnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588979; x=1798193779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
        b=E+DuBUUbsFyrV45aY2GyGzm9givR6fiU8bxeI/rgH+4k+emu9B7/BFaeeFA/uMI8nh
         r5d29W1v01sNw4mF4rD4dZiDMmETwu5mFWXeOTn1+rjJdl5Aq2HQ7VqOw/j/fowrY6JC
         rnWJWbED0vDV4AxaCdXfKTF4wO91DawGEOGtcCD/Iy/qodv8kYx1jqQWFGh2czHpLcKH
         2QrUCUnjjlyul1UIn4PGp72Y6xWMNwTJa764WbBVG/7BGnZrK/mJ4cuEjRcICHQlrkWI
         +4CUeuBlmsVIpTlClFlXj81RZQ3QS1Nk4eqdmp0H1c079x+VvJqpXalS2giwGpWrYir8
         hTcQ==
X-Forwarded-Encrypted: i=1; AL+hErERqpcRS4ENZDDaio0nU8lGjZN2d0f6ixXSUCEPFljWY7rSWn8Jn+iVvfNSPOx95VlBGJAdklkpv2q8TyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHmLTem+1V2QtpJopHglrTq0rxfTHsyqpro9ZTNbI7yMj0pG8Q
	F1l4Pfx5GWL7kKMhhPgNjlwMRJ6n8+Zz9++rzlK72CB6LteFOkAYJnnV
X-Gm-Gg: AZFdTZcNwEWqVOUg+l9SyV6I/1/rJ8Tzbo8+HeSsgGvG4292yysexZOUMluDAxrgeL0
	dg28i/9ZU0bWN07B0HGgvAXobpHiQqnvHLB3feCcwRkF0N/kVFDbGUO5muV1CFG3ooaxAakySg/
	OPURczWKDsW/LSWQM7KQUhqSXlnTRH40Dy6LdnYgKm9XcDVDLEdwHZHPHbd4d9NrYUxTvkLSVbA
	GFwjtWu0uy1Bu2cHpM/NxS/kkyOinHJTgPuORxc3e2c0TjMUPEc7S4sezJHXJIhr7nndHye0bQF
	1OE/QbZFqEjwIaqhaTaNPvm2BDssqErlNoAZlTR0REMvAZl5SHr/XpkyIAxWWgwQjZrVgAldZ8f
	WJjeyuv4wALnhAKnxK97Lrn9JNk2Up9f9tAhRFP+rjuG0Vm2RItVntRy0OFRBIEAy6/g4mZGQRW
	LpFVrAV0lu7ac9BueEyAzvA7LVsV7Ig9O39MYzcFbwtCjArBrOx/UMPK1IMgakAdb7vwWrYMdi6
	Ip5xb9AySVgX6i4N4Q5SQ+6wROTAZusssTRTGYmZnmMa2Hy2hc4R8yiM2UaNBXTs+l+nI7bMk4Y
	jjs7T0Q1dc9ohXCRvFcFQLUbUdMt65ES2XtLcWdeopUIUYGlTDL0TGrqcOoW59EyLC0NfS3Cvs1
	5dTH/rsFc/J0zMs1mxi1xqnAUIsv0Z1MgUORI
X-Received: by 2002:a17:90b:1642:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b96f197969mr6556722a91.0.1797588978835;
        Fri, 18 Dec 2026 02:16:18 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:18 -0800 (PST)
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
Subject: [PATCH 05/11] fat: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:56 +0800
Message-ID: <20261218101202.241119-6-zwwe1f@gmail.com>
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

fat does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Report the alignment that needs with
generic_fill_statx_dioalign(): the logical block size of the device, for
memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/fat/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/fat/file.c b/fs/fat/file.c
index 70583e791bdc..24d49991f04d 100644
--- a/fs/fat/file.c
+++ b/fs/fat/file.c
@@ -470,6 +470,7 @@ int fat_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	struct msdos_sb_info *sbi = MSDOS_SB(inode->i_sb);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	stat->blksize = sbi->cluster_size;
 
 	if (sbi->options.nfs == FAT_NFS_NOSTALE_RO) {
-- 
2.53.0

