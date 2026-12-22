Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976520;
	b=sr887LplCgVtz5rZoFiV1f+aPUuxnMqcmgMG+8uvPW/nw/4fAhGDKK0ON9cpogELi1xE
	 UAzMTa9HzFfixeMgaJ3F7R8Kq76UvtimNeOuWTXkPtpGUtv1e3IIj9v+3SvAUBbqK/za/
	 Zik6EIL3bNRrjkmuYZBpNbHE08n6djzPvzUddb4hJDULkYAaVzYg2yP4pT84HmV3NiREF
	 zGCuZTISKp9WgqCtxUrOF4FhCM7H0Q5hpt4MjnoWAzEtZsogbVIll9EGHsfUZGoXiF4by
	 pNPeildNVW7arCu53Q/WahDjZTUc7vSALux43HyhYhvRyetI9eO3kXBOoeYovMGaZeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f18Qr7t7ng6hDdu/o2WVm6A/wukp1vefngQtdbV7PYA=;
	b=ydNQPQscnCpq6WSJMqWVTb5qSPRWTKHf9QCJDisrlfSVPV5sY/n3cSszyP/whC/I/Qyu
	 VMHckERBMzILYBmZF/0Mz6OavsXyuhqKRMjd5mt+NIj3AzApjukyo7Bs8q2LZSyBmjZAD
	 wUFVDkOwl12N0FNsLit6GVbIozCoLW+yVq7h4ReLkE4lzcJPvWWWcazBXGVemidEgBkMc
	 u+TZ0U7+WPB/G/Mx4WdP+A+mmPq+ZrOjEFblFmmODC1TWKyXQ+1j0hQTcR7fAh+yKe57m
	 Ihrjxe7ygA5Kn32rfSuAg6YJ1fhTxk3aR8yLW2PNdxN3q1w0nXPHaD2ShpJSVnj/+xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=y5++PUxg;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12BE6606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12BE6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=y5++PUxg
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso1273962a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976519; x=1798581319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f18Qr7t7ng6hDdu/o2WVm6A/wukp1vefngQtdbV7PYA=;
        b=y5++PUxgyudQpogYa1n/PFBnMh280YT9pk5R7h9bQpHFXM9J+dOe+yQUGoJpacI9hV
         jzD/RlYrSHpZy8FyusEfzNLkcxg6OFmL/thp3vmmwpk5haoiUMSaEUUVvnh0Q3sezqIj
         A6UnNpnsW3v7iOf5sSqjDu75OLAt5DYW1vvAgugrrrQh8WyKNMGb1GUfiz2eruNvbFpx
         cerqsZ92Jot2VjD7AAQuCkgew7X4ZcMNWZo5TMGMOBFfcOpbHUE+WBnYy5zfdeJa1lG+
         NwZuxWaGE/eWJkGlLG6InUVRZGbBA2QXqfdw0rScBNHJtP8Ttwa4wEHz2g7owEq4psMq
         HpWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976519; x=1798581319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f18Qr7t7ng6hDdu/o2WVm6A/wukp1vefngQtdbV7PYA=;
        b=i1p0u1x5dgvn7BXZ4ohHdWvAOp41LHvKx2Z//ar4uYUd67tScLAOIhDcL9QqQ+Lx24
         2LScwahL2/Ul59cRIdl84h6+7DPChuoHWEo+pHxkz4Y8lweLV3JjLT+kYvPgj43ds5yw
         Y/12Epn7MyDS8KzLciFb5jZ21+Wa4rtcVOdE320+KN0iHWS5PJJ9if0KqfJbhK2vLgZU
         dliT97CfNOv2n8ytLcViEx6K23Cly5If4SpA3MZm/9LAiBYQjxGN3dxLXj0HiUDb5nGy
         Q40kaiwSARgo/zpeeuOVBtJDf4Gk8D8vzCQh1QGMg2lhOrviFCrcvnqz7oFqLkosxc99
         2bew==
X-Forwarded-Encrypted: i=1; AL+hErFwPEXHOa36bR1Jcayl+Al3XmXmWt9jArkMHVtKQcAlvD0PB02jPFulTshXh2/hhtBcVy+3ZFWP97YA8eg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOyOgAMz2HQ1vimpN803jMhUA80/wVjD4DHKvPwwOJLbKMt5Z9
	qCtd/C2b50OMNaAGTT+Q0SaNn125Il6km0edrPNrPAibWpddSsEnQcCeTV7S+NV/LQ==
X-Gm-Gg: AZFdTZcvTDVc4QzR4RuhFSuGZzIIefDlTl+P9TZshdQZZn6SVRKwbTbdSHlMKBRhW+B
	rRpceXs7y9rSrtAJz+sZWkGr3JpYFmmJogDA/lbnE+oGTaM5SAXW52qce1j8TxaLD7s5Or/q766
	DIFrYYY2Eq8frDJL5LxTcwBZh5aJB5WiiRlCc013c2bXsOXv4aCwt6hEKXW5LGFCiTKSb9WhPH+
	9kl7JjgmFJdyDgq68Kv1jstkqvlUkHibpuToBuFtWwHpZQIhEujjjGP21kxqbguX0kp4jKUz1iq
	nfGtn1fiAO/r/i6FyUm04TTngJPOmAtq2xQ2VJs44fEqoIS407fm8Hn7+AHwMoifoVOuhOqI55C
	honT/4vekfCFJCMFSgUYLTJGn8Ws/qzd0JQqtca/dzIun0CGVqdNHDSMKRIt8+K/ISc5FEPs5EU
	69MU0LwguQgvrnXh+bPDNKn9EezNRRLIiqIddZd/rclFFIE41X6u3ahDLlfNZAAQHz9PVaihl/5
	JGlLhBhSVTzjd8G/oaiuc6W67FVzg5iSEydVP5wZBRDFMlY1Jfb+PDnaxIw1DUPgOZ7eeqppvA/
	VLfhV/t4Fe/CNjR/kGpc7ucKNKzWElhV11a4lBC7Nd5ZZvfCi1Yv3dyiFnIaHT6qeDFzlcbyq1R
	d/i57R5sOMf0kChiv+1AzTEz8Qw/veoFYfoMLF2ZjCL6YvpPTViX7eidd1lRUndu+ZVSAi2oeyf
	oLdciFXandpUHs3E7f6j2zbWU2z7919nRkPFmlabMGpYKxiqjYm/NY3nocIA7+rXJXH/cgbORJK
	c+T81MjxsUROf8WisuEoYgkcXYd9M7IlFuE3XXZ/6jnTO7auV3TLbfH2ai+xsl+eIHGbNo/CjyL
	UDUmAqHLn0a6ttXKk/3xFYJzoU64COo=
X-Received: by 2002:a05:6402:2105:b0:6d3:1e46:d8fa with SMTP id 4fb4d7f45d1cf-6d31e46dc12mr1950970a12.13.1797976518636;
        Tue, 22 Dec 2026 13:55:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 10/15] wifi: ath11k: ahb: configure the IRQs before the firmware is booted
Date: Tue, 22 Dec 2026 22:54:52 +0100
Message-ID: <20261222215457.2646267-11-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222215457.2646267-1-julius@bairaktaris.de>
References: <20261222215457.2646267-1-julius@bairaktaris.de>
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

ath11k_ahb_probe() calls ath11k_ahb_config_irq() after ath11k_core_init(),
which has already initialised the QMI client, created the debugfs
directory, registered the PM notifier and booted the remote processor.
When the IRQ configuration fails, the error path only unregisters the
SSR notifier and frees the CE pipes and the resources below them, then
frees ab: the firmware keeps running and the QMI client, whose callbacks
post events into ab->qmi, the debugfs files and the PM notifier stay
behind.

The order was swapped by commit 166e22b38aa3 ("ath11k: ahb: call
ath11k_core_init() before irq configuration") because the ext IRQ setup
needs hw_params.max_radios. hw_params is now set in
ath11k_core_pre_init(), which ath11k_ahb_probe() calls before it maps
the resources, so configure the IRQs before ath11k_core_init() again,
as ath11k_pci_probe() does, and free them when ath11k_core_init() fails.
Nothing can fail after the firmware is booted then. The SSR notifier is
now registered after the IRQ setup, which it disables on a shutdown, and
unregistered in the new err_free_irq path.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 166e22b38aa3 ("ath11k: ahb: call ath11k_core_init() before irq configuration")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/ahb.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 893a3270394e6..736fd368f8c66 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -1285,26 +1285,29 @@ static int ath11k_ahb_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_ce_free;
 
-	ath11k_ahb_register_ssr_notifier(ab);
-
-	ret = ath11k_core_init(ab);
+	ret = ath11k_ahb_config_irq(ab);
 	if (ret) {
-		ath11k_err(ab, "failed to init core: %d\n", ret);
+		ath11k_err(ab, "failed to configure irq: %d\n", ret);
 		goto err_ce_free;
 	}
 
-	ret = ath11k_ahb_config_irq(ab);
+	ath11k_ahb_register_ssr_notifier(ab);
+
+	ret = ath11k_core_init(ab);
 	if (ret) {
-		ath11k_err(ab, "failed to configure irq: %d\n", ret);
-		goto err_ce_free;
+		ath11k_err(ab, "failed to init core: %d\n", ret);
+		goto err_free_irq;
 	}
 
 	ath11k_qmi_fwreset_from_cold_boot(ab);
 
 	return 0;
 
-err_ce_free:
+err_free_irq:
 	ath11k_ahb_unregister_ssr_notifier(ab);
+	ath11k_ahb_free_irq(ab);
+
+err_ce_free:
 	ath11k_ce_free_pipes(ab);
 
 err_hal_srng_deinit:
-- 
2.53.0

