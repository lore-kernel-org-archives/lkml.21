Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976513;
	b=kQ8NhNq+Nx0UebyVH2REwaiaxJA51rdrnIxh+OJZ4HuxpN+U2GSf4i1kv/gf841At5iX
	 fThpHcEHTbR9tTt3bpsZ2KccbhpbX8xj74YaQdI0Yz5V8ntFbCjHH4SEog0UDKbEFLoVu
	 tPEqKQOzuz1SP6ozum5MiEHUEezdDz+ZtKilUVjsZljiCX52i73kL7dbriHTCexpXuZxB
	 FMrQNSEYpFPsDH+PMG6aPrVXvPe6QcQ5XpSR3jAbMMhj0BK+pjDdvw44K5eTQDcbiBWbc
	 u8KfuZzCOxjM2CHUCFtRhdMQDqYcTMPjeOlq65gH8NWL7U+IQlv6+6+4DiXAUkASmyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tD7ocdrvG49dC/Yp9xOb8aGCgcMbQYuzV7Qe9nP1+lM=;
	b=cnRNBArZxL0X/YITpm9yEx9QosKJtZJVtusoejBhPyOyFgzmOF4P4niPUALcxcr8m2hZ
	 wdy0cOnmu2opMZXK6uIV0uFH1wpmq5NcdXKgbIwwY75D4RaxbgnpU+L+YnfAOB0gOP+Re
	 O/lrsghMOau928zPOWaJeEabuv+m1W1LhWKp7CTIZks6XC4I2+hWzax2aZgYU/+jv2aME
	 vycYeAayycg0oE1bEvY6q/XGJRrwFKPBqEkpOzGNQRjvDQ/DJBy4GK+NVwzedanusHZPc
	 o9AnwFqWDxQjCAZzGguqtCOqjraggdR2WryU7Bq0/2E9tvJIfq/K2kfW4B1wLzKSCRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="g4xd/Eb1";
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E02606A680
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E02606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=g4xd/Eb1
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so1338745a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976511; x=1798581311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tD7ocdrvG49dC/Yp9xOb8aGCgcMbQYuzV7Qe9nP1+lM=;
        b=g4xd/Eb1EdzenpLZA/UggH1UGATXId+q8AnEY2llGPUu1ezBpYCRGFysinsZzp4xYs
         ALuWoDAJjCwwA2OqWFvg5pbo8w1T4goOPT9AR5acnNeJefcsM4bWF7eR3aOq1BXDeQJb
         4UQT9LUNf/IltQUiuV1xl3EZTHwk6Qi6+1MaR/oDPVav56I9SL824DrN+v4w55BsK3Zj
         wrt37wENDFRtNxbzYsCNudlaUKXXwlmVXyXVSCzMBscaV/sjNYln/fMkk1NbUYKBbO46
         9E145fWcl5k+p+ypGRLWDCmbVU9e+g1eurdqlu5EQh7kq5+zpBR7/Udvt4v6eFjxpghu
         sLvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976511; x=1798581311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tD7ocdrvG49dC/Yp9xOb8aGCgcMbQYuzV7Qe9nP1+lM=;
        b=cAgq1wkMtzW1EAnEXfDu54DcpFXsqzydBxIrtBq1Z9DyJK2ZEgpTQb5+UMcxxgOBTG
         TZVauo4XcHyCa6hDC+MNPKjtPUG5M1buUV72+RENBAgbsh2dn5W2ItPCAs2H1qFEFA5f
         VjqQu1i/CVIIGUuTREBOT+tN2oKAC3CmwRYX1KCNWp5dvpI3roXFBGVFgM+6pk5cuSDy
         Ub8sbK3Zv98mBr2yd0NkWjmB966A70zZlMP9PRnZjDVyv8bSgxmSiqq5BsJJ39DKWT4E
         1wxCYZj1vgIAk5/ZHtVKhG31NzLlc6Eh/Fo4Ou/w0PFzvVwmHaDiyCHkPj8M92pWi7QJ
         1TxA==
X-Forwarded-Encrypted: i=1; AL+hErGPzO+gV5WooMzuCzmfD2iqyXCJLGGgu8tqbluajY0apPafK3WCb5k1kSyj2nFIV2sVFV1iAPi+lr2zRhw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEga2Z9cPR3hyHfATrAoa2iMWUSk0QwoXU6mr68+v6BVFh00YbW
	YjP98LBPj5XF+BoBusd/DdC9GJsqrMrVbYZrObCJhIekMgobLVA+QAfDq07N5/5NWA==
X-Gm-Gg: AZFdTZcXImUravXnNwv4JQBzLx74ig0vhq7+CtyBQsjWUj9/FIzfA3aXwtOJrfgviOi
	ejSoAxETVKrcLi+VWGJpYtuQiSOzuaZe0M4r826Pc2eV2qtR7SAG6TYmlFuWC7IHiEbRSBVdjWS
	9y29rnCLAzlIjccIWCtar3FGyKlbUdwgvBZ+dZJpompSXdT+n9cEY5W8/jk+jj6QXxE2Ur4L0RU
	gPDjvFnRYRrSwPTF506kzy5xUQXe7ic/qPW4jKCavNDyc9Cten11NfOhlH/30OutFdGkby7kjNY
	gX2eU5CnbSRpPGTzYU7+orI5b1SWW2A2TU27UbFgO/lLmdnEdjjNhiW8PD7Te/WLUsstynr/g++
	CQSnRe1HRgrH91rmNUUsABkxfy3H3BogrIKKZLfBWV9ok/PJxMgYFRas/inMJgrSravP2E9C1/o
	+kCkwWnPG9kz9v52Jx1NKbfsQBdT6VZCNFbqDhSQhi5hN2/XaA6GbnBvkWE68fOOFev4brPvP5Z
	snwCgp7nnhEKc4dWUdm1aRJH8a040O5Zjf5KSIUE0CIKqZoZZGxoLrm/K9kYYJ3P4koZczjksBb
	O+SIg6dNHes4Zn7DT0zC0s3KGBnsN/5Q4gsrgiyI5n7CLA9aAtgIXRBTKfU97WA+UgJzBMfoshd
	w4oRVgWlTA+NB69F4YK1VWmb3rGFe4pPUP0+hejDqPYEQzNqGjSdnO4/nqUrAK1InwRZZXDEUGs
	XzbjJ2peUENpC8o3HJ66P6C+oZum1PbZHZrZFcH1vn6H4I8KWl4uhbaJTDIXwhNqshbqynkXtQ1
	iyfq8ur2vrdP+ZXHuvlYKaf1VUMm3ATs/VH3oRwsmG3BkLCxLH4zJ1dghPaeng9A2OCEqiXZT3D
	GXFPfu+1eApYiOdZC4wUWymtr5O6SJc=
X-Received: by 2002:a05:6402:e02:b0:6d2:398c:34d1 with SMTP id 4fb4d7f45d1cf-6d2ff4ef84emr2044860a12.16.1797976511044;
        Tue, 22 Dec 2026 13:55:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:10 -0800 (PST)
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
Subject: [PATCH ath-next v5 06/15] wifi: ath11k: don't disable ext IRQs twice
Date: Tue, 22 Dec 2026 22:54:48 +0100
Message-ID: <20261222215457.2646267-7-julius@bairaktaris.de>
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

From: Florian Maurer <fmaurer@disroot.org>

ath11k_core_reconfigure_on_crash() disables the IRQs at the start of
every firmware recovery and ath11k_core_qmi_firmware_ready() enables
them again at its end. If a recovery fails, they stay disabled. The
next recovery disables them again, so the disable depth of the ext
IRQs goes to two and the single enable_irq() leaves them masked. The
DP rings would then not be serviced after an otherwise successful
recovery.

This is the same kind of imbalance as the one fixed for suspend/resume
by commit e56c9d429ba0 ("wifi: ath11k: fix unbalanced IRQ enable/disable
during suspend/resume"), but caused by a failed recovery.

NAPI already handles this: it is only disabled if it is enabled. The
ext IRQs are only enabled together with NAPI, so only disable them if
NAPI is enabled as well. The pcic ext IRQ code has the same pattern, so
change it there too. The PCI CE IRQs (ath11k_pcic_ce_irqs_disable())
can have the same imbalance after a failed recovery; they are not
changed here. The AHB CE IRQs are not affected, as they are enabled
and disabled through register bits without a disable depth.

On IPQ8074 (AHB) this shows up when a failed recovery (forced with a
test patch) is followed by another firmware crash: the recovery reports
success, but TX completions stop, TX fails with "failed to transmit
frame -12" and the firmware asserts again repeatedly. With this change
the same sequence recovered 3 out of 3 times.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Fixes: f7a74e131d3f ("wifi: ath11k: disable interrupts during firmware crash recovery")
Signed-off-by: Florian Maurer <fmaurer@disroot.org>
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/ahb.c  | 4 ++--
 drivers/net/wireless/ath/ath11k/pcic.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 27d01411b6e9c..3ff7d5f27f5ea 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -235,9 +235,9 @@ static void __ath11k_ahb_ext_irq_disable(struct ath11k_base *ab)
 	for (i = 0; i < ATH11K_EXT_IRQ_GRP_NUM_MAX; i++) {
 		struct ath11k_ext_irq_grp *irq_grp = &ab->ext_irq_grp[i];
 
-		ath11k_ahb_ext_grp_disable(irq_grp);
-
+		/* The IRQs are only enabled together with NAPI */
 		if (irq_grp->napi_enabled) {
+			ath11k_ahb_ext_grp_disable(irq_grp);
 			napi_synchronize(&irq_grp->napi);
 			napi_disable(&irq_grp->napi);
 			irq_grp->napi_enabled = false;
diff --git a/drivers/net/wireless/ath/ath11k/pcic.c b/drivers/net/wireless/ath/ath11k/pcic.c
index 2259adc3bbdc6..2e7dfa8388b01 100644
--- a/drivers/net/wireless/ath/ath11k/pcic.c
+++ b/drivers/net/wireless/ath/ath11k/pcic.c
@@ -455,9 +455,9 @@ static void __ath11k_pcic_ext_irq_disable(struct ath11k_base *ab)
 	for (i = 0; i < ATH11K_EXT_IRQ_GRP_NUM_MAX; i++) {
 		struct ath11k_ext_irq_grp *irq_grp = &ab->ext_irq_grp[i];
 
-		ath11k_pcic_ext_grp_disable(irq_grp);
-
+		/* The IRQs are only enabled together with NAPI */
 		if (irq_grp->napi_enabled) {
+			ath11k_pcic_ext_grp_disable(irq_grp);
 			napi_synchronize(&irq_grp->napi);
 			napi_disable(&irq_grp->napi);
 			irq_grp->napi_enabled = false;
-- 
2.53.0

