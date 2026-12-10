Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861812;
	b=G2n+Rqf/otu7KUxlAV+9a+Oeq7rkVhbRP2qxMPp9lZ6GCG9xZIW0dsMbgNE/VE3NnI0e
	 Jno11cCasqp9uSglwkSdeZiGV0hklMfFtlzIEFJCdBqBGxbwKeWm/CujSR590BLWBwZFT
	 PvIqSVuIevrR47JKs1Ua5va+7xcCyhIQ7yMy1HCYmxOsIIqfbcITeCcpeqSWh1jyVvTCJ
	 NSUD4m9oDXYYbFavNN5QMEi+HAEU/KRi1DvCkMKpzoy58pOMRNVfFJqkO0fA2AdOsdW+i
	 Mtp3vyVUHkFGkkMr/JDOtWgqXV+2bgD1K0Bwt5tyBjkiA1LxLlK63xS2ZlsM9oqil/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YJeq2gfO3zQB62oEsUH7pfJF/igeB8XO4q0/ywOtH+A=;
	b=y+9NTfFNYOrdQdbuEIOQTcHNCSWQnxZTh/iQqrGat17MAUNX6aihkCnntD1TKAOJDgcl
	 tzGLEtT89R+mgeNGrsy9B8K/oD7s+yVLmi7t3fDetk26HASELjJLbHi5E5kYv5d8j8Rjy
	 8fBB/Bf8hux2s+80K0ju2zwXiBZPQNAiLjI5o8b9VxVOQ+yHaruDvkJ3Gb2b9+WLS8AVn
	 zH6ypIx1+VB0/mAOFpjWVKMpPARop6FBYFdwRcDvyE5NnWu0HjDxNFyPjhHhzjJr/naWY
	 TWnOlPOEvsAHFsLZUMuTCUtJSoJxTtv9I/2tmPVH6MTF+SnhrJEEEEW/sZ3ytcDIlhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9wvgVB9;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4522606A69A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4522606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9wvgVB9
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-385c497bf94so3328321eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861811; x=1797466611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJeq2gfO3zQB62oEsUH7pfJF/igeB8XO4q0/ywOtH+A=;
        b=S9wvgVB9QtA4DtVXRWJubn4aD+WYejmFrdMft+eAud7ss43J1Qsh3nBaNgG9u0AEa0
         HSycC2OL3HMpa5g8xO3RUmPV5cKQDTNBqTnzxJ3hXdPqmQzcOl7CM4a/XFccur6eypbQ
         U+jx5weu8pqsbm+rDatfGvKqFRaSHXrPaQIHO/jpfDB6FCQGMhKh7VjNbFIY4xqrrwJT
         lkaPVQBFTWGEznarqibQw66mAmF8y6jh24a6fJOXU3WWsFN+msik+RmD56VB4xROqOKO
         MicS4k7IGlzS8+SPDl/l13buRQXBlUP5RXUAVCbjp+8JlzLnyw/psg/xhriBq0CLcBO0
         lAfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861811; x=1797466611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YJeq2gfO3zQB62oEsUH7pfJF/igeB8XO4q0/ywOtH+A=;
        b=QAEGR2vJoNMiy5tCUJ3nFPx9Gw5uC2DSMr3HmiAdFm+Z39OUmGfAIMBKTttG4jTTKn
         IcanEYlvf3UEOzAULEypTMCoOPLt90zqC1O9OO5t88xUsVF5aT9ZzTcb1AnSNBKdwuIE
         cXVyBnqtpCyuua/uPlmHFCapfjWCEbrnZ3dGjWmTjLxvK8VeGf2M77ZbJLq7TT8wSmnm
         hq4VScxFTNT0IFHR3mp+/gnxnBIg2uxErJKir+YQGh7UfkbdrZihqRuZUsweXgv/46xp
         XZP1XGAOfTHGilIS/4k9EDtp1MyF4u1WBwu5jax+AAhhUjyBklRSppz3RV8FOKhADVPU
         SxxQ==
X-Forwarded-Encrypted: i=1; AL+hErFSS3w7VyBBfRG7M5edGF75ZVyZFyfqgju92hzVqiYHAfRGJQENO0MWlSC6cxHxfDqryrbq98qntkVuiCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkdijb9DEnAe7YBp1J3Y1TCRUVAUBo4RMVIzXc1+Ab9dzY92zt
	NLP281T1G3bLidBQXrY1KvZOfsCrrT6vA9DjL1c/VjD/qXLWj4v+A6zD
X-Gm-Gg: AZFdTZcTlwkdJvNaTPj/gXLl66AUbDQGhm88aXQzITLycLQV10ZX2Oi/7jpwN7PRlTF
	bWyIOMuFWxGlWf5VFKLZko12YYdrXxj9RTaqoTq+grNEtcIIsAu7dKljc0fH7veKHE8YOrwK7aB
	xntg+i5BdUWx/oAyQfHiUvxGHPiKGitQbnLH36kuLZAhinkdih3f2ogRuJ025zP9Hv7mRUgwUOX
	1AGew73nCw306qbAHDJnf0+FJ5tQ+KPuDywp3XCY0Nd3gP6myJQeYNE84bbnF4hzbQAVngpWGDx
	WFEL8pe4/8MATVXCw0WVZBNQxgTzXE8H2aDcY5WJLA4lOxEX53c2Xpc9i43vDh/nOX7M8nXJpie
	ZmU2vfhQwkInXtNkLYUHxp+y2srUgX5X6/D0mHcq9HStsFNvRFTVwIC+aU7FhRf57x2D3MBIbEN
	LRmXuDZlkdrXzb7dSbGC87p6pSL5+MfsKWiuBgJJazKQQyNJvUqKXUjW/Zpn4BvVVqXskxWhAwG
	Gd+wzTGSfP3j1qi2LPiWUnqhSVHCrYaJIpfFsymqLeuv3yohnm7rIcUFzgt8zLt6bFjETrOgS0T
	oMkoXOlKXi5uH2Y95OAMfnnpcyBhd/aXqjLmlXdYdBl+iBalhurLRKGnxJkmfCIlZOEfRU+m1b1
	Hw5NWRSpF6syfcP22dCXqMv+6WE8yJXSCp3hIWH0tNh83wKJRiEgLv3O8GCBeiJ3diRZe5IcTnz
	+cEMDUrOD8z4AejVp8z6A1Fnu8
X-Received: by 2002:a05:7300:e5c2:b0:358:3426:d601 with SMTP id 5a478bee46e88-389bc408b77mr4081342eec.2.1796861810698;
        Wed, 09 Dec 2026 16:16:50 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:50 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 8/9] wifi: mt76: mt76x2u, mt76x0u: reset the device when resume fails
Date: Wed,  9 Dec 2026 16:16:18 -0800
Message-ID: <20261210001619.110708-9-rosenp@gmail.com>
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

When the hardware init fails on resume, mt76x2u and mt76x0u free their
USB queues with mt76u_queues_deinit(). The device stays registered with
mac80211 though, which resumes it next and transmits, and the tx worker
then dereferences the freed URB pointers:

  mt76x2u 3-10:1.0: error: MCU resp evt:9 seq:1-0
  Oops: general protection fault, kernel NULL pointer dereference 0x88
  RIP: 0010:mt76u_tx_queue_skb+0xbe/0x1f0 [mt76_usb]
   mt76_txq_schedule_pending_wcid+0x207/0x2c0 [mt76]
   mt76_txq_schedule_pending+0x146/0x1c0 [mt76]
   mt76_tx_worker+0x27/0x180 [mt76]

Keep the queues and queue a USB reset instead. The reset unbinds the
driver, which frees them while unregistering, and probes the device
again.

Tested on an MT7612U by making the init fail during a pm_test=devices
suspend cycle: the device was reset, probed again and reassociated, with
no oops. mt76x0u is not tested.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: ff69c75ee539 ("mt76x0: usb files")
Link: https://github.com/openwrt/mt76/issues/1121
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x0/usb.c | 9 ++++++++-
 drivers/net/wireless/mediatek/mt76/mt76x2/usb.c | 9 ++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
index e4df8f1716d7..b9f20b6a6fd1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
@@ -334,7 +334,14 @@ static int __maybe_unused mt76x0_resume(struct usb_interface *usb_intf)
 
 	return 0;
 err:
-	mt76x0u_cleanup(dev);
+	/* The device stays registered with mac80211, which resumes it
+	 * next and sends frames, so the queues must not be freed here.
+	 * Reset the device instead: that unbinds the driver, which frees
+	 * them, and probes it again.
+	 */
+	dev_err(dev->mt76.dev, "resume failed (%d), resetting the device\n",
+		ret);
+	usb_queue_reset_device(usb_intf);
 	return ret;
 }
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
index 2809dbf18faa..f3f679c048fe 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
@@ -152,7 +152,14 @@ static int __maybe_unused mt76x2u_resume(struct usb_interface *intf)
 	return 0;
 
 err:
-	mt76x2u_cleanup(dev);
+	/* The device stays registered with mac80211, which resumes it
+	 * next and sends frames, so the queues must not be freed here.
+	 * Reset the device instead: that unbinds the driver, which frees
+	 * them, and probes it again.
+	 */
+	dev_err(dev->mt76.dev, "resume failed (%d), resetting the device\n",
+		err);
+	usb_queue_reset_device(intf);
 	return err;
 }
 
-- 
2.56.1

