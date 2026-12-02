Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190087;
	b=fired8MWbc7Krzc7afoVXtjhTg0mwxdvrPgP6wvVxNmxBH+RQ/b+buR3uq6JjMVK6ey7
	 lV/eW5+7Hx0WDFVQ+xaq/HhnXansEHjccCTeKgmGHJq4kjUA4MyflFLWFydGOEQgf4B+L
	 CQncy222pVRn39xkxoPmdc3pf4YKXnQp+wTd1LPcMbjqpKmB6N7emYpHSzsB3Qt/fUjgW
	 lttcW4RTcxxljPvlSQsipAPy6tsWs4Sb/2B2QGUEeIRiMMXJcdaSyp6vb1hgwOBEZ7J51
	 cJ3oWEUXljObxFl+xorMmfZS3yU5OPW9YGm2nLuV3AbPxTTYmlvdw2ppcN8zbuSH9kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190087;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zyatJHj9hP85pOFfU5Sp5oikOKnEfUbGPekfor/R+tM=;
	b=hG7QD8tXZPi+yNOrjmMWc/tmEiEbsAN1LKXVUPfpKWvMx1jpzg0Gg1kYZDsTzOoQc7Y3
	 PzoM0aa32qXMteGuNwc290TwOoPh5PyJ9KC2dWQrR3kdrJq1qBPOQJdXrhnz41YX+gqlK
	 JckcsqFW8+eW+Syvi6Nt/S323pGVNSzRujvpfiZQwhuIqFP8EgvEArcuMp9cpLQKtybFl
	 5uDQ75GyrrKaTzntd8vUlzmo5b6qpfr7WnagHHDgeyJDJAXS2muYDSpW4Z5MbrmfkJBGv
	 U60rgDggOah8yI+f5rJ3yMkNqEI4mP5ppK+T26ZIeNfZka1B6hG/it+a55018O9Wa+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA1E606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA1E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: feb17298ee1211f19a56ed5b684f684d-20261202
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:c564c5ea-b065-4f34-b531-ade33227d5bd,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:ec24d7602caa763a3cebee41e9ac2586,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:
	0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: feb17298ee1211f19a56ed5b684f684d-20261202
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 727708967; Wed, 02 Dec 2026 13:41:17 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Hongling Zeng <zenghongling@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v6 1/6] ntfs: mark the record dirtied by a resident write in iomap_end
Date: Wed,  2 Dec 2026 13:41:07 +0800
Message-Id: <20261202054112.1138977-2-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202054112.1138977-1-zenghongling@kylinos.cn>
References: <20261202054112.1138977-1-zenghongling@kylinos.cn>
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

Carry the inode of the record the lookup found in iomap->private, so
ntfs_write_iomap_end_resident() can mark that record dirty once the
data has been copied into it.  The base inode the mrec_lock was taken
on follows from the extent link.  Marking the record after the copy
also keeps a write that failed before copying anything from writing
back an unchanged extent record.

Keep marking the base record in iomap_end.  The base record also
holds the standard information, which the write's timestamp update
modifies and which is likewise only written out when the record is
marked dirty.

Fixes: 5aec1efb11ab ("ntfs: use direct pointer for inline data to avoid redundant allocation")
Suggested-by: Hyunchul Lee <hyc.lee@gmail.com>
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/iomap.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index ce916707f69b..cbc02715aab5 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -691,7 +691,7 @@ static int ntfs_write_iomap_begin_resident(struct inode *inode, loff_t offset,
 	iomap->inline_data = kattr;
 	iomap->offset = 0;
 	iomap->length = attr_len;
-	iomap->private = mrec_ni;
+	iomap->private = ctx->ntfs_ino;
 
 out:
 	if (ctx)
@@ -755,8 +755,13 @@ static int ntfs_write_iomap_end_resident(struct inode *inode, loff_t pos,
 					 loff_t length, ssize_t written,
 					 unsigned int flags, struct iomap *iomap)
 {
-	struct ntfs_inode *base_ni = iomap->private;
+	struct ntfs_inode *rec_ni = iomap->private;
+	struct ntfs_inode *base_ni = rec_ni->nr_extents >= 0 ? rec_ni :
+			rec_ni->ext.base_ntfs_ino;
 
+	/* The extent record is only dirtied once data is copied into it. */
+	if (written && rec_ni != base_ni)
+		mark_mft_record_dirty(rec_ni);
 	mark_mft_record_dirty(base_ni);
 	mutex_unlock(&base_ni->mrec_lock);
 	return written;
-- 
2.25.1

