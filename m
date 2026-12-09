Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844485;
	b=suBMLj4c8F59dtjNfPUQsSCKdFHfEG74cq5FnsT+CZUAPE12F9mgSke4oaaHcjTJt0pM
	 aos7UYRAycl8uc62en7RBMnxgLFGUCHQw1DoKgZchTLMuZVOpd3wFm3Jx4G06JKKZNEiL
	 uLU5OwpghCd5ZE39ZNq5oYJkL+s9BppKPxmkKdBmdtViFdWk54NufVrwSgonpQFebTQUC
	 nnWRlEzMLzj8sa4mtdInwLisIhQ4mecazbNwLuWPZo9b19i9pRtD4TKI7BkxAQC1H4PIn
	 VcrSP/9si5lGzC9fEAPr4Ut23Nj+CQSxTOdKX5Sx/OHOXm3ECtyqHFk5cgh+uisuodg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844485;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=xBCKiV+rsA5Ed2+EqjaKv38rhSl37gfEF6PbJDaMSy4=;
	b=mmtamCKmsrd2vm3lSvS+uGffmsS4bO93pOnfcqUhCUSYH0a/uOz/v0bjfCEkVlazkxvu
	 AUsh7/+BOOZGGxcBG8Af4Wzm559FCKo0Mxq9KS6fLNJO8786CsGUoDJ3oQr+4dQTbOZl1
	 MWAVb5bUTuIL8wXhcY20OUEYzP7P23PAnSWcAiA5NyoOSSe+hjrv8Ck/v70O6tttrZBQ2
	 UsohHUbUMCbA8izDtr3eP1hRlYkt0f2aHcc1lVCYZtpmhU5M3t+4+dFq+ZqevHPI5RHIL
	 /z80LKvXJ95TIWXP4rwd4/gBgVNmrZ09vBc3IhPZyKBfzIryCjlJIihhgbQPKeXxrcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=UhGf0aJK;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D04F606A323;
	Wed,  9 Dec 2026 19:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D04F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=UhGf0aJK
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7057b641e;
	Thu, 10 Dec 2026 03:28:00 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 1/2] wifi: ath11k: validate regulatory rule counts and buffer length in v1 event
Date: Thu, 10 Dec 2026 03:27:57 +0800
Message-ID: <20261209192758.65749-2-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209192758.65749-1-hujt25@mail2.sysu.edu.cn>
References: <20261209192758.65749-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa25c46e69e03a1kunmcdcb032a5aa4d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHh0ZVhkfTUNPT0IaT04ZQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=UhGf0aJKmk2UU4dZ9QGcF8jQrx0rZ4rzx0Co22PfmcX4OZ3X3axwfKYS225gLEQLxHke9sj6Mii32/IYBBc/iD8s7p8UDszSjPWolXS8+geNt0PbsWn4cQlCtZGzc+Pwa1kJHeYXnUCAJ6eEMDI7wAM4nozMh47RFuCoZzKBuR0=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=xBCKiV+rsA5Ed2+EqjaKv38rhSl37gfEF6PbJDaMSy4=;
	h=date:mime-version:subject:message-id:from;

ath11k_pull_reg_chan_list_update_ev() reads num_2ghz_reg_rules and
num_5ghz_reg_rules from the firmware WMI_REG_CHAN_LIST_CC_EVENTID header
and passes them directly to create_reg_rules_from_wmi() without validating
against MAX_REG_RULES (unlike ath11k_pull_reg_chan_list_ext_update_ev())
or verifying that the trailing regulatory rule array fits inside the
received skb.

If firmware supplies rule counts larger than MAX_REG_RULES or larger than
the remaining skb payload, create_reg_rules_from_wmi() reads past the end
of the WMI event buffer in softirq context, triggering a KASAN
slab-use-after-free / out-of-bounds read. Additionally, adding two
unchecked u32 counts before validation can overflow 32-bit arithmetic.

Validate num_2ghz_reg_rules and num_5ghz_reg_rules against MAX_REG_RULES
before summing them, and verify that the skb contains enough trailing
bytes for the header, array TLV header, and all declared regulatory rules.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 08fd679..a8eaddb 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -5319,15 +5319,27 @@ static int ath11k_pull_reg_chan_list_update_ev(struct ath11k_base *ab,
 		return -EPROTO;
 	}
 
-	reg_info->num_2ghz_reg_rules = chan_list_event_hdr->num_2ghz_reg_rules;
-	reg_info->num_5ghz_reg_rules = chan_list_event_hdr->num_5ghz_reg_rules;
+	num_2ghz_reg_rules = chan_list_event_hdr->num_2ghz_reg_rules;
+	num_5ghz_reg_rules = chan_list_event_hdr->num_5ghz_reg_rules;
 
-	if (!(reg_info->num_2ghz_reg_rules + reg_info->num_5ghz_reg_rules)) {
+	if (num_2ghz_reg_rules > MAX_REG_RULES ||
+	    num_5ghz_reg_rules > MAX_REG_RULES) {
+		ath11k_warn(ab,
+			    "Num reg rules for 2.4 GHz/5 GHz exceeds max limit (num_2ghz_reg_rules: %u num_5ghz_reg_rules: %u max_rules: %d)\n",
+			    num_2ghz_reg_rules, num_5ghz_reg_rules, MAX_REG_RULES);
+		kfree(tb);
+		return -EINVAL;
+	}
+
+	if (!(num_2ghz_reg_rules + num_5ghz_reg_rules)) {
 		ath11k_warn(ab, "No regulatory rules available in the event info\n");
 		kfree(tb);
 		return -EINVAL;
 	}
 
+	reg_info->num_2ghz_reg_rules = num_2ghz_reg_rules;
+	reg_info->num_5ghz_reg_rules = num_5ghz_reg_rules;
+
 	memcpy(reg_info->alpha2, &chan_list_event_hdr->alpha2,
 	       REG_ALPHA2_LEN);
 	reg_info->dfs_region = chan_list_event_hdr->dfs_region;
@@ -5364,6 +5376,15 @@ static int ath11k_pull_reg_chan_list_update_ev(struct ath11k_base *ab,
 		   "num_2ghz_reg_rules %d num_5ghz_reg_rules %d",
 		   num_2ghz_reg_rules, num_5ghz_reg_rules);
 
+	if ((size_t)(skb_tail_pointer(skb) - (u8 *)chan_list_event_hdr) <
+	    sizeof(*chan_list_event_hdr) + sizeof(struct wmi_tlv) +
+	    (size_t)(num_2ghz_reg_rules + num_5ghz_reg_rules) *
+	    sizeof(*wmi_reg_rule)) {
+		ath11k_warn(ab, "Insufficient payload for regulatory rules\n");
+		kfree(tb);
+		return -EINVAL;
+	}
+
 	wmi_reg_rule =
 		(struct wmi_regulatory_rule_struct *)((u8 *)chan_list_event_hdr
 						+ sizeof(*chan_list_event_hdr)
-- 
2.34.1

