Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700648;
	b=wiImWyyOzkuuYETJNFBunvF+1SI+9jOyw1jJPwU9vgE83Q1fPbL8Fs40pnFwneVxCSty
	 /80uIyfxFRlq0AkJhZ3TN58bOe3ViF2KK09Md3Oxgd2iAEaxlMsFAtZL1sR6wKXPGDDaH
	 PDW0vctz/bDk7d/NFhpsNVC02MYyA6YjCmW5Ai2mVucb+1z8/jWP4CtF9z6GuEUyKOZLZ
	 2Dv2OedwADoc/Ovbxo3BNPRpz4033FMm2QXFlGNVJRam+tNBbHvPsg0yuWHgBSzIvnq7p
	 Ues8+sbnAMiJ6LjZivm9mci+xkXKkud/rSOZWOKm9gsEoJkR7edxTv1VyhHFhzWeH7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FSbOVAkPLAsYFZX3DwDE5ejQ0ngc4cHmqrIH07H8PW4=;
	b=2A4Xt63pIJLroBU9fRHj+Hhtn/dEruNvt8LGi0KHw5Mji6cEoulzKgfDLXmnV+tgwVlp
	 4+11Wzxl/sJe/elpa+EA+aZqi0HCkUT0ncltb6AL88fK5zJDa/2vNVUcF9JJN+nrWVuFU
	 vn+dvmnPJjJFkK2HMvcKXQPTKWVuhLXc4Sm2I6fJXGoJYCs5YyEtLPwEdOoSsQQRkfF3a
	 GuqIVR9wH2tY2wbABXdmTlEs0QUr2GkbEFSO0+nTjQ+KDXJa30vpO1XxpyXG4aM5uM1Wl
	 PRLsNQC1rPwCtCqSkMxs+isdLEuNHQduorCq8AGTdf6lIh3Z9BoNisTqn4/xFmQo2Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axDJ0kd+;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D13AB606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D13AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axDJ0kd+
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f23caebb97so5221955b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798700647; x=1799305447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FSbOVAkPLAsYFZX3DwDE5ejQ0ngc4cHmqrIH07H8PW4=;
        b=axDJ0kd+o5RQ9auI7B4OgyEJYvUy77Kh+DkPyFyK3n68RJNCEjb26zb+Qi/EnHB/Tl
         BD3KpubN5dY0V/a2Uv91Ch/OqhEmR5F0aTnCIdIuSsIJggxsWTQVrc9RFKNAmz/YVGOs
         Qr5HcK8R9/BGbHmA9xKmUtL0ahSPGn9RSi8DHHh/vEVrqtZCSGlfeLp/1cyGGQFOBxbs
         hBl+Hm6i0jutrEn4+9GnTFGZLR2T6qnn/RdKfmraDQxGhe0PZuY26PEJBh6NzTWkbm/Z
         VdGUdx8/4BlAMaKo1U0wCuHh8jBkAEiHm2eQ6A8l+CnNaiTp3398jEuQgKOJDzJhNQ0Q
         wPWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798700647; x=1799305447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FSbOVAkPLAsYFZX3DwDE5ejQ0ngc4cHmqrIH07H8PW4=;
        b=TQ+blgMr23bkixNmhXa/jbKfVfgkh6KWDRHhCB2A0oqZfmx+E0OyXHSaDVt6Vr5qXO
         8UdR3xq2CKMCylzH+TliT+p0KcR9uCX11TbUdc0AHFpJJj9SlMPfob3zgZ990VFh4n9m
         paJtig2DpvVYWapcRVAo6OlRI7uCIj7zqYJh4604yNPqC/NSl/TXuNFlJ7jP+ginASjs
         W9tz0CMK5x8YSPq1oaHbQVoOPu2oNVFj/3PIBvQCPsStUQ+slZafgDAH8ruSutAjd+3R
         X2fvsWkoQAI5SF5qPZTp6AVkqzf8WVF028Kr8HGMVNJjEwF8ac9NcaNm08+zt7bkNgoq
         Xcuw==
X-Forwarded-Encrypted: i=1; AL+hErHE8QuHG4//IFIC6XzU+AhNT7X3h7JSProtUvlMWA5k0fu4GG+3Caat1Juhs1LYkGFwRX5fXwhbG9IMcOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ8EOMmQLGr1wRjSnRYeKkGyXkYL0UHigpGYBaWDQARdRvtpoa
	dy+0vhuNCGKARsMf9d4BIgOpECoKDQLIgVc63rjALO1g1y4OBTakse5p
X-Gm-Gg: AZFdTZfrXozaCwHMUy8d6mNSardTK16Now3iHmIgI7pzPa7Q+/Mo7D59OnhWUIlat7n
	OpERbdFd5bOEMICrrt7ZSWL6Vff9BvnpE/Xjk/oY1jS0onIzDbY6etPxkb6Yd0D9nHrw/9AHmlh
	WabATTgtC5gk3ZFG6PkHr/DzBIlvXPuFsXNpsWCMX007eI7BUlC55/yYNZeXRxeHCUPU7JUF1De
	gSH4ZY2wboJ2KXxZz3rCtpjnYkg5Jm780AbkrglbZG8/Cl9/eEZDp0lNxlXPWeuGn8bxyNS9T9R
	7MrCr9iHBJ+5ZDYTe64wDyRygKd5yQ6gc6RdZkC2/Mb+M6wRfyb63eTHyylRKMZ41gyM3cfeFc4
	tkK6CAFRgfJWVhVUh7wjPJwKYKmDiBCaBcaD6uS+1+zP8IrNx0EOGZOgwM3zRdHpuT2OXABAxeE
	xPJVtv3+4paZHGuvRMpFOQLL51QlkKvu6nDJU6QCn/ANsxaGlSyHpAD/G75dHG2iSh0dWJkKbWF
	kgyVGF8DHwXrahqVCjEm/ZYd1821jY5FwfmrwWKJlt9HZrPqUsaHmtMDlHjM17XTkNkiiz9in2q
	uY48fjagDFe6wWBfxnZ7pj0WHhWqP4rhsyKQVkWiiR2tZLNIYG9T8VDnGOUrSZ9Xk/ZxA7sJZ5x
	25NMrC5yX4ZtTXudOXKOQHkITssHzMJaymlXWd7qesfmz0cXlNqbpglBoeZkoHt7dgv7asCZW2N
	5R
X-Received: by 2002:a05:6a00:813:b0:8e0:d2ac:6ed0 with SMTP id d2e1a72fcca58-8f274dd2ef1mr25249703b3a.13.1798700647197;
        Wed, 30 Dec 2026 23:04:07 -0800 (PST)
Received: from smallcat ([140.116.191.65])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm26234692b3a.31.2026.12.30.23.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:04:06 -0800 (PST)
From: Chih-Chun Tsai <noiroao@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: Tao Cui <cui.tao@linux.dev>,
	Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>,
	linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] erofs: tell 4-byte extent records by their size
Date: Thu, 31 Dec 2026 15:04:00 +0800
Message-ID: <20261231070400.1549757-1-noiroao@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <azUx_TaqPZRp7R99@MacBookPro.fritz.box>
References: <azUx_TaqPZRp7R99@MacBookPro.fritz.box>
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

Go by the record size instead, as the code above the loop does, and drop
the marker, which nothing reads any more.

Found with a coverage-guided fuzzer that mounts generated images in a
virtual machine.  An AI coding assistant (Claude) traced the cause and
wrote the patch and this text.

Fixes: 1d191b4ca51d ("erofs: implement encoded extent metadata")
Reported-by: Tao Cui <cuitao@kylinos.cn>
Closes: https://lore.kernel.org/r/20261229055945.677287-2-cui.tao@linux.dev
Signed-off-by: Chih-Chun Tsai <noiroao@gmail.com>
---
Changes since v1 [1]:
 - drop "pa = EROFS_NULL_ADDR;", which nothing reads any more (Gao Xiang,
   sashiko)
 - add Reported-by for Tao Cui

Tested again on mainline ec4bfec84a86 with KASAN: no report in 1500
rounds of mounting and reading the image; without the patch it came in
the second round.  The 19 good images of v1 read back the same as their
source, and fs/erofs builds without a warning at W=1.

[1] https://lore.kernel.org/r/20261230083850.696126-1-noiroao@gmail.com

 fs/erofs/zmap.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/erofs/zmap.c b/fs/erofs/zmap.c
index e0d5987b742b..419752048037 100644
--- a/fs/erofs/zmap.c
+++ b/fs/erofs/zmap.c
@@ -538,7 +538,6 @@ static int z_erofs_map_blocks_ext(struct inode *inode,
 		} else {
 			lstart = round_down(map->m_la, 1 << vi->z_lclusterbits);
 			pos += (lstart >> vi->z_lclusterbits) * recsz;
-			pa = EROFS_NULL_ADDR;
 		}
 
 		for (; lstart <= map->m_la; lstart += 1 << vi->z_lclusterbits) {
@@ -546,7 +545,7 @@ static int z_erofs_map_blocks_ext(struct inode *inode,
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
