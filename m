Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598288;
	b=xuUS+XnA3xo764ELgeASjYyl3EePr3bBX+zIRfRo9vwkZqOgdT7dwQyhHa6HCekYR367
	 Ee2IcXDz+/dv0HWChPVoYCxZggUrQ1tNbqXBxKIgZBKMtOT3zCvM5cvvY4ncdJW6kj7kA
	 Njb0YQ4f4PvZTnsKFU8whzSD7FUqUjlbHuZQsfhM/Ebd70axPsj9FVLr13fo7E3UCWSm3
	 xr9WZg3ncy5wt6k2w4OYQgWPZgf+PveUlA9fnv/quxCHyrP6Oxcg852d3nFMDFXHQxZCb
	 gHGnZdQ4Kvs7FgSFlI7AcSCYel58xoWxnMllvbCKDwz9YWBJQH88k0Z2QCPMJO1F33A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XttNfRtyUADqL2A2W/AM4rfG1baJhiTfPxyfWsLtO00=;
	b=VimQ09LGLWGU7fT314/Lsuz9yINEDrGd7xxfliN2GepkbOxrQ6JfdOy9I4CEj+FEGU9G
	 VGQ3b4Lv2ndteTRfRw0VYsR9WpkYU1V3iYUINBNwtZnG5OAswbZeF1LDmxuHi2kr8/r+j
	 EQSRVUiC6VdfKYWG4H7wBi6DEoPguP/WA4anaJZHekIeCPvdU6r5dccPt5RsZWtlgtMVS
	 Uif/egkRVTT3aeoLn83G4SvyfLmfxztfiXleZVAB5KW/qSqzQ7aMwkF3rCItLnejn9vby
	 +WE81vWXn9YmyBMNs+5Nx7rxBYwVckB/PnD3PrujOMX3GJl7WPg146cPI/n0xCGe06A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jPgbzrgH;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90788606A697
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90788606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jPgbzrgH
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5255770bf8so478926366b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598287; x=1797203087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XttNfRtyUADqL2A2W/AM4rfG1baJhiTfPxyfWsLtO00=;
        b=jPgbzrgHmOFW11Fc1Mw+WODUWevIPXWF+8ZCqhmT4ZojYzuxdms7nN/sZx22JQ/rC9
         s9LGqu2pp7vvO50JizOEgMCsegH3ORFqoq45hJpEntGdjo06wIhlbMzJyxKQ3WNWnnmA
         06U3SBDDHs/yTNvnVcxGKjHLBwhsHo9oJ4gYg6pB/5fp0s6zWQpX3PTZR6RjrSi+/rQU
         dHsX9Q3rNatn1oQg6RGr9xVEgS3AoKS05D18/Hk1GQsOJJ2w49V05J3nX+mttC8L9SYD
         vVQGimRWvBnQOr4qCgMhW+/QzV4hQs3DHR7DNJLUdpjI2BLxbL8roNEeg0pIJtaU/v/F
         jooA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598287; x=1797203087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XttNfRtyUADqL2A2W/AM4rfG1baJhiTfPxyfWsLtO00=;
        b=F975I84Ay1552hsQlfcdoHscQD7Pc2b0mJ7LTc1X4g24Bzr3esDQjhLi7d3aZaMHtT
         qJjJMaGcS3rTTNgSD7f6Y7k6av3ad0wk9KHefn3LMp4/R4KeCFwj+5HXkDXrguQWnSTs
         7h0KyWEp0dHilaGxj3LmxFLHLEmnltunFxvWywMzzBbwkiseom6h0tdG48OD2SP33TOM
         GR7OltkO9dEqlT6iKy6ul6eOBUwn6tJ1cnKMydJfH+DSSmPoq6t5+0Id2s3g09/voseV
         ndXcBoNKdXMZuMqon1boJETQQ9FBZyqS9x89OFoc3XboqrQLOfG9pG7LzYMRWC5Fa6Lm
         62JA==
X-Forwarded-Encrypted: i=1; AL+hErEvlz+GwqprBBdn8/m1bor0CdLF631IYRnfgfVfmjegSTJMFtuKD1Vwd/D25nGqi8Q2hXtKaJCCO7B4QM4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Y3A/8yiYV2Btryzr4Ji6JFi2CFAMKLBVru/3zpojWSLpiK5SY
	0kLKmWWCSEnbuQfTTfK+Jwov4oOQRiIaVyU049a8ktTc2/nqRA/CF+QhlpzKiDiplQ==
X-Gm-Gg: AZFdTZc26FlpZNjAnMk7G1LZWK4u0LMWy1DQzdKoPH2LYRSHbjJiRwj2hvpRwH1KSFx
	hZddljewpobVs+mi94rdxQzjrr8QBAXWs3TbGXXxdpifuWIisdZ+G8hirPWO0vlDuMPAkNeimGo
	CpuyDVTyCprXE1FeNCTHAF+gvQTNdNNRSV6Iz1bXBvouK/khx8ESYH77mZRrtqHvgfJJigg/02D
	6nzsDQtAsARwv6OObxO2DGy3nsBUacp1j3hUPfA4E6Dzu8jWXbZpJuTBenxqvs7pk/XcX9MgfJQ
	JtqyJoqnqfzRtkudIlbtuyLgMwOhVOBsS35/cjxwiT70gnltth8Dl0ngfIQ1YY9vDeHKi245Vdw
	jw7l/F8anbIALAnKF0mOEN9NERIkMxdhRJdFOOVrE7ZdCB5NviP9+EbBHy8Dd1O5f7fn8pqBzdC
	G+dtUGJagEKcV6BCsF9+Hjol5wY412BMM+daE6QWTgYSZKxwcFz+E3HDv9O0S0cK/VMlsHc0opO
	PcEYeK/0H2Gvqjrjr7hDnPR5kBoTwwpTW89G4xfEJkisxb4UybNUFQtfilaHfiDH2NnxbusQjtv
	c3MWkzXgb0Jm4HUhwWU7oFJaU4889OzXLIKl33sWPVj6d7QXNICYUFIZEAP3oWgWK0b4UAGtk5z
	/g6oPc2DDTS1xqp21nOgucUjIbSkExG/dh3APwcymG6TsnGRDiseV10rITHzDF7ueBwc/aOD3DJ
	efHZuzlzPca2dtmB7bPg2V8MuC1rOoUBOw2wglAxjUzuFkpfxipl7srAFucffKwN6gDiwa3WZ3h
	3xIXlf0xmq32qDie2RBH85SMG5ro9bmSYATGIu478f9obRt1xjHSyfphSKL0izGalTOXLv4LdFg
	0Z0GRj0i2Tei87tUexCM1i0qbffPRS9sqyEbUBd+c44=
X-Received: by 2002:a17:907:9c06:b0:c51:37e6:e036 with SMTP id a640c23a62f3a-c526237666emr553555466b.16.1796598286898;
        Sun, 06 Dec 2026 15:04:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:45 -0800 (PST)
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
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 05/13] wifi: ath11k: power cycle on a reset once the first radio waits
Date: Mon,  7 Dec 2026 00:04:28 +0100
Message-ID: <20261206230436.620621-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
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

ath11k_core_reset() restarts mac80211 on every started radio and waits
up to ATH11K_RECOVER_START_TIMEOUT_HZ (20 s) for recovery_start before
it powers the device down and up. ath11k_mac_wait_reconfigure() counts
the radios that reach ath11k_mac_op_start() and completes recovery_start
only when the count reaches ab->num_radios; each radio then waits up to
ATH11K_RECONFIGURE_TIMEOUT_HZ (10 s) for the firmware to come back.

Each radio is its own ieee80211_hw, and ieee80211_restart_work() holds
the RTNL from before ieee80211_reconfig() calls drv_start(), so the
restart of the second radio waits for the first radio's op_start to
return. With two radios the count stays at 1: the first radio gives up
waiting after 10 s and reconfigures its interfaces and stations on the
firmware that has not been reset yet, while ath11k_core_reset() still
waits, and the power cycle comes 10 s later under the reconfigured
radio. With a radio that is not started, which never reaches op_start,
the count stays short in the same way.

Complete recovery_start from the first radio that waits in op_start:
the radios after it cannot reach op_start before it returns, and they
find reconfigure_complete done once the firmware is back.

Fixes: 38194f3a605e ("ath11k: add synchronization operation between reconfigure of mac80211 and ath11k_base")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c |  1 -
 drivers/net/wireless/ath/ath11k/core.h |  1 -
 drivers/net/wireless/ath/ath11k/mac.c  | 19 ++++++++-----------
 3 files changed, 8 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 766ae27306f43..9fce073c661d5 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2580,7 +2580,6 @@ static void ath11k_core_reset(struct work_struct *work)
 	ab->is_reset = true;
 	atomic_set(&ab->recovery_count, 0);
 	reinit_completion(&ab->recovery_start);
-	atomic_set(&ab->recovery_start_count, 0);
 
 	ath11k_coredump_collect(ab);
 	ath11k_core_pre_reconfigure_recovery(ab);
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..075880b907780 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -1023,7 +1023,6 @@ struct ath11k_base {
 	struct work_struct reset_work;
 	atomic_t reset_count;
 	atomic_t recovery_count;
-	atomic_t recovery_start_count;
 	bool is_reset;
 	struct completion reset_complete;
 	struct completion reconfigure_complete;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 04acd526a3ab9..d35d0f16ba797 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6605,20 +6605,17 @@ static int ath11k_mac_config_mon_status_default(struct ath11k *ar, bool enable)
 
 static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
 {
-	int recovery_start_count;
-
 	if (!ab->is_reset)
 		return;
 
-	recovery_start_count = atomic_inc_return(&ab->recovery_start_count);
-	ath11k_dbg(ab, ATH11K_DBG_MAC, "recovery start count %d\n", recovery_start_count);
-
-	if (recovery_start_count == ab->num_radios) {
-		complete(&ab->recovery_start);
-		ath11k_dbg(ab, ATH11K_DBG_MAC, "recovery started success\n");
-	}
-
-	ath11k_dbg(ab, ATH11K_DBG_MAC, "waiting reconfigure...\n");
+	/*
+	 * Each radio is restarted by an ieee80211_restart_work() that holds
+	 * the RTNL across ath11k_mac_op_start(), so the restart of the other
+	 * radios waits for this one to return: the first radio to get here
+	 * is all ath11k_core_reset() can wait for.
+	 */
+	complete(&ab->recovery_start);
+	ath11k_dbg(ab, ATH11K_DBG_MAC, "recovery started, waiting reconfigure...\n");
 
 	wait_for_completion_timeout(&ab->reconfigure_complete,
 				    ATH11K_RECONFIGURE_TIMEOUT_HZ);
-- 
2.53.0

