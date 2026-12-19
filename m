Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660010;
	b=obN5LXAo3wb4sCkZ2EnX1Fytfko5EBGKLj61/jiiKA1QI4wxFDLT9nbRXOZryreMLszH
	 BrVg5+jghaRbeBFsu68jPpW6TFff2jzR9zzB+H7nh9bhNQj6uX5aphu9YT0YMBkgoO9eq
	 5nEGdd5DIZXvUJQe19OWlAjVH8yn/9qB5vu850/2Hfff8IUu5MDX+oFIJDsbokk+wrccs
	 cOlMI2ucMYVx6qFNGce3NNTm9T22FfIc/ysXxNfhEVeUXlVcELv97as8g0tf04wAkz8PJ
	 7ZRNUPSMF+5saK52hwcXkdGBnYszuT29WTK0mdYm8TYge7asFBCGgNPGqB60FLd9ejg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=91QvSos4VAetDZuMpHXrTnXFj4AYBXrGx2wZ1jEwC54=;
	b=CbA9wMl9roISG4SVY3gybtVH4dsCw01FxnFUfzpx+/oC12DluEOnvykEZbljHm5suHpu
	 IioXEaA0zr+RVP44bKyFLOyDFQWYRZUtOdIRUi4dv1BOExnLj3o4Ajuo5TueWm3qbVlqb
	 rJ/he9x9b3eNIrlBrdXpSxwv6MSP6A+DJil4cK2FEWXk9QWT9SEIhG2HvD72HV26PQdUx
	 Omx48DAqWkvvI8SMQoS8DA323xMXZfHCSWlB5MxB8/DtbogPiWXWTlDqi5qq0VRgeyvFS
	 fPepVzZTcCZ2J19zefxMxLpBLa9/vgd/pTA8PDpzElsLZ/NbxPOKK+rrAreybs5By+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZFuo6jCb;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC057606A33E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC057606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZFuo6jCb
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5198302d38so415616666b.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660008; x=1798264808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=91QvSos4VAetDZuMpHXrTnXFj4AYBXrGx2wZ1jEwC54=;
        b=ZFuo6jCb3L/ogVn8nO04V8Uc/AUuiqOdN021MlgOWny0mNCNyPUJge/T/+aRG1DtMq
         c/nsejYYdS0Edf/9EU8EPMOJfvoIEbldEroPKz3mZIGvaNpFmABSXBrgAUGnu3FSaB/8
         lNqiZSu0n4BPQcaRyIWXM1OSxNWFELgQ4cRbKL2DrgdkOr1h72PtY4xdep1DUwVGKUOn
         0V3Q1x7I0xtitULnth+DZ37W0g2Felgcq2dXI3vRr+/s9SVKy9cJU15nwOBYsO+GSCnT
         xqmfOsKzC9iH1L7xMmdX2Qnl5vkCAAyF81ErLTp3tvt6okhKEwb47KN+Q8yDexeEwqgk
         92zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660008; x=1798264808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=91QvSos4VAetDZuMpHXrTnXFj4AYBXrGx2wZ1jEwC54=;
        b=YcEfpu6muSfWMfE1ZIlVI/gdNSma1jlzSj0+KmqOr2g9uqlCuG8xAolUeBH/St06Ko
         gDKVzS3v/OESFwdpo6bOmxu+jlER3Zab9GBcM5cjIE0yo3hAfWV9Dbs0Nck5gJBrNkgm
         Y5w2PUBvcILavUhZRhYTe7hnTLtnqnFaaaNOmdV6Q3lTPWChXDX320Wuh/mktrsBfQN7
         p0J3z+eSnmR8eLggIRBP/MwVR3Xq796+7AHeZiAeUGN7kGHE2pMFiiTgj96GLNEQasBn
         AHSm7Lrhuc0PfG77Ap3ivqrmSR2JweGwowZTXNqe87Le6htUhNA8uglPo3bTQG1pwZw4
         p/DA==
X-Forwarded-Encrypted: i=1; AL+hErHQF8+bK/718p0jr/UDLMYW6Y3D3NMr04ZfJyYV3A0h/04wp58pm2X/qOivSalwh2YioWbgMQyCBKY4FF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAJ6w3qjq9XjUq5bn4lZMqSLm5VbUdO1/dI61TE0ZbBvlrl2b+
	NU02zMZ7uTzh4FLnTcOesOmP9UIqghKfSmjTy5LGsZnPLIDj+BZnF2sf7Yhl18k4Gw==
X-Gm-Gg: AZFdTZesvxwLM/IZEZzV8vp1LFY1P8e5eySmqzyw/x30S7iLRZ7THEZUokWEg20YQ98
	lDqLRo5PyeSF8XBJBI87rPuu1PqeTJApJmJW2w1UImvhPEsGRrTeflOrsZywDCP+o/H47Y9/Vjh
	GbO7NIUUM9NioQ/C48N4YDe5YaqQREXUqCuNbeoP8kZfDBXAKAfJhCTuDSPYmxzpshlilBd0CdZ
	af1BbVfQLNwN/H/ZImxXyucGjtOYfIAgyVdKZyW96Nth7I5pEH/pnCB6u+GsbvyBNiJf7kkKGF8
	XgP/QSaATbR5DeXwQwjQAT5eHUzqrSvSsA4OSfFcpJ/x/M4yYnVohti33Ak114haBkDJt/9I14o
	8z5k0I0x0RUHg0PIaTw/UkwWEfQ2mXHoZd+eDi0Os9yR3t5FFeOTFgiBze5ohmgkS8W8L9fo7d2
	u7uboDLpYi5luU8rulpuiTiiOrZkFryNQ91lCtQUknA8Bn1i4XDJTjNjnshg4AYdehXhKxji+7g
	IqRP3LZ+MuPunZ72qOJuRgWjJ9y57s9tmojx7/wWYXZZ+r8t9Kzo/HCqjAIdbF6jcR24qwveHUz
	Pd+pIRQlG6ogYKlE3wcqcpSVxJ99PRkJ4AZVnOiU+/vSOXQuBUY0hiQ+XlvADZxwV7z3yH8NKAj
	9Om0FeYsm05oAB+OaNEkiuaaH0zLSOQKRjbH+XvlTSwIir9cLIDch7J71ecXoAE88gel2Ltk3+B
	V10kxWb8JuGD+z1T9CybxLMCBjrl+3OXIfmf4fkcc2wnX4gi3xGqJs94vR3JhMZhVJ9NQ9g8oBR
	CciENW+3+VFxnbUT8bYw2GMZ/IwfD8xSJ64CHVN3N8ZvB+X8kM+BjNMhqA38sJmc26fgq3Nk1wY
	ErFV35whQ9fBoDOJS5twRwZfcuJMoeDOMA==
X-Received: by 2002:a17:907:2dab:b0:c55:93b8:9deb with SMTP id a640c23a62f3a-c599c656a52mr32379066b.20.1797660008347;
        Fri, 18 Dec 2026 22:00:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:07 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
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
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 05/15] wifi: ath11k: clear is_reset before a reset ends
Date: Sat, 19 Dec 2026 06:59:46 +0100
Message-ID: <20261219055956.3803827-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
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

ath11k_mac_op_reconfig_complete() ends a reset by decrementing
reset_count and completing reset_complete, and only then clears
is_reset. A firmware crash reported in between queues a reset that finds
reset_count back at zero, does not wait, and sets is_reset; the late
store of the ending reset then clears it again. The new reset runs with
is_reset clear: ath11k_mac_op_start() does not wait for its firmware in
ath11k_mac_wait_reconfigure(), and ath11k_core_restart() treats its
restart as one without a reset and never ends it.

Clear is_reset and update fail_cont_count first, and order those
stores before the decrement with smp_mb__before_atomic(). The
atomic_inc_return() in ath11k_core_reset() is fully ordered, so a reset
that sees the decremented count also sees is_reset cleared, and its own
store wins.

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: was 9/13; moved ahead of 7/15, whose locked end of a reset
    replaces the barrier, and applied to ath-next's reconfig_complete().

 drivers/net/wireless/ath/ath11k/mac.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..432abb6f5956f 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9288,10 +9288,18 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			 * the recovery has to be done for each radio
 			 */
 			if (recovery_count == ab->num_radios) {
-				atomic_dec(&ab->reset_count);
-				complete(&ab->reset_complete);
 				ab->is_reset = false;
 				atomic_set(&ab->fail_cont_count, 0);
+
+				/*
+				 * A reset that starts once reset_count is
+				 * down sets is_reset; order the stores above
+				 * before it. Pairs with the
+				 * atomic_inc_return() in ath11k_core_reset().
+				 */
+				smp_mb__before_atomic();
+				atomic_dec(&ab->reset_count);
+				complete(&ab->reset_complete);
 				ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset success\n");
 			}
 		}
-- 
2.53.0

