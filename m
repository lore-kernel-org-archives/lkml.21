Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951120;
	b=fn+PuCqxZXG5EeHtadL+fqpeCvy1FwqIU6zUjjUAS8hnABo/ZkykUy5J/CWZJhj0N0Ad
	 55RRMoCqmy6230ocRw7rGex1ELAtiUER186Xfv3sRD1J1Amo54kpIYfRzpB+h/VgEaYXa
	 LacN12i8BS3dhFlVe1V9f/mpRUFGmERDjOAMjSAYPHBRDk9FRiy0Qh2VPiw/V3x810Yd/
	 vP84gVNnymzL02EzYMIctFrD7nELEZ56TF4oC4L1hBV7uPaJ42MtFgtrbOxaZGLBA+Zuk
	 tZnIHKu+jLOXGKMxma7mPIClNk4t4F0pW0XR+ha4TAN1FKFOopdWUNnP6BU4nqXSY3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/lI320cFILZB2i3mzKt0Vn0BX1HctTSVqlMkxLNtGws=;
	b=bINP0z9+pU8mkcoMGBCiErQ4UgHeSA7JQ9t6nyG3brM9rL7Wg+U4q2OM8kREIcPmIjDq
	 7uejpOxgI0uPe54IMc2Xy2JGAEvtPuuSRGqOWRazGgIiOTDQVn1lwgl2Hf93QOEa4O2Gq
	 kpT+BvsWPKY/V5QgM0RFwrqhHRf8HuaVF4D0cbSoqlvo/fIgsh8aJPqF9F72/5/uy5Cb2
	 47vjYtq4KLBV4p7EaILfqekkMOPfvLqIbDEk9T4WhhXpNT/0jwb1qUDkmmGLsUqZu/qlj
	 x40/vCHnzeEz5rrYQECl5wD1VqylOkCrdyOiumkf4WvjbtvJ84k/DuM/v7Bn3ELalzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bzl7MrMD;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29765606A69E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29765606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bzl7MrMD
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso194780a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951119; x=1797555919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/lI320cFILZB2i3mzKt0Vn0BX1HctTSVqlMkxLNtGws=;
        b=Bzl7MrMDfrIgQhxEZUtjSWRMzghJfPphPV7iUxHEqr0YZreUqdaGK03RFn1d8HQASq
         BWsXdM5fdYl/qFRZtMFE7z6zY9JEP+3Pb+RLbHE2HkLfewj5NXa//owO5nWhESlyXhpD
         fFkaA80pDS+6B9o0B8jrQoDUSfA/Ut7Uwj7hAFvLyHnMLaa5hXEjyhTQWZF53ZNqipKM
         6pM2R3ubiEhmHl3ePBLcR5gYzVnZgidWxIobvrfoAoCT35X8TTzPVnUiR/tfpXERfSW6
         1zB1kn6Ttg/MeIpPcg9LKx+IgazXAcVOJnnOcScs0TNRIfFmU3keXxbDFQ6dzjkSK94M
         gKkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951119; x=1797555919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/lI320cFILZB2i3mzKt0Vn0BX1HctTSVqlMkxLNtGws=;
        b=2XrNVvQ41HTMTf5kl7r7+3E0k5C0uUA4ViePray2nzRzdLIoXx69mtSATG7J3IAzqe
         a7ndfX3EOZV1cvfFSUazWjL+fmzkMpEKtW3ATNP2UGLGi25ok3HSr4lYeYWx3F1kG/2S
         vL8QF8NqfDxo8O7vXAbUWCHZHSgi5jHm7B/u8TJyDZwYQlXgwVfxqzVe8SEOqSiU6tqx
         Ii8DkGnDT/pLAHYAbaPixVRBwDIfasNSkBoxNaqPqIM3YgN1r8E0qcCizFPOrBQJaIYm
         332rEJ4xdVC1Sldn2ygaX589rRnFb9u5BTugyXGgH577n6oH82n0u3A3gH4OpOdrNNKO
         Z5kg==
X-Forwarded-Encrypted: i=1; AL+hErEWmXRFkME4JjsKF6AeFP35CxuMzuu2K7xw9WPB/PIJPsTX0ICZsGtuNdvhRGLkIGxivqYM+nvS1XDjb2k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwnDWeaL51/EppkWVLmG5tbDSSppWXG2LMsvy5s+hMrF7YwRAl
	kB3cBGVgRbxkc8C3nv0lbrMyZZrMebRqet2u5UBJgu6u8dz9BfrIxCqc
X-Gm-Gg: AZFdTZfdZXiEVP+uwFhXhMzT4586Y6LqE47Xhn6eJHBNbFdgyVkWx6icPmLkJmX3e56
	vRhO7BD/OA23HpuNiYl8oESc3YD4D/tELicJlXEUafmNniJKpPY/PBw/RJPxyYRB5xk2Djx3AEt
	R1I4qQx+6sARG4OzMVIMLsKgQNuBw2uLwzuXjrVafoyKjgB80mkpNL44hWeHJcqQbg3/VvMWNG3
	ZcUTXxT+Oc7Bmfafhyf1t5h++SZc7bqM63ntoGXf8b/NW6nxjQM+/QgF7KB26k5x3jwd/Yu+ajE
	YQlmFDQ3p8Ofrg341pelWNgYoAMStSRdPglqv/b6aLl6XrnrTXKz7jqmytUgRc6rkps2WPr/0bZ
	qBkLHXtWrrgDixylwZGoOwLy6Xdj5YNsM3sWeSs7mpsh/SPqf9AipVnifaZ06am1PNciCZQhf/T
	TIgAggqAqUap48GWjs/ZfsjSq6X+f7zGVFhXgY9axirB/R9PFdmPG25MJRww1vaUoED655pEMlh
	Ddwqy2FqhUTQz2CMvZuD2Nd2L4H3ejrpzwRSRHfRofKKiadq1uq1iBQYYAuk4XlBJNEYvYRA7Sv
	n+X21fIq3F+lqxJ6gAVNtoPKihhB7tLp7AqS2s2456khI+wmWbzulqcQiPReXYbsckG7617M4Sz
	yrKHuyTxeB6XzCdfwXim0gJOoZp4MSYpDx1Mplmh2OVAX5j8KbuZxAcItxfUjXcXNQvmV5r+d7t
	EtJCkxx/oNe+D99JNMZj51XKtRWEtrkY1zt/yM05O2qP7p0Pp2WbaBYtvhGUU=
X-Received: by 2002:a17:90b:568d:b0:3ab:9c73:12e with SMTP id 98e67ed59e1d1-3b8ba1c7245mr651896a91.6.1796951119306;
        Thu, 10 Dec 2026 17:05:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:18 -0800 (PST)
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
Subject: [PATCH mt76-fixes v2 6/8] wifi: mt76: mt76x2u: don't calibrate the channel being scanned
Date: Thu, 10 Dec 2026 17:05:03 -0800
Message-ID: <20261211010505.625785-7-rosenp@gmail.com>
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

mt76x2u_phy_set_channel() clears channel_cal_done and skips the channel
calibration while scanning. The calibration work runs every second
regardless, finds channel_cal_done clear and calibrates the scan
channel: it stops the MAC with mt76x2u_mac_stop() and runs the MCU
calibrations, about 1.15 s on an MT7612U, on a channel that the scan
leaves again shortly after. A single-channel off-channel scan took 2.8 s
instead of 1.5 s because of it. mt76x2u_set_channel() used to cancel the
work on every channel change, until commit f4fdd7716290 ("wifi: mt76:
partially move channel change code to core") moved the channel change
to the core.

Skip the calibration work while scanning, and don't queue it again
then: mt76x02_sw_scan_complete() queues it to run at once when the scan
is done, which does nothing while the work is still pending.

With this, a single-channel off-channel scan takes 0.77 s, and the
calibration work runs right after mt76x02_sw_scan_complete() (traced on
an MT7612U).

Fixes: f4fdd7716290 ("wifi: mt76: partially move channel change code to core")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
index b63dd7f3ee80..0ff44d8020e2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
@@ -45,6 +45,14 @@ void mt76x2u_phy_calibrate(struct work_struct *work)
 
 	dev = container_of(work, struct mt76x02_dev, cal_work.work);
 
+	/* Don't calibrate the channel being scanned: it is left again
+	 * shortly, and the calibration stops the MAC for over a second.
+	 * Don't queue the work again either, or the immediate run that
+	 * mt76x02_sw_scan_complete() queues would wait for it.
+	 */
+	if (test_bit(MT76_SCANNING, &dev->mphy.state))
+		return;
+
 	mutex_lock(&dev->mt76.mutex);
 
 	mt76x2u_phy_channel_calibrate(dev, false);
-- 
2.56.1

