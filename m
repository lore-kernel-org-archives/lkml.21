Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294773;
	b=CKMxCMdsOXOQX6zXKImsIc5yRbXHFVfWdtC8X68cfzQtUGNllwP1rjNQP/TYExPbbm9C
	 +Q1BeLev8oeaZ9DMcSXq+gsZSSKNsDq+SPYsPWJEzcdE1JvBt9+7dV7dwRkIpOK+9E6V9
	 3XxdiyPKf3NTfoZUUuPqR474rIwtBBO7slsM2mG/qpw/jkqfcHnfjZHxV41CIxQm5u45d
	 nZfNl+N8WnjlhuLTcGIueRL3NKva/CqCWEmTjVhNE4nAMsUz1ERt8f3hPDxkBDWauByMh
	 4Aq+mv6ytK70HS4FZLjnKUxtjaWfTEtfku+Lf8yWiaOvw7ra1ohMy3GWQK99wRZL64w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BFAY487cdotb+pVadB0z2s3qkIXX3rXYfnAzppjPn6k=;
	b=SycCdCcGIubSuaYWJlwy1qEB7sxHYufFecE2GzeQRmVwaeFLQ4/zxhbVWGJ+oODWt6SF
	 kBy3z2ObLInbTLPtcCCyr5iZxF7r/GFfTGKaFvtcLowAtvHgXjwhackDOnqlyh8+MgJ0L
	 a5Ey7j7y3mtEGlJ6X5tRRpv7/le49wC91wAIeHWtva1X1DXf8MjchDIpc2Jwd7o6EDVMX
	 5L21s7Xv+zOVjfP20xe46X2kdO9//26QMeK8RXSH3m8mVvRrJvAgYgfcI7CUPUJ9M+u02
	 TyWTXfu0EOyiOjqHEynE3QIz/9vDPEj8KLJwMdNXh0h2hQmdAWY/G9Qmv8XFwCm/hSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4xZ+0fe;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09561606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09561606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4xZ+0fe
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f9938cso186873c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797294772; x=1797899572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BFAY487cdotb+pVadB0z2s3qkIXX3rXYfnAzppjPn6k=;
        b=z4xZ+0fe6vZ1bQsE9eS4SUD+AYOGSSfzU8vlmNRqYZNjTP61Pj74eb65rjIySK+3+/
         /Luiefk8pobanYoldsovteMEIsACoPr36wzFUvKb4f9UuBEOqiFmss9X7157+JVMsvUX
         zyc/EiQE4ETvhegUnkyzRwjCdm3eScvPsRqpPCYC2zVs1ANeRFVzJgXA4JQIEFhNjcbW
         TTdE1HPJhZO1DDjR30z9qL8flcNUQ8Pj+uXRMWJgVhgFSEb70t/Im5OyfQI2lMWa7VjB
         rqcLUdDbNevzO2eR/OAgdrrlfOQ27qACMvH8I5WMJx5GlK7vbQFZSP4/4rV1hvOrmFMI
         N3cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797294772; x=1797899572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BFAY487cdotb+pVadB0z2s3qkIXX3rXYfnAzppjPn6k=;
        b=0kwkETFRaAybZ+LSBV22PGTU/5Lf2FLgNcRxBDcvtSJSA464Xf3Pb75IY6LOVNSuQH
         HmQNoJ5pr+UvtJD0NsGYHoNMPrYnCvqHKxFF+klBLeBJXv7OgXjAX32LmjjCJClzjw7H
         qo9pFHYxyB+FyIxuC6w/LiJxeoFZXL4xMQAZG7jqEmj5lNwoE6IFNNzN9NhCBs2FxdM0
         FpqW9yTOkJH5eMoxTtuEm/ij8xK/j+BsHATgmD6zuR8VGS4LzX+o0A9rK01szv9OtzwN
         wfWBNud2OKuM0Aw8nHX7uWuU361QncMpcCHP26hnlLeFQ6lJfQG6nWjZLOhvQwrlZIj4
         wr2w==
X-Forwarded-Encrypted: i=1; AL+hErH4KNkt9+m3h8LnVE6Quw14cC2xLlXuXT0gK6ZP/KJG09ccVWcKjEf9zlT5EP/Ya3T6ILpPPgbQGvnhbrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAVEBSnRTmyOVVhrbd2GQqOosNNdV0dIu78xMb/yhqYYmCIOMt
	wKTxWQTG/StGIzBgEXQR6GzT7WADrLujOjQ9jka0D3JxlQkjYdHYQ0w6
X-Gm-Gg: AZFdTZfLNYXGWt6IvdVJvk3dPnsTOJ2/eLP2Pg82oTAA9YVXf3EIEuAZMI6uGTWD3qI
	Ug2vlXMdgtoOgB7A4y/6+NzZWxpM0TKuu6KaJZB8v4YNGAcrvN2J0Yh8PW4vbPPC8kwmbAL09LZ
	/cKvD6cALdvEQYRQi9XTJbbSNAdKo9Xot8E3Jn57iHEmHBC9473KDAy39v4VJXFwtB+FNCIlX/F
	9hmpwceDxrz3S0holdmB7KYhpfxY6vJZa8eFs2VhlpXJmx9+BxwV1K5/7iBs9WfxqZvlu478GU6
	UOIJ2pIwmN/4Lc1pzFORKPZZY9Q9WeDrmxVHoL+QoiMT3N2m2eTFu+dHK7LZLCUiGXVrjud4sOe
	W667KcgPIsp9b3cDSWreMUYKFLWTCIK02N+BUqKtlcoE/c+ZJfPTX1viGIz7WJ95D5r2E5IFuOw
	FYEqlVqgjQnLoEuEgCCDOILfRdBTG0RwFZUNwXi6ZgkAJqJu69MXjZBMgr24JBry9jN3iknxz6W
	ZOzF1iIBeabUXHYnwNmZoPkQMRd1ivPnrOz+6VwVZfBGQf8+b4TeOEZkw4Dg2AQq6s5PZyA5dps
	BPp8w0whK2Qmx5J3Yy0Pnq4ucHRrtPiHPsevslcA1WxUiST6R2pMbTZZiZPMXUYooptdwgeOJQO
	5INEInX7mFVq4j+3IAllm4a9w6hWTKzq7SKWfLw==
X-Received: by 2002:a05:7300:5388:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-38a40b4216emr492754eec.28.1797294771964;
        Mon, 14 Dec 2026 16:32:51 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a025f0sm572379eec.15.2026.12.14.16.32.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 16:32:51 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] ntfs: discard the clusters of deleted files and punched holes
Date: Mon, 14 Dec 2026 16:32:42 -0800
Message-Id: <20261215003242.89205-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

With the mount option discard, only a truncate discards the clusters it
frees, in __ntfs_cluster_free().  The clusters of a deleted file, of a
punched hole and of a collapsed range are freed through
ntfs_cluster_free_from_rl(), which never discards, although the
documentation promises a discard "for clusters freed on file
deletion/truncation":

  # mount -t ntfs -o discard /dev/vda /mnt
  # dd if=/dev/urandom of=/mnt/f bs=1M count=8 status=none
  # sync; rm /mnt/f; sync
  # awk '{ print $12, $14 }' /sys/block/vda/stat
  0 0

Discard each run in ntfs_cluster_free_from_rl_nolock() once its bits
are cleared.  Its callers hold lcnbmp_lock, so the clusters cannot be
allocated again before the discard is done.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On ntfs-next (b327e561ac1e). Tested in QEMU (arm64, virtio-blk with
discard) on a volume made by mkntfs, mounted with discard. Before:
rm, fallocate -p and fallocate -c send no discard. After: rm of an
8 MiB file sends 1 request for 16384 sectors, a punched 4 MiB hole
8192 sectors, a collapsed 1 MiB range 2048 sectors, rm of a file with
40 runs 40 requests; the rest of a punched or collapsed file reads
back unchanged after a remount. Without the option nothing is sent.
A file of 1500 runs deleted while another process writes and fsyncs
1200 files into the freed clusters: all 1200 read back as written.
Four writers and fstrim for 40 seconds, and all of the above on a
kernel with KASAN and lockdep: no report, no hang.
Independent of "ntfs: discard freed clusters before releasing
lcnbmp_lock" (sent 2026-12-13): the two apply in any order.
Found and written with the help of an AI coding assistant.

 fs/ntfs/lcnalloc.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 7e00016f42ad..d1e8a3569f7a 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -19,6 +19,18 @@
 #include "bitmap.h"
 #include "ntfs.h"
 
+static void ntfs_discard_clusters(struct ntfs_volume *vol, s64 lcn, s64 count)
+{
+	u32 gran = bdev_discard_granularity(vol->sb->s_bdev);
+	sector_t start = ALIGN(NTFS_CLU_TO_B(vol, lcn), gran) >> SECTOR_SHIFT;
+	sector_t end = ALIGN_DOWN(NTFS_CLU_TO_B(vol, lcn + count), gran) >>
+		       SECTOR_SHIFT;
+
+	if (start < end)
+		blkdev_issue_discard(vol->sb->s_bdev, start, end - start,
+				     GFP_NOFS);
+}
+
 /*
  * ntfs_cluster_free_from_rl_nolock - free clusters from runlist
  * @vol:	mounted ntfs volume on which to free the clusters
@@ -57,6 +69,8 @@ int ntfs_cluster_free_from_rl_nolock(struct ntfs_volume *vol,
 			nr_freed += rl->length;
 		else if (!ret || ret == -ENOMEM)
 			ret = err;
+		if (!err && NVolDiscard(vol))
+			ntfs_discard_clusters(vol, rl->lcn, rl->length);
 	}
 	ntfs_inc_free_clusters(vol, nr_freed);
 	ntfs_debug("Done.");

base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
-- 
2.39.3 (Apple Git-146)

