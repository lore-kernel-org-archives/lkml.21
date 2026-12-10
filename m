Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861810;
	b=eshRGRmFYRU4ouGOZ2Oa1JtsQnn215gBgukzHL6muuNs8exbVUlB/o8MUa8ZBZeUbcsq
	 MFCsZqK0/0i9wa4nVVJD9NYB14CfGB3beVZm5pZalNTNk5D3o9gYznFCT954VgTsI1tIP
	 4Fp0W1sWwRlz8v59rl1wxYJru97+TcWztGeCecs9X6uMtT47AliSFeNuaoNKULtc6bw/v
	 L82Vy5ZpccUnX4SmGKvdwh2K1lWvjesgLW6OFXwRxMGuyVuwIZdm/qlLe3tjB1rcFE2f0
	 BqJepGsXHyXNqX68Pz+K35m67c8qkWUPyUV2M4cwcvV6Mh+PWjDh1HLVuf/m+fgdzLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jthb4KgOgp5bIKcFmwkgHLx/6PchUlC0CAyjm8b+0D0=;
	b=p/rKG45FjbNtJv809UgMHD2jwhEJS/03CjTKT59ayOrkXtvf0TbZ4gIqmDrnmXGXu28G
	 /B+Xfna9uUYmiFnXkcESt3Kk5kCzxhEtkoYZ074kymKjNGRA+UrGhq/ANXHapgzUhbiHm
	 OxkYtNwLKei8gyeLk3dGEZUbhouephG++1+cH8XtoGhQjROEI+qQPdwNxsJuMDHB2Voeo
	 jz1pAfpkbGnnttk0Tk0hX2D4QxHsvRYy/zOcfMpMtQk7/qJZ01vnaBF5ETvsnqN45pBF/
	 3e0ASUK/NgNyuQYpgREOdLknJQe7Y3kZYnxKsDpDQvCml40E5+Q/1JPY86TqMiLt1eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhT8CHZH;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A986606A6BC
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A986606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhT8CHZH
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38692f62b22so3123152eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861809; x=1797466609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jthb4KgOgp5bIKcFmwkgHLx/6PchUlC0CAyjm8b+0D0=;
        b=AhT8CHZH9hkJnpA5QOZEClYSw/WL2uieMFkNnbJWIBSHbIuoYl/RIuvYNlQRjEzHTV
         nFW715cdVCLfIB+kw2ZCfOqe2XVbGEUqZLSTwzyVWc6MMsQcuhwJbcLNb6iNt0v1jQ/b
         maTNrcuGcHTbUCf2rbp0YUCBNNpHoC6ItwVVqfs3lu+4B5Hxo0g6pP0prD95HIcmA9fv
         ebbcQKwBfl66ML4ygMx003ROA+JkqQ+SCbyzcGxfEMWTc0aMSCABtfLKr+Laby6Pt9ar
         2hcB8ntN8cMG5y8xsfi/MxoMlWaI8R+o0y011T5tusCUxTYQqpKx5XcZeUByrQYuJlaq
         ZCkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861809; x=1797466609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jthb4KgOgp5bIKcFmwkgHLx/6PchUlC0CAyjm8b+0D0=;
        b=y8KKgAOWS7qPAWM/dmC6cGhIRhE+AMHSls3sBYUfXuVS2U5A7kuxYnoKMGT6kms3er
         zj1RgVvZ+OYeNQs1kM8s3N28CUCjYmUUNpMY+0dCElsMGbKneRVXPQJ0wMnyLe7fQBK7
         NzSPrbcSXa15G+AQNuqm+fMImgJejRI7FKa6mQ0QJKhOyhEZX7PrvuA6nsGAYikHOZzi
         7yPYfZagi8fIKK7yeFqeYEOLl2wfFbWKZmr36QmEZ0TGfp7hWEl6qeuK2M0BMGrEcG5o
         aXYZuJlAhvWi0/5+LH3zLHDGsR0zBo67aKvqG7kRrY3QfX5afw8NE9JKhuOQGHATmh7v
         e3hg==
X-Forwarded-Encrypted: i=1; AL+hErE+ZVPB7oQzAvWS30pXZwaI2LWjFrVb5MGs0N23Mtwx9OUFkoCI14VfSuf1YM/thlM1YCDx2R2v61nvCBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGF7fYynHi9ke2q5y76klZFy6OnpyxeNlGi9tsysyLM7z2beyE4
	kOosiObw+ppKy8gakSvr0wzvTAZCcGHw+DOc1fqZm+tFAmCn9y3eJsIz
X-Gm-Gg: AZFdTZc0jHbjsAx9cTRuZPFbrDVOJcIfiCpKyF7nK2xAXJHu5VksUvhypdPhahn1PHL
	v7maxK2jWIVAGXLKW8BqEWswY4S2Csh/i/KxB5axpXhHXJzf+XI4Nkc03onke4p9HZnLuh0LBMG
	+OoFS0rCVIGfeebc/IYBGQ0SAddlDAg9THqwKF2VDzamebOsWbIbxCOjmwk66xJFf41fuOCkGjF
	0MLn+ihsR9jETsafhOFeiQQhiy3hU1K2ieqvu2wxrdzZJHolpkLe3fs+V+3ExI36qT+WN/Cj3pA
	cGDjExZN9cxBSX4SEQVRCKcqCTUC2Yg0MPT37yR07IpNI6IC6/Rt6LPTBAvC4RzKJyU8eUjZ7r4
	txQsMHyQwo4mZJ4BXBXo8BJfYQNx9CLWb1y3gAuRGdDjG2l+AbH3HOTXMi+1DNvtw0x0brtTXsc
	VDVhw8GzbDXjDwX/ZPHfrAjFNr4e+l/bZ2ijYrdmtTy48e2sO5hb4ufqzRKWg+Lj2SbMoiI5LcB
	sT5ob4k3qU8fhi3QVy0DnNCShamEidW/04sYa2Ehs1FMwBiJOTtd0OQz9V1MvFkDzXaBWUeq86P
	IPyRp37QxCTuZjTsvPmDKLzKJTPkFPCc6ZJ70NkZ4ikJ784cUAjQnFH7+Nuw6XFR95Id5QC1TV1
	8CS22iS+AxFvadb9oAdllvpPB+3Y5r429pa5O8ntbsF+wpdQFNcU62dpvKEyR3srSw5VNpdZIuA
	pijbqPD5EMMzkZpI4BzZCv3l0=
X-Received: by 2002:a05:7301:5403:b0:386:a1ae:6762 with SMTP id 5a478bee46e88-389bc566cd9mr3952236eec.36.1796861809358;
        Wed, 09 Dec 2026 16:16:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:48 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 7/9] wifi: mt76: mt76x2u: don't calibrate the channel being scanned
Date: Wed,  9 Dec 2026 16:16:17 -0800
Message-ID: <20261210001619.110708-8-rosenp@gmail.com>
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

mt76x2u_phy_set_channel() clears channel_cal_done and skips the channel
calibration while scanning. The calibration work runs every second
regardless, finds channel_cal_done clear and calibrates the scan
channel: it stops the MAC with mt76x2u_mac_stop() and runs the MCU
calibrations, about 1.15 s on an MT7612U, on a channel that the scan
leaves again shortly after. A single-channel off-channel scan took 2.8 s
instead of 1.5 s because of it.

Skip the calibration work while scanning. mt76x02_sw_scan_complete()
queues it again once the scan is done.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
index b63dd7f3ee80..b11a11f817d1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
@@ -47,9 +47,15 @@ void mt76x2u_phy_calibrate(struct work_struct *work)
 
 	mutex_lock(&dev->mt76.mutex);
 
-	mt76x2u_phy_channel_calibrate(dev, false);
-	mt76x2_phy_tssi_compensate(dev);
-	mt76x2_phy_update_channel_gain(dev);
+	/* Don't calibrate the channel being scanned: it is left again
+	 * shortly, and the calibration stops the MAC for over a second.
+	 * mt76x02_sw_scan_complete() queues this work again.
+	 */
+	if (!test_bit(MT76_SCANNING, &dev->mphy.state)) {
+		mt76x2u_phy_channel_calibrate(dev, false);
+		mt76x2_phy_tssi_compensate(dev);
+		mt76x2_phy_update_channel_gain(dev);
+	}
 
 	mutex_unlock(&dev->mt76.mutex);
 
-- 
2.56.1

