Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363208;
	b=154qEGCM5nGIjvjinHvX1WEb4/07UDz/1fddcg6pZCbJqkMzW76hgEbphjXIRLoe9D3s
	 HN/AjQ/GpjTcVKMjIJ0KnDbp9V/M+Nk7IZojNjCqjqQPeztjH5oSN6Cxur/FYFHSXxN0r
	 OaaUTNbs7xJo5ffxe6aWVngjzv8fZ6B687D3dUy/lGCuzpHG2XuPPRSlGdmAInqriA5F8
	 ielYgO9E2597idUnH0Z8e+ei7MjyFpeigYmoIiVgIgFgAipuD3ZJq3aHW5WJ4ULlci1ea
	 QLRGD95AOZv52hVP4neCYHmNxeDgu/hoR+26BbmMgpN5sW57BTegbjdQIWAel0ocEcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q0Rvc4ADadxEfnXYww4gd39UEhg3tlZ9Ssc3K/uStmA=;
	b=0ZYROQtGLMsh3+bAJT1p3XhIV+QBbTnZ4+jhq40OCDYIfArkguEFbSeKDiqqupGKfedE
	 2qzIwqK8TffHFqqnVq8/DnTgfLEiH5Dx0/PAvQlqw3GtqvyG95YjiFosZNa9qpidx8PFk
	 74ZyjJb0XoyQaNE8xFiiobRMtT6J7PqeSBCGH2EcN0DQQ0hPePLN8N0bzj7l0KQATNfek
	 f9wMRWDQOXZ9kbyLRBI0RnJ+q30WT4WQtRZjNE++570+URMPMTNHpOtZ/xQLD6tiezMP4
	 oNuuECgHNkrhl3pOQfxMUkEf8k09ILTIlV1FA/cbKjXDMGE8spT+vd/ctMDfmer0I3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UN9HW2HU;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4251606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4251606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UN9HW2HU
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so273500b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:46:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363207; x=1796968007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0Rvc4ADadxEfnXYww4gd39UEhg3tlZ9Ssc3K/uStmA=;
        b=UN9HW2HUWeUd35LyJiTxxCvQ2wZlDjXleSuoKtqkb3tqXctkQ3UzOm1Zg28gEFvX5i
         a11IPR5jz2kEb4NQNIzJy23HemMXrbCxWyA9d8mH1DHJJGHwDevzA0td3hExcpJJvum2
         c2GXbeNZb0yiAcBVb8zUFHAHFQX2HRI79Ya4tJlrYCPpKnADFv/I5lwt8TDomHnJAvQA
         FHlLk7eMiwh38YJVwuYOH3/SV5LBrWarNW70QSBHAoI8e6oEO2SdJrEp8oi065Fdm58Z
         +7Y+ZRekupkgV/Y8WCdSVp2WtfD+Hsstt1JEY/ABrdH27jiyMCsQyxR2kSdPOHvarcaN
         qavQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363207; x=1796968007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q0Rvc4ADadxEfnXYww4gd39UEhg3tlZ9Ssc3K/uStmA=;
        b=0EGcRBK8p+ZcIRD/FipeleyBEVQEtY3WN41zHUcgMNfBlQuiU2/utEkoG9iQSFQE+D
         jxbgikYYY5uNmNnILXaTZ80IPlUuqe01CT1h/mGBByAc5ls8qoc1UzL1LTd4zBkWyQkK
         rO7BdqbU/f+eQUmXgH4WTCZVGZ6RAbAbhhTARQwau/uZjtJk2H4nK/IJPF5LgzeCoyRN
         X0f3GYDFw7/uZqjd7XhLy4yN34UQ10WMmsz/jqLdh2hDmJ0G2jyuoWR0KRHJr29RPLMY
         jImMG1PvZwOA39bEJchBHhgyg8N5I1SYDf6ogvQP5nktGKRFvxMQPcV0a5Dof+H6mMlm
         vl0A==
X-Forwarded-Encrypted: i=1; AL+hErFSaEXfuOhDFJ30caJszSfpWdyec1gL37HoGj4ExWXKlqfffsJ1EthlY/Rc0C161bfw6JMePkH3bOz9voY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9u5ChZGJo492v5FCxbafeR6NeoREPtg5U6/v8HDwO+OBglVkA5
	z2hBA3xJ9B0kc68GW21b3ZOygDLp8K1S/3fo5he/xt2Y2zKf1APpd9/1
X-Gm-Gg: AZFdTZcZwVuLW4K2qH8WDB2qb/HSb/FqsurZGdWtlsmj3FjvcZ6F27J+6hszktgHLJn
	2xM1VlaUkNs87FIZyqoxEW38eHmyOcbwSiQd+vAppuI+PJjy/Lqwr0tfpjydcS1tATeWQvtVQld
	HGd3kqw3psTr6FUT9H8XkJkJVn81ig+WVnRzsYW+fnV39D+QkVGA7trL4yim1y5zOrx6b89/TUZ
	ynJURM9aT0U2ycghKzn+7VE51wggUQABGhibtOgktIbY2z+6spAuUkev+BzgOdTqJdxtT8AqG1o
	sXrSDQbMY9y5fejzg3W7PDiZNcK2SqKTH/k4OYDFIDHYWgtVYZ1RsQ1oAm8ZXfOocqjwiR/OlsY
	+2gsGMd/g5OkQC9WtPoyeJgHJz/qnRtK61VoHqLBV9Wsv9lRaotxeSd94NvwAmmBDCZ1VumXBLl
	Er4f6IqijnxNqbtj+lukZQyrBHOZNUEhIrJGWGzj6TjeplGsFLMzJ2XdQesd177zf+GczRJJqk4
	+hXdJD1dP44JzUBReMm3lwGH0xwXVBjuK7ZeWeFzKbM0u4ryEvRcL4BRbVPDJkpAgZutGW/si0q
	hgFB3MDqDODsfviajGTa+IYBLT0ahtqCGw==
X-Received: by 2002:a05:6a00:6ca9:b0:8dc:e196:d122 with SMTP id d2e1a72fcca58-8de2d425f7emr1080108b3a.26.1796363206837;
        Thu, 03 Dec 2026 21:46:46 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f321asm745490b3a.15.2026.12.03.21.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:46:46 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v3 4/4] mtd: onenand: samsung: accept vmalloc'd bounce buffers
Date: Fri,  4 Dec 2026 13:46:30 +0800
Message-Id: <20261204054630.3443342-5-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204054630.3443342-1-leeonion.muyu@gmail.com>
References: <20261204054630.3443342-1-leeonion.muyu@gmail.com>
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

The controller's DMA path handles vmalloc'd buffers by mapping
them page by page.  Opt in to keep large read()/write() transfers
in one piece under fragmentation.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/nand/onenand/onenand_samsung.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mtd/nand/onenand/onenand_samsung.c b/drivers/mtd/nand/onenand/onenand_samsung.c
index 8c2d3866a6d6d..a50009345b5cb 100644
--- a/drivers/mtd/nand/onenand/onenand_samsung.c
+++ b/drivers/mtd/nand/onenand/onenand_samsung.c
@@ -931,6 +931,8 @@ static int s3c_onenand_probe(struct platform_device *pdev)
 	if (s3c_read_reg(MEM_CFG_OFFSET) & ONENAND_SYS_CFG1_SYNC_READ)
 		dev_info(&onenand->pdev->dev, "OneNAND Sync. Burst Read enabled\n");
 
+	mtd->allows_vmalloc_bufs = true;
+
 	err = mtd_device_register(mtd, pdata ? pdata->parts : NULL,
 				  pdata ? pdata->nr_parts : 0);
 	if (err) {
-- 
2.34.1

