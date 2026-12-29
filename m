Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524024;
	b=3sf9S9ewATI0E7nZkZPRBjolLA4xFcC9Aw7/zdIfgWl9AO+3skLvyCWRIIgDYMX8/Umb
	 6ZuYKln4Q/syHR6lNoZoHT4YV/Lt2kZvVkurr8DbzSMukE4cfbBT2pqlFRESUwgWW0d29
	 TsKKFjxRbT9JPV4kIiYfgwPMnYeacpuhBmDRD4wlhyy8WFjlnFni+L7iQ3lIFYPqXWjg+
	 MEbk2N9R9CX/bilFJq+lJTEYL9B7DeCTq7OiLo81sEcGKOr73rrzf3Gn1xCb7/uY6HfxS
	 UubZ2JffPhQp1037CwPgqGqV9fX7ltPelZN0FGSO+LOpAIEpm7KwYxxNDrZHVNgodvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524024;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uyllHNVPZGG89qoZ/UC43Ztlyh+CeP8q+fsog63SPZo=;
	b=X3GHhrFq5kjmTYC7SK0HOqEl8ZQiY7nrv0w4sNDFIW7C6QMJLet65LTYf0DyV7ouKTaV
	 eu8vxU/iX+JfYnYtNpx8AQaZ28WPOz9GQJqaLBtVLtpJ+p31tE2kWqBxuJfLN6iBb3cvu
	 0uQPnWd5z7dHmRTm5viP1tUGZQtu+wSBbOJTKZ4lnaJ5RlJZEo+6eCJRp16ENiY3gwp6T
	 lit/IGE5aWoEhYIMwm6X3445vgXK7SEzocWLTJcSmpopAkX5+Zht/nbGlXRNvs/YPLgAM
	 Hz0q3GJVRVsgWeDNY8Et9JrlLlcTBgWX7OtO+1KxvCNSNvz4ZP5m+ANx7mEogLTCR7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qw0r1sXm;
	arc=none smtp.remote-ip=95.215.58.55
Received: from out-55.mta1.migadu.com (out-55.mta1.migadu.com [95.215.58.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12CD606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E12CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qw0r1sXm
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CvDjykhRcLXAHkgxmcG8FNjhTqAEUEChUJu6ubap02c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798524022; v=1; x=1799128822;
 b=qw0r1sXmBoPbG6ZKUkZGEI4G5yobM81KSakMHzcPRTWs4V7prniNAwIV35orCoBOKiE63ndn
 aXc3kWVranSQbFTKbg+z6q5fzmLaKp7Nt5yz5GS/TKdnUZoYHzFtaVzN38sE12Gj5ZDH7yqfpo+
 1bNhaZWdffMxZ0sCA0JsSRnw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 29b9bd7726769fad;
	Tue, 29 Dec 2026 06:00:21 +0000
X-Mizu-Trace-ID: 29b9bd7726769fad
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: linux-erofs@lists.ozlabs.org
Cc: linux-kernel@vger.kernel.org,
	Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>,
	Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH 2/2] erofs: reject fragment mappings on the packed inode
Date: Tue, 29 Dec 2026 13:59:44 +0800
Message-ID: <20261229055945.677287-3-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229055945.677287-1-cui.tao@linux.dev>
References: <20261229055945.677287-1-cui.tao@linux.dev>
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

From: Tao Cui <cuitao@kylinos.cn>

The packed inode stores fragments of other files and can itself
be compressed.

If a corrupted image maps the packed inode's own data through
fragments, z_erofs_read_fragment() can read from the packed inode's
own page cache while filling a folio of that inode.  This can
result in a recursive folio lock and leave the task blocked
indefinitely.

Reject fragment mappings on the packed inode in z_erofs_fill_inode()
before marking the inode as initialized.  Both whole-file fragments
and tail fragments are represented by Z_EROFS_ADVISE_FRAGMENT_PCLUSTER
at this point.

Fixes: b15b2e307c3a ("erofs: support on-disk compressed fragments data")
Cc: stable@vger.kernel.org
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
Tested on x86_64 QEMU with next-20261221.

Without this patch, mounting a corrupted image with a fragment
mapping on the packed inode hangs with the following call trace:

  z_erofs_read_fragment
  z_erofs_scan_folio
  z_erofs_read_folio
  erofs_bread
  erofs_read_metadata
  erofs_xattr_prefixes_init
  erofs_fill_super

With this patch, mounting the same image fails immediately with
-EFSCORRUPTED:

  erofs (device 0:64): read error -117 @ 0 of nid 2

A valid image with a compressed packed inode, created with
mkfs.erofs 1.9.4 -E fragments -z lz4, still mounts successfully
and all file contents match the originals.

diff --git a/fs/erofs/zmap.c b/fs/erofs/zmap.c
index b39eeb74a65f..89db024a9c23 100644
--- a/fs/erofs/zmap.c
+++ b/fs/erofs/zmap.c
@@ -721,6 +721,12 @@ static int z_erofs_fill_inode(struct inode *inode, struct erofs_map_blocks *map)
 			goto out_unlock;
 	}
 done:
+	if ((vi->z_advise & Z_EROFS_ADVISE_FRAGMENT_PCLUSTER) &&
+	    inode == EROFS_SB(sb)->packed_inode) {
+		err = -EFSCORRUPTED;
+		goto out_unlock;
+	}
+
 	/* paired with smp_mb() at the beginning of the function */
 	smp_mb();
 	set_bit(EROFS_I_Z_INITED_BIT, &vi->flags);
-- 
2.53.0

