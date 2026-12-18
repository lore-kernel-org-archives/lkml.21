Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588997;
	b=Zrmk55/HNnbvpcVKFLkJXrdHXb6iSQb+SQ7BR40QI+HpzqEfxJsOWhuyYRXljVsLd75f
	 lK/7555AoaYPC2kloGKffUiiMcDZ8j8++yMURRR0WiknhOpqSy0Ckqp2raX0g65diE/wp
	 3BWD0u5at1ydzMLKGddQCo3Y3PZKNCxHdzEc2eC+VjdEpT02jq3QA2f7eExme2Pvo0bZL
	 oBc1s2cCEKYYw0BlWkQMinMkmZsRb3xjJw7GKzM/nL1cveZUNI+Ls2LYxpUPFs5MX4tuJ
	 bUy2cEdmJTIqb6PhBzK8Vjr4UVL9wDLvKG1bOdxSPDKtXMCF+h+IFDI1kTTWYHr+Nnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
	b=b4U0UT3PggPv8CKZoUW7f+/2iaKOe69aGKvAc1CyNqsaNuABAbyJ+O2Hv6/0fQX6eV4h
	 4k0ImYsAXFsNAbUBPW8jsI02Oew7COZA0GS5zw4RN1z2oZFjx5QnfR7rOAGn9vdSv5O3a
	 ySNu0jDZ9D+4TSOl2DmS3BDndEzmliTiM8xjLLwEPcmPFw9cn0De+Xij7cSco33Jkl0t8
	 nlKPDNDUu6siE/lKJfXK3+EjP6ClecYbuLP4qeG+I74VwmMjwM7IVPVv4YVYMbihhMOlG
	 OvAyYhM3GViFyyzZXR+HhZ5E1U3FIqAJoc4BvdDJS8CmenqXBIg0QIl2erhIET+ROJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7wWoGRf;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD86606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD86606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7wWoGRf
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f45de3b78eso3719925ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588996; x=1798193796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
        b=M7wWoGRforX3SGLW6KRcFkk9eob2m03cGBMoY5rf776Vgr4GkAaaQwdXE+SKwB8RBJ
         R9AqgxNjG6W4sWmtViRP+W9U36WjLCLQZ5t1OAamEONx+4hJyR0oxwONoVv52Sey4MCl
         ze2QBXOiwt3V+EGZnqa2Cv4mr0g+QXn1pVBWfpmD8/lBqdTPRDd/DsWL84+kmGgfqO3b
         g6NpQ/SFZi4EJcfSY4XK8aTw3lz9/EvBb8YrCtBPX0Izu55jn6GIi+Q/1IJLkJkbKwGK
         4mryXU2tHJ7StRSF02T5e4V5Ma7UsKrQ0LBkT7ZaCBdRBoebHUWGCWR8yajQp5tQxLY6
         oAoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588996; x=1798193796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
        b=KLOYFWT6NeYswy/9a8uHWjqdyouHVL0J0xJWQ31bhc+r4Svz/aCLSi5YMqxFMhD/tG
         M7BkFwx+nd2usT8aXx03nvdIbnTfMhnROD9VjZ245Z0BxKp+C28+pdSqYlbrFLppIJz+
         VY3JZ1y/lhXOYvalYPNixVgBiDs9Qaa4YzdJgklXrGQ1cfMPVje2iTknIwjkEYhkJbQJ
         dDCZTfhqdpaF9JN9NNy+MlC2CeqSOIGqPOc+hy/Z5ghAP1mkfNmbHv3WAlW/0rtdmQwC
         2n8ZhQ5kRjg/x40uLiwSGt4KE8PMM7i1HvJsd12yHk9VPvoTlDZ+3YWzSnxiWnjeY3dY
         KMxQ==
X-Forwarded-Encrypted: i=1; AL+hErHXMU+bmlhxsFW5TpQqsrf5iBi/6y4AbijB6Ime766FjhvzyRkvCu5kAavlCzjcI0Lha+ZkINaVFlgeAqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLv5lewQAF+lzNqLJzGk7b6lYumwfBER7cVRij1BPBLPOFVZce
	U5FoubovNmzv0k6ZDRo2Ma4s4rcl1GED2E+cvmrKe0XEdH48MpPbg8wS
X-Gm-Gg: AZFdTZfzevrP2WqsEgeKyS2rJ2sUnH0NX2rqPTTwiRYb0+VsKNPLdbRXmCdLg5wMH9Q
	7s9BKUHLgUPLp8ve6xGZjjs3gfHOEzqPfyFK09DS6GIHXY2SBc4CVkA/pkJ8hAu0KzhB4UQebkL
	BGF0M6+5ffT2rtKHEqNasM7qAFWi+onoXPKJsBDesqKNGdWik2IU74K5A7evaYt/xOXkGhyRYYy
	1KbS+O0CR4OA4mNF1MNBzH45HYEaV6P+lO2hGfZ8gEZBqjiSHqq4ePbHXble/4hDs2Gk6LAw4L3
	2BFR+cycIQ/q/kJ+ZAY9M8qTvxhdMnr7PA6gMAtbWcWVldgpaCe+xLzYEIbQohoY/aC0JsJX46G
	+u/dkkMS+FblCmhSrFwTtPIn8nXn3BjJ8+IMQ42+CLRixLDxN8t8MiIfTxgqKD/7LKlhdsXkfp9
	MuJoozt0zBoHMC8JHGEyiGzqC7q4EWtiLNLeVObeYTg6xeWM+/9Pw01fCqI9/5dYZebStfO2epr
	Ng0MKpuSFsyQ2Loyw5VxK7BpyUHQHakRFoWrqtsSVRv0uZx+SrlhQU3rreyf+HAO/vmyASCaAnS
	wHmAS6nsmB7D1HJywbWoJrd1jc2nszGEGp9LMHkWaaxcvyMbi9qLykbcD934LYeOW1tJq6w/9ki
	lwSWazrLvnj/YH+u++ixtPSCvJiaI/rWY2aoG
X-Received: by 2002:a17:90b:590f:b0:3ae:629:ca12 with SMTP id 98e67ed59e1d1-3b96fe7c6e5mr6702401a91.3.1797588996138;
        Fri, 18 Dec 2026 02:16:36 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:35 -0800 (PST)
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
Subject: [PATCH 07/11] hfsplus: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:58 +0800
Message-ID: <20261218101202.241119-8-zwwe1f@gmail.com>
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

hfsplus does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Report the alignment that needs with
generic_fill_statx_dioalign(): the logical block size of the device, for
memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/hfsplus/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/hfsplus/inode.c b/fs/hfsplus/inode.c
index aed0866499b2..13837b4cb7ef 100644
--- a/fs/hfsplus/inode.c
+++ b/fs/hfsplus/inode.c
@@ -358,6 +358,7 @@ int hfsplus_getattr(const struct mnt_idmap *idmap, const struct path *path,
 				 STATX_ATTR_NODUMP;
 
 	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

