Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463745;
	b=BQtBchRBzYr+dJXHe3n1ZkdgxDS8uekrSFGq8bGTpHtd8LZYSTxm1i4w+l47rQZskPUV
	 7RMhSLbKPermcnroFsk3/bpHLzXQFRPcwHxFc649pgNySkez2lR2mSQqkxpAJKsuYCJTq
	 dHyg93dc4tv62fIwL7C5sIoTWNoB14jm9Y45PER07itG6n3AcznKjieJn+hSrufLE2FHF
	 //eH3TffVU0akUIlF4a30foFx6HyC04UR94fikw4MVIRTBnu5CMkMUexklKEKPmwx1IuK
	 2mTsJuDrUn+Fz0DiP9KktWBnFARQlER/O7X3ApkkEBU7I1d2rn0jbDPLvkMRuKQPw5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y5Mz4YdxZYQWYxWb9PnshIUdL9GuwyIvbzsaXdrfQKQ=;
	b=Rzig08Dp4GgU/dGPnZ8KdkMrlzmNOFFXDG1VLtMx82wNQQsE/C35p+/HtBf8CyWZAP3d
	 hnlGNdpY0ispFLinFxJIDSffjkAy8mni7kc/SIeTpQhpmQ8Ni3g+wkuXs+xuo6JIuQF21
	 jKdNlWunOc8HR91wLlCg00KPyNBU31RU8t1inw/invDqCMOmUCgoj9qJreKVtDzRypnVb
	 HTJVW/gp2s61NK8APo4kg0N9g/cZ9b0EYOcZ46iYBa+TQGF0pvLQKlU3v4jYmLGl0ykX+
	 tK3zm0M7aut/8nuUPgL2PTi9J7lVNZXrhDpzx0lIp51E9yATMKmQDltArIFSKy3Le9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lBzgOtuN;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99D360A381E
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E99D360A381E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lBzgOtuN
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c59b602888cso864149166b.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463743; x=1799068543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5Mz4YdxZYQWYxWb9PnshIUdL9GuwyIvbzsaXdrfQKQ=;
        b=lBzgOtuN4Rn4diyHUTpP2FfY8ipS7XiairNhT5zekADj5Y4IZvnTtS70s489bV8R72
         9NebUqg25vHzc+9VpSN2VRsCZ1xbgNjkcRuHwBd5ESFvK7IsvHBl8vn0A4dnl8BLPspg
         BcF3aMIgPedsqpxCR5ySobm7xVOm1b95RnMADPPHcs1912QGFQ31qkim8kV18o55ccDj
         4KleK1+JxDIZSlzkDm8bzAL0g/ghoKv6zhNIheoiAv/aH9XxPL1iKuJzD4t5EbTcNIeS
         OuzR+FN6Zv92HONtbrUDpCgfNQPY1LkB/rBwoxR65wA1o+jgrbdgD9+6hgNgYfB9/Oov
         al4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463743; x=1799068543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5Mz4YdxZYQWYxWb9PnshIUdL9GuwyIvbzsaXdrfQKQ=;
        b=OyvzQ17VM4/pk5KNZKPeTEEUE1kyXkW7mcC649dVaIAJ1920Rpek6iFEd+vEOnM2PF
         Uzz+h+9xyiQo9irfzFfCEHNYObt+Y+zw6cXQFAmcbTqRjNdUcqBV/uAQKEzyyXD/B3gM
         7Blaj2uVpzwlQdTer6geuX+3q3C94vz5P95A4YRgDGcORZPo0+1aKrVLanw/CfYtghpq
         HVdUJeuV8GS5YgIy6Ym+0MdgjzfjSCPG+94mpaM6YIQQSxSiasICNz32EMhXOYRD6bk7
         VapoL9wBcLLVQ8D0lK9oReaV5kFJ+tdf5IrkjGtsU8albtbSQmOvhoaYEdb6O+3A+FRi
         K8PA==
X-Forwarded-Encrypted: i=1; AL+hErHSHTBaBSHkGAm/n4JMYx00+JTWfUZ/diGloG1a1OQDRfEeHLinT6P4eaZEO1al6XTGJk6NcPwC/UeYX/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsqd0YjZCiQbiKsuCWTpbU+Woe05jmYh2QBq4b6kr/WbMF8BbD
	2IHxKSY/DGgNfApjMwsthzYAN8qfw6LuvGmzC142qWDEWOEci/WhMPAa7eXjBRYr2A==
X-Gm-Gg: AZFdTZddedWDtEa8FiQY6lR5aE1JPv6txwsngYtsMi2E4OlMudMdHlok5GgwFWz/4Un
	/AWNCMVml11zeJbhCzZFDydzHzzvn8+Kv1jO7H7vsY8SmOv7HgPNRrwhDYvdmzg/+TE9psywyUl
	Y67jXTBxlnTrxUAnKswYUPAHuthAIOXXekgMFJ/8zO0n6jU8w31kx9VqweCQHt3nanKRnLI4CpX
	Dzv2pwgcuPSg87lOdt4D/yoNg8yXwXQ4fJ+ESkyohQZfVySsmula98FXBIKhLjoo8z9ImCSk3Xn
	R5b63yqPdbm3TCevL8mt6EJYdE7uPDD+hBTc67Gzm3mIRaWRQ26IPzHFvfIGGul0flmxtyp0kTF
	fGZfR8UySTCzVZDmhkI+rJtDwyEwAxEP8ciaryl6z4vdExszeIzQwFAMn0ujUXI2jc+h6ke/4ko
	at4q9QHHqIIjYIzBXeNQeeb9lOtuVALrFxEoE4CoI32V/E/A0lrwBIWFP4nUTmSzz8xsoCJIpgx
	orO71sPwh/5Z/zglsfbpEyCtsEZQCeRL9/Ejp1JN+FX7yJLL3waTwkbs6wfJtwMpX/iFIvRFFBx
	SFPYuLW47PddebE04NLihqa5y2Xhi1yuTJEvqqaLI8ON5SR7fm+Ks/BCbVh7aR03hoWMSuotVRz
	WCG5UTcktZssMuin/hy1TY4nkpVHuFuXYXhm6yoZUA6c7lFl/oGn0ZnzrwaDlyBMbIFQRZ+0vn0
	a86/sPM1ljPEmWFsiMmyX8TCM0AntRB32lYPKA8o234DeWc0Ee8gSUmB/XM9/TqizCp8oGuayQK
	O+SL2/mURLIprfm/Q8sDDu5aq8j0X4KKIwZGQe2x3RHNOx6VqUUSByyqyU9xLXaR/DC/YQU+rRu
	lSNt7m6tuw5GdsDrbS8JPrMfy6B/lzJYNkCns7MM9BBuC4Qi+Iy4n2LrLY8ZAEk=
X-Received: by 2002:a17:907:96a7:b0:c56:b7ff:10a8 with SMTP id a640c23a62f3a-c59ea931b01mr1262797866b.41.1798463743262;
        Mon, 28 Dec 2026 05:15:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 10/12] wifi: ath11k: keep the SAR table over a restart
Date: Mon, 28 Dec 2026 14:15:30 +0100
Message-ID: <5f71ce4e3542ac3a860c5de1f22798ce379abeba.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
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

User space sets the SAR limits of the device once. The driver passes
them to the firmware and does not keep them, and mac80211 does not
repeat them. After a firmware restart the device transmits without the
limits, until user space happens to set them again.

Keep the table and send it whenever the radio starts, as ath10k does
with its SAR limits. The start fails if the firmware does not take the
table.

Fixes: 652f69ed9c1b ("ath11k: Add support for SAR")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h |  3 ++
 drivers/net/wireless/ath/ath11k/mac.c  | 47 +++++++++++++++++---------
 2 files changed, 34 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index e6490635cad53..ea673d0c81582 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -729,6 +729,9 @@ struct ath11k {
 	/* pdev_idx starts from 0 whereas pdev->pdev_id starts with 1 */
 	u8 pdev_idx;
 	u8 lmac_id;
+	/* the table user space has set, protected by conf_mutex */
+	u8 bios_sar_tbl[BIOS_SAR_TABLE_LEN];
+	bool has_bios_sar;
 
 	struct completion peer_assoc_done;
 	struct completion peer_delete_done;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 9d1e15aa6c876..be9a59071c6bc 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6665,6 +6665,25 @@ static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
 				    ATH11K_RECONFIGURE_TIMEOUT_HZ);
 }
 
+static int ath11k_mac_send_bios_sar(struct ath11k *ar, const u8 *sar_tbl)
+{
+	int ret;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	ret = ath11k_wmi_pdev_set_bios_geo_table_param(ar);
+	if (ret) {
+		ath11k_warn(ar->ab, "failed to set geo table: %d\n", ret);
+		return ret;
+	}
+
+	ret = ath11k_wmi_pdev_set_bios_sar_table_param(ar, sar_tbl);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to set sar power: %d\n", ret);
+
+	return ret;
+}
+
 static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 {
 	struct ath11k *ar = hw->priv;
@@ -6750,6 +6769,13 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 		goto err;
 	}
 
+	/* the firmware may have been restarted and must not exceed the limits */
+	if (ar->has_bios_sar) {
+		ret = ath11k_mac_send_bios_sar(ar, ar->bios_sar_tbl);
+		if (ret)
+			goto err;
+	}
+
 	__ath11k_set_antenna(ar, ar->cfg_tx_chainmask, ar->cfg_rx_chainmask);
 
 	/* TODO: Do we need to enable ANI? */
@@ -9690,8 +9716,8 @@ static int ath11k_mac_op_set_bios_sar_specs(struct ieee80211_hw *hw,
 {
 	struct ath11k *ar = hw->priv;
 	const struct cfg80211_sar_sub_specs *sspec;
+	u8 sar_tbl[BIOS_SAR_TABLE_LEN] = {};
 	int ret, index;
-	u8 *sar_tbl;
 	u32 i;
 
 	if (!sar || sar->type != NL80211_SAR_TYPE_POWER ||
@@ -9706,18 +9732,6 @@ static int ath11k_mac_op_set_bios_sar_specs(struct ieee80211_hw *hw,
 		goto exit;
 	}
 
-	ret = ath11k_wmi_pdev_set_bios_geo_table_param(ar);
-	if (ret) {
-		ath11k_warn(ar->ab, "failed to set geo table: %d\n", ret);
-		goto exit;
-	}
-
-	sar_tbl = kzalloc(BIOS_SAR_TABLE_LEN, GFP_KERNEL);
-	if (!sar_tbl) {
-		ret = -ENOMEM;
-		goto exit;
-	}
-
 	sspec = sar->sub_specs;
 	for (i = 0; i < sar->num_sub_specs; i++) {
 		if (sspec->freq_range_index >= (BIOS_SAR_TABLE_LEN >> 1)) {
@@ -9735,11 +9749,12 @@ static int ath11k_mac_op_set_bios_sar_specs(struct ieee80211_hw *hw,
 		sspec++;
 	}
 
-	ret = ath11k_wmi_pdev_set_bios_sar_table_param(ar, sar_tbl);
+	ret = ath11k_mac_send_bios_sar(ar, sar_tbl);
 	if (ret)
-		ath11k_warn(ar->ab, "failed to set sar power: %d", ret);
+		goto exit;
 
-	kfree(sar_tbl);
+	memcpy(ar->bios_sar_tbl, sar_tbl, sizeof(sar_tbl));
+	ar->has_bios_sar = true;
 exit:
 	mutex_unlock(&ar->conf_mutex);
 
-- 
2.53.0

