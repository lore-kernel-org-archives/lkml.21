Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797886553;
	b=eQ3DxAhxMozFQ9QsGxAtuxwIN9S4WwmbRXi4knetKU2puyIKakNmZB+pfGvExonKUuWY
	 AW3TopoKVQJlkeR8xzOR4luexQL+3Bs5eug4i2NDNYaxZt0pPlfzEgRmWXYt0NqITaP3j
	 J8shzm2gjlrSrPIu1386oNbu06Dio1Jfwu3uW8mGb5C9gtxtRnN+/cHWiBUDH+bpRBIdw
	 P5Sn/g31CRdN23fwTmDb9o5M+HY76INzdODrzVKmlYICm3vPmd8OaLvoxigibIs1/Ug1Y
	 5Cju9uuWbqfqze0Rxz08dkV5Cu34jw0J6uUYZBpaZYC7qwppxbe9wo2HzNdem2lY16A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=IJzvzL8Z8QoGMINh0xXWksxGT7IJJYCHcr7/itWiz30=;
	b=bRHUifakLSX27JZ6e6TiwfIYFXUFLlhk+y52dtsHm/V/Sk5tWfoWtX83EJTX9z2opK4P
	 exTdwDp+GcEBSQn13AYtXpCo0fAoaL/NBAlOezPak0jkeTm/HxjjG8zGAdBKHuulmIM5y
	 uer+1BVIvJh3jZD7lNHHP84gEIyzFu/NjrAEgrnfxzYZX/1jD15Ri0YGzDYawPQRtaagj
	 PtJ+awQ1r1h9ShAQpDD6NOaEos+0HXRxkfN8JKYJzdoR/zfA1BOTMqmKMLLAY7X7daZ6V
	 KkKP2sF+MlylGqI8QaY6ppxmnhLQ3XGncIOTxhQtrtK8ElSLL+uwnuIc+YUxzarHlTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MA9Rb/Di";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB07606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB07606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MA9Rb/Di
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-680b0717916so246597d50.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:55:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797886552; cv=none;
        d=google.com; s=arc-20260327;
        b=CAVcyQnqvkv0WP8ZuLp8IMI5Vh4kMGnAKutU65z3mG62e0DSdlLF3X2e5+b4OTFYJ0
         ur2x/3/PzwnZobbxbShdGL3g9ykiyEmbRXrrR2EQv4M0fy6Mi8t8utT0z8oIdTTmDF4R
         YrAaiZyuEcc306DM6D4gvZxtUkfR62cUPrz16rUHfXHhb4o4jt1xadLZGMMSxpqtmqcG
         W8Xohb/Zb9Fr+0uqosTI0PdIk3JGubpsiKvjptB05cMhdxK3IAKw2yMFg7+JZg97Hqi7
         Tk9nXWxHP4pbKEyf8xZiAPXQegKEsEUJ1w7Lp3XpqVDLZo/ebX3c55iKOKYrZJJVCYhr
         BYKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=IJzvzL8Z8QoGMINh0xXWksxGT7IJJYCHcr7/itWiz30=;
        fh=4ORyX0dTpyRP+O4RYjNjfD7WcMm60JMrqws9dSxXb1Y=;
        b=l6hWPgH+zJy9LyNkuTpjUem5O7BxCUz0wW16SC2sxcxYtpjB6zdSxBjs59RllR61Oc
         4Lk2tp7kPUAFQLpJJLJUAFeVODy05ROgfGeZVdXsNZ1halFmThO0e/oHLnnBWG8SE/5r
         NVjJkBgpnA/TPmp/5ykkVwBfRWcTve/g/clIcDt6JzOeTQcFrHs93pmhwJV6sYClpxVr
         Nv/f/Siv/troYrxJp7RvxyjZ07vX0mjhQUNq9SDEa+9nbU7A/rzmHRcXp92BY5U2UQxl
         JVek9QgXI3Pfb7v3E24aqSgnMKz0CD9gInYVUYWNeTIzEGDgWf1ZHwrKjjJXhRTBhqTJ
         uBqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797886552; x=1798491352; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJzvzL8Z8QoGMINh0xXWksxGT7IJJYCHcr7/itWiz30=;
        b=MA9Rb/DiHwM0Po9nAIWRvJbRBANG2+sxzPIZoUlsWXL4sgMYBSzbgPC/eKdR5CzHRc
         Q57ShZ+aU7wpvVAAqyHcTrM7eynJxcX3bp7RjosrKxAHRQdsuqA22hsFfP/QBsE+l0RD
         YUbfWH9YaQj8J4FC+JCUGCFfhSqxDxISmtBVwtAGjRtO32LuipfVx8eErttMi3zVVA9Q
         46Jl61Haxsl5TAz4LUXseH1QqQZ1CTiJWQn3AbFM2gh47IJxibS660RCnF7abUhOglQ7
         lOOXxhPvpn47nvwx8zmjYi/AFcnUG9J+VN7JIvEsAWDv+38SunVjRI0bfHbTCxdNyNMf
         N6lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797886552; x=1798491352;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IJzvzL8Z8QoGMINh0xXWksxGT7IJJYCHcr7/itWiz30=;
        b=Q/WkAnIRycSIo3CNfGyr3PntvU3UXq68pZXPm4zNcLydnE7oSulukxay7R4XB/aen1
         lXhF3lBZp4/+DTd1MG+RCcpMLc6/5P4vj6q08yZlvGFFhOTUHEbGtwu1QQd5LO5Lreb8
         XnLe5xImy0pEeENhDkHspgLSkuIq//N/wOYp8SeDg2BDVSJKbqITnCRl3T4j/5sGKEYD
         wkXBpW/GrfSuuvrwGAFkdYexvvHjCtHtAMxLNs6rI5TrSH/63qRUR47he33Gk3EAJMBW
         G5NDSJtU1CwfTKGChuWogKUZ7GI9fq9DQx2DoRLCjf+lu8KKBx2P216EbEv9yJUXj0zO
         HTlA==
X-Forwarded-Encrypted: i=1; AL+hErHqkQDnPd3cgXVrGdZWebm0ensTWfJrVcUpDeERVGAJqUgzxmyfHr1L7ZQ02Hn8lBpha2WpTpXap7NSpPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHucLF8CxaPCF4YThIs3uWl+9rC3W/yc2kZis2vOfvW831v6Du9
	h2a4Lvi5Y8R6slgQjzjXFjXBlPtlCqggoReH91Z4Ub92FYnwjKPyynTTp96m82RC8+vLThGfhoU
	/TyfW/MM8ozQkZCkilkDlqcYdMk4m+YfFTCuRamM=
X-Gm-Gg: AZFdTZfHu5jC9eS6Y3m8UM2iW0cDH4H8ywMEN1dlEnlJS9hzwldKBU3edKm4RHPijRy
	BNXLtE/o+bmy9Kaid3Q/GP0qn86+LA8UeU6jmZFgHJ8CFDsegbF9IUfGjxVBfguk3UaRZ3nXC6Q
	vzA6MulwIa5A4+FvOyYpS9629k0r24Wn9u1wWr+xosaxEtyuP55WsDjr/XEocHlcyx3P+8/3Q8E
	GQZikk3gXtx8UKbH1FBZ+OAPvO5oM54EuZV5m4QEg9sUp+l//BR1sCO2lME4jSyTog+Ow+55gVJ
	s3egZr0MIqVZVB/YxzatrIJpxF9x/0W2H3GpX2QWqSr38q3nfHmdIYZy4ezAgKuh5lA7vvgD3wX
	g5UmPdesg44/5bcjLF0MfLp1SbJnljKxbgSNmOTwORsVPmEwStIRyceU0
X-Received: by 2002:a53:d013:0:b0:67c:11e0:564d with SMTP id
 956f58d0204a3-681da665b83mr1772893d50.14.1797886552135; Mon, 21 Dec 2026
 12:55:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Mon, 21 Dec 2026 17:56:59 -0300
X-Gm-Features: Aa3M54piC3vdwzVk8qNIcNaPecoIw4Rk9-YaYxZIql7MSG4A063mAUqP0JtxmGs
Message-ID: <CADy8qZi_9=oL2Su_dpmWan-=sYz137OhzS3XbWBhPRRRUdscGA@mail.gmail.com>
Subject: [PATCH v3] dmaengine: switchtec_dma: check ioremap() return value
To: Kelvin Cao <kelvin.cao@microchip.com>, Logan Gunthorpe <logang@deltatee.com>, 
	Vinod Koul <vkoul@kernel.org>
Cc: Markus Elfring <Markus.Elfring@web.de>, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

ioremap() can fail and return NULL. Accessing the device registers
without checking its return value may cause a kernel fault.

Return -ENOMEM on mapping failure and reuse the existing memory
cleanup path without attempting to unmap an invalid address.

Fixes: 30eba9df76ad ("dmaengine: switchtec-dma: Implement hardware
initialization and cleanup")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v3:
- Reuse the existing kfree() path, as suggested by Markus Elfring.
- Drop the reference leak fix because it was submitted by Wentao Liang.
- Update the Fixes tag to identify the register access introduction.
- Acknowledge the earlier Sashiko report of the missing mapping check.

Compile-tested on x86-64, Linux v7.4-rc4.
No runtime testing on Switchtec hardware.

 drivers/dma/switchtec_dma.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/switchtec_dma.c b/drivers/dma/switchtec_dma.c
index a386c3a28..8a4715fa8 100644
--- a/drivers/dma/switchtec_dma.c
+++ b/drivers/dma/switchtec_dma.c
@@ -1263,6 +1263,11 @@ static int switchtec_dma_create(struct pci_dev *pdev)
        swdma_dev->bar = ioremap(pci_resource_start(pdev, 0),
                                 pci_resource_len(pdev, 0));

+       if (!swdma_dev->bar) {
+               rc = -ENOMEM;
+               goto err_free;
+       }
+
        RCU_INIT_POINTER(swdma_dev->pdev, pdev);

        nr_vecs = pci_msix_vec_count(pdev);
@@ -1339,6 +1344,7 @@ static int switchtec_dma_create(struct pci_dev *pdev)
                pci_free_irq(pdev, swdma_dev->chan_status_irq, swdma_dev);

        iounmap(swdma_dev->bar);
+err_free:
        kfree(swdma_dev);
        return rc;
 }
--
2.43.0
