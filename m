Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976527;
	b=WIggHaHP9AzZODlbCT9MxnkFh4vfCpxxw3/OHna6QmUS5VtM6jkHOfII/pLfI0mLIHbn
	 /HHXQa4Ops1yk8pxPmG8SzbaBb9OMG8MpAYtBpF2KmjOLba/4DQWgSo8Y874Fqp62pwcS
	 ZSTp5Z2fWvpV5rvA4tZ/Gn0DWqQbGnMhOFVIZN1gAMRhPiQ/iytGvw1u4qEpUUTP7rMDr
	 3bwnlHx3vJ0xBpSGXK87xWP3tBc2BBnY0kqXqdAk8nojSrGX3IlT5dGa4Dp1C7/VXuxZL
	 +2QSFfw1r5JI/Lwoso21v54fbhUgNxn0bjWzLG9FEhfgySpk+mvDRfKDR9gwa2V45Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pk+uEaLXWxUsSLKPNypYrc3oAqNyGV9iYKZwAgMNrbw=;
	b=el30DMdlD7ijrfefpZB1g0YnTQwlczRJe7X8Vk9yx47jvCiLve4g3s3rAuL6obTn9ERW
	 JsYfYY09nu2zVViTbuRkURKr0x6NbexchnZey7y3t2a5Qkbb9Y+FvmZeMC9bke5b1aosv
	 0J2XOo5Yus8DvZULQFicAgPOoGEEnnX59jV7kDc4Z0YylXps3U4iphUBCpaMOtFvmLPxm
	 GgTHXCWU5BZ95w3RojYpO+GZSzT3ZCbDxdrU8Z1wmG7m5Z0+0IFMU5nhb/9nV0mD1IydO
	 6s7BPO7bfCtDODX1gN5htSCd6KHJg6msInADy7Uan9nyvrBgkB8z0CpwyTpgshdHLGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AGva05+0;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A802C606A68F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A802C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AGva05+0
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so1426476a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976525; x=1798581325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pk+uEaLXWxUsSLKPNypYrc3oAqNyGV9iYKZwAgMNrbw=;
        b=AGva05+0uDBg4ELs7sBecnyIbM5hlq1pGnZidUGBHsMdNSA5nLdvWEgkvYBhC2c940
         kQJbU5BzmLmxxiPdRKfUsn/qqmU8OJHeHfwNtieFlZ9vASqHXul7A0SHTRGukGM5JXGf
         SUeQB7aA18RMbTwzPDatWeyYpQ1mjbNY4MTxMMa+Dc/vZgIyzzLh+9mVjyAxgqRnFJTm
         u3zFnzsFdupTdKVLeJW+O1J8aK0m9hMtFScI4gNyU8qNRJZxdb+r/2v/4UfMEUGsbs4k
         HckIvrpySEDmKsnKCw23sToeZcqeKioj8h1u6Ah0q26TJErJGYpwQ5AXj/nWeO+q/jCE
         R2zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976525; x=1798581325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pk+uEaLXWxUsSLKPNypYrc3oAqNyGV9iYKZwAgMNrbw=;
        b=qvxgjNR+0Ueg9Wc76TI0N9iOLlaga6EZR0fE/orx4+0+gLnHSM+/tmhqfT7JWwcByc
         Ar16ktxxkT8RexUgD7CoMFKqr0HVPSlvcwlo164rdGugYDVScQ1k//yoWi9LfS5xGl73
         iHk5JYcqtSmyA/1APlPh67oL26/fozVLFHd/zfEdobPm/xo7rp244Fd9nAFlWY8UNLI5
         szrcjjvRuxpagzl35Jk42C34nya5BS+G2hMdrbOu2T6Y0Lco2jjgpORugs2IN0wu6aPh
         qyiKBY1OXinN1+QtdxskU5gIKFKvwVJ1StxdbqgIxZ0+LlJjCZ9HGFfahGJ2I4yzLFBV
         nFrw==
X-Forwarded-Encrypted: i=1; AL+hErGk0qXqPWxEnQ+kcIvTwaWC0hjgRLgfuA+j9M9AN00h4ygRZtE8M9V27Crk4UHgzG63gbKw1E7WeNW2nZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4i9Q/LcgPAnha6RCR7UQRKI64r+G5YQYzRSHEU6c7w1y7olZ/
	SDLxOj9+NoJVgYJrJd938jow3TwyZK0VT5dMwXmJ4++g7gQvd88SEZbGBY3/k0bndA==
X-Gm-Gg: AZFdTZfVg6Gki+UwWa5JJQHTj3GKdg4OnnUH4/btSgwxNOgF2CPa4yywshHI6In9uGM
	upRQu2aDX9wTkrP/toy6pdPx4JbPgvpA+enDxKFA6Ph8w4MdwdshAnDGkEcpAmvtZA94qWioHVI
	qZ2pmAWZ+2AFlZnhua57oQuire/5jKVh4ljGOmAPdo1pGQq9v01c7/2DAzWWNbgfyWiecGJXhp+
	8yfp3YvXSKRrqQEQDmyY5hZ8l0bEWPHImacyh4JJ/8BrO1G7cDdIGz/vvVGqNaPsGhM8JpzhXhj
	TgUpnC0lxgN3APrzsX4ISjm73w8ioyA0NprfXrTdlvLRRu3YVbUHTD0+RcsD90uV31ZVVKEdwJH
	am1+K99pwojjNZjl1uLGaDWUZcx7n8Lr1BdcJYjlh18d5wdH6WxdfpkkkzqJTGWLETRhqg0ZivR
	NwaBKUq3+VDTqtwcZoit9/7CPuce9aM2jNX2CFn/YtEipJCxttIs44EDxcCIY1f3hhHyPkcQu1O
	ixc5W9UgnapLcCVR12fe6YZ/1ZrIkGW+P3MP6pZSMMLLZvK5qljWVd3qBikhoCnLfyjiVRzayHP
	V4TNB0h6xdyBM6ZmeKUHu00PlVBlAfHF7Goi5c1lr49qw/yBxT1qznrwJ73PMIAhCPEfEo/Fe/T
	FKi7VRgWCFEj2k7a9SrNSEGECtSi+PwyY35djqiaffJ7tdQ26HdILeKb55/Ck75cPY1f0xtIVuI
	+YucoozD771D41T290RTH5LQGNvaIOs/IqzXpu+WcHH6SbNhMvq07LABI3k2ObhNMLMonOG77k1
	SES+Bj/iT+jo86qfoC8EOpHPw8NwgAdKikQQSSmu1I9h89kr/eNqdOH7+NVU6/zCXdoqn0NHwpq
	/m3mQalkSOJP9He0vabvnb9wkLVhG0AtxTYyerHofkWJX4t1HKKo
X-Received: by 2002:a05:6402:2353:b0:6cf:f1d1:f9eb with SMTP id 4fb4d7f45d1cf-6d30055aa9cmr2082130a12.44.1797976525196;
        Tue, 22 Dec 2026 13:55:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:24 -0800 (PST)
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
Subject: [PATCH ath-next v5 13/15] wifi: ath11k: keep the cooling device across a firmware recovery
Date: Tue, 22 Dec 2026 22:54:55 +0100
Message-ID: <20261222215457.2646267-14-julius@bairaktaris.de>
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

ath11k_core_reconfigure_on_crash() unregisters the thermal cooling
devices of all radios, but ath11k_thermal_register() returns early once
ATH11K_FLAG_REGISTERED is set, so the recovery never registers them
again. After the first recovery the cooling devices and the phy's
cooling_device link are gone, and ar->thermal.cdev still points to the
freed cooling device.

The next ath11k_thermal_unregister(), from the second recovery or from
driver removal, passes that pointer to
thermal_cooling_device_unregister(). With CONFIG_THERMAL_DEBUGFS,
thermal_debug_cdev_remove() takes cdev->lock in the freed object. Without
it, thermal_cooling_device_exit() only compares the pointer with the
registered cooling devices, so it unregisters a cooling device that was
registered since and allocated at the same address.

Since ath11k_thermal_register() is a no-op during recovery, the cooling
devices stay registered like the radios: do not unregister them in
ath11k_core_reconfigure_on_crash(), and unwind them in
ath11k_core_pdev_create() only when this call registered them. Their
callbacks do not reach the firmware while it restarts:
ath11k_thermal_set_throttling() and ath11k_thermal_show_temp() return
early unless the radio is in ATH11K_STATE_ON.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 50556081e09b ("wifi: ath11k: thermal: don't try to register multiple times")
Tested-by: Christopher Griffin <christophergriffin05@gmail.com> # IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146 (backport to 6.18)
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b3ae8cf17c237..9b04d4054b348 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2073,7 +2073,8 @@ static int ath11k_core_pdev_create(struct ath11k_base *ab)
 err_spectral_unregister:
 	ath11k_spectral_deinit(ab);
 err_thermal_unregister:
-	ath11k_thermal_unregister(ab);
+	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
+		ath11k_thermal_unregister(ab);
 err_mac_unregister:
 	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
 		ath11k_mac_unregister(ab);
@@ -2343,7 +2344,6 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
 	mutex_lock(&ab->core_lock);
 	ath11k_hif_irq_disable(ab);
 	ath11k_hif_ce_irq_disable(ab);
-	ath11k_thermal_unregister(ab);
 	ath11k_dp_pdev_free(ab);
 	ath11k_cfr_deinit(ab);
 	ath11k_spectral_deinit(ab);
-- 
2.53.0

