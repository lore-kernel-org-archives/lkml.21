Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060684;
	b=n4MA1iY1fP6BhpAgvdyPPFzD9uQJBq9p86DDewzIalIpMgakeoX75Ur2XTIhrrY//qzH
	 IipwjBZ95dvuSz5OkEqcl65+JBe6kYy8lczskbq374M24YyOen/VvLUVKFnP2ifOr17hG
	 r9Aojjt/Pgo0tIq6Dbm6D5YT7XvuPkCqaQOlAvts5COLgiA7gqcwDrmtNHF+1De0e8arL
	 wpKinM2K/yQGbUVccea7HdRKJEaZCoSUOmALFHzPypnmfTzo0ZeY/wAlLvUrS0+B5M220
	 MCH8tgTw9NFW8NddVjTrpUaA3SugxkyMbo01uObClRNhFYR9//hoPhShJ55A6o9PnHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cn0Po/JA9jZ5/7t6FdDygQMX86yFvqu8fZhItQQpV3M=;
	b=QBM3C6Gv4vyZtJTdPk+JtKfgXortmGfzQhepRviWXdydBcwEpTSrpJUdY/KWK6NNt3al
	 lm7JrioNujES3Tjs0S2kIfcWQ55KhlOwYLQrBGDj6lIRcZTnXH5ksZjxYxanbhNGtB7Tn
	 7ZzxqOC6D2uCHySQMkA0wyNXXhOmtHlbxTpgJe2pkqoOQKG1NT/4xp6h2teJPF+RnfcTC
	 0h2aEup5YzwolvN0DOk/taBcfl6PgdiF52mahipXuweYK378Ru0pRf661jAmIYRmEXbUj
	 GV8GlGV3Jcw5PjPnNrL4/dZmfIm25zHo0tY8oEqPDC2YSCSv+fHCnW5rhUUf/iLY+0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWA8x6Ym;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB35606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB35606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWA8x6Ym
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf36e63so2490091eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797060684; x=1797665484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cn0Po/JA9jZ5/7t6FdDygQMX86yFvqu8fZhItQQpV3M=;
        b=TWA8x6YmzBahqyvaoniBUiIG60aHM14Zrkrbgbj1qm+1vWJRjshYS5gUM1H/vb9p0W
         vKY6OYO71QjCX9arYzcI70fOXqoGNoj6PTsnrvwnAvK9qnz/GWAR1wWzka9HL3xFxJmC
         uV6chWjDkv8HXfArTP69dj9BtrLqTOq85Zv5CFvK19IvIQxqW2YSZbAjMUHcllqPqAdn
         3wlLLP3ZepfLquCi3fGjnINMuhwFkv8pPEVENAYXYOn3PZUE6sDIDU6jsxhvPbG1ObRL
         rM+ATFAAi55+AzMMIybOK1I9orDHyKKo/836mmF/sFiPzAzzFZMLn9YN7oR2KSmOhei6
         9axQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797060684; x=1797665484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cn0Po/JA9jZ5/7t6FdDygQMX86yFvqu8fZhItQQpV3M=;
        b=M2nx0Q8xrMZKqP1v7gmpTfG2YFp7odi4yBViczKYT6WWfmy4CKXChBKhlj3V5Baw64
         cnrBbRheTyKcNz41YPDWWbHGyR4nBFn+g0er1lXK/o2oEyBn8jZgxbqI0IAY0Dd9OLbL
         qYLUuaC6VUM3tzVD8Rsvf2+Jb4NQeXsBISxALskgC8nuVVkPHyr2gTAhOA3LfEcLS4vm
         kEm8GWs/+qdZbvOcXsYnExUxW4ynIt/vyWIoRjl9q8KZ49G3zjnD5ipE+s5cQPUjxE1c
         c/ohAvGbMY2XTx5SbJlEwGKXfxpqt7f9aXYBMF0m1NqZxb/eWNXxWtxaxlwoTTJ5utEt
         K7Lg==
X-Forwarded-Encrypted: i=1; AL+hErG7WrRExhqG9lIHwv5jq44NPKAb+OygDFMbfxe+umdk4oKlcCZ9NOKWopytB4/uALZkJp19izCzb2wL45s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJNhQbI+0y/Pd3OSAMVkoFkE1GqLMJo7SqHW+a/LH8EF3SiBzS
	Km6DwDU2RgUBqLQ9qxPNJby0JITkmZHdFd0z+fxouP+9iFfUJKqWv+k+
X-Gm-Gg: AZFdTZeMpCUnLYsfmcZGvsF5hUeyntqD2xuTPe2StC7Bt28P3W+TlGzvJI3A1ffAgPh
	91AOSMr06iOjzpSX865BwWq3MpcpnmuGFOrI3msE9n1IAZ0c/NHtw9WPiNaFUtS52sybmHYmu70
	Cmi/Rs5DTrdJIhBb+j2A9kVnLFLFR59C5eHrPget1iqs5WhN6BO53Ku1v08c+/I6XDXMLgpF7At
	eU8GgOOMQSdpYArfOpyH9wB88DgMrZspqaVr0/xsk82NGKvrMHDXxa4RvaaS3Emk/9/yE6r1s25
	pNmSFqwLu+ZPQY01ogc3jRTtNmbWLxk/7iE79yQTs1eNRi2jNHoRUbDei23oNDsSeFZJsE4H0nT
	bMpwQfseB+u0a/pNGX5eHqpZkl1UJ9tinl6nEqf6hsA7EmTU+gc9soJtQc6Cluyd4hXcngtThP3
	tl3uu529XYwFqrJH9EBbycYpeUIBItk6rJ9HDkxB9VkPNq8aDImYjvBTegqw+hGHyLqrf23AnbT
	hqDfXflqVvx8t9AGkJM5twO3dLIIvWbMa7BG0JhLT1Wyo4caPYphfxr/V/LqRLCJQnOFvTRXzOj
	oUXxgBi5L5UzxBqW7nPpJ9F1rwLvtdtwGiYlVW3zDY9xTj+InWxTMsEL
X-Received: by 2002:a05:7300:6da4:b0:36e:800a:71fe with SMTP id 5a478bee46e88-389fc805314mr194156eec.1.1797060683505;
        Fri, 11 Dec 2026 23:31:23 -0800 (PST)
Received: from archlinux.tail748631.ts.net ([182.48.213.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm7774401eec.14.2026.12.11.23.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:31:23 -0800 (PST)
From: Gururaj Naik <gururajnaik166@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Basavaraj Natikar <bnatikar@amd.com>
Cc: Basavaraj Natikar <basavaraj.natikar@amd.com>,
	Sandeep Singh <Sandeep.singh@amd.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] HID: amd_sfh: Restrict DMA to 32 bits
Date: Sat, 12 Dec 2026 13:01:08 +0530
Message-ID: <20261212073109.16992-2-gururajnaik166@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212073109.16992-1-gururajnaik166@gmail.com>
References: <20261212073109.16992-1-gururajnaik166@gmail.com>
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

Commit c45d2b54cc73 ("HID: amd_sfh: Use dma_set_mask_and_coherent()")
switched from dma_set_mask() to dma_set_mask_and_coherent() with a
64-bit mask, allowing dmam_alloc_coherent() to allocate sensor DMA
buffers above 4 GiB. Previously, the driver left the coherent DMA mask
at its 32-bit default.

On platforms where the SFH PCI function operates in an identity
(passthrough) IOMMU domain (for example when sharing an IOMMU group with
amdgpu, as on the Dell Inspiron 7405 2n1 with Ryzen 7 4700U and PCI ID
1022:15e4) or without an IOMMU, dmam_alloc_coherent() can return physical
addresses above 4 GiB (e.g. 0x110ff9000). MP2 fails to address buffers
above 4 GiB correctly and corrupts memory, triggering MCE hardware
memory corruption faults and bad swap entry panics.

Even in a translated IOMMU domain, a 64-bit mask can still allow IOVA
allocations above 4 GiB (for example with iommu.forcedac). Since the
sensor DMA buffers are small and gain nothing from >4 GiB addressing,
restrict DMA unconditionally to DMA_BIT_MASK(32).

Fixes: c45d2b54cc73 ("HID: amd_sfh: Use dma_set_mask_and_coherent()")
Cc: stable@vger.kernel.org
Signed-off-by: Gururaj Naik <gururajnaik166@gmail.com>
---
 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
index a0a7cfa..25a5210 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
@@ -484,7 +484,7 @@ static int amd_mp2_pci_probe(struct pci_dev *pdev, const struct pci_device_id *i
 
 	privdata->mmio = pcim_iomap_table(pdev)[2];
 	pci_set_master(pdev);
-	rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
+	rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
 	if (rc) {
 		dev_err(&pdev->dev, "failed to set DMA mask\n");
 		return rc;
-- 
2.56.0

