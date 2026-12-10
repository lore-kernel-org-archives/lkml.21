Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861813;
	b=EMAcGoJ42YfaVolrF5PQhl8Uy5WLcJpxlrWjB0yRUfxRzVSCblX2Ti+ge7fHpCjyy4EL
	 zvUzp7A8mSk0cBXapvhtAWhFU6/5iuI2asWSqA2leLgtsQOZX/1oGlddZIidSiw3zpoxV
	 IGUaoRoycUQF4Kz2xPzt8CuqmcKBpQPMQQtAOypl4ni0DQTUoMtcJOfRd5mPcs5psrT+J
	 /9nNqzGjqbm8PWE/w4G4PjOr9GoaGU0xjaSc9nr/na0p4YKMisFpC8EYvfqe+Rh92H4Vb
	 ZdhifcDMoM06NfzgsTXNVOJtAsFrvr9XFVc2Gm5YPSwIIucsYMs3GRE8ejZ+kwoiD3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
	b=PFFbtGpt0D43gy/ZSmhSq9oStAtUbihwPeKIk8F/mvmJRVVoMtE8koCv0qHu5plM+sIa
	 iRiXwDEQfi8NqyeskJnd8g8JkKjwibtvJ5lRaO7x/tzpkDcsqIIefUyGVZCteDmIkDATB
	 nTKbGVuFNAzIyFJ/BPUbgshv2jj6o/eg/gkszvkujFaCLaeV5KdU5BHSuzdf/K5aITIoa
	 l9e3oe7vD9cVpd0FXYSFKR5/duhtQ4/KPJOvqfUVMjbgXBNijENay/njrS7I8wD3LGpbl
	 RoafGHcOj4pmhykyy+H9/V+h+Y+avobLEkl8c1gJ4MxJod3b5PCeebSRXO8qM2HEI5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8VALS5X;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED11F606A69C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED11F606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8VALS5X
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386d1859e1cso355095eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861812; x=1797466612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=z8VALS5XQmCx42eB5VP4WSlNyn+2ALuCw43SBPyccB1dPJllmaKR15JvSGfWuGk7V7
         Rh9YZ+ap9P+sNni90ui6Fb3tEzdOAxkWHKsMhyuwfwpBXzk6ooTL+U5addfXax4XvHI8
         RKvDPJg0m9jyEyaLw9OWh9xd4Yksh0z3xkX7CAdjpwism4d5xX/S42B7qWDO9C1DtHcF
         KimI58d3HiCry6wXVfWVKyfmdBuX2cHsIzOKQEbNzQWXyHcih6zJAlRrS2/oabUSPb1l
         bbtKWw+GTQdFUeRjE4eAq5+iHfpWK0hb+KHt9kg20cl2gfbaKohUspBBMUdSOKk4VNaA
         jllQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861812; x=1797466612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+z526xZk8WkcERjOQU4RjC1FpKKv6pItXlae20clOM=;
        b=CDHj0CO8GOXjDU51HzntKIzdU7af18JWbM/pAtNQLC93aPK67EcmPK8UDJag3t5iNb
         h6izC7HoS/kU6F8QZny2aV6dbtO++k5faWTxtq8lFGw0ccN8AF2pZCLT9YInXZ3ZBHkz
         dA5FsMiMva6Vd+WCFeVlIUrY41CbNXJSg9ro3kYaV9yUclEMt1JsobxC5AVrLOZib8kt
         egewAq4r6tnUNX8IsmucF+6kuKd5Qakn0f4thAIIKpP97hcHgqPHdO2JBDN3TGjvfkqs
         N9LvmmLn85w23/5Q2KIof/3owJPE4TNF1VF9mFYQsom4LgxNBzq9gPbtKYbii6/BnbUR
         Dj8g==
X-Forwarded-Encrypted: i=1; AL+hErGNw7yoOMV2GMUDGIqmmjoY5Tue0EWpkdMYPQpMZJpjOOiK4/29xBC18sejJ9OOu5MJ9PL6otw/3mkTorU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs4R7Aolx9J2+Ei/W6T1ZNspj/aAJa53c9Mgqpu5557d5tHoe+
	XjlxRXofwgYlCcqipoqLLF2/0mZIwSnDSjYSngdGwLrp90+njeE54OWi
X-Gm-Gg: AZFdTZcpvLVR/AcGllw3apO3JjQw2aXchb5Zj+nBTkCeXJcQH5jVuXH/+s5LacJAzE1
	971frEkfFATiofYubeCasMf0HEQ3DOOEUmJp1R5tqWzkbjty2xEPGJXuEzBioj3Va3wbHaVUz9Z
	d5jaeVHdjuB1YxfLuwQiPld/VKAi5LrsEJwrzr+/+x4e2pLYVzuRqANE9Kd9SCMZSorAaYrpVk1
	CPVVSuVXhyrg0Od63T/qpL9j5kxez+7BHcv9aGB8qyZPzQQ7tPMm9tuYjE7B8wCG1XM1ODMY19i
	vxsol3LQ0ZwJmisHSCq1txHJUiXLe8BTQJTT6P8j1XAgU67eQvTD++65nbs2O4GQ4U4qWos1joX
	e/q6nKI8tyOyJM5VlYnHe83IIgRgLDzHBihDL2jcrcKQW0mD1kIxou3YohRXsw1yKAcjmwTro05
	rYOTZ7x/oazPR3ntmz52FnmfnNCPnjFNJ52bnEPECtj2/iT7K9nJ1vU/JrjEfqsTTZRt7MYKfT5
	fIk0KbTdpwpmj0x22CRhh9M9YSddQerpjEtWAkCujk9SF614hZz5ErtCdAdbRkNHQvmIrJvl9Rt
	pMcnuqrBcv5NckiTY/p9P++b/DK9Im1Syp1Y7g98b4hZg/FARoE+lBNde1WkZ+YXJwpkpelYQL6
	uVsEi3huOifLgIQAWx8GXP4vpnvKFA4/X0Hix4Cp2aOqGbzYQEgfpaCQySRhJraTa1fknemmbvs
	ulEA==
X-Received: by 2002:a05:7300:8cac:b0:386:b8a7:a195 with SMTP id 5a478bee46e88-389ccaae50dmr1528217eec.2.1796861811986;
        Wed, 09 Dec 2026 16:16:51 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:51 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 9/9] wifi: mt76: mt76x2u: release the ROM patch semaphore on every exit
Date: Wed,  9 Dec 2026 16:16:19 -0800
Message-ID: <20261210001619.110708-10-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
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

