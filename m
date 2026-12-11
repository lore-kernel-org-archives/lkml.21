Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951122;
	b=AbHdjCuN1bq+fNdxjlPFRJ86GadVILRjD4VzYc2bBcUQhO/ohaMByk7cIP8a/5nFfbsM
	 KAU/lf0ZKJ2Q2cRaqRhtT6W3jD7ecdiHKMZr3yBwDiYwG/eJ5h+FrQPyYjDrE7sixGU/W
	 1Rf778c2wwRqK5qvw+0ZMgB9L8aFfwp/Wk7R4xNj0KGw97fqu8+ZPxuTlFWaVvLBDF48L
	 mxl839fZpkQ34KV1mUbeL82KrPT8ryBFimG2HTWLK96E/TDZJjcDm3NrTv2sNkjOYheQ/
	 Mt6dwnd8+xwl9vX1mUFDz7AU0q511NsgSFXtsI8EYBaOFoNuM471faiTUUAgDCL6wuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
	b=wKIIbIOyQw0fC+CXrW2kMUiiA/lCG/CxltUBHJSt40dioJtlidNNn7X4go+TOvINjFim
	 h8MF+1lWAbF8YMhpg3B0yhnIEvuIuoQc47k7nFgPwmfXWrh3DaP74nKJlvSLEI5VBiZCD
	 5I64vAarPJBu4c386VxXRi71sPUS+Eb/zSBZ8WKAOrLa3ZBWLcxhQzbqmf4FMB2AsIQXK
	 3JFUdeF+xJtMTgf6KysocgiM1OgNzPIyoNhC3DZ48NsEHIfVWUwXbCnKSccDAs2qjXnUB
	 rwyqFlVprPPaiEKW5e1UxElw6pDITLg3A73qfzb/7seecGdTfGZQT6DRheYXGxkqJeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHFWwJ47;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85DF760A261E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85DF760A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHFWwJ47
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f402a5e13bso2311655ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951122; x=1797555922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=EHFWwJ47HTy6FpWHGQQMmVRlu6v4U0xrzwtDZp3wYokHPsQOt3RetSJs5fJWkn+08s
         FE6WsJAAp+reWE5m7dKwJt8A0MwhgB8d2Ua1cWbzbARjCKkY04m5ChVUARSxh0dskK18
         Hl59n5s1bEsFkDIUQSzHuojJkUPa1hlrbqq5qJ+yX5R7murw7RmAx6go+9ic3968s3co
         SG+dxCr1u05T69xvb33ahhzNrKLW6+Duk03qyp5oW0sV5T+mUK7kqUHp0WbnmAiHvLFH
         us2wZ4Nl4un2LMOSHLiLxfl2pmK099CiMUx/hwfHu+Vnl3OP5wR3ETmmGhQvVvlHPnsA
         T3VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951122; x=1797555922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=2lR/QGoSVhTBSFsT6WFUK//Ffi80Ac3lAbpAiVgWPuEuK2MRAXXyiDkcZH3pXWfLtH
         mO922sy2mER0nvsWS/5WDtxwhEdSpEPgBBY9P2lQDiCjcyHljrZxE3bjnTL68pfzZwU2
         QWc+pCS5pZXqzHN2rUabh6fwjLk4/r1V1EBHhYKrH7+huKIrCWkeVDA5r5Oa04Fx2tVo
         G0atL9UyONItgC/KKYdTjjj++l4BaVzxB1+/swBt6+kypy+3boartURm8muclyQRzDxb
         0B0l8hpk/TFkw8irfTNxgN6IKIMU5AOBe4mW3kku6myClDVfIKIy4UHDuim+vTp/tyft
         4Gsw==
X-Forwarded-Encrypted: i=1; AL+hErHZlJjBlkkSr78U8BFu9kNTcbnep1Ucm7aOYP1pSa7X0rlhse4oZnwbtS3dpFi9Oecf+yFVZh6oxnFxLxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB/NyF8hgterPf+jUGy6mSf9MdVXMSRbXWL7nG9+UxRSJDbzYz
	NyA4ntKUvioCxpaP4fPwMhCwC8JyTnt7NSVcbowWfkOK/wsY33EUtzE3//6tQuKw
X-Gm-Gg: AZFdTZdhK7UnP2hFh5Kl6fD8j5GsNh/rWX7OvcGo1YrRTZRBr4Eo+D7UBvV4Vkdj+Yt
	/DCJRv+mKNNRpd44WzVbyv6vUQ7wgrIEQXKn8a3acauVO/GXIAHr6KW2g+yuY/NHgdOyrDBEeMQ
	UEXP6ZxZvGsBKM+cnoGk0YGwbHuDk/aEBOFUZbCxofuzVwSnUwu3IQluJgzFkGOubQKqozaxMaq
	CDd2Z8GMbeNwMtln9wLpcIKFoumBsiLkpU+1O1HCUM3Ie6M4GVElfvavNDjt+eZhLtzgErFywdE
	HdqtU0MXUOAYSjtFF0RTbIo8BC6VxK4ZKkYiNDlIofrTMuLVXR3OlkJlSZu8bqJT+UQ9du6NVUi
	Lba4TCBCpO2b3/d+sGt5QhpkubQ+ByV2tFVi2jy16V336nnq8U20rrQAXy/IF+WAa38HyWW5DbH
	L+gjzTD9XbfIQpEgo3539ThFm/H5eUSTviOHK9JcPC2qyWvz6+zquRq0RHF68U62VwlZ2ykGQdk
	aKYHuCUQP6dKOAa90v94qgEIoruAR7QuUJ3y4eHJH4PRihKA9IYHu+ZSWQfR2IRLQU16hp1gqei
	FaT/qHAVCxGMRKVanSp9mtym3pe7/r7JC8uGw7Vu4DAAo47hfoaGsFj+pqPeF9WE/DAqC2MbkIy
	aKZiAt9V9O40Nfhu1HweM9/iT7YwjBEe8TFyXObUPojl96PSY+OvsCgmbbJcACgjFdmWeoNJiA1
	4scnon6fMut+jDsyc09Xgf/8m0Dl7IBmRDFI5VDA==
X-Received: by 2002:a17:90b:4a03:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b8ba6d7c40mr811618a91.14.1796951121959;
        Thu, 10 Dec 2026 17:05:21 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:21 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v2 8/8] wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit
Date: Thu, 10 Dec 2026 17:05:05 -0800
Message-ID: <20261211010505.625785-9-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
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

On parts other than the MT7612U, mt76x2u_mcu_load_rom_patch() takes
hardware semaphore 3 before checking whether the ROM patch is already
applied. When it is, the function returns without releasing the
semaphore, and so it does when the firmware request fails. The
semaphore survives a warm reboot, so on the next probe the poll for it
times out and the probe fails:

  mt76x2u 2-1:1.2: could not get hardware semaphore for ROM PATCH
  mt76x2u: probe of 2-1:1.2 failed with error -110

This matches the report: the first boot applies the patch, the first
reboot finds it applied and leaks the semaphore, and every later boot
fails until a power cycle.

Leave through the label that releases the semaphore, as the PCIe
version in mt76x2/pci_mcu.c does.

Only build-tested: on the MT7612U the semaphore is not taken.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Link: https://github.com/openwrt/mt76/issues/471
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c
index 9102be1803b7..ceb8896a53a2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mcu.c
@@ -59,8 +59,8 @@ static int mt76x2u_mcu_load_rom_patch(struct mt76x02_dev *dev)
 	bool rom_protect = !is_mt7612(dev);
 	struct mt76x02_patch_header *hdr;
 	u32 val, patch_mask, patch_reg;
-	const struct firmware *fw;
-	int err;
+	const struct firmware *fw = NULL;
+	int err = 0;
 
 	if (rom_protect &&
 	    !mt76_poll_msec(dev, MT_MCU_SEMAPHORE_03, 1, 1, 600)) {
@@ -79,12 +79,12 @@ static int mt76x2u_mcu_load_rom_patch(struct mt76x02_dev *dev)
 
 	if (rom_protect && (mt76_rr(dev, patch_reg) & patch_mask)) {
 		dev_info(dev->mt76.dev, "ROM patch already applied\n");
-		return 0;
+		goto out;
 	}
 
 	err = request_firmware(&fw, MT7662_ROM_PATCH, dev->mt76.dev);
 	if (err < 0)
-		return err;
+		goto out;
 
 	if (!fw || !fw->data || fw->size <= sizeof(*hdr)) {
 		dev_err(dev->mt76.dev, "failed to load firmware\n");
-- 
2.56.1

