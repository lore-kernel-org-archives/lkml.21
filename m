Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589015;
	b=MIyishqW4/8vA2h08mDopTPixR3Jec9E4U5p0ycllY/tODXukD2ktmGZYB2EstkGt5V7
	 Hky11R7gMNn0pV3jrtyI+oOvB5R1C8/NpIKaQPre3e8j62YUiXWVU+gfpIsebY6yRrdel
	 uhOkhbq/drzgFD7HU6N5PicuEb4Wy55NAnMK1dWX8v14X3uOLAMltcn9ICw6EVDfTv2Wa
	 qX9yFsoes/UtmTq2Ghkt/PHjqFDkp2uvqBVeXP1akl49Eu1JOMEorOA1jXR9gNTSdgGz0
	 WbJ7eULDMvq+rfYGt8lvjORk3zgSjH4aa+QHjBOehMkCPAy0KrKv2aO19uXuav/dAyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
	b=ot5jc/C9s7aKPvMFXZr2pxd+OkVoxHoPrIL2JROFX1jIdddu+WJvDWA6ObH1U9b8HVuf
	 F8Efj5qLIhTn26hM9atq6/SQpeZBRuVwwYNyleWmgZ2YrVyhFUap9uiAfy31+mHk0h8h/
	 +IYlcV+mMIZWu0VI2Qo7khV680XXxba9y94EndJHM4oSTqPJng02g9srOKGv4MM8/lsxv
	 oSVMz3NBUpjUvzeIt9wsotZc6xX8V/GbqVNvx6qJ3wLgAxpDEuSc1qUiHcu15X4lMoLtp
	 EQfKkkH9/xmjXm3pCUk46c4P1gK5t5LHx+epd6u9JRTrfgKPbqJzvYicv6Hy4UtIteQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzU7auYZ;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C56E606A68E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C56E606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzU7auYZ
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f560026eb6so1403915ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589015; x=1798193815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
        b=zzU7auYZDR/3zAenMpaoF42XJRHE99xQOlzJ+vzDzb8nG5GD+mcZ67mb3csJ3EgPs6
         4M+FdhHC53TH8lcGTvYWRqr7PeMn/R+zG0dNzx5xbx+y+6jaASsL7+fMX5PKIouFkBKe
         Qdu18Dgvn61K7aRC4wlBtMwD2J8c1pTv5PM4fL19oUqBj+SHSCM5sTTc9YzCdw1201Z5
         1PT3zgY7ZiiXGCtLsIOwPF+3nV9EQSb0dpO3DYyQjhzDefk3YQPd/WNErZ4xpEwov9zO
         ON6ufdPGW3NOxaxgzsB8LPLKqD2DCqtqZd1Mud2KK7lrq8+PIOCcJjX92WGYqe6FAlXJ
         uvCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589015; x=1798193815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
        b=2CChMt1nUDxNczKCOQJLUsrKu2su1XuO5XrEU+DtEdp3x43COb1rbx7cfkB6BRUOI+
         m7Tm80Oh1/nOffxkMwbAF5qLG9vVlRWqXKkVdxYxUWfTJlYQ+EqP4eEx0/Elni5DYQd6
         HOdc3SDjmt+gaB/rQ4+HbfvCZdHY/WUY43FZGePZwkOcEHPkr5gCxdt4flG0MrGTdEli
         z/Lc9ZrcZifZ1I0wHirdqq4O7YdWGW1U2YraUsFolK92abuCiZ9wqf5tOde574HDXk4a
         hAeROUIaNVHIJe9NQXblB64wZ7lUSqlj56pj0Ty9usOTc4nZDaIMmfycAZpgdMUaXu92
         4J2w==
X-Forwarded-Encrypted: i=1; AL+hErFF90KkCkMoWrOHncEDuCQZ7W3vFVaPGFf27VXhkbGlSRTIzwcyT2AfUbLLjBV4uD+tO+DTAUYKkdH3jLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGwOoA2XKCbwaZy/flVgEUVZT4exabSHIMKpm6nN3nn2RJBKFJ
	54C6rzAxtZ3lBL/owPpTSgGvejsbZVIZYR4yT23usLtZHYgGi7Mv8HA3
X-Gm-Gg: AZFdTZd6OHhWUjnwCLdrYtE12Rvxk8MLc3fnJDGzWFhJcbxlfdt7cnkeSGPmEBSauvT
	hoq15M4uOk8q1LIVp05ltwjFeC+3t5GsMRbDWuobsrIwTolAGiV38bTasATPbiP3K2n9oO8hWkl
	07dJt6f1AL8RVhYg0YRkMeQImsHQSU5+Y0msxYU/tChZMYOJIA0z2T3DpLYgFLihW/U1Y6j1KkI
	7OZ+tUw3W+9V82K0cgGoh4lYCn6N5vwkCWRWQpA2Xc3tIDERCGzNcJO15O2lwOkhj+3JTO4uh8K
	gTw+3RR7HwO/XRQhgvBEIoPS1v8OLhUDVy/mfw/+Pqczf3JWhkMTqbX77Y5FXRz7ICgkrAhmMWD
	fSr57GVW/9uYjSZXqMg14GZsIs/hjtadQadM/fGKKbv7RSzhwRmZO33xLlIxL67ipo8GE9tGrhf
	6I5mmPS23MEKrY2ASIDaqF2/fp0VJ5znoIZMjzuRJJrpiTAQNNfQwHeQZRJuU/u4EE+14zSH6Fr
	ijn+2a9Zr24g4uupt42nlejqFxVeK/OYOs3mONh4uWnBuM8Jv4KGtre4s8TAQLBieCeZuTI4eKW
	+5DME951weZHUP1SXpZVFFr/zE5alTJqhh+xI4QEwaasb7Kd3pHxuAsXbseFEXbfQ5S6h6uWTyq
	kOjAG1WQefmDSC5INmFCpF6gQ/QeV1QEr48wS
X-Received: by 2002:a17:90b:5291:b0:3b4:22d:e072 with SMTP id 98e67ed59e1d1-3b96ffe6a65mr7021625a91.5.1797589014890;
        Fri, 18 Dec 2026 02:16:54 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:54 -0800 (PST)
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
Subject: [PATCH 10/11] ntfs3: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:01 +0800
Message-ID: <20261218101202.241119-11-zwwe1f@gmail.com>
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

ntfs3 does direct I/O only when the file offset, the memory and the
lengths are aligned to ntfs_dio_alignment(), and turns other direct I/O
into buffered I/O.  ntfs_dio_alignment() is the larger of the sector
size in the boot sector and the logical block size of the device, or 0
for a resident file without delayed allocation.  Report it in
ntfs_getattr(), for memory at least the DMA alignment of the device,
which iomap_dio_rw() checks as well.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ntfs3/file.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index f72e8483a833..5e6200b10baf 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -297,6 +297,23 @@ int ntfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	stat->attributes_mask |= STATX_ATTR_COMPRESSED | STATX_ATTR_ENCRYPTED |
 				 STATX_ATTR_IMMUTABLE | STATX_ATTR_APPEND;
 
+	/*
+	 * Direct I/O that ntfs_should_use_dio() turns down goes through the
+	 * page cache, so report the alignment it checks, 0 if it turns down all.
+	 */
+	if ((request_mask & STATX_DIOALIGN) && S_ISREG(inode->i_mode)) {
+		u32 align = ntfs_dio_alignment(inode);
+
+		stat->result_mask |= STATX_DIOALIGN;
+		if (align) {
+			struct block_device *bdev = inode->i_sb->s_bdev;
+
+			stat->dio_mem_align = max(align,
+						  bdev_dma_alignment(bdev) + 1);
+			stat->dio_offset_align = align;
+		}
+	}
+
 	generic_fillattr(idmap, request_mask, inode, stat);
 
 	return 0;
-- 
2.53.0

