Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270793;
	b=ohVerl8H2oKqF2/osrCRP/Wo/P/wuGr+zrpIU6j/IaOjjASpo7mrgLXVMVMKFqeUfyEw
	 TXrvjxUsXVTM5Qh1dAmGLFTBby1FFgV6rciITLgPx1yTE9YeBcw+KeiVXJOSD94R5OAxu
	 8jtQdL2CbDvRGcbDwMOCvrXGeHSTKFhuV2B5FIHmSPaM9gBeMiNXLG4LnWjPdo1oFV16j
	 eXblQgtlBODkb1fAFjHj+R1f5jkpGEk1Py9UAAU7g/8HQgo/+zMdJ5xIj936cF3yFKHfy
	 pZqoU7Y1Tbr9owNchcmZ7bPCo/DFLk35BUIrDxtAS7WYH3nvbImoWt4OxjT1ftuLCVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270793;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=4RJfsm88h0nniI2ghTHJrIJBES2rSiWj61miqGICoq8=;
	b=jWY30sSAPvzB4X9nW2eGw8zkCdafmwIO7ZWcnMlEinCaU8i0bSIo2OKweUSQKYaCcwdu
	 qOS+a2Jwna/uRjRiJnc7DHrsgFyVv/SwX3cbBjOBR05T4TkvdirNuut1J104y2bPeIcCo
	 bhlAhpOd3kPrD0G/CnoTML6FlFC6HRCdoVZsB2sTJE0exHbDL0VLm6/aJaeb6OlGAFnzt
	 ouK+DkEo5G4uWcbSqHM2iWKZTOMGvlJmHhlxNQFq0tT5lBRCV5VLYfgkRyMk2EA7Ye7gg
	 R6RkAMcp5vRnvoYVSmx1m+QpAboL0tnB1HGQ8wZMbA0PkwHJEcx4YsNxMRX/tb75d0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB37606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB37606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAAXIpO56hBr1wFGAg--.2146S2;
	Thu, 03 Dec 2026 12:06:17 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jorge Ramirez-Ortiz <jorge.ramirez-ortiz@linaro.org>,
	Boris Brezillon <bbrezillon@kernel.org>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] mtd: nand: mtk-ecc: drop inline from mtk_ecc_wait_idle()
Date: Thu,  3 Dec 2026 12:06:15 +0800
Message-ID: <20261203040615.73775-1-pengpeng@iscas.ac.cn>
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
X-CM-TRANSID:rQCowAAXIpO56hBr1wFGAg--.2146S2
X-Coremail-Antispam: 1UD129KBjvdXoW7XryUKF1kCF1fuw13Gr1kAFb_yoWDKrc_ur
	1SgrW0kF1UCrs7KF1Skw1fZFWY9340gFy0qFyqq34av39xt3s7C34kWrnxJF4DCr409rs8
	Cw1UZa4Iywn7ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbakFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k26cxKx2IYs7xG
	6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8w
	A2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j
	6F4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r1q6rW5McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E
	8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFV
	Cjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWl
	x4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r4j6r
	yUMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j
	6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJb
	IYCTnIWIevJa73UjIFyTuYvjfU5byZUUUUU
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

mtk_ecc_wait_idle() is local to this translation unit. Drop the
inline hint and let the compiler decide whether to inline the poll.

Suggested-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
---
Follow-up to Miquel's request after the idle-timeout fix:
https://lore-kernel.gnuweeb.org/linux-mtd/87se6dmjrx.fsf@bootlin.com/
Patch preparation and review: Codex (Assisted-by: gpt 5).

 drivers/mtd/nand/ecc-mtk.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/ecc-mtk.c b/drivers/mtd/nand/ecc-mtk.c
index f26097dab049..b6ecc95185ee 100644
--- a/drivers/mtd/nand/ecc-mtk.c
+++ b/drivers/mtd/nand/ecc-mtk.c
@@ -123,8 +123,7 @@
 	[ECC_DECIRQ_STA] =      0x144,
 };
 
-static inline int mtk_ecc_wait_idle(struct mtk_ecc *ecc,
-				    enum mtk_ecc_operation op)
+static int mtk_ecc_wait_idle(struct mtk_ecc *ecc, enum mtk_ecc_operation op)
 {
 	struct device *dev = ecc->dev;
 	u32 val;

base-commit: b3b86fbd14b98c6a1786308ba0ecd666827dcb0e

