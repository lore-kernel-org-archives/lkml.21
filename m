Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577136;
	b=c0HssPW7MrbzltHHgKf1oMGzaJjMVZO9DKU7yJ54BVmc0laH+EndEkdhsjlEax4hrhXx
	 sfsV3lSoN8pPua2AGlhwkLT6aaKK/8doEqVMYvC+pxU/ZG5QEtX+OAlnw0Tn7PyrVkRtu
	 y8VJ6XUyHrfrzlmBbm2twvrbfsd0C4zLjKa7CEN4Ec9v6aZRJaK+zxW5tQ8MtfSeoTvMH
	 /8Xkfcu5VdicCge2wuhFUU1LqIBVo00pPDX7G0Bw4/wW6JdPUMVcB3tqWU8NjbLhRyqMn
	 e73xdkMm4CyfAnfZcXOtyPQ5mQ18ERd8V+9o+xkYycgQG9At+93ij0O372J9hYja6Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577136;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Nzsc+WHG4DOlXjMMxwU0I5LoT+3Jlvh+8l04HN1TOGw=;
	b=5ssmzAElTrDoDZglGAqU47+V6QV0m+bqX302oXrK2tySekFGWDvBryDSxb/BgDtyFkb1
	 meNKS3v5nuEtWefw1ZMpUCLGOC453RycIY35NcgjOuBZluIQe2MOXBaJkvYX5ev/EulV5
	 pbsh+UuR3jMm0usxTDyfVxuKpc2pTufp00AY7xf5mHa6k+WexXGRTfKvOJzMLUg4Se1k3
	 Uz9sAYMUGGVR2iKsvLoF7WoDm6lwb7EuhprDQ7HVT6FO0oQmSkWq0n0W8j65YAL/36Bl+
	 acMYIwofUo2nI+Gy4IMz/E7F4eUtRVCgUBn1YpAY2EWbOAd+KRZlwKzwPCSwZIE5DiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=bLsolGUr;
	arc=none smtp.remote-ip=220.197.31.7
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D84606A687
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D84606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=bLsolGUr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=Nzsc+WHG4DOlXjMMxwU0I5LoT+3Jlvh+8l04HN1TOGw=;
	b=bLsolGUriwtugZcoQzl4reiBB7AVEvcaL3CpiBsMGcgcKzA++z53bKmB74vRUX
	VSa6rqXC+YfP12YqklmtAtNcdktJPy60TTviS+RNaeXxksF3VNIqmLhY7FGmtn1Z
	HEQdWNH9lll1FQUYgoBYe5HNi2r5hoRz8pQqOTy9QyhCE=
From: Bilal Hashim <AeeSec@126.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: delete discovery controllers when disabling a port
Date: Fri, 18 Dec 2026 14:57:21 +0800
Message-ID: <179757704138.21560.3201005066469613289@126.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PSkvCgB3P+pP2SRrHZ7GEg--.23105S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WF17Gr1xZFyfGw17WFW3Wrg_yoW8ur1rpF
	WkJrnrCFZrKFWv9a17Ja15JFWUX3ZrX34DJ3s3Ka43A3Z8Kry5ZrWjk3ZY9FZ8WFyIgFy3
	Cr4vyr1jqwn8ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UWwZxUUUUU=
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBrBNuCWsk2VMuFwAA3k

When the last subsystem is unlinked from a port in
nvmet_port_subsys_drop_link(), nvmet_port_del_ctrls() is only called for
the unlinked I/O subsystem and never for nvmet_disc_subsys.
nvmet_disable_port() then calls ops->remove_port(port) without deleting
any active discovery controllers attached to that port.

For transports such as nvme-loop, nvme_loop_remove_port() only removes
the port from nvme_loop_ports and flushes nvme_delete_wq, leaving any
live discovery controller holding a dangling pointer to struct nvmet_port.
Once the port is removed via configfs rmdir, nvmet_port_release() frees
the port via kfree(port). Any subsequent command on the discovery
controller (for example, Get Log Page for the discovery log) dereferences
the freed struct nvmet_port, triggering a slab-use-after-free in
nvmet_execute_disc_get_log_page().

Call nvmet_port_del_ctrls(port, nvmet_disc_subsys) in nvmet_disable_port()
before invoking ops->remove_port(port), so discovery controllers attached
to the port are torn down before the transport removes and releases it.

Tested in QEMU (x86_64, KASAN + lockdep) with nvme-loop: unlinking the
last subsystem and removing the port with an active discovery controller
reproduces a KASAN slab-use-after-free in
nvmet_execute_disc_get_log_page() before this patch, and cleanly tears
down the discovery controller with no KASAN or lockdep warnings after
applying it.

Signed-off-by: Bilal Hashim <AeeSec@126.com>
---
 drivers/nvme/target/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index 111111111111..222222222222 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -398,6 +398,7 @@ void nvmet_disable_port(struct nvmet_port *port)
 
 	ops = port->tr_ops;
 	port->enabled = false;
+	nvmet_port_del_ctrls(port, nvmet_disc_subsys);
 	ops->remove_port(port);
 	port->tr_ops = NULL;
 	module_put(ops->owner);
-- 
2.47.0

