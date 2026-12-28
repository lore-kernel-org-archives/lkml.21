Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455228;
	b=B51AT8AjnuRRhjTjOsN3diIEFE9qhGUZru7IBd2NBTe2PE80rY57ebXwl1ANClxO3hzK
	 vJtol1BIe0l/XS2tJyvPh9B7xbpktX2ZFaCPHpfCy9Z6RzvZtRmjypJncMTE738yciFdX
	 z3ok/dArwEH5c0MybaaDYEdzR31VVLHSOsvaaeW88yEINlXJwC39RuMtED452i1OmSEIq
	 jld1yMD7z5vKynC1q5nH0WqOIbYYPN/huS5FD4bCwAdEMSDWJUySHyWV28EZN0cs8ghWq
	 l2t/4GTEGhNBgaJjQBC1qQWiREcM33SLj05Hr3iJ02hUEu2u+AjpbkNHLYZcoZBJQkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cT1LGKPbvtsjtRrChrS+jqz6h7rjPEsT5iRwH0NS+Qo=;
	b=R6lOrVYmsLUs7iO1wDLclkDB3mT/sO//xQBxocv+0mrOPQggxkKyKfxqaHwV+gOVf7FV
	 VOTV5JCc3xoBBaDPC+5lZaaU8ZyFEvD49Kho688T0Eyq6Ed54t8kjQXinYIkQN56GLxoh
	 3//oba/pY+b4kaaaPzXtFhJYUG3YbD9+5+wOhewBi3+UhsKgd/l2FxNdaZPZjjS1KXsW3
	 NoAQsI3+7Ev0pLMU2aXjbGjdI/oM33wQ3Zra3lo3EK1R6EbJUgE60WhSIWoUBDmxoUEdw
	 7COYALZcuZ4bLTkuCHBHESvuRKMzY1V7T5ra8Y17jXsq7mafF6L/JCq2abI9nvmH41A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="Dhtp/Ppy";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47764606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47764606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Dhtp/Ppy
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d387cb0a3so1635861eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798455227; x=1799060027; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cT1LGKPbvtsjtRrChrS+jqz6h7rjPEsT5iRwH0NS+Qo=;
        b=Dhtp/PpywI7SuufsX+Hr87n9UzDPlzPSOj5d4dhxBKVw1DJVXZkQFz/8hmGxvat8jQ
         AZa5927/JkdKHCAVOUZKmvvMRGRvqIHSywsPC6JuW6hvaRpiBKw1EnI9bBtLPcLK/9OL
         LoHZDdrN1p/Rh0V5ubq92p2xCHcV2fMOWcTdQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455227; x=1799060027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cT1LGKPbvtsjtRrChrS+jqz6h7rjPEsT5iRwH0NS+Qo=;
        b=gvFvgwr6DsPVEGlDpwyoiydk4PZHht7p7ZLiWvpfUTUF3fHn86MWihQj0Y2HnDG1So
         jNPU4c0eItn/Vw84mW8iX3KZ6hXT5ugpUbUevvY1uPZqTe5zdQCm776Sb85ShxuEB1S5
         N+JHcZHM9af8IVuEtuvKo0tEjbdGFjsVAW67RxTk46N3Yp+ck32zBJ8gaiKxDoeKUWf2
         rNWFNtWOJ0a4bspcdb9tcnisX0xY0J3bG6g3AUyX/wl/WgDPoFrfIwhxl6W3tkBIuSy9
         SUJxM/oSI32jh3jZPU3Q27XCG5U1ZQgCktMirmeXumzheyek2ZUO7k0qqUbWCTXbcJJ3
         UCow==
X-Forwarded-Encrypted: i=1; AL+hErG5PhcFOfl/FnXflKhDkm802BFjC390ge4grYJsu7mNVfoFN1hKbFozRHKS8XXvlnS5duEAzPDl4nGzr7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uENeg02bSzQCtEvTtIL4ij57Wwh0cKUFhuJYkivfS7iSGd1YWTL
	Nujj89k81rXYYiqkFi4mJvgb0sEuCWJ4ZnQ631F4qpJNUurRGRWw2W3eFp7jhbV8MQ==
X-Gm-Gg: AZFdTZeqzQs0iL57rlW+kgWf08NbeKo1N8QEei1hMpldWZFOG2G+z7xAuxugTM9KNn0
	ny72LF9mz0Wa5pDC96fRHsby2unuxdAByteJgckVjQs1sMVonNqxJl8EabuKNyKOIetP7f2yUMu
	VvfbRGZH3fMk4l9l2xQu+l+8zLgtL2JVTrVN7qdaptWQJaIlGjRFPCPCPn+8QwjSvop+VKFJQY/
	PeNPUYUKo1oq4cQl5wdUcZoEA++LCIh8NCk1XMZR2IsjwihlXBsG0orKLSYk7O0nKHQmxpSc5o5
	wt/tlThcOcxfnm22n0fbCDRiIDBNezVIYRWHNX3cjQeiQdhw627pbT+B2SYGneLrwtmcMOh/Lcx
	A3UDAVnNNaOWevpk8QAgkUx6r8aLtXZeYN114rKv+920YoA7PdGwKFUk8BsrrOYIlKLjAlSRSTn
	SQR1y8g+LWFWHFBW5/gV1bZioN07IeDNZtEqCtjEBVf3ruSc/0xhFyRxJMiI9XgLLOKkq+LxwpI
	jsDQKA8Hn5oHu6N2uZW8OwSoFoKeihUeBOAt9m9pmdh6U8J5pk1bv3jFHUs2FN7b9XmIn07j4/M
	utQ/RbV+N1mirfRHjfA5UqS/v+pWMWNQcZiDjwYt+fiTqmkCTxY8r1Q7HIP8fo87hpYQclRQQRi
	dm3OhsISv3DBmcMUHykRzN1d9AsbYdTnl5Ul/wcTx
X-Received: by 2002:a05:7301:1484:b0:38a:4653:4fd5 with SMTP id 5a478bee46e88-38b27ad3efamr33441214eec.14.1798455227299;
        Mon, 28 Dec 2026 02:53:47 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm21674342eec.17.2026.12.28.02.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:53:46 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Mon, 28 Dec 2026 18:53:18 +0800
Subject: [PATCH 1/2] PCI: mediatek-gen3: Use raw_spin_lock_irqsave() in IRQ
 save/restore
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-1-d3adc44b5934@chromium.org>
References: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
In-Reply-To: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Jianjun Wang <jianjun.wang@mediatek.com>, linux-pci@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0

pcie->irq_lock is acquired in interrupt context by the MSI and INTx
irq_chip callbacks, so mtk_pcie_irq_save() and mtk_pcie_irq_restore()
can't use plain raw_spin_lock() with local IRQs enabled.

Use raw_spin_lock_irqsave() and raw_spin_unlock_irqrestore() instead.

Fixes: d537dc125f07 ("PCI: mediatek-gen3: Add system PM support")
Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/pci/controller/pcie-mediatek-gen3.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index 970efdcf1cb1..6c1e124e72a4 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -1303,9 +1303,10 @@ static void mtk_pcie_shutdown(struct platform_device *pdev)
 
 static void mtk_pcie_irq_save(struct mtk_gen3_pcie *pcie)
 {
+	unsigned long flags;
 	int i;
 
-	raw_spin_lock(&pcie->irq_lock);
+	raw_spin_lock_irqsave(&pcie->irq_lock, flags);
 
 	pcie->saved_irq_state = readl_relaxed(pcie->base + PCIE_INT_ENABLE_REG);
 
@@ -1316,14 +1317,15 @@ static void mtk_pcie_irq_save(struct mtk_gen3_pcie *pcie)
 					   PCIE_MSI_SET_ENABLE_OFFSET);
 	}
 
-	raw_spin_unlock(&pcie->irq_lock);
+	raw_spin_unlock_irqrestore(&pcie->irq_lock, flags);
 }
 
 static void mtk_pcie_irq_restore(struct mtk_gen3_pcie *pcie)
 {
+	unsigned long flags;
 	int i;
 
-	raw_spin_lock(&pcie->irq_lock);
+	raw_spin_lock_irqsave(&pcie->irq_lock, flags);
 
 	writel_relaxed(pcie->saved_irq_state, pcie->base + PCIE_INT_ENABLE_REG);
 
@@ -1334,7 +1336,7 @@ static void mtk_pcie_irq_restore(struct mtk_gen3_pcie *pcie)
 			       msi_set->base + PCIE_MSI_SET_ENABLE_OFFSET);
 	}
 
-	raw_spin_unlock(&pcie->irq_lock);
+	raw_spin_unlock_irqrestore(&pcie->irq_lock, flags);
 }
 
 static int mtk_pcie_turn_off_link(struct mtk_gen3_pcie *pcie)

-- 
2.98.0.rc2.307.g244b56dba8-goog

