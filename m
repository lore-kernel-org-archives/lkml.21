Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434358;
	b=S7DU/tijc2WDBdPm8SPq0psPBxL9GSoE7IL+wheTMsBbAlar2boKRJfXfxpTv5stEhOW
	 gAcJLjMmkLcs5khGQKgf6+iHrq60uv7iD03Dmvyu9V/E+j2tT843gj5igN4709X89fQFc
	 MjUQPrpqsHATzX9zQoC1mgS4l3BTXuSJKPvRJufkptWJZ3uJyr5qvudF7+sxDCDcl64Ll
	 xRzno0Cu88TQotY6+aZMVju/RWZBN3io17qi8+iTyX+iGdCAZh/mA9mMVYcG6UZcde9q8
	 +N4P4VjKxZAdNI2Kwac3uBWXCHM+iQ4HnhhOtM1AaIOX0yJJsabjgj0Ri1h2SYUAsiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kNwRzKu6HPMDAmaU/qv4zT+BETZdqZA380WCfZyypec=;
	b=FYyXrqd9fyE44N9wcMaabZR6mYK+bc1X0RWL22HQD37v7Y40KkkdxzF7RJLmiq+FvA8M
	 JRoBKku5Q9Ru5jRjjrQH7+b+IGrFO/YR3/7Vth0t70HAT/Gr9bjAkihHmk583xqzeE1Td
	 4pMqs6+osToMeFI452S+MnmunlCrnHtQJDbac4KoL/EjDD4698NcXgoofRC77DhYDV7IJ
	 wWOtYfn3n+1MmxujfslxQ6Axnj/7KHOGfro2L/k8NrSHtgLDRIe0NE9NY9fbRL2aM397o
	 omxNOioZCViPxfqxfFnXprEZk6T0A1wTEYDx+9GMMaiuMwhvc6k0k9gNItPlsLyxMSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QaqRsvcN;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83AEA606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83AEA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QaqRsvcN
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55ade1de0b4so20220961cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797434357; x=1798039157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kNwRzKu6HPMDAmaU/qv4zT+BETZdqZA380WCfZyypec=;
        b=QaqRsvcNyyoJifBxe5CZB0e9EVNesXSiGWTxnkEB7tsJ1rnyu0GuV/Qo3NP+pKxZS0
         fz+XFM8hIT/6NdheXQjLGQHTJLc+XCExr3RlcLEsHKI6dvq10oNRg4eNQlBcMFG5qrUV
         So4T2VZynslNI/JkI9AJHhzSNteBEMOaL2z9IMKXQjr95acivxMW43pjsEn294fYpMy6
         6EGtKYPOiYZ1M2MApmpBKDTNsAbVijf/1iv1cr+AaboHGl5Ftcr2mu38/8Cgd6OA95/D
         D095zYArVb1LBiN8Wb4DDE1hlOiW2FiXYT/eHhYqj36quqrkLjuna+IKMv3bTlQvW/+d
         CHYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434357; x=1798039157;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kNwRzKu6HPMDAmaU/qv4zT+BETZdqZA380WCfZyypec=;
        b=qCzHsBbR89NIu69iWDEDf7hAslaHTNcmLrMeeShf33U5h17FV5KqrsztWjdcdZr+Yk
         OWR9kGyj16kxoSFlqBsY8L/bR+bdfwFTXXetCeS5P45+9DDcNP42MSXFGK/VcBT+gQgt
         388dNsMTK4SMWBqtC2t58AVJ/g+Ul8lwDCLGuk93BnbVHzh0wHxymCLl7Y3y1tGwG6vX
         zMuLALLxBg5fxnhEfDNw+7pIowSJ/0sbQv2JZeacCAOtH8YZzaRt3cAPB3WarrSqgSbw
         V+oPKHNa6iqr0JizwA2A26aNCjNJMYo8S/qJwnRYnp2qkXqSqgGoREy/hZYxa0wzeYZN
         WZAw==
X-Forwarded-Encrypted: i=1; AL+hErHlZ841Eer/4742K7dL+wQ4c/dYtp3c9n3AOj97ax7BjzF/pkXv5KLKsMiMZK14xcqJ/LprmHyLpZtsheY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7HiFS5JR8+sWYm+bFtE/tLEcJDYQPPNXlFrm9RN5eyE2ruaxw
	kfj+8u8IlMEUwgIazDGOS3s3v2ZQ90vnbjYDfiPPUaKhHEsilYCS5qtqU0oyh3dBHsc=
X-Gm-Gg: AZFdTZdhA8NMs5TKuuqPdHsZmPRK4NkJBEoRcoJyzSonxBMqXMwLetujQqm+2kZ732c
	wPPTYlumuXbLpG5nP/Igc2xTqQ2ff633egpPWDGlFzfWO7//lB+vmBpGGwt/yuvBA/g/8kHA+aW
	Up5SzYIDbitg1Z+ckOjxESmblgKqhQP0CF9nQCMwVx7ruwxKldi9yHoKji/AQW4qb01RPPKPhfj
	hAf1BKFrMVqgMJYGiW1TqmLu0KT6AZpyK9dvaQ++NWQi2DQ6xFVsZX6cF9X0mzKtrit3cLmAj5S
	YKdNCyaPhMkPFoxWyz7mNDFI9CgjnTvum8Q9ml7bt4QiqEATjh8GSACNoa2B5xACMm5OKUMwu/f
	v8qdAYzIbT0+/UBr34T6NrKXBQqO39mqQUI4py5aF2iIpxsDcn/oe4M9OA9FMVqUWpAs0cO4hDC
	SGM9BQKxQedfX0V/awF8PWQpPCaZCh5puHvoSe3Y1ly8us7YQ/CSEsk768RlL6aV/Lab0Lg9Y/m
	engmyYoBdv1eUUCGHyRxPEc2lZ/Mugt64eeeDxKr3uOsgag4weaVRkvCU71RpG+y/XwlHWH0Gvd
	gx/9geUUsOJLGhrYgBi3CXCfCUTM8IB6suhart6rSDH/TeW7eznxKeakoEHUMaPbU3oMXD+CU7v
	5kVbbHLNa0Eowj6SADcNkDw==
X-Received: by 2002:a05:622a:8d15:b0:560:3c3e:3453 with SMTP id d75a77b69052e-5603de3ea93mr44789581cf.72.1797434357420;
        Wed, 16 Dec 2026 07:19:17 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:5c5f:7c42:4d6:82a7])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm21626131cf.2.2026.12.16.07.19.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:19:17 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: pci-epf: complete commands on the SQ's bound CQ
Date: Wed, 16 Dec 2026 10:19:16 -0500
Message-ID: <20261216151916.84147-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

The endpoint records which CQ an SQ is bound to but uses the SQ ID to
select the CQ when allocating an IOD. If SQ 2 is bound to CQ 1, the IOD
ends up on CQ 2 instead of CQ 1. Use the CQ bound to the SQ when
allocating the IOD.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 94ee8708c91f ("nvmet: support completion queue sharing")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested only with pci-epf.c compiled into a userspace test on mainline
368c8aaaef5e; no PCI endpoint hardware.

A reproducer is available on request.

 drivers/nvme/target/pci-epf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 4199fead04ff..d9f502c00e95 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -664,7 +664,8 @@ nvmet_pci_epf_alloc_iod(struct nvmet_pci_epf_queue *sq)
 	iod->req.port = ctrl->port;
 	iod->ctrl = ctrl;
 	iod->sq = sq;
-	iod->cq = &ctrl->cq[sq->qid];
+	iod->cq = container_of(sq->nvme_sq.cq, struct nvmet_pci_epf_queue,
+			       nvme_cq);
 	INIT_LIST_HEAD(&iod->link);
 	iod->dma_dir = DMA_NONE;
 	INIT_WORK(&iod->work, nvmet_pci_epf_exec_iod_work);
