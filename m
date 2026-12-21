Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854819;
	b=WqIQZiBQUp+2DdfmyJ1p5ykhMo68swYZFY7atzXB1btfb0YzjxT63ed+q9OtaeY6NrXg
	 NY2HXqdvxfTurGg64uXj6usXT4ZAVqCyMq1vc8XfXDQymfOY1Me4iH6tK02byTAO5h5JV
	 oV/aRXW6ZwJadbYanQO6sIpz7cw6zfEybwWGOD5Q1PRniqhHMw9RlU2FqTclOmzRM8dsL
	 Bg7t+vmXO+TW1XwPXl/1CN87gcnRwU823QhQFvzDZKhe5KEIw1rNfUyNtn6C92ptsrm+r
	 ++X2d9FSMVZJl8PF4XwcT0Qn7kHnheD3dcWSDSGKyy+5dGKh9JQvmAfSuTep3cSrKPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VaPcBbWJa3/Ewsu5MG4Gz6Y/LZwOsmxmMUqM0CcJy1M=;
	b=wzViY/D/3mCYd8aFh/EHI94a0HpEVqcQniGU1VYRe6GfZtx2ZOHpMhsn/MqYNpjogtgA
	 KW2iM77QxRn59lPJclTAmeSpra9g91W+zFP9Co9ZfEujkCCfAJRSQ4eJ47diuVya0oiPx
	 WF2DHO1MFKyc7toSL9O6YoRLM4CizYSXpNKBuEe6l+BP+tIX6iHdxEKNYld8B4Bhjke12
	 pAKuERO6OeYOK/CxfArGj9iIWXpYydzmupUBm+PE5NqqB06ICqVw8anrpbuFLZkM+59j+
	 +RWOp38tPpspk70aFGLJY2Z9n9KIUCN48S+5vRL04df97IrXuSFPFjEJTXcn3padRqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=B5pEHDzu;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E76606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3E76606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=B5pEHDzu
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3885194c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797854818; x=1798459618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaPcBbWJa3/Ewsu5MG4Gz6Y/LZwOsmxmMUqM0CcJy1M=;
        b=B5pEHDzuQNULcB0qvZmYcl3etZAaA93jDmvOlj/7wxuMZYbYzxo35h7byFV+QhPD6u
         x+MNMbCfUTQqLn0AkSNIzeWqV7eoHuRi+9rAiUa5CfnEXr7fY2FYzHoKNOofY5ql66ao
         axc/NAAe9z4OLbLQzN+YugMiKy+PEn61qISt8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854818; x=1798459618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VaPcBbWJa3/Ewsu5MG4Gz6Y/LZwOsmxmMUqM0CcJy1M=;
        b=vmErx7os6CF9fHQDBtpMrx5gv4Y98BlO5nYr7irzZlURGeTZkY8wJwPvaGIFvVK1nw
         ODEusOdKSGmZgEnbUtWOzFt+ePc7ADyJnlo4zS98pmsrlNjog9SS0AEtbD75iDujtcDv
         bCjuEc/g4Yse6Qm2nGxydPlIew9MVT2+S2L04s8Srb4RbdWK6RSDMStz2tLaZAKFrC3Q
         p8iWBpa0lO+ASGFJZz025gy/VfuiWaYD6FYc/GquNwY9yMGk4LBcay+CRDOy8ZJZA2f+
         q5BC6wP+CwIki5at/qrv35YmOmniE8yE7m8xb3eSLh/19ITbmGDPepO2+APbSXBxL3wj
         YysA==
X-Forwarded-Encrypted: i=1; AL+hErEPcVj7pxWVfxKtCcHH6XQSz7r/h8Q+EBpioY553PHJmZyM6cLHI6gNAoR+qLCxKMycUKcgCLz2U2IyX/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl86BBJgbCFk13oX7XRU4hvo7xcT3QgcJP5m4juYSIXgNjvJgE
	0DdmFHA9ekeNBmY7eg63gjbyMnWYX7VC4e4fHEqN1EflVXGgaABaJ49IW+YdSsZVoA==
X-Gm-Gg: AZFdTZcxupxPz7ivA4fc5nNmvbNA5cVT6Aq0hjQC/N+/Q7PHnRzhhu0L1bvXrrDVYr3
	MS4uSIA+9FVvPzZqxD7NbOfklJbo0G3TfHLEdTzhMRnbQqVmiK7vumkzYc63XcgAKazqWYmFOWR
	uh9oM4OCNzxoybRUq9b2I6IxT4Fhii3rl1NH9hYNqCyLqX/Pj3XNeKf58gJzZJVdejtYK7uVy+O
	21sleitHuEmiq0ykHVobZn6Ucu157OyyZEOYHmh0WEdd5JhcOarBrxmemG5sdZDn13MXrApxkgW
	OaodhkBAV3aymWSUfRRnrCvd1ncwJwsKpoaFUWXpEwbcyWY0tnytkczxKQPK/dcudiaGJjhsSeX
	GuOscR8WwHMrfwbmUp2zWfQUvr36ZjKhI6MoIrt0p2ZIa0y3x1bMw/KcAUtcFPFWgtzl2N8yhnz
	p1dEamP82ewniIWHG2nW7GpUrkH/JzM//76hB91N8lobko7mZI7mnbbcOQmzP6onSoQ/ttoPU0h
	jTPODO5q15Uvm9pZDPHsMkB3lkKJH+YKM6k7mSEHM9tCcwl3Ecuek/DdQfNOgI3USX6aHd/uAvN
	FRM1WFdVQl6akhTndYG7REaTJvzoUraDu7yaKfoo/izwtSiEyINmvLjb56LfywNB8QsThDgigkm
	vsSPMO+xvOGjZfundp2k=
X-Received: by 2002:a05:701a:cc1c:20b0:1ba:5489:6067 with SMTP id a92af1059eb24-1c1c3fba7bdmr6038897c88.31.1797854817854;
        Mon, 21 Dec 2026 04:06:57 -0800 (PST)
Received: from localhost (108.126.126.34.bc.googleusercontent.com. [34.126.126.108])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1c15f8c886csm26016777c88.10.2026.12.21.04.06.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:06:57 -0800 (PST)
From: Padmini K M <padminikm@chromium.org>
To: linux-bluetooth@vger.kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Mark Chen <mark-yw.chen@mediatek.com>,
	Chih-Ying Chiang <chih-yin.chiang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Padmini K M <padminikm@chromium.org>,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: btmtksdio: fix UAF in btmtksdio_probe() error path
Date: Mon, 21 Dec 2026 12:06:49 +0000
Message-ID: <20261221120649.1263452-1-padminikm@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

In btmtksdio_probe(), devm_device_init_wakeup() and
devm_gpiod_get_optional() are called after hci_register_dev() has
already succeeded and published the hci_dev (including queuing
hdev->power_on work). If either call returns an error (such as
-EPROBE_DEFER from devm_gpiod_get_optional() or -ENOMEM from
devm_device_init_wakeup()), btmtksdio_probe() returns that error
without calling hci_unregister_dev() or hci_free_dev().

The driver core then runs devres_release_all() and frees the
devm-allocated struct btmtksdio_dev while the stranded hci_dev remains
registered on hci_dev_list, causing a use-after-free when the queued
power-on worker (btmtksdio_open() / btmtksdio_setup()) or a subsequent
HCI operation dereferences hci_get_drvdata(hdev).

Calling devm_gpiod_get_optional() after hci_register_dev() also races
with btmtksdio_setup(), which reads bdev->reset asynchronously.

Initialize device wakeup and acquire the optional reset GPIO before
allocating and registering the HCI device so that no fallible operation
remains after hci_register_dev() succeeds.

Fixes: ce64b3e94919 ("Bluetooth: mt7921s: Support wake on bluetooth")
Fixes: 8fafe702253d ("Bluetooth: mt7921s: support bluetooth reset mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Padmini K M <padminikm@chromium.org>
---
 drivers/bluetooth/btmtksdio.c | 51 +++++++++++++++++++----------------
 1 file changed, 28 insertions(+), 23 deletions(-)

diff --git a/drivers/bluetooth/btmtksdio.c b/drivers/bluetooth/btmtksdio.c
index b6e16716b169..679ccdd21c48 100644
--- a/drivers/bluetooth/btmtksdio.c
+++ b/drivers/bluetooth/btmtksdio.c
@@ -1428,6 +1428,33 @@ static int btmtksdio_probe(struct sdio_func *func,
 	INIT_WORK(&bdev->txrx_work, btmtksdio_txrx_work);
 	skb_queue_head_init(&bdev->txq);
 
+	/*
+	 * Acquire wakeup and optional reset GPIO before publishing hdev so
+	 * probe cannot fail after hci_register_dev() has succeeded.
+	 */
+	err = devm_device_init_wakeup(bdev->dev);
+	if (err) {
+		dev_err(&func->dev, "failed to initialize device wakeup\n");
+		return err;
+	}
+
+	restore_node = false;
+	if (!of_device_is_compatible(bdev->dev->of_node, "mediatek,mt7921s-bluetooth")) {
+		restore_node = true;
+		old_node = bdev->dev->of_node;
+		bdev->dev->of_node = of_find_compatible_node(NULL, NULL,
+							     "mediatek,mt7921s-bluetooth");
+	}
+
+	bdev->reset = devm_gpiod_get_optional(bdev->dev, "reset",
+					      GPIOD_OUT_LOW);
+	if (restore_node) {
+		of_node_put(bdev->dev->of_node);
+		bdev->dev->of_node = old_node;
+	}
+	if (IS_ERR(bdev->reset))
+		return PTR_ERR(bdev->reset);
+
 	/* Initialize and register HCI device */
 	hdev = hci_alloc_dev();
 	if (!hdev) {
@@ -1491,29 +1518,7 @@ static int btmtksdio_probe(struct sdio_func *func,
 	 */
 	pm_runtime_put_noidle(bdev->dev);
 
-	err = devm_device_init_wakeup(bdev->dev);
-	if (err)
-		bt_dev_err(hdev, "failed to initialize device wakeup");
-
-	restore_node = false;
-	if (!of_device_is_compatible(bdev->dev->of_node, "mediatek,mt7921s-bluetooth")) {
-		restore_node = true;
-		old_node = bdev->dev->of_node;
-		bdev->dev->of_node = of_find_compatible_node(NULL, NULL,
-							     "mediatek,mt7921s-bluetooth");
-	}
-
-	bdev->reset = devm_gpiod_get_optional(bdev->dev, "reset",
-					      GPIOD_OUT_LOW);
-	if (IS_ERR(bdev->reset))
-		err = PTR_ERR(bdev->reset);
-
-	if (restore_node) {
-		of_node_put(bdev->dev->of_node);
-		bdev->dev->of_node = old_node;
-	}
-
-	return err;
+	return 0;
 }
 
 static void btmtksdio_remove(struct sdio_func *func)

base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.98.0.rc2.307.g244b56dba8-goog

