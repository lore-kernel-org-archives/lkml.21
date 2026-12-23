Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032415;
	b=ypR+LMZDCXCAfJP24n3hdraacJ1Z57/Hd75+91V0HL7f9/VrVy0HdVRarY7usAsLoEEX
	 23PeZ6SWdmHNEnMm1LC+7/1DelbjpjIsWFcJujBZB3/RdwexzQHLnk+3p33ZqpKN3vcuO
	 DaYyzNUQN/OANAciy0e0ue/x5Wb6+46XT5Q/a+fNfdE2CJ6C7MbFb9Bi88/hFgefASBLj
	 tVQXAmyYVSy1RrS4emrGcdT6YUd7dWeCiue1NNebK4cVi37B8T3VN4HNJ01o0dbRGqfu6
	 re00p4rtojvYpi4LTdqCxCYRPrxMOUG0rcSyQ9DmphHGoD6eqcoWtp+F/CwPj0EcGDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rIOt6r7K7ylYXUOfdisxkf4xp9iao8a1jJ1kAIBA87E=;
	b=xup18nftHpYDLovvhJbP8dDPtx3C+XBaNu9FQYXmpWXOk5bNcD+c/PSTOy/sQFBolHQH
	 N+XW7CP7Ti0zIoufhkVhqjWi5iLzq2YVOgRs0nIS9fOupx2N+NBEsCut4RPWIG+VrcLOX
	 2PF4Pp7JMOz4CYs7jS0I4Rzbtn2aPsPjA+CUcEZv5OrhHXXVpXGlBsGDBYvlC6sDMvJOf
	 wm06thTNnRkKHEyi+m8yQm4WddRQO3eHzWJpVAPg+LxNRD/XZazqg8/t2uG71IlfXWhqD
	 cTm2zsAWr+VxE/9z1GWNbLmn+FVhjxvEeWjsbj9zTMnlWEcHuQ3qHjOxIP+Zndhk3RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=LRXtF2aq;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A492860A5BDE
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A492860A5BDE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=LRXtF2aq
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5552e47aa3so259166566b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032413; x=1798637213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIOt6r7K7ylYXUOfdisxkf4xp9iao8a1jJ1kAIBA87E=;
        b=LRXtF2aqZ6kEHbn/fIzGKeWU2ZkAKcmm6dX2mEd+KDyZx+pO9WDmKHIMJYVSyDaD1Y
         sKQj7gsTyMuVBXp70yntuQclMbV7r6detLmp3F0dgYvbVorhA3kkEtILunxuqrZy6k9o
         iUJnPRLRamMlrx2a4i0sOGS4xp/wlIFAGuGel+G6d4D2Kp6jhmfZXhePYACMrWGe3KS+
         DOmtrTsDMZnyCjZVDSEnv4nJn4UfpfTJAPB03BHBDU0G66WRjz720S9NCozPGtvQB/l8
         t4PnlFRrydU/DVr/TGM51eQm6ZkcvuFaiJ2V8o6gwJLGXLL+IzRieUILAVog+V+KGvl1
         ZFqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032413; x=1798637213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rIOt6r7K7ylYXUOfdisxkf4xp9iao8a1jJ1kAIBA87E=;
        b=jiu/zq+GA+i25BXYNufqO4uCMR7beSJreCK9YRInyHARsXc/eI9hZV69RupefZogbA
         DsoJMbBrw0A+i55V03/7Uy8OcOmJx2kOkkntXWXDwO3sDZSEfG2UaybAeHJbyWnBFmcv
         f2oRbwlqXqGaoAS+pZsbohydI/sFL0agpAnd23NN4FxCheWxbVvtangWkXB929u7iQGm
         FSf02W2RvKb90wSyxMgQdNz9cr+K2j9Uwb3qNpCm8ZfkJt2qzIdkn/4es/arjTPso6kM
         r5lr1/r19O/uHscZIIFlqkTiqLsQDy97eYvWX5zgDUddVwNCj4Elz6q0IsL5s262mjYu
         Vg+A==
X-Forwarded-Encrypted: i=1; AL+hErEN1r3oDwU2oPAIPkw2UG2qRJN1jSrXeSnPNyj4kfBkvCJfrtPZjyEGVvSQBkNL4YoMzPUNJ8UKWn48eIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5RaGmJJDfhWZsEC6Uq442fz25cFIcNCwLbsnoLHRBJmuLTvST
	A5tKZSWp4d6Jed+XDiIOc05MQh/vDImqzQTKD8D7sSlAU2Xq4Qo41sSXKL0MJyhwbQ==
X-Gm-Gg: AZFdTZcGJSRnHB+jAAJ/ULptYuVAITcDRja0Yig1BKMcKJFJQKMykVHve8onoVzBUAk
	2exLoLrqMOvvS6opMUOK4NRDCnyPtnT1++SMpjrx0r9ajO1whnmRY8DFqVhfdoJQ9/Hv/03x3Uf
	MBaMeLRaQ9aUNZObH4LQOBt42kttMghK8VT8ORXyQ4gtvM9wmpm0vJPvbiXuyJU6qjb8p0yVjFl
	fapvnvLLKgT5K6Pet0imAF3s+7nuhllEp5RFsgn2o3N74czwyb/lxEq3peDti6FyBPYZfWBNtea
	1YCid3ZRCdvt+poNtlarfpnK/0IbWRk2EaQ3ciRf4l8bhZrbqk3BZQYbMaWFPp8p4KC7yn3vdyx
	WBSVjFMCCZU9levcz1uxTvGNNzHFujaZbcmB4wgv0AKHmUDU58hiQY7WX0KB26u5iOehLmO75c0
	F7WYWOI13HV7LEQ+Q7dgKaLKe/SjZ24JC0c2J1ZOBUGFXTFcqGR67AyN0r5ertTyLGN5etUSvD9
	msbWLjwvZ5Pg1xu584uh2t35dyikDHUkO4A/JUmtliyO+Bj2A2nTwuQVxzlvqAjNnNKQVOlVmEo
	kVLaEQ74UNnrHCuGa7f/68IgF6lDysMdO4c866QF1XQHpwmU6PqNIXgYZ9m86ZWBUolNO6sJt6X
	2AIfQOttGJI2qCk76YkgUbPwsEHj6M/4MaO+8e8wr9kDMFXKG7LJxKu9nsoOUytHk31KlFUJp05
	IZLP7EID/A2rpZwwx6uz/2L7GbF6MHXQhvrvcLhrqG0RwEiLMvLpZ8hFSywEH7wDmfE4bbPRcJe
	tsevQZCxYKuSDFpxOBpOI+eLUjkf0yb+8MNH8YUlvR4/5DmFw/YjVyOrtiQpy7J73L2gMMIbuth
	HQDxKsUiHwse2vMbLb+am6jxfawkz31+gA==
X-Received: by 2002:a17:907:d649:b0:c56:883b:26 with SMTP id a640c23a62f3a-c59ea5fda60mr348610866b.7.1798032413030;
        Wed, 23 Dec 2026 05:26:53 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 13/14] wifi: ath11k: send the queued management frames of a removed interface
Date: Wed, 23 Dec 2026 14:26:32 +0100
Message-ID: <8700ccff5f93c28a01543810f4cdf90c7e7e1d94.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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

ath11k_mac_op_remove_interface() leaves the frames of the vif on
wmi_mgmt_tx_queue, or in the hands of the work, which waits for the
conf_mutex. The work then finds that the vdev is gone and drops them, such
as the deauthentication of an AP that is taken down. To find that out it
reads the arvif, which is freed with the interface.

mac80211 no longer transmits on the vif at this point. Flush the work
while the vdev still exists.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 9317ed9278a8c..d714e2a82cea0 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -7372,6 +7372,7 @@ static void ath11k_mac_op_remove_interface(struct ieee80211_hw *hw,
 
 	cancel_delayed_work_sync(&arvif->connection_loss_work);
 	cancel_work_sync(&arvif->bcn_tx_work);
+	flush_work(&ar->wmi_mgmt_tx_work);
 
 	mutex_lock(&ar->conf_mutex);
 
-- 
2.53.0

