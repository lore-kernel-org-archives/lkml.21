Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976531;
	b=GMNC7cOEdAiX2YZ7zU18Z78KCXo0SQiZIeZNZdKOm7yTksYRAOEwCXBjSNnjMt/6lOK4
	 ZHRNTMVQEmPIu2Bn9JGg3bvBPKHFlNhWpEmcGmumh+Su9qwl/gm0d3jnABG7aw3qjzj4q
	 QhBiBjqmzO9RmIecQmhJOsf3uNCj5nlYHJS+HMmZChyOL0Zcv3f73aWo+W3sj8Y/CfPJ/
	 54COY09FPkpGXYwpP+lQNCI41fwNZwQs0C0Ocs/FIl+xyUYJID7p/7aHEioACQEjXlcBi
	 Rqj2nbWXdq/l/x7WG4uk5hdB+6N3EnQ/KIk/GYAd9G9QdEMfP+SKRUlFLdd5zbcJbew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQX5RMOsB1qddsCAlmqu7ORHT1fFebAmJQ5/LSsYEGk=;
	b=DnVqfr/PWsw63cqwQ33FbjCxuRzbjB77lCnypmqKHLsTKOMuizfewVUE0g2JjZt2HDax
	 cKYZWWFK5i4iUkj02g3RjCc/JbCmplyZEAXMyu22AksTjj/oLfqvVWAbBQA+FasLQQoIC
	 wVAZTQi+1t+eWU13sw20bpLTvwgYbg6bkhnsg+8r4RHwHxe8Apecscz/pO/2Z9ZuzslBK
	 8wzEMGyNmdt3B0m0ob/LboIy839h4r60fsXnW4//qQTVv6DO6ShkYtuJArM+di1RmAqk7
	 VX/bXwhV44scUmRsVpnCvQgTiuIVRZUDt36mELtMGeZLCOStrLo0jcTE1llPllnU+AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="Zfh8Pf/O";
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A99F606A683
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A99F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Zfh8Pf/O
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so1293605a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976530; x=1798581330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQX5RMOsB1qddsCAlmqu7ORHT1fFebAmJQ5/LSsYEGk=;
        b=Zfh8Pf/Oruh2Ipb+69VVBfns14MtmxqiA8KaPrx8FFBYIoapI+R5CtMiZ7ZDJLcXKW
         dNjIv/uWe5Lc9eJsjxThw9FcPZ0Cw/JLOVLyR9LCjm35MjCdNZubwLhkG534wjduIXOp
         6oDxJB2syoQju7YV6c0RfbGwcx2j2j3VOq5wUC1SR00gSqswZIkFamDfvo40Z0+Czcdu
         2HdbECmKOdaMDUPi7BNYqdgqrir0OX1c7SMIG34iNvxNGXwVh3FKjrZYyoQYOdpB4BWn
         QnkMIm6RwUSnHMWgvwJLPNndgdZ0Lk/I4XhIfymqZOmFqRoZLQ8CP14I1Drfk6ifFtcP
         FFJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976530; x=1798581330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQX5RMOsB1qddsCAlmqu7ORHT1fFebAmJQ5/LSsYEGk=;
        b=UwmeEo7CT/MW+vb2tahFVk26PFTOon8WcA5QAvGtDwdDBwaS/pq79P2E3BkTqOmOiU
         cmFRU2ZLWUQ+63pi4hnVUK28Cs7l7hjCRus6Sdp7hOcRFfgvRsDTpf3fwxJ99of9LCAF
         x6Jdsfl9AO6wn0qsSmENBGEdl3guIl1w4nEH98mlmDaA9oJ7gGMURUO+bwGeWZOJOM6Q
         Wc/LXCvluT0AG6ubSaYo2M96PrB/dJR987FfVYlkYmGua9nRsOJYayRvEkKyp+/GlZus
         rcl4KhDBP5+CZojvRThY3ZlgyemaN7CpiEFrxl7OgD5dkSGzy/ESn5HKxSdjVCi5ecSv
         t0CA==
X-Forwarded-Encrypted: i=1; AL+hErGIAlMnGOgClCiXBN7jJj3nb9nLFpAJLDVEYOvmgYVkK6XUylPiE807y2w/UyoHAaXA3Yoq1J59v8qIAvA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5tUz132j2rYDp4oYBWMaUj3kSOp1gvuGWE9DrwJFm/NT9R6CZ
	RAebdpMFnWwrPehFljZXzmGt9WLr35z+2KfPeqRWkrIH9kBi105gdUQ7WFQ+vldGfg==
X-Gm-Gg: AZFdTZe7m5Vt4FOrGx7ANqpv8uDNFw4cTOtzsaKvDCcDVrl74Pac0R9YPC9mEi/f6kJ
	Z/Dje/yr/SeGSBpC4TytruAkdIBlyRwNQKGK/6OgtIiEsJdYtuKCJAFNnNZD2t/kLCuBP9xM1dN
	hPl7jvc7oJeBtGuwuedaxSMMP59CKS6ueeXgdV9YNYQUN0LeLR8jD/YbPsOzBRrMebXy8TZIZBl
	jYyz6Snrk8qA3KXTUYHyn06pkSLaRa0/U91G+Bqi+/E2MEc6sa+L8TcxeqEL/ZRGg22VVEAgxDw
	AyzwPWC5kT9FoXDf2xWsBHHMpS7e80Gkbw/Fhz6eaUsaEwWPxttLt6At/0XglBsoZ8SZ1YpOFMg
	kZJKIFdL+dsQE3iHgojG+ImhSmbMfMgmKy6OAbpw5SxHp0Y6THUuHu1YDg9e/WoAxkN95ubZKI3
	JALnQUTkPMbWmUzBLBE+b64zvknERvgrgVl0WlFntAzFQ3GO6zx3UXd8aB54q+62ju4ZXI2cz6Q
	Jpj1btYbWh4Xomaae22KJRrTreQs1CB6WythDxoJGuD3WoKxwk0V4P9HZoAunUplKrNdcgfWmnT
	/qD2ZDcAgx3YXhANamXteIjlLXfIqj6lGQ/Y/Ev29uqPQJpkkyh3m121RLxpSqpkCEUabZ24SXF
	9aLweidYYcq31TUAfNDhYcpbaNEqequFZ5VyMgNko7GVmyJ0ZMMESRo5qvZpeZfgruE29kxi/0z
	+haLFCtrA3aGU5XROMBmRjIt0lx71NkK3dLO9AT0xltA7sPyFAWmukqb+tzZqM+UU8rB0ZWK9QN
	RaQqu0rsQ6zWhsW4eaYpuyc3bAi45OeRuD5wEqnmnjhNgSCjl9JvsGs+LUORsbDEuLitxK2T/Ra
	7Ff4eG2i62XmAZJxpEotDYr2XIpeCkY=
X-Received: by 2002:a05:6402:c51f:20b0:6c8:e6b9:643f with SMTP id 4fb4d7f45d1cf-6d2fcc6147bmr1436825a12.3.1797976529531;
        Tue, 22 Dec 2026 13:55:29 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:28 -0800 (PST)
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
Subject: [PATCH ath-next v5 15/15] wifi: ath11k: stop the work of the old firmware before a reset
Date: Tue, 22 Dec 2026 22:54:57 +0100
Message-ID: <20261222215457.2646267-16-julius@bairaktaris.de>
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

ath11k_core_reset() powers the device down and up from reset_work on
workqueue_aux. The restart work of an earlier firmware crash, on
ab->workqueue, can still be running then, waiting up to
ATH11K_QMI_WLANFW_TIMEOUT_MS for a QMI response or for a WMI event of
the firmware that the reset takes down, and nothing ends those waits or
cancels the work. Once the firmware started by the power cycle
registers its QMI server, the client points at it, and the old restart
work sends its requests to that firmware ahead of the firmware's own
start sequence. The same goes for QMI events of the old firmware still
queued for the QMI event work.

Before the power down, call ath11k_core_firmware_going_down(), which
ends those waits, drops the old firmware's QMI events and waits for the
restart work and the QMI event work, as the AHB SSR notifier does
before remoteproc stops the firmware. After it, start the QMI client
for the next firmware with ath11k_qmi_firmware_went_down(). On AHB the
SSR notifier makes the same two calls within ath11k_hif_power_down(),
and of each pair only the first has an effect.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 9b04d4054b348..c97d6a2afe106 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2507,14 +2507,15 @@ long ath11k_core_wait_for_fw(struct ath11k_base *ab, struct completion *done,
  * ath11k_core_firmware_going_down() - stop using a firmware that goes down
  * @ab: device
  *
- * Called by the bus before the firmware and the hardware it runs on are taken
- * down, while the hardware is still accessible. Every wait of the firmware
- * start sequence ends with -ESHUTDOWN, no WMI command is sent, and the
- * function returns once the restart work and the QMI event work have
- * finished, so neither of them accesses the hardware afterwards or talks to
- * the next firmware. QMI events other than a server exit are dropped until
- * the client started by ath11k_qmi_firmware_went_down() finds the server of
- * the next firmware, which clears ATH11K_FLAG_FW_DOWN.
+ * Called by the bus, or by ath11k_core_reset(), before the firmware and the
+ * hardware it runs on are taken down, while the hardware is still
+ * accessible. Every wait of the firmware start sequence ends with
+ * -ESHUTDOWN, no WMI command is sent, and the function returns once the
+ * restart work and the QMI event work have finished, so neither of them
+ * accesses the hardware afterwards or talks to the next firmware. QMI
+ * events other than a server exit are dropped until the client started by
+ * ath11k_qmi_firmware_went_down() finds the server of the next firmware,
+ * which clears ATH11K_FLAG_FW_DOWN.
  *
  * Context: process context, not from the restart work or the QMI event work.
  */
@@ -2672,7 +2673,15 @@ static void ath11k_core_reset(struct work_struct *work)
 	time_left = wait_for_completion_timeout(&ab->recovery_start,
 						ATH11K_RECOVER_START_TIMEOUT_HZ);
 
+	/*
+	 * A restart work or QMI event of the firmware before the reset must
+	 * not talk to the firmware that the power cycle starts. On AHB the
+	 * SSR notifier does the same from within the power down, and the
+	 * second call of each does nothing more.
+	 */
+	ath11k_core_firmware_going_down(ab);
 	ath11k_hif_power_down(ab, false);
+	ath11k_qmi_firmware_went_down(ab);
 	ath11k_hif_power_up(ab);
 
 	ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset started\n");
-- 
2.53.0

