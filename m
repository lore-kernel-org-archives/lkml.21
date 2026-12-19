Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660027;
	b=SsDmvs9QJxbJ9TcyqkBgjDlH3JkOSG5xRpwjRKwLisH4JCgkV8u4BeEs5tixDCtad9cl
	 e/z1N+cJfwlresmU7E34dGKo8INovpbtihBwH/8SZU4Qo3jU1fmqnDhuKlICIIPxDkAU8
	 uLa/4XiI6rbrxynJ9T0MXPAD+c4hoajgUsNMtcHMB8mCtlzk7s3+6vt8IlMaNn5de1qTz
	 rKQhK0VEEspX+EaljrzXyDFJ6B/HAx7K5RsaXzkmvGM4ZQ5bPUUYgIRykqTkxfLDRePDO
	 bgW9PM68QzHG0Hoespgzc1THTa7MB+m9l5ioXV9rm3XOutAn93fOUPjQa2pxfaZx9Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cOfZQo/krVJXcXklpnMvEpay9S3BQhvKBAh7mcK4xAQ=;
	b=svfNDTiGHZk51QIGFsQFqrp967Fxwkcsa+KpenioVZKzbISmE4FJYinLILVrieQQdg5N
	 QJ9eeMHy/GLG+OOKTiqnQB6oyla6QuuvwNZu2uXJ2U1/IycZdanP9brBq1AH6w1avnoM0
	 NCP9eF4xX++ckGNtusRIg6mmJc1SGA/7hDdXHxIW4qm75kfoMQWHWrjmdGC1HFDeRZQGu
	 Rg5b5M/fMfsjGFCNcq1bSEzpwotWiaDGDaCqpqph6So+sVJERi8oa1SPLXwimgSR/AmfX
	 eQIcwlmAkJVb/vn0whHCUp5Btbm1GBNNOohE466aSSs4foi9Kc+VAxBYOWUq9OXkv9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=CnSa5DqE;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B8D606A687
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4B8D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=CnSa5DqE
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56c8410f28so238607266b.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660025; x=1798264825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cOfZQo/krVJXcXklpnMvEpay9S3BQhvKBAh7mcK4xAQ=;
        b=CnSa5DqETFydhUssFqOFr1W+UAQLMGhyr1acVAiHF7dqWta2JZdcnNyEitYnT+rgAJ
         PzdwoOFc+dXxmVMpZPG021B2w4DoWHQ6Q7aaVftRbeOcsWCISL5lrmzcA3CXHbEKKb8B
         BFvGRQ/NwaZdoKAzAyu9ewfAg5PcJyj3qxX0uGGFOYBPzSJkgtPRkjdxxE5MJT/WVctu
         CWvAy8wf6LVo+yVCNm/Qr3g9E8NgkL+pccPy74YsdFE/QxzIeMfR1LuikdvewP4fPNmq
         qc8J2c7WdeIjJSOtHlX9k4CKy9wMzW5thuIPTxdvUXxfkRbq2dvMyBhH0emqKYvWIPkx
         1fNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660025; x=1798264825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cOfZQo/krVJXcXklpnMvEpay9S3BQhvKBAh7mcK4xAQ=;
        b=SEtSTVzrLJkJrs4uuAkWcPVmoCtf0QkfTanAW4JZ+LU5AbK4wh6+FklNYzK0XY36l6
         DeNKT1i0MLO27zkcZKMchIylaYcynYJCOn239PLSjyWT7iGFkBCDXMwdTpV6Uinl61s3
         FlQkCjusJQWYwdIKS/JcbEovnpkwjTpxs8I1gra87eZE63O2wqExhtdcSeyKCzLFUlHj
         +WBHcjVba4HWUcJaQRiJsvXBvEkLpyaPhBYGcwqJTqw45ET2KDA7Kp2e0J1h78NjtyuK
         J061BPb9UIG6oFeAgEagLr/qiS8S/uZGhT6bkCHHO49dPZ5ARF1HsyG4lKZGYcweCx7F
         qGgQ==
X-Forwarded-Encrypted: i=1; AL+hErHE/ROXwFT6SNTMdvsT4nNc+q0sDNHVRMAezTz+ClwFCSVKCcSGSbnJGInWkFX29yHv9+XZQN34bIi8/Yc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzjyQKN++pNtmZ7OTMvqwoRnMhV1vSL5MB0eTbCCdmgNVyJdTY
	iK6LpKsAkb3IMP+fJ5EkJYA2CiSEbK2Dldah7PIszBYyPFa7q4xBjQnqlxa8rsGISg==
X-Gm-Gg: AZFdTZe/gb+enYTvnK/FY9VvbkpTKNCB0AMZ1DC+2KsXEghZVUrE+UayFgRaoysSlP+
	BC/w2nbtAT+fBBS2VpwYgReh6vjSEN3I4/BHGIFN5S/CIkqFPC9ozkCkMAJqdaihGoREDLzo9Tl
	TljXcCcQUui29fNWJXWSoW9vx0zRI+B3oCfF024xjLRnJ7yzUDL9vNuPzOvNyoxdnk+GRa2peKe
	uXTC4/MV9HNwahsKyqdVb8DDT12IhcSBgSYYXsJYkg365BdK3bQc4BxgRvKX75xg7X4WQTKfbbu
	iWa+veGfbug9axbtm3Elso4GzWQ8MyzLC8no+ZNZFvQuDNMYSlGAdZ7p9iNhKVsGrFEK8sdzdiP
	KqqjiG4FsjtAML0q6b4o9rwDcq1WfGwNqLrA5ae68YXYlKxRBAuvawH0NTjXJ/1TA4ltypNDo03
	we9x8yaucSWTJC+v58femsN0jlOT5khg4XcOxkskqGnoq+vsaw7FtDpYvhqlaUvJjTEMH8Ab3Wi
	KDfbvsOp2r5qjjIcCrcY2j3gBiIEQyMmsj14UAbjyTEziKqRkCN1xcelfx4lErfMUNbgOhST6kk
	fKBCWlM67gEIQO8rLmFrof78HL+/kFjNo8seJ0S/tD/0yHGroJZXTy8H+tYUBicOptkInT+Kyyg
	I7CXiOAux2fztHKQUBt7GbR6uFNCh+Ipu393rdwbukOHePt/tKBwVnCKOhhI5LSfwY3EeUIlWm4
	JsRI6yR9cVLjqyeC1WRZiOmpEbR6cV47QShnQz4iHJbfspk0S4AJSDx3jDBminTR4R+P5+w0J1X
	djmJBGY9QtffrIcKvkwo9WBdw3TkrjaDlypvO+G/nAkYOFRWlQmhDOSecUyFDeNIqks1hYEOpwF
	iy584p+E2GvuqJTDhZo+Ej7rMOUk93WZQg==
X-Received: by 2002:a17:907:3c86:b0:c52:5ee1:f2c with SMTP id a640c23a62f3a-c59914bd0demr147956566b.26.1797660025115;
        Fri, 18 Dec 2026 22:00:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:23 -0800 (PST)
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
Subject: [PATCH ath-next v2 12/15] wifi: ath12k: clear is_reset before a reset ends
Date: Sat, 19 Dec 2026 06:59:53 +0100
Message-ID: <20261219055956.3803827-13-julius@bairaktaris.de>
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

ath12k ends a reset, in ath12k_mac_op_reconfig_complete() or in
ath12k_core_restart() for a device that is not registered, by
decrementing reset_count and completing reset_complete, and only then
clears is_reset. A firmware crash reported in between queues a reset
that finds reset_count back at zero, does not wait, and sets is_reset;
the late store of the ending reset then clears it again. The new reset
runs with is_reset clear, and its ath12k_core_restart() does not
restart the hardware.

Move the two copies of the end of a reset into ath12k_core_reset_done(),
which clears is_reset and fail_cont_count first and orders those stores
before the decrement with smp_mb__before_atomic(). The
atomic_inc_return() in ath12k_core_reset() is fully ordered, so a reset
that sees the decremented count also sees is_reset cleared, and its own
store wins.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath12k/core.c | 33 ++++++++++++++++++++------
 drivers/net/wireless/ath/ath12k/core.h |  1 +
 drivers/net/wireless/ath/ath12k/mac.c  |  9 ++-----
 3 files changed, 29 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 65cc8ba2342c5..c016fd6590c1a 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1742,6 +1742,30 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
 	complete(&ab->driver_recovery);
 }
 
+/**
+ * ath12k_core_reset_done() - end a reset started by ath12k_core_reset()
+ * @ab: device
+ *
+ * Called once every radio of @ab that the reset restarted has reported
+ * its mac80211 restart complete, or by the restart work when the device
+ * is not registered.
+ */
+void ath12k_core_reset_done(struct ath12k_base *ab)
+{
+	ab->is_reset = false;
+	atomic_set(&ab->fail_cont_count, 0);
+
+	/*
+	 * A reset that starts once reset_count is down sets is_reset; order
+	 * the stores above before it. Pairs with the atomic_inc_return() in
+	 * ath12k_core_reset().
+	 */
+	smp_mb__before_atomic();
+	atomic_dec(&ab->reset_count);
+	complete(&ab->reset_complete);
+	ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
+}
+
 static void ath12k_core_restart(struct work_struct *work)
 {
 	struct ath12k_base *ab = container_of(work, struct ath12k_base, restart_work);
@@ -1756,13 +1780,8 @@ static void ath12k_core_restart(struct work_struct *work)
 	}
 
 	if (ab->is_reset) {
-		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags)) {
-			atomic_dec(&ab->reset_count);
-			complete(&ab->reset_complete);
-			ab->is_reset = false;
-			atomic_set(&ab->fail_cont_count, 0);
-			ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
-		}
+		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags))
+			ath12k_core_reset_done(ab);
 
 		mutex_lock(&ag->mutex);
 
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1e..e0fcecfef9888 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -1309,6 +1309,7 @@ int ath12k_core_fetch_regdb(struct ath12k_base *ab, struct ath12k_board_data *bd
 int ath12k_core_check_dt(struct ath12k_base *ath12k);
 int ath12k_core_check_smbios(struct ath12k_base *ab);
 void ath12k_core_halt(struct ath12k *ar);
+void ath12k_core_reset_done(struct ath12k_base *ab);
 int ath12k_core_resume_early(struct ath12k_base *ab);
 int ath12k_core_resume(struct ath12k_base *ab);
 int ath12k_core_suspend(struct ath12k_base *ab);
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..657d06e309c6d 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13815,13 +13815,8 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->num_radios) {
-				atomic_dec(&ab->reset_count);
-				complete(&ab->reset_complete);
-				ab->is_reset = false;
-				atomic_set(&ab->fail_cont_count, 0);
-				ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
-			}
+			if (recovery_count == ab->num_radios)
+				ath12k_core_reset_done(ab);
 		}
 
 		list_for_each_entry(arvif, &ar->arvifs, list) {
-- 
2.53.0

