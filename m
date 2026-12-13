Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161683;
	b=W1YozBMIsJy0F1UpPGqgVzxU91IrvV9g7i5a1j8PQkyj+cSOc2vmXCG3wfDflTZ0g9ZP
	 s0Nh7hzfAW6Oeh5p+5zRMzFwxVBY97VfHND90S8jBuKGbfWGuLwJ8Ih5BsmAMiidNU83c
	 lLxoudccyoFP0YVYTkk6UVFkafvqn4YfnL8S6HXb7iilOQpGUSQ8PUKnxWK7TdPg97wUy
	 TfSzFzoy4xx8OpZ9aWPiCTGMCwmshMZnOn0dytPTr9Z4c3fk85sYo1sIbgcxCgLHxP3++
	 t3YLREUb9f9ORZ3sa2HaC9roaLUxBVgnGisI8Ie+/L6w6T2lxTxlBETDTSNnI3DOM/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
	b=wOlVAwufDypLZ5ad4BY4pLhlsHLKjwLmf63ee7phRoZMvObyKW6Hn6MqQIj/7c0utRn4
	 PgwToBFySfWekJoWj2VsZqbPbtiUN5fV5S2ivB5T5r+9W468JMxsaaeAoE/W60+5dMkJW
	 1ne5F2IPBvitEX4+ABAPhJteIvWLizWw+q97bmc+whvf7LD0St7FF9LZBnKP/y0GuTnKR
	 +8AzLnNfnoLw7khjQVcHghFP2Rne1GryHuOBnwMJ42Vpf8D/pzGxgsgnjH9DnwqWI4vBF
	 LVA6mvJXLNsaJFTvfkcSYZWc1syGGUOa+OBmGpQgukcAwLHKhEehAAzAOmDqbex+LhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKLiO0Wo;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF489606A68B
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF489606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKLiO0Wo
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c554563b826so401558366b.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161680; x=1797766480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
        b=kKLiO0WoEVDpegcmS9IWBVV9D42DKn4MAfH/fHp1MJSVPf6aT0UY/lP+RSljgNA+1l
         9p2H0PIBFwQEF8WL64eR6dcwytgynp6BPzAMimxUi+ErK054OJ44HXCXi/wuiQSZQoSt
         D4D+7DXy7bYPaZYuLgQ7RjtNHBEIL3CJPYSYt311+YngBvLD/Q9suWOtzDUg5V3j8t86
         K//itl5wZEIL6DGg7Zp4TEux1fVmW1Tm5Cg1Re9i0m9QfFZfMXL15OLQQKrVD1y3rIWZ
         wn4KjxN7CpJWe2ZYrxRJFwn31dQ7xx/TKd2vL9ywioHQ4zjOAq9PzvWR5Ia9pb2MLk+m
         24ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161680; x=1797766480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VkFt4IJYwdszqweHpcGMPNjeTNifTGDLdQRHCnJSml0=;
        b=XyU8R/jPv+b0BfuHl9a+gmcj7BRrcuoGlGzBs/S3hLRvJucKwStRv5lN0xCBtyV3zg
         bInis3mJqhdFZQgxjV1xainEzisF7vB/WorpFzB1XYhAMKIw11Kmfx7n4HQgE+xlDErQ
         Cs8IUKh2ClKMEzYd2jqK0KhlzgMJdRUI10mGGpOuX0tbbIf63pqcKdWlAa63or+YKCG9
         cslzkr2IIytDFtstojyLqQl1ObB8tyqbAlln/xhonOiqBJIVUHVXQYOv57zLYK8CpinJ
         l+JewWfWhJqSuxb8nKUJlhtUAzUgeokgqGxyYaJuSvpLfMdeL8kfg8gDeWybXE80qppX
         FHsg==
X-Forwarded-Encrypted: i=1; AL+hErGGFr06eAmFUDcXiFZreRZ9ek/TxR/FYMXa0ityfpTmqD8xqQ8evtEvw+csnTkALIvITxHyDR98nJeZvOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEARL8BSKdMODfKSKJvAXxY+bWyc9KNVxLTiC6PXhNBrGcABrWl
	Q5jJEF11oPhMfB9A9Yivw0shUw+taBBHK6KQbWZ20zTOKGFd+pWhPMLq
X-Gm-Gg: AZFdTZfNpt2SahIvtznd5aXozPzD5sRoiqfOGeO8O0TVB5xSQOAtjWmAGL1sbp3YoDH
	aa08I5Cmx8x0Ib7lfKCftpiXgjq4p05V1txfigK6Vyf0u/OvCbv1PeaKC3cNRgxtbGAXkpjK3ij
	DP3uWShFGDCMpjYnKJ2c3+GkpruGipqrdnGz/SvS9hSJX3iH2a/ANlqKVZZYQOCzymEbF4wzshH
	xxZPtqyU9997Bj/osYuS/s+KItf7NA3hDrGrw4MvVNb3MzibjEUKOSGXquiqLSbvlstRMngudI+
	PsDFFjsKj2aPQpGByi1VntWlOFry/EyS406C9HasnH/zkWOBc5mUvzLbAHPx/j0GtZuRynYkovU
	WFbUmocRNHOcs+zxnSUXwZB6MFQlDTpfyWur9AG2JuusxP38HrbV694wRYpt9ZazeIs3srjGLaH
	ScslFajPRpotuwb6X4Mt63IZfM/XWCwxLBEvxhy+GjCn5obtQEcUOOUXL1eaLeMQQt90rFKSLVm
	nJApeoDrO1U6mOll1tfslci/ETk8j1bT9VdzCLgOK0Ux6PDUUkQxAzKy/wVVKPpkFR+qshUCzsv
	wnZ4P1cyxd2fk6jXbD4W9J0S/0k=
X-Received: by 2002:a17:907:5c7:b0:c55:64aa:921a with SMTP id a640c23a62f3a-c55e936c158mr301583866b.3.1797161680159;
        Sun, 13 Dec 2026 03:34:40 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0ef8fsm947498a12.21.2026.12.13.03.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:39 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 12/25] bcma: core: Pulse FGC after reset on d11 rev 128 to 132
Date: Sun, 13 Dec 2026 12:33:47 +0100
Message-ID: <20261213113411.2139181-13-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

The vendor ai_core_reset() calls _ai_core_reset() for both master
wrappers. For d11 cores rev 128 to 132 it clears force gated clock
right after setting it, and pulses it again after the reset is
released. Do the same on both wrappers.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/core.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
index 1cda615a5a21..438a771f5bd3 100644
--- a/drivers/bcma/core.c
+++ b/drivers/bcma/core.c
@@ -80,19 +80,40 @@ void bcma_core_disable(struct bcma_device *core, u32 flags)
 }
 EXPORT_SYMBOL_GPL(bcma_core_disable);
 
+/* d11 rev 128 to 132 need a short FGC pulse around the reset release */
+static bool bcma_core_needs_fgc_pulse(struct bcma_device *core)
+{
+	return core->id.id == BCMA_CORE_80211 &&
+	       core->id.rev >= 128 && core->id.rev <= 132;
+}
+
 static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
 				  u32 flags)
 {
+	bool fgc_pulse = bcma_core_needs_fgc_pulse(core);
+
 	bcma_core_disable_wrap(core, second, flags);
 
 	bcma_wrap_write32(core, second, BCMA_IOCTL,
 			  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
+	if (fgc_pulse) {
+		udelay(1);
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | flags);
+	}
 
 	bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
 	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
+	if (fgc_pulse) {
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
+		bcma_wrap_read32(core, second, BCMA_IOCTL);
+		udelay(1);
+	}
+
 	bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(1);
-- 
2.56.1

