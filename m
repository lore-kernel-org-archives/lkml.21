Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279296;
	b=Wavzb3IKkdMeyVk8I0qPkkWcUNb6yz4l4LetdGowUkRCoU6iphsuZzX4auk4H9c6NgSW
	 64D28dIvnJG9itCJoDmZEqQeuxqXWSUHD3lahkpZuHc7P6aqpX9otVdr8fjOfkp04HUXU
	 gBznapC0xgtUwrthGhHICYWgrpvoGyFf0vGh+pJ1yXJ74zmKIXd0zEBiY0lft4gaFTfI4
	 6h44nBWVa7nODYdmVDPXBFe2ClerGuJInZbxPL7PX+WVv4DnZ2DYgy9w1Q7i0gHrZ2fKK
	 IArLPKrrJ9UkTI9FRyPPYxg+IeHxeDFhYOAzHnM4FiB6qQ5Uqt6agzHr3E/AZazkDPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tC/7O47YNnrsyM7mBr8cBgr7x/NXaweyaoatJcpe8KE=;
	b=5Ot9iDH7ba/bepB4qznPV1FKy68sBW6J53cYxKX6B1rK0l7mUILtT9SV5GEyvr/XvAtx
	 Fq6sRexejP8RQc3xcKO1lon13vLTwRyGmP+CiTsMeMvvn26oH5exm3lFGDsIPDR+NcxjM
	 X7uk1l8WHBp9c7X5JC34ry76I0SYXwSIbTMYbmYnuMfYFTYujQUqdwhW81QjO7HHxy/eS
	 R2oFOLqgtH41pfsbuvhbaKCkY7vzoQSGj6/WTP6f60c8BirAcTM4Rs+kkSuPjDfVzYbFC
	 A4OOocj+CHhNbS0/AoWFFd7tsZWuNodMapa/XgwHMLeXdE4wKvGRnA4l+GFkzqaDWnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r4LC/tQL";
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4CF606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B4CF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4LC/tQL
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b5a6f2f27fso5430950b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279295; x=1796884095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tC/7O47YNnrsyM7mBr8cBgr7x/NXaweyaoatJcpe8KE=;
        b=r4LC/tQLvtO9/P6hGmUaFypsVhryk294eOVShP3GtSH1xU3vCCckdGRlvup30RUWHl
         A5loqpHHsG8KFpT5VtDZCLd7Me/ju0CKXImhnUTomYJONhwKMYRh/nHSeKdItK3Ru5GI
         nDIBZr1TeCbEiJix7G6jfsO8x+HC5T5OKMRpnVf2zdEqIfhyaOJUOo5xN4Iqg8tDAbp4
         XGANY8u5vfll4+Phj8HFd8ZqUzJk1u1QuGYzfXlEbVmK6+n0dm7kbyCXK9ZopUfBPStE
         YUiT2kTy509ok/lvk4RiyBggN5UIn6h7P28v9d0rfLlqCHDHG4aKsQ0pL88EP19LKl8r
         GqZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279295; x=1796884095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tC/7O47YNnrsyM7mBr8cBgr7x/NXaweyaoatJcpe8KE=;
        b=eNMsVNS+jT5wLMS2mETQdOevLM7xVMs2YZB0sKuMOVFQM8SWw6bkD1Y53BNabTd/Ca
         fPqRanGRoxctyxYcHqUUuF9Qxceah0BFyVDphAr5y2SwdwDM5NQGOVmtez8gUkJhIPWm
         8nxmtBNH48W87w/kIa9al/c9BnEmASMiFXM7tGxHUY/kVPlYlDTVvwWqxg6bHHI+3VfZ
         IYGP9GAZ5NGIVnQ4JEGUdL9N6/xxvd+ZvW7+v8okcEts66LVKlgqllhYKW/gXo1Vi3LO
         3JyKUBkcjf2HL//F6rH1296fsLkw5ZO6k0kCvr4U/hAySfpQzkWzQrSEhWGHDcdT0kG/
         pHow==
X-Forwarded-Encrypted: i=1; AL+hErHriy4QM1o+3GJFgKoyE7NWbb2kWz+rnM60B6Tf34Y3N4+IePZjewih/d0YmXKQ7mfW6fdMckgU0bbx6nE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+11PykjTZXO8peuYjp+PZKhHzKVm1fL2+LcJiuF3S3QjWjkTRG
	LU2bNtCE/eZ3X/5xof7j/AIQYwTeh8BGg+/uERP4oAqNjwmKxqVpb/Q=
X-Gm-Gg: AZFdTZfiaiijz23tUOKe2W5m/v41iq7n1JEZOztd+x7Lqfy11xzwXQ4NiQEajzlce+X
	8QAAoRNdM7OGrQTGmJ5vR6YMFXCuawI0/f9HmYgbG1s/Rd9P4olByVEXk3cu6ybS9SGSGMhgKgJ
	AtYVD3vKNPEnqDzmM3GewUK77+8NCR/3sm7RMn5v1+ECI4kzEa8TxLyhQ5YzluoBUu8dYykjqFi
	bQwOEguGyhezpHtWZIKq2+RgqNDa4IBpCx5ZWLRK2+atgfAvEV8QsFI/oum9ZxZsuUuxvS0xzip
	XwCii83cbPSlvlX+CLfAloMAg7dxOqz3hDoqTHnlgyq2k1Qd1Aov/XDdBAm7D3UiWL6nYBE6YZ1
	GqmoNnvoSCHba4tM079j01gRdasdM100VtqV1jCyu1SYtgXnlzqWZ1gDqPW2FTkdSsCtMX5kbwM
	JWhLIVbE0dZL1LzlMIo9IAnEpoD2e6fbjm2Hvpat+yJnOmilNJHOkzsrb3cA4EFpuaXlJiwvTTf
	pjp8Pxr2lL7Huyk5HwHu5hzym+xPp/eflLgpj+7eU365zU+OvMClnXoZ08YYJzbdLId6jJFhjHM
	H3laPZ3jIj9F/lLDKW4jfCaIEvBVbTI3WRkkAKxvuQPb1wRsu7vBdhW/zQva+2e8z2hE
X-Received: by 2002:a05:6372:a708:b0:400:9acd:e3eb with SMTP id adf61e73a8af0-4014d45ee7emr37329152637.37.1796279295160;
        Wed, 02 Dec 2026 22:28:15 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfe9bb9sm22311636a12.12.2026.12.02.22.28.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 22:28:14 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Orson Zhai <orsonzhai@gmail.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: sprd: Fix channel unregistration on remove
Date: Thu,  3 Dec 2026 14:28:09 +0800
Message-ID: <20261203032058.081e844d03ce.sprd-dma@gmail.com>
X-Mailer: git-send-email 2.50.1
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

sprd_dma_remove() deletes every channel from sdev->dma_dev.channels
before calling dma_async_device_unregister(). The latter walks that
same list to unregister the channel devices, so it finds none. The
dma<N>chan<M> devices remain registered and their chan_dev->chan
pointers are not cleared.

Devres then frees sdev, which embeds each dma_chan. Reading the
remaining channel devices' sysfs attributes can dereference freed
memory. The channel devices and their per-CPU counters also leak.

Keep the channels on the list and only kill their tasklets in remove.
The interrupt has already been freed, so it cannot schedule more
tasklets. dma_async_device_unregister() can then clear chan_dev->chan
and unregister the channel devices before sdev is freed.

Fixes: 9b3b8171f7f4 ("dmaengine: sprd: Add Spreadtrum DMA driver")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20260727210723.200551F000E9@smtp.kernel.org/
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on dmaengine next as merged in next-20261201.
Compile-tested on next-20261104: arm64, GCC 14.2.0, W=1,
CONFIG_SPRD_DMA=y and CONFIG_COMPILE_TEST=y.
Baseline and patched objects built without warnings.
The code changes are the same as in that build.
No hardware or runtime test was performed.

 drivers/dma/sprd-dma.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/sprd-dma.c b/drivers/dma/sprd-dma.c
index 60b3067a009945953b9f971fed34a3e2e628c250..9e485ef0b998ced3a80429ac33100b546423bd1d 100644
--- a/drivers/dma/sprd-dma.c
+++ b/drivers/dma/sprd-dma.c
@@ -1222,7 +1222,7 @@ err_register:
 static void sprd_dma_remove(struct platform_device *pdev)
 {
 	struct sprd_dma_dev *sdev = platform_get_drvdata(pdev);
-	struct sprd_dma_chn *c, *cn;
+	struct sprd_dma_chn *c;
 
 	pm_runtime_get_sync(&pdev->dev);
 
@@ -1230,11 +1230,8 @@ static void sprd_dma_remove(struct platform_device *pdev)
 	if (sdev->irq > 0)
 		devm_free_irq(&pdev->dev, sdev->irq, sdev);
 
-	list_for_each_entry_safe(c, cn, &sdev->dma_dev.channels,
-				 vc.chan.device_node) {
-		list_del(&c->vc.chan.device_node);
+	list_for_each_entry(c, &sdev->dma_dev.channels, vc.chan.device_node)
 		tasklet_kill(&c->vc.task);
-	}
 
 	of_dma_controller_free(pdev->dev.of_node);
 	dma_async_device_unregister(&sdev->dma_dev);

base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0
