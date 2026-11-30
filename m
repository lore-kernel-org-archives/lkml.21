Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001416;
	b=HHYFhe/w7pSv9PdDElTBgGEq5YSD84WRWCvPbFeI2sYjE8SUk7XPLyeD+f+jGXJK6BA/
	 rtu0mvlilg6Stz7HY+Bi9lNNHuabMSWaLjnfksRz54yKLORiii8wpK7/XyoxRbTtc7HE+
	 wad7DWaLEbk53qX1qAtl7Y5FKNIIIgIeE84ftOXM0GvqvmsFJMkWpgakeZwic7nuj3zxk
	 LasQQ9Fn8C9DI7dfINF69PuBeAjvUc5OEcefsVYX7CMvmhUCnou4mSDyFSdngVU8UiMcP
	 VQn9RF4bQu1sSzO3G9ux34wXeTPopn8RwDp7wDmvOXs3jMpsyfZknfdLH//Xns2uIOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001416;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x9/j0ho0go9K6lJ7El8XeWMQeKEf4qWc0b1SmrWdPrs=;
	b=Wkc4KFepdZfvn2ZHah1sGDWEl05q171Stglj9hQY5pmDeRfujtYaf2URGcw6EjOx9xh0
	 UL1x1jcnjZFm5+LFvXPOvErEHCaJ8jy7XuQzxv+5daMgXQb89yyD2Pqxxh34yiQ1KLby2
	 IVfWqk+p2vOR9CWaMRsufoWiJAOh/A4cebrQ0Gg4f89EWau8HoDZehHUPCpzPgJwisfyg
	 C42eAKBpvZ4cqVbpqeyrajGfFDRGMb9MhpkhpH489mZ/rCx8peji1Bijv5hv2lS+eb/rv
	 ilH/M888x8/tywqS+jIxZI31fxiv6u/ATfu/TrJyAUDu/ZY16Y3bESTtKqDzYzvw/5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5DB606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A5DB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: b2473680ec5b11f19a56ed5b684f684d-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:5941543f-20b8-4b4a-85b8-142bfce8ae46,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:6d70295125fdb96fac16a1b1a8de4c55,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:
	0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: b2473680ec5b11f19a56ed5b684f684d-20261130
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1912177458; Mon, 30 Nov 2026 09:16:40 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Hongling Zeng <zenghongling@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 1/6] ntfs: mark the record dirtied by a resident write at iomap begin
Date: Mon, 30 Nov 2026 09:16:30 +0800
Message-Id: <20261130011635.18589-2-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261130011635.18589-1-zenghongling@kylinos.cn>
References: <20261130011635.18589-1-zenghongling@kylinos.cn>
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

A buffered write to a resident attribute is copied straight into the
mft record found by the search in ntfs_write_iomap_begin_resident().
With an attribute list that record can be an extent record, while
ntfs_write_iomap_end_resident() only marks the base inode dirty, so
the record holding the copied data is never written out and the write
is lost on a clean unmount.

Mark the record the lookup found at begin time, while the search
context still points at it.  This is safe against a concurrent
writeback of the record: extent records are only written out from the
write_inode path of the base inode, which takes the same mrec_lock
the write path holds until iomap_end.

Keep marking the base record in iomap_end.  The base record also
holds the standard information, which the write's timestamp update
modifies and which is likewise only written out when the record is
marked dirty.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/iomap.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index ce916707f69b..8933f432aa68 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -682,6 +682,15 @@ static int ntfs_write_iomap_begin_resident(struct inode *inode, loff_t offset,
 		goto out;
 	}
 
+	/*
+	 * The record holding a resident attribute can be an extent record.
+	 * Mark the record the lookup found dirty here, while the search
+	 * context still points at it.  The writeout of the record cannot
+	 * overtake the inline copy: it is serialized by the mrec_lock held
+	 * until iomap_end.
+	 */
+	mark_mft_record_dirty(ctx->ntfs_ino);
+
 	a = ctx->attr;
 	/* The total length of the attribute value. */
 	attr_len = le32_to_cpu(a->data.resident.value_length);
-- 
2.25.1

