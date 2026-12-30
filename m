Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593847;
	b=M9mNpeeVHHdVgS/pKwcR5D1kq4ajXCeZPqk6GG2b/nGTs0bK8fOEa3CfOA4+s0bEnFKP
	 4mMrw60pNIBqejVSW+PjRuD9Rf8NSlzPGrWDkpMmtz0oC0cVF7g/aHkW5vnex9eKJKhhw
	 lSI2zV+zy+Ebb3HCP+oAJF3Qn+j277B5Zs0+ewIGUx/q8OCzTdV/CabElkvFwKcKgjIaR
	 OsofnIZb10QJHMjGYXOutQaHAi1jU3MHchSTJfBkdPJ1ySpfpfVDiAuyVk8txdDhmiUdl
	 /f0g4EctLE8gCdEp6BKBCyn+5Z1TlFjcpySETYHDAhB+SkybWIbqQL+OIHJL61JsSNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593847;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=mHihS4GuhBq0qz1phcr8HD665hKh53lfaR0NoTPWdj0=;
	b=IVyzvmqBKe4l4XTaR5S7k9X2FHGAwzvh1BiESruoixM+DfIrTMzH/yd/AF1p8XlkCQRW
	 w9JOgSk2IM4fjr7JkIILTsnbKIvYbOzbEirN2LDGCFHZh1jq11/XfCgMHSmoTGbZ1rFb9
	 9Ytlstb1Jsm/eBLbTzk9gZmYCcB5L0alEi0IMhOEYicMJlCO+WkBIhFmeoCQfC4x0hwBS
	 Hz4J9x+TzJ/mKRpoSXN7gTyRKEg9SqU5yuZPL3h7MpJ0Vx+GRgBcSpa+Q+uRK97PHBee9
	 qn8q6mSz4LoJ5XsUgCE+uuURRmMKUrDOOv1O/ChbQyBKdNA3BPRCnjR+Efbx1p5ocuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=mLmprlzR;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id CC865606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC865606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=mLmprlzR
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: "Michael S . Tsirkin" <mst@redhat.com>, David Hildenbrand
	<david@kernel.org>, Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, <virtualization@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH] virtio_balloon: only collect stats when a buffer is available
Date: Wed, 30 Dec 2026 09:23:17 +0800
Message-ID: <20261230012317.2255-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjkjy-exc9.internal.baidu.com (172.31.50.19) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798593837;
	bh=mHihS4GuhBq0qz1phcr8HD665hKh53lfaR0NoTPWdj0=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=mLmprlzRT6nBw0tNsixNkL1mfxZTL1Mck2RpGxDk6K2igEUPZUSeghtdwpH4eQv+z
	 RvkN3F8LCtz5K0KBD+RWCpLO2Li9nEvyIGAj3YqGJh8LoAfFpPg/XmtFVxDV+oRmOL
	 FU3jAsGEEbTLDo4b5VaMGy879FJMknaC79NWe71XozNVN1A4Z34H+3KPvuaDZJR+ZZ
	 BLhVymB/C+Zb2vVA5FnvilAux0CWwlfMUuQx6fPqCbtZtuH0kQXoMM2vwx1zRcmox2
	 i9QwODtPCKPGZwACrA/lAvLb+yEv+tacg2aAntIiUWzsLCkyWagKczjWfFU4ijulLR
	 7jIkzK8/3gskw==

From: Li RongQing <lirongqing@baidu.com>

stats_handle_request() snapshots vmstat and meminfo before it looks
whether the previously queued stats buffer has been completed.  If the
host asks for stats while the work item is already running, the second
invocation finds no completed buffer and returns immediately, throwing
the whole snapshot away.

That snapshot is expensive: all_vm_events() takes the global
cpus_read_lock() and sums counters over every online CPU, while
si_meminfo() and si_mem_available() walk all zones and the block
device list.  It also writes to vb->stats, which at that point is
still owned by the device.  Fetch the completed buffer first and
return early when there is none, so no work is done and the buffer is
not touched unless the driver owns it again.

Filling vb->stats before virtqueue_add_outbuf() is unchanged, so the
buffer is still filled before it is re-submitted.

Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 drivers/virtio/virtio_balloon.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_balloon.c
index eb84ed9..432274d 100644
--- a/drivers/virtio/virtio_balloon.c
+++ b/drivers/virtio/virtio_balloon.c
@@ -476,11 +476,12 @@ static void stats_handle_request(struct virtio_balloon *vb)
 	unsigned int len, num_stats;
 	int err;
 
-	num_stats = update_balloon_stats(vb);
-
 	vq = vb->stats_vq;
 	if (!virtqueue_get_buf(vq, &len))
 		return;
+
+	num_stats = update_balloon_stats(vb);
+
 	sg_init_one(&sg, vb->stats, sizeof(vb->stats[0]) * num_stats);
 	err = virtqueue_add_outbuf(vq, &sg, 1, vb, GFP_KERNEL);
 	if (WARN_ON_ONCE(err))
-- 
2.9.4

