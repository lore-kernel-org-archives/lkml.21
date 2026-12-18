Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589022;
	b=TIhqQ+YzaoFat30VNwpm/+EGfnY/j7Ip60KLKfflQToMpIQQXeWxS9cAw7P34EYzTuhf
	 iX5D3F1XRNgDKCwlS/VKmYYBX5pIV1ECzkSrAyDvq/xEfvodCXJ0EqCpQR9nl5oyEQyw0
	 a39+kYQPppuslomGbOknSMLByEhPJB1AOBd6J9NIwSUs5L+ZVgVze34ZnnkaUwCd2Mfl8
	 Ev5Sdv6COf2wXD64qNsVGfXFhOSHgjJsIyuAdFhEJKbfEwjhRR4XVpltHYaPe0no5Y3++
	 9bdtvgUG+hwKQDizs2R09cL8cpztl2tmS4eMcokI5PueQBi+O8JhmfLlpJ6+DFHu0QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
	b=c/gFM5b0SvcONjs4v2dAUDlhiyGudYkK6JVeDzb5mKtYO2j4wnPaUiz3ZqMvkAoRtFA8
	 5+GUQppwQabhHStnAXfWf7efwFq0WVjekN2bClX6mY+8sZdZuyGZ9MTyoAwCVCAGtgqVh
	 RqKZYg5bemHRwQ1FmQ03LjbtKudc3MBo4JrqfCoYnrGw/45/SyllDYHihr6c/woo8Aich
	 zZ9AmmZCVgkwhcKih3dyDLuNcMbCYSl8t3zCnijcMjSdr9xAofDn5OpKNuaG60KI0w13t
	 H0TSNyTDxgTkK4SxNyTZR/3s1v0VR8Bf0t+lLRJDWUn58TwLzEkMCwblNKnsF88c8hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T/L2EBUW";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08BA606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B08BA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T/L2EBUW
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f09190e85fso1296725ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589021; x=1798193821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
        b=T/L2EBUWEAV1jNArHO1VwvzbWeNkq5ivtm4hwE3Gt2gLtwvPBqQtywXf0+m9z0qlbW
         hQ2crrws+WRu/zpn6uTptIg/saUHxWT6h95lEodDiuDT6hD7QVs2S3QKvx57QteQ/EzR
         GzQ+wpyaxVKpGBrAmFEwOF6GT0A72aURN/IQPXvQwef/+WZYjSVudTQdJtWSqIv4ubDG
         3eweQMu1N6ML5/ktspN5ksZ1paL5Swn/sjcMjNE9TCyZcJcLm+r51gyaVCM5UHXKJPqu
         6m1NGXlk/BcKax+YTF0zR+Wuq/xVH/OPkxxqdIXYbsXsjLwSNVMdR0gz4ga1rnk9Ix+d
         Pjbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589021; x=1798193821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
        b=KMCB6XMeplHEAzWryGvaZMESASpfqyH41TuZEGfq22jjrCgn23ADk0oG4MV4GBX+xF
         lGMOYTgg+eRcuZD3amrpCtaVW+EcUmoIpZ8nUn4/Rwd7RM8+kL8wF0d7zi932kHPIc7y
         qoXGIXYpSjzUtAXS+2mW8HAdAjsjLF+I1wGc1lVCM36Agr0y6Izc7Ki3ij+vfSQysZ/5
         vfZZN327beyWnWApWUbiLpB3cedU9MvbnJkXRpMBUWV1UIs6+JTydBHGliV4BMSRJNTe
         xJhEI0p4jKQp5N/4RxtiGvktXmI8QeFr1xhYTMMh2k7umUt8comKBe8t6im6So1Ns3wY
         xZeQ==
X-Forwarded-Encrypted: i=1; AL+hErF/cTZeNdl+xJZ8FQ1MbeLEurPrciFHR4nB9uRUzxe2+jghTG28wHs02BrZEP9guGxBLgFnczIqNGc2bSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uENHqBoGRcceC22KULW9kuCG8Zk3YeQTiel23Cod5/oRYLqoXLU
	5DaReUHwJcRNHEokqAhDfttpzciX/9f2WTY6fkQLg49YVj0fgV5COOJt
X-Gm-Gg: AZFdTZe4M5hr1eldO6R1juEabempG8kvS+DkPLSEzDx6KQHqc9dfY+hjQWBScWUN/j8
	o3c9QhEdtCakDg4uzZ15AiYmLSMsLFK00iAwZcQj4adtg3afAwqe5HxXC6Hi7z1TtadYJX9FfJR
	/7QQHCA1Tv1Hm4ua+NiAL1ebZewDlpXek0njj61eemzUYNxYdaMLo9dgH2v3nyCaCCh0kl0mkyR
	KrSKl94gpETETcV6Af8NtkzVI+TfeO/yQlzbQe+4gYcFMCdgaFaZrmyez4iauds+zkmE9dthyFW
	gOzDJN6Xw6xmlqFWtKhRx6yptCIyNTmIUbyFgsO0miZywKy3W62l3g3rV9UOFzQ4ilpfQVxt+jd
	opUrGO6DA0K3hGiR0KbxraLa8DT/IOPdWom4smFsiCSVUUJdb5yXzo4BvBhuUPWcocTrTt41OQ8
	FD3lle71JxWlbFXELpm0+jE1BtswGkO6vFlN+/HZquZMxqd+wVVJk1iasrOW/kWY91sCPu2BExe
	f8fa6iFzwCQrqYLEOPN2chFgsIfnwejtm+llcuZwGwWv2tjJOFLCc/z7dUd+mxnSkYI7aeINGuJ
	J+ad/WpH113lav8SKfiR2RITrnBR1B7dNgqiMIA6ttORiw0EMz8gdBhWN2ImAgIozwGISDD+DpS
	6iNQyFce8jaAVlkF46jb8k0H0Kc55XPwFpxFp
X-Received: by 2002:a17:90b:4fc3:b0:3b9:6402:1e5e with SMTP id 98e67ed59e1d1-3b96ffb54e5mr7336146a91.4.1797589021116;
        Fri, 18 Dec 2026 02:17:01 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:17:00 -0800 (PST)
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
Subject: [PATCH 11/11] udf: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:02 +0800
Message-ID: <20261218101202.241119-12-zwwe1f@gmail.com>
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

udf does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/udf/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/udf/file.c b/fs/udf/file.c
index 02e9314818dc..a55569997f8d 100644
--- a/fs/udf/file.c
+++ b/fs/udf/file.c
@@ -251,6 +251,18 @@ static int udf_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	return 0;
 }
 
+static int udf_getattr(const struct mnt_idmap *idmap, const struct path *path,
+		       struct kstat *stat, u32 request_mask,
+		       unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations udf_file_inode_operations = {
 	.setattr		= udf_setattr,
+	.getattr		= udf_getattr,
 };
-- 
2.53.0

