Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619936;
	b=jPtIDnzNso7l7jQN4R/v77fxiUASZuZ6UEvYPnKSWp+pC4gImNva5Y7FMs8ftJmbtiHH
	 L62/M/V9EbToPtKBjuqwkpmUQRUyohoaAMSYgw1QORfAmAQiohZ5t1ilIoMBoJbH5eJpl
	 ym8+7sZi4g02/oXEUwqqeoBK0eSbuEXOkwz1k7f15ktkjLScvQUtPpod5WfuvEqk9Mnz+
	 l12yEVJTuRc6Drp/kn1JI1EMO+atCVK10kLeDtRPr/BPnQegeiiihAu43VUz/QN/w5uUX
	 cWLwgJc98Y3MnjUbLirlrGN/a8bVvBXpZSiC9mCnwK0DlAR9pt89t4KmZjIF+DzGDvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iJHlxOo/O+SuuGZPkVXMnVFildUaf0XGMXb2vTAnc+o=;
	b=ADoK3lQZyF6lnfOmdrKkRueVY1o1zJvPJw/bgoESaFbpyDOW79pM95P7N+yNuTD82Chw
	 6SI4BUijRNboDBu9IOvKzbHDmldTunHHCHDEABbGDhHhxAP+ikNjRn/h+jAkxBaY9PeVS
	 tbB3kx4qOlOeNriuAcDClQeYbxP1azgVbZT8De+e2ehBgYA/68+Le7TgMaGiuE25IzOQY
	 NiTV1539tbklBQduCxXFgtENWpDARPT2Og++d/PPUyLucBmkt2/jqJ7ZdlhTKvAF8KYfK
	 HX9Jo8c3Mo14sW4raA0JDH1lOaVnErhf8OLqe7Rb338xrgWNtlCpm5UUtonDrC6cTgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCHQaDe8;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CCF606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19CCF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCHQaDe8
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f720af013eso45704125ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619935; x=1799224735; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iJHlxOo/O+SuuGZPkVXMnVFildUaf0XGMXb2vTAnc+o=;
        b=uCHQaDe8TU+JtaJrT8akaky3LL/Ogm/xmRpymZYFb3xMMOGy+M9NNZjYNjLkm6wp/f
         UxXTdbUKPY/PbiudxgRphXCMb91RdsxTcIdiUfeEFslOhe51yq90DLRpl5ybpjxotlP5
         zyY/ecu/raxzS9iqOdm6cs//oElQDl8pOHojp22kfgy8zVserztViRQk7LRjTKLcdRc/
         E4PmPXrnS/ohjzdfYczHj4MeQk1NoEvQPcrs5KnehHttcd0Vsxj1F4V030gIwKqrNHCb
         UhwKqp6BeM5SGeDqXm0G69uQBwLnDJctinHsMQi3KWUjF3IHkVq1MrfvtCMCukpPduzx
         YjDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619935; x=1799224735;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJHlxOo/O+SuuGZPkVXMnVFildUaf0XGMXb2vTAnc+o=;
        b=0OuSGHlY8PeLiMeZ1QejkA2bFb7H1vfpYBX8MOu22Bac8VShKE4k5qlETw486tAWs0
         N8lnxXWqL/aXtNPKij18tPYwY37baoA6N70exyURzj4CcnsPUaJzC5vZ6nadt6RXUr7/
         jlEd8YI+WmZWlZ7DB1yLlO870aXRIkDPpQEiJUYizaY3tVMKg5Ad972/9e084So2Vm3y
         kju8Ak0cOt/9+/jFqkLwPZkAPwrw9k0wgUJZu/oS5bgZqyyRUkVNmA/cuKk0tJRtxpsD
         Hfr1OYhChJ1V+wH9GW0ed6Vqih7+ea72wyD3xx9IAzxDqj3/habYlRoIho2JvABPC/80
         1xbw==
X-Forwarded-Encrypted: i=1; AL+hErHFRi4/UC4ZfugWFvQEK2mqruocjX+gBnvvW8Ykefzzur6V2hvNgRJmV7jWeh4VZhBaC6Yianp34eSk9pY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7ryysGny2kT4NKZ3wad1cFKJvuUNMezH/nLPmK/rJTnqmigwv
	tyD+q/+VFVqf3mcfWJu1Uw7AoiCkhNcLPqKdrI1Hg6Oh28mtdvofSj8PFSXHLGEEaG4=
X-Gm-Gg: AZFdTZcDcZ4soy8SaV4Qtnp9mhjxek5p9HWBhNjObrO7DTvTOxCfA7TnewHQxcGDCs8
	qeNpSaNuedLs1zVhZSJV7JVDCw3udSk1h5GANrGjI58m7+jUEIAD6E7pzdzTgVaJDTgcopx6sV1
	5u8I1mBG71a07ro9SRw98SWohNovRXfUa81euFT13WgtbqOxFdg6g4z7a0s299l9c7elBqPqUxn
	j5t7NRnaUH7/TrwGunQhEsG0wLmWv3mJ6TbFbcyI6SB7+gLIlt4FgXSm9GAKdpw9emuYTrrCMMB
	JNCRRjU7boVUnn3X3M4+W0NypylBK+p45wXBxGgpYT62ZK6ottUdsfBsJgg7Ly5ZLKON5Xtvwnu
	FE/HcsidoURwq5Ciz3lwCDRD8QXozQZgcohvgciaSGH/DY4Cok579U9udBIWA58tRo4wgyMVnuR
	OcULuVB7UYuy1OHKCrhBTRHDoJdy2jPDZYz6sTz1YsppZI0tuwnSNh+u+2Vdzb2Y4lojmYG/zrD
	axaXoM9X8fZolRoOlZd6nlaMFVpRlALSdAZNI3uTokZNdOR839y08C63fZKvu2x6SYKQersg77P
	KjUQvsulP3+tYGgALWomcfpMlhpwlxvkgAgEoSpoE69M0Cv0EXqw5ldmH5YwO1invmjMzosBieq
	SzHLWqWb6lQoHWIfRnaTQtXN0/mvDMbUNtuF1LBWYbkKPFQXaR8YrH5CCse+uZ/IcYoP3h2ah9n
	o6
X-Received: by 2002:a17:903:46c3:b0:2f7:2cf5:b83 with SMTP id d9443c01a7336-2f77210e247mr180993375ad.17.1798619935450;
        Wed, 30 Dec 2026 00:38:55 -0800 (PST)
Received: from smallcat ([140.116.191.65])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm218226035ad.49.2026.12.30.00.38.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:38:55 -0800 (PST)
From: Chih-Chun Tsai <noiroao@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>,
	linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] erofs: tell 4-byte extent records by their size
Date: Wed, 30 Dec 2026 16:38:50 +0800
Message-ID: <20261230083850.696126-1-noiroao@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

z_erofs_map_blocks_ext() walks 4-byte and 8-byte extent records in the
same loop and takes pa == EROFS_NULL_ADDR to mean 8-byte ones.  For
4-byte records, however, pa comes from the disk, so a corrupted image
can hold that very value.  ext->pstart_lo is then read from its 4-byte
records too, and for a record at the end of a metadata page that field
lies in the page after it:

  BUG: KASAN: use-after-free in z_erofs_map_blocks_iter (fs/erofs/zmap.c:553 fs/erofs/zmap.c:780)
  Read of size 4 by task dd/67
  Call Trace:
   z_erofs_map_blocks_iter (fs/erofs/zmap.c:553 fs/erofs/zmap.c:780)
   z_erofs_pcluster_readmore (fs/erofs/zdata.c:1822)
   z_erofs_readahead (fs/erofs/zdata.c:1902)
   read_pages (mm/readahead.c:174)
   page_cache_ra_unbounded (mm/readahead.c:315)
   filemap_read (mm/filemap.c:2874)
   erofs_file_read_iter (fs/erofs/data.c:469)

Go by the record size instead, as the code above the loop does.

Found with a coverage-guided fuzzer that mounts generated images in a
virtual machine.  An AI coding assistant (Claude) traced the cause and
wrote the patch and this text.

Fixes: 1d191b4ca51d ("erofs: implement encoded extent metadata")
Signed-off-by: Chih-Chun Tsai <noiroao@gmail.com>
---
Seen on mainline ec4bfec84a86 with KASAN; zmap.c is the same in
linux-next and in the erofs dev branch as of 2026-12-29.  A kernel
without KASAN reports nothing.

With the patch the image no longer triggers the report in 1500 rounds of
mounting and reading; without it one of the first three rounds does.
19 images made by mkfs.erofs (erofs-utils dev; LZ4, Zstandard, 48bit,
fragments, dedupe, metabox; 4-, 8- and 16-byte extent records) read back
the same as their source with and without the patch.

erofs-utils has the same comparison in lib/zmap.c.

I can send the image to the maintainers privately.

 fs/erofs/zmap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/erofs/zmap.c b/fs/erofs/zmap.c
index e0d5987b742b..b1ec3aa1aeca 100644
--- a/fs/erofs/zmap.c
+++ b/fs/erofs/zmap.c
@@ -546,7 +546,7 @@ static int z_erofs_map_blocks_ext(struct inode *inode,
 			if (IS_ERR(ext))
 				return PTR_ERR(ext);
 			map->m_plen = le32_to_cpu(ext->plen);
-			if (pa != EROFS_NULL_ADDR) {
+			if (recsz <= offsetof(struct z_erofs_extent, pstart_lo)) {
 				map->m_pa = pa;
 				pa += map->m_plen & Z_EROFS_EXTENT_PLEN_MASK;
 			} else {

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.56.1.windows.2
