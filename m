Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051349;
	b=knZYZd4mrUjdb7rs9rlVZcvg2WoqqS0skz76ZASlEv6j8OMQE8iP7hnQ35hJHb3V07V7
	 BLpO7fPao04M7mqb7TcoHhJWan1XxmhV6U00wkSvfUbjLHRyauvD15uLBqmx06B6c33i/
	 TuOgH7UTkC7/b2Lan22zB2gebd9GuMfLSGYymcb50scI0XAmIswsafik/VnsL7SZV+nrv
	 cTZ0Lk2Nni9sd64b4jt8bmXGogGr3Bqzf6kRG4sMDHsHC3ZT4g2ENY6YR+pIHaEGRXthA
	 X2KYOxgyX0Iv3Qf3120o6krqNe/zwUyTXBgXjQvMOXKwuVYiunjQ6AcPUOIZWNKkmdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
	b=Ljxgl4a8MGtubyEfWrKQ9C5Rf4xxiUAB+frZrEUPOIaMZi1a44FPRQSoAqsh6zTWUZ9g
	 IlH+QwCZVycCsnvg5Iq3KV87tVvXjW8c5LZnfbdsP7AojoPWhQaB+al5Eaq9axIw0aVjg
	 UMTzXH8ektYPCYD5TgvGFmZTi31sgwKFCoIpCjIBwlTU8oCzBuPEXxMqog6zAM2lQJfsy
	 JhqZ+98A3xqs01ZtrCMTrGxKq4I83mHTiKTyd59H7EvRjO+L4fsZ/1OOaM2DCEhYjz6AS
	 mN3/uUe3wml7iKwzYVegS1locmgCv/TXNaCjyRkSQNjOtO6b+qpN0JeW/bf2iaIXA2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmljW+lN;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F896606A69C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F896606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmljW+lN
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f020d0169eso7884045ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051348; x=1797656148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=xmljW+lNAWwFAjYa5kD74J9kbc5wdA31NSNGnGXgvesbMtmvUmkIshkqwwJqeZV8hu
         dyRDImzR5wOVi5xn15GProRBwK3Q/Nr5CuVw6U8HQCzW1zory/EA1jJRY5JLeqlkqFrk
         AOzopt8RP9ytUUMH29ZSk9DV3IWPW4bH8oR0K7e9JTrGTWwLzdaOVRE3OgkjRiTQCOng
         dG8D4MNc1I0xJ1muAxr8n6OWwjrTKbRnPUnNiEhXZXEQbLu1tdKkWKJdlobsEAY54K6L
         ktVHEuJstNBu/7Z1VJ8iFRLcADhovWTCRlfKP7akiWaS0SxkMtm4GkQ2cCf0V0BPN+TH
         tmSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051348; x=1797656148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=DD2vswbWMApMKW4uAN9Ufa6BDYjMf8VLtmHnVTk/+3YfcjyqmjAAYotlH3GyuIrZ42
         LX6fD/QnrTMw10LfzX0P/5IJkhK0IOWIbElU5Dzc9AQKtY3VjhvgcdYBkXEcWmSUJ5OA
         tK1yG4vLDlkBlNEbQ9ZON+6b/22lBL8zYkdnxo+Oq5viRT7JvneTWscPKxHxuZQ5mDn3
         0vg6cuWcaz71osBHNK8GJdSeTKoYi3N1bj6NNDapdLW0Sr4kWmXkA78AodRGliE2Rj0F
         /Y1OXnkomDyG5kaI3Tan8gbv4V8mrlpsOJLaiMiEccqKh6FYslvLjwotKijJzBQblTeM
         qOnQ==
X-Forwarded-Encrypted: i=1; AL+hErG6zyZn3/k1GoU0SlsLphO4McaIWw5pOqAWzpedg3C9bKMu7vIWAdJej3poZplDNjYKjgroFr8NW9c0twE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWVLaPpIOmPd/kwTuUj+faI6Ysc6zExdc+E9yw3k2TntbfqLbL
	CNM/gJFak/lLFqUkCdJkM7VImApzRMCsCmxiCQMHQT1/AFqLakWFtrSm
X-Gm-Gg: AZFdTZed5SAND0Yr1/hCNUnAGVuzMa2qlCI9SyBQ2Dy94f6Hu2mX+QScXsIJCym1kr1
	8+ulpdAK+NYDjw6Hj3zWPFkZfI4bjA9MrDwPTE37xbAtGMCYLPg2o+3CzvYMZJdzWa8GD1htKKp
	9tWoLpyYMjgpiZv3H2JbV4HfKUBIGw8YWzduRIElDPKdrc/qg2QE4YNXuC4SGNRLNGjf0Vi0MP+
	MERY1/dXDMonOn/yeYwJmIEgf56pnEj+cMuB1EYf2hlkqN7J85TJqwITCvXLMv6lMzarUDqjz4v
	SWDbE1cSBeuJFtmffFhoydvXB8Zl90CZHXuYYvFUUG9TRQbhKMEzM9YjH8YjPpEm22aZ1/Fx/Zd
	VmItKRJqV77nMxggPbVZHE/rvsbznOxJfSAW/CbmFY0aRfD3C48DTnwPJBE/QDChCn4q4oBPwI/
	y9g2EfbsP3FHbPz93hGP6xTlHtyxOKTMrMSrUJEYvCWj11+v0TQBRmXOvFB4z+qCstLE9icy1Cf
	s/3nthIxFRn722YppcZCoLeVkC7hyy3xoNrFluAqdfqyHgMdAPE6aZPrFXC6vwZ86Byd/FS5ClP
	DSmVmCqO1SjwGh23tZJ6FJ/vfIKXdMlil++ixdCa9xW2HLiny5xu2I4Xkh936LnANZrRZenOeZs
	NhO3KRxgkG/iqIWn7lD1bfui5xl/sFhn95NDTiks3CUavCNyE8IXnbn4ARWQBF2mELBG5gXnJfN
	ajTfhPt5f6FTv2G73LiDM+TioupTlTpBs7InfPc9R7eBoFVR3jmKGpJ4fof9s=
X-Received: by 2002:a17:902:ecd2:b0:2ef:e20f:3edf with SMTP id d9443c01a7336-2f4a929a2a7mr103265ad.13.1797051347822;
        Fri, 11 Dec 2026 20:55:47 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:47 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 09/10] wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit
Date: Fri, 11 Dec 2026 20:55:26 -0800
Message-ID: <20261212045527.1437149-10-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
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

