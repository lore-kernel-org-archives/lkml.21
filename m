Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834146;
	b=SOY1POPlnyI1+ZYwDQKAWjM17haRhlHJ841TFIzEY4lcqrV1dqJiIQL+jwewQVpxGBJh
	 Mf6HDlKIDAS8lzGFV86cvVL5ASviKJ2le+R2PaniiGLGeJFRTT2bpWsu1Aay0wsxV4XPE
	 lEy80Kn3Iy5hD6ry7dirsp+egAdBsoP0zzltCozwsgfe3/lC+nMloRznt7XIjbz1YOOpj
	 P5KI1b9YD9vwnqqT5LYubgPPolFuPFmy4kC4YAYQcmUncSUK88mN/RaByTq/9ezIWT0IF
	 AkwZABx186noka1UgeSpaOcsETZrlIMrCEw7quAgcSJkmkKWOEf7DZo4tnsSuZIdqeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rx6f1nEJiQi/GCeyp/c3iTuefKOQJPk5y/V9NVINJ4A=;
	b=01e0ZgKJH158A3PWb8/Yn7Wz5Wr6ROc49A3az2ux5vd9MCeMpUTUoON1CIjyo2BOboZI
	 9QWnzQu52yRf5yKErOlg+exE9hcs+hacff/fxYlNBbt/xHq2PtbfyF49tQ00SL89SINZw
	 RP6eXjxQMukAZY2Gua1ywrF/R4deDE8cgjRI11Z+Tsh35H4meVlrzQBLJTz8DaXvkad0G
	 Fqt53aJyN+ZX6sde7iIDYiGk87oHHGj6E8UQOuRlH4kdhgmbhIgRuMPvciyTf+5U1jLUp
	 HqEcItDWVwCY8erm8jwP6XPwRLi3Pln01UwVgOXHruHbWramMAqdlrNuVA5rYIZX5BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvHq3adm;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172B8606A680
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172B8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvHq3adm
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so33491045e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834144; x=1798438944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rx6f1nEJiQi/GCeyp/c3iTuefKOQJPk5y/V9NVINJ4A=;
        b=bvHq3adm1wKcentLctUTmabun3voCLGbWmzbPyGxTaHV/OuUiK8uPentV3xhHJCts5
         XjNlhV8rzroPT0lmqzxf4TBcWecgsG77BYlp2tdwvMgMdOQm55g+Qg1jWaowdJIboFGB
         IzvvDMQYyrO1E01bBYIOhwLtPkwqkgfQuC6KuWXjdi7DtVICSiHpVVTiEUy7nEydWSei
         RCU2P1rziWzGjCLx5TAZ9a4F7maAiKKB6PNz1tEKekM0o4EwWvxVsTx+TiDcw78Kfiwf
         Cp1XjKgrlhwC4xmZcMuhCc2jz+nY0+w4BwPbjhT/2fxFNaJI13qaZvL/wvx0nAv6wIVC
         5IkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834144; x=1798438944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rx6f1nEJiQi/GCeyp/c3iTuefKOQJPk5y/V9NVINJ4A=;
        b=IIr7YhyZqwUHyzUa6RAA2zrqqNJHp2hY9FmfHANhUcb9ca5b91e9Q6tmehcXI3pgJp
         z3i3H3poX4RelhO2cWO41dVqNezOPMRbfRHPx3pQ0ABcDydMCC/Mo8sKMA+z0+Sendk/
         JtKXSH5hJ0gmgxepRH2i1P3qpZ3tJ+/VF6xoh5pl/IRe2gi07eBVspyQNQ2PL1QcvoW1
         aFDv2GhL+O2HOP6c8gPhcivf9M/YoMT6b6UNIP73eHPNlJIezicAER2ohjdGTx8wniTl
         ic5g5UOrxmBj37352kBWF+teEDRs9xDgvQhXc2HbvXGbwsRIHd4mnsQMN+CT9FPU/Eg7
         NSbw==
X-Forwarded-Encrypted: i=1; AL+hErEEsTlpys2SHksOWKewuaecp82mf52T+jSZR76ZgyzCaBjZMjMZ8lDydpx5DfMQtxhaXEmlPmEdkuEuBqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfm/LzHYBmURvudj5hd2o2WbiT9FEDPcOPZm1MnlTGahd1w5EI
	Ue+4UCwQJ9RL6vNFTiwHl1Z5kPSXYAZk45EVg2Ekt1v6fkAsHD3Fm8Zr
X-Gm-Gg: AZFdTZc0sH0aNZJ7cb6MbpA7p8dlP9CO1tOhXXCCuf0+ynX2DPeBXgHBl0RbcpBFCdK
	hEd165W4E6rQ5uQX8XABZP1tbgV05tiEDAHsHvD0b8wzp+Pg3loLEz3HtH7QSB9MDETsX0OxVh9
	onC+caAFbOeVvcH70fpKLlSpfKtKlO9k331f4OFFCDd0D7WPf+Hvaq+4WqO1OLlwFIAbtZMJK3B
	DSE24MvUC7KbdMPb0VY2JIlgFBfX3HZZ+l528vjLGxCf3rioyzu5VIyFXstzXIEpI6Q/htNTd15
	0u9JN3U3uzp5ad23kN6fbh5UiA2Y8c6REgJF4BPrMPNRz+Wy1gHRkCNcHK0aMsVLi+DCF3ZFpo8
	+Vg/D/RIU8mZBVwfY3boUIm8P1qBZW4IybYn4lUrAnWfQS62ByQPZs7vWTtNoLYQJPuulPWjJ8h
	eaNkAOQ1PpGXq2PAXPt43r9v68zGj/2vGbbyXLxIFq+qv0JoAg31G9/3fTtyjiWdfyB7eKOPFte
	/bmAsTn0YJoWGraTEAjYTFEMIAU8xc4O5zQOFNepB9Ut+3VNWwhqXS7q/lZ6cm3wprco4fanVK0
	PUIreBgLPz3VufXs3P2GD4vphvZBFIi105L1JwNHq/610E5kwJjeUElyjG0WuqVXdAOb284QjCa
	IwBcua/tGaXY0foIiPk6nCND0nD/JO/ASRy5FASbgi6S7SK1mBdScFf+roOpgtnhQV2f8PxvrPQ
	XSe5ykQCM=
X-Received: by 2002:a05:600c:3111:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bdb25528famr103543885e9.12.1797834144324;
        Sun, 20 Dec 2026 22:22:24 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm178584335e9.9.2026.12.20.22.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:22:24 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH v2 2/3] nvme-pci: free the host memory buffer on hibernation
Date: Mon, 21 Dec 2026 06:22:02 +0000
Message-ID: <20261221062203.33513-3-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
References: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

The host memory buffer stays allocated over freeze and poweroff, so its
descriptors and contents are saved in the hibernation image. After
restore, nvme_setup_host_mem() finds the buffer and enables it with
NVME_HOST_MEM_RETURN, which tells the controller that the contents are
unchanged. They are not: the pages hold what they held at snapshot
time, while the controller kept using the buffer to write the image
and then used the boot kernel's buffer.

Free the buffer in nvme_simple_suspend() once the controller is
disabled, as nvme_remove() does. A new one is allocated on thaw and
restore and enabled without Memory Return.

Fixes: 87ad72a59a38 ("nvme-pci: implement host memory buffer support")
Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    v2, after the Sashiko review:
    - free the buffer after the controller is disabled and without a Set
      Features command: no race with a running reset, no command on a
      quiesced admin queue, no stale buffer left if the command fails
    - Fixes tag
    
    Found by reading the code. I have not reproduced a failure caused by
    the stale buffer, and there is no A/B test.
    
    Tested as a 7.3.9 backport on a Surface Pro 11 (WD SN740, DRAM-less,
    64 MiB HMB, IOMMU, one segment): 29 hibernate + restore cycles, a new
    buffer after every restore, no nvme errors, SMART media_errors 0.
    Not tested without an IOMMU (multi-chunk allocation).
    Compile tested only on linux-next.

 drivers/nvme/host/pci.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 353e1acd95d2..3fb4fe7a59db 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4303,8 +4303,23 @@ static int nvme_suspend(struct device *dev)
 static int nvme_simple_suspend(struct device *dev)
 {
 	struct nvme_dev *ndev = pci_get_drvdata(to_pci_dev(dev));
+	int ret;
+
+	ret = nvme_disable_prepare_reset(ndev, true);
+	if (ret)
+		return ret;
 
-	return nvme_disable_prepare_reset(ndev, true);
+	/*
+	 * Free the host memory buffer, which the disabled controller no
+	 * longer uses. Otherwise it is saved in the hibernation image and
+	 * nvme_setup_host_mem() re-enables it after restore with
+	 * NVME_HOST_MEM_RETURN, although its contents are those of snapshot
+	 * time and the controller has used it, and the boot kernel's buffer,
+	 * since then.
+	 */
+	nvme_free_host_mem(ndev);
+	ndev->hmb = false;
+	return 0;
 }
 
 static int nvme_simple_resume(struct device *dev)
-- 
2.43.0

