Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604746;
	b=moN89Z7C+1m/QobR9CshQQxoChfzEM3bYf0MKZYQuqKDpNgK8uMr7eDXTc2AgJIpV5am
	 Jt7w4Wn6dxUkIQeD0jvPKO0yeUO1wVgfgmEi+eCr/FllG5lO8hBekr2DGToR4TM6kMz/o
	 L3pn8UzNd+KVvqeMDnDZRELH68/01v1baIf8T5qVVlLXKGU8/NcLEFt82DoC59BylNFMB
	 7DIVeAVXpyrFj9F6GulBbThQzfikSAoL94BppMGMRzT/MvtprKiCPt1ox8iPhp4v7pQhE
	 +T3EtyVdNDAqJSq0mq//mjlktonoKel6Y24p5q3tv422oqP7mVfmxQs/QVx61wmMlyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JBa2yTtoN3HgHidTCV1E7J6n9ewLhGXY5huWghSeO9M=;
	b=v8ZgCP29D0z1RafURzInovvLAf1iPpOl4DdIseBpVKYDgew8E6oUxyKkcP7i4Z+Nl6VV
	 e6r2AwDhQ+/blUPsBNsMY5OtQ+LvxURro9uWk5OlRGVIVttI70GDNh7cIuch7vskNxgUQ
	 UNMOsugRSPtsSQUw8P9o8CT7a7JvMVwttht4AvGSgF/EFMROV2XZRASNx/cmJN5p/TbfI
	 MiC5dhsgn9jzQtKedaEFSmr68y77Sh+eTvu7+diYhpNYbi9NhGdTNcSpEYbZy4c0+dTcy
	 R77ORoDk4oQuFPCLCkruq2/mSN1o/K4Usbf2sXOYasaH+CPBKzueqjLuUr8JV+jTzkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nXr/OlGX";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A788F606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A788F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXr/OlGX
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so5061081eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796604745; x=1797209545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JBa2yTtoN3HgHidTCV1E7J6n9ewLhGXY5huWghSeO9M=;
        b=nXr/OlGXtkZdbFMApDGDbUvWuAo7VsHlUGCFRuHS1yslk4aH2Tb72RMjR6F6mEAwHo
         m20PEOQ6NzS/qKrHIwbe5XKgjhssiVFjesfqI37H0K+DH531/3gLaRjx4YtRqLgao9mm
         Y3qgA0KzCbnXHWnL1X3JiDBv2C8IE/CYXvBOimU6OCoXKHTGiUxJG/efQGvCHCXGDpRV
         esQ7ldAJBGtDvYOYh5SkH1a8VKUE4BFBR6TCwXHZF0ECYP0GDnp/QnWXdhZJw2grLAcz
         APuQxpYnXaVZKxvXf8hm+6H1ez44RLqHzez5RuM91vWEBbTSU+yTTX2FJKX6rrH4GVvA
         q0lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796604745; x=1797209545;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JBa2yTtoN3HgHidTCV1E7J6n9ewLhGXY5huWghSeO9M=;
        b=J43K5/Yz5jUtTzbP5Ci457XbCdzuBI6ViJ31vWjsZsDoZSAjQXfZQovHaJ78ek/ibv
         0eLvNloX1qxt5XypDBiB5oeQGQ4LIM599TUtbvezsH2FzG55Bo8asOENwaViYwFHuLAp
         VCPoVuvaWcQL/NhaF9i7W1OmKO+/LtJ+joOHPGY5L6HTqNr6CxQAoqaZ/DXunwWQQVQd
         ouRJtWV6xkR/rdtx+ELYyPduSUwq6Va8UUad4I1akyCYEtLF7O7yXcJ/BmB2wI1NsA+1
         d7faRd75jf77qbX+Vs1OlqvPtUSQ7WMcLPKg8Mhc1HS3X3IoO4wFszAi0UDkRPu04n1r
         YfiQ==
X-Forwarded-Encrypted: i=1; AL+hErEhZN3oJZNfPhKCgSbFOKvS8cIuTEcBbrAQvqRXOw4/MEVv6IyGvKOGgy64nSs9KzbWw4B7UHkkrKai7Ug=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEN8KT+nDGuc9QzsuOupISnq1BEMakA+gvCQJ4w+Dk9CWyY41/
	IBzxCeXcn/qeNK2vsKPyy+uowK6hod3RVodTEOpW0H+YZzBpuYU0TNPA
X-Gm-Gg: AZFdTZc325aJML+yFQeBWkmjG5VFNm0KwTx98LqWMbgWbpdV0vvhfTD2jd3BoLfvAya
	w7+i7EeHNnH1/zwAqvGYvI7AtZ9ovyRapy7FKTamRCgfMRfq4RpMvNWL3bUbbnQrBGBu47Fvapz
	fv4JDUScuSHUl0Fyzm5ehblrH8ZPZyixJ6R6o/Os79yZXzKDvMiBUZ91+4uWQFsfGS50c7kfsEn
	wIFKgTqcBlRZkAw8VgXSxMEIvqmLk2BvtWYOQM0tmYrzY/D4HyQNCHGSEEhrEW/kERtBVRTwULE
	HngRPqATdp18N5mNNyo+/Htj95tJmmuE2PTVSR4STvDbc81/4gKzcHcOB9wTOCnKp8hF/7gsdxF
	S8KiqOELaCc6YdLwdeJXC0vT++k5Lfkm6TR8zzOFr5EV5msVXiA6q95s/wp1V8ubNLq5bJnC7/1
	wrQzDYsQ0XhxJrXixijvVqwvelFn7Mub6zOpodVDY5KnGtdiCcSC6USe1AmMGKcfJtmJOlsbf71
	HMGrjcgR+/2bw0kss19XjpJjtWZdGknbM/qXH/b/bnBTtUXXIsXNf5g6/7soqMxfH1KDxVsNaZT
	ckJ5vgbUSwSD9wfTkiLF0tAuYH5Piuf1cywyLyHJrapkFILZsFtHucIonFGPzlxq2A==
X-Received: by 2002:a05:7300:c011:20b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38752130003mr11312041eec.21.1796604744390;
        Sun, 06 Dec 2026 16:52:24 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm32295227eec.17.2026.12.06.16.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:52:24 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Keith Busch <kbusch@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Pavel Begunkov <asml.silence@gmail.com>,
	Chris Mason <mason@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme-pci: charge dma-buf map memory to memcg
Date: Mon,  7 Dec 2026 00:52:19 +0000
Message-ID: <20261207005219.2228793-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

nvme_dma_buf_io_map() allocates the map, an 8 byte entry for every 4K
of the dma-buf, with GFP_KERNEL. Each dma-buf I/O context creates its
own map on its first I/O, and io_uring creates a context for every
registered buffer slot, so a dma-buf registered in many slots gets as
many maps, none of them charged to the memcg. For a 256MiB dma-buf, the
map takes 1MiB with the struct header. Registering one in 2000 slots
and reading once through each took almost 2GiB, while the cgroup, with
a 64MiB memory.max, was charged only 5.7MiB.

Allocate the map with GFP_KERNEL_ACCOUNT, as io_uring does for the
registered buffer nodes since commit 075d5837bafc ("io_uring/rsrc: charge
buffer arrays and nodes to memcg"). The map is charged to the task that
creates it: for io_uring, the io-wq worker doing the first I/O through
the slot.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: ce5e386c1108 ("nvme-pci: implement dma-buf backed requests")
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
Tested in a QEMU VM with an emulated NVMe controller. A task in a
cgroup with a memory.max of 64M registered a 256MiB dma-buf from the
system heap in 2000 io_uring buffer slots, with one 4K READ_FIXED
through each slot. The dma-buf itself isn't charged to the memcg, as
dma_heap.mem_accounting is off by default.

  before: Slab in /proc/meminfo grew from 207MiB to 2.16GiB, the
          cgroup's memory.current was 5.7MiB, no OOM
  after:  the cgroup reached memory.max and the memcg OOM killer killed
          the task

Based on block-7.4.

 drivers/nvme/host/pci-dmabuf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pci-dmabuf.c b/drivers/nvme/host/pci-dmabuf.c
index 3bba66d9e0e3..4fea4ad1ea45 100644
--- a/drivers/nvme/host/pci-dmabuf.c
+++ b/drivers/nvme/host/pci-dmabuf.c
@@ -39,7 +39,7 @@ static struct dma_buf_io_map *nvme_dma_buf_io_map(struct dma_buf_io_ctx *ctx)
 
 	nr_entries = ctx->dmabuf->size / NVME_CTRL_PAGE_SIZE;
 
-	map = kvmalloc_flex(*map, dma_list, nr_entries);
+	map = kvmalloc_flex(*map, dma_list, nr_entries, GFP_KERNEL_ACCOUNT);
 	if (!map)
 		return ERR_PTR(-ENOMEM);
 	map->nr_entries = nr_entries;

base-commit: 09dada7837ffd45e1622a56dad1b01c609a91d01
-- 
2.53.0

