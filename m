Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823309;
	b=NzJOAzq3olqS/0GjDx81aROHIVVJnRaE9/4JVtPNIkn3gUoN7gKEPkedsR6mCxF+p/0m
	 /V4bFLMSdT/EvmTBvmoslekpq3g6rvZEcR9dy9SdwBGm7dhYeN6un09acGEc+SBVkxiW4
	 6E8tSh18zuS2QYIB5jzE69fFOioARwUqfBR6emOVGO5HExM43Jhum3cz9h4kO6r2ihxdk
	 /D6V16Sld7/1LBXwGGGaxhN/O0GAUlKL/w4QBjn4Qjkq7sIBu0RJW6s8X/7TWVqfrza0M
	 y/c9iW0WrGP85ax5wYaCOCntSN4r5XPg3Agmsq8+gwXoBCEY4Bodrmln5mzDJxIMP7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823309;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=J8N6zWfx+zYoaFCpqXYYhaj9ig86LYcfbB7g4uzJzqo=;
	b=IgB6r2PmyA5Wnii7UH1rccPuXQRc+F20nOUCfjXxQr4mbcJyNWOhvrW8o5hIaMHmqUkc
	 2qNJTiQ9k1hgLZj72kpYpQ/pXjnFB5gU0FdILS54l+6g+I6d6elEqR/dD2PD2/HHB7Vwx
	 qrQJb9zmYdkMumrZtTa8h1OrD0PRkfUBVdkMWsVWIimgGLKW6mLaXduu/y4A2ELb1qjpf
	 rz//b6US2107nc9gyW1nvobmETvCmaMrb5ZPjtSk6UByFRUeHkkfZWeBV/8QfmsCqfl8c
	 RUp+DwjWZgqQQoBe5Y/c4arzzjVck262Vxne5Hl6bnZSrjqjfWYjMxu25xnVtFdMQYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=j4gFQWsG;
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07C5606A32D;
	Wed,  9 Dec 2026 13:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A07C5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=j4gFQWsG
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BED8E1D87B5C;
	Wed, 09 Dec 2026 14:35:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1796823306; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=J8N6zWfx+zYoaFCpqXYYhaj9ig86LYcfbB7g4uzJzqo=;
	b=j4gFQWsGzwSVaABjqYTszl6hn3YCwfRI/METeyFL/gYit2utLLFUoIM41rNooGE19R6UEh
	c2dMnS6QL0aZUxFccxAXgHUoeskVOVzpxRvw+VHn6LelqNSKm9KLNohR4KjNFmsPSE7GiH
	F1ohULQNSgOowu73Vew1yJCXwL/3yHFUbAGXp+KFpPycq8Y6LksRyW1loLLgb7N9e6HkQz
	zp5n5v61DeclljAE9SYRoPfgOHH4qQXC3x+qTtKBUarfc1l0wvdfevBmN82dChK/+pmMdl
	sgMWJvEjuIFP1Yn2vqQTOMQ7heXhTPkiGBq1dVGZXv919tLmQXquphgjiBEFfg==
From: Michael Auer <mick@yoxcu.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Michael Auer <mick@yoxcu.de>
Subject: [PATCH v3 2/3] wifi: ath10k: configure the WoW action frame wakeup filter
Date: Wed,  9 Dec 2026 14:34:47 +0100
Message-ID: <20261209133448.1144601-3-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209133448.1144601-1-mick@yoxcu.de>
References: <20261209133448.1144601-1-mick@yoxcu.de>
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
X-Last-TLS-Session-Version: TLSv1.3

On WCN3990 almost every system suspend with WoWLAN enabled ends within
a second. The firmware wakes the host with wake reason 38,
WOW_REASON_ACTION_FRAME_RECV.

Qualcomm's own host drivers (qcacld-2.0 and qcacld-3.0) send
WMI_WOW_SET_ACTION_WAKE_UP_CMDID, which sets the action frame
categories that may wake the host. ath10k never sends it, so the
firmware default applies.

Send it for station vdevs in ath10k_vif_wow_set_wakeups() with the
values of qcacld-3.0: allow spectrum management, QoS, public, SA query,
protected dual of public, WNM, WME, FST and VHT action frames, and
ignore spectrum management Measurement and TPC Requests. A failure is
logged and does not abort the suspend.

On a OnePlus 6, 3 of 3 WoW suspends were woken within 1 s with reason
38 before this change. With it, suspends last until a real wakeup
(magic packet, pattern match or RTC). In a one hour idle test with a
push connection the phone was suspended 87.6 % of the time.

Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1

Signed-off-by: Michael Auer <mick@yoxcu.de>
---
v3: build the category map and the ignore bitmap from the
WLAN_CATEGORY_* and WLAN_ACTION_SPCT_* names (same values), move the
wake reasons to patch 1
v2: unchanged

The per-category array has 32 words, like the 2018 qcacld-3.0 for
sdm845. qcacld-2.0 and newer qcacld-3.0 send 256. The fw-api defines
it as a variable length array, and all allowed categories are below
32. I only tested 32.

 drivers/net/wireless/ath/ath10k/wmi-ops.h | 19 +++++++++
 drivers/net/wireless/ath/ath10k/wmi-tlv.c | 47 +++++++++++++++++++++++
 drivers/net/wireless/ath/ath10k/wmi-tlv.h | 41 ++++++++++++++++++++
 drivers/net/wireless/ath/ath10k/wmi.h     |  1 +
 drivers/net/wireless/ath/ath10k/wow.c     | 10 +++++
 5 files changed, 118 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/wmi-ops.h b/drivers/net/wireless/ath/ath10k/wmi-ops.h
index f3f6b5954b27..780c2947cc5f 100644
--- a/drivers/net/wireless/ath/ath10k/wmi-ops.h
+++ b/drivers/net/wireless/ath/ath10k/wmi-ops.h
@@ -179,6 +179,8 @@ struct wmi_ops {
 						    enum wmi_wow_wakeup_event event,
 						    u32 enable);
 	struct sk_buff *(*gen_wow_host_wakeup_ind)(struct ath10k *ar);
+	struct sk_buff *(*gen_wow_set_action_wake_up)(struct ath10k *ar,
+						      u32 vdev_id);
 	struct sk_buff *(*gen_wow_add_pattern)(struct ath10k *ar, u32 vdev_id,
 					       u32 pattern_id,
 					       const u8 *pattern,
@@ -1422,6 +1424,23 @@ ath10k_wmi_wow_host_wakeup_ind(struct ath10k *ar)
 	return ath10k_wmi_cmd_send(ar, skb, cmd_id);
 }
 
+static inline int
+ath10k_wmi_wow_set_action_wake_up(struct ath10k *ar, u32 vdev_id)
+{
+	struct sk_buff *skb;
+	u32 cmd_id;
+
+	if (!ar->wmi.ops->gen_wow_set_action_wake_up)
+		return -EOPNOTSUPP;
+
+	skb = ar->wmi.ops->gen_wow_set_action_wake_up(ar, vdev_id);
+	if (IS_ERR(skb))
+		return PTR_ERR(skb);
+
+	cmd_id = ar->wmi.cmd->wow_set_action_wake_up_cmdid;
+	return ath10k_wmi_cmd_send(ar, skb, cmd_id);
+}
+
 static inline int
 ath10k_wmi_wow_add_pattern(struct ath10k *ar, u32 vdev_id, u32 pattern_id,
 			   const u8 *pattern, const u8 *mask,
diff --git a/drivers/net/wireless/ath/ath10k/wmi-tlv.c b/drivers/net/wireless/ath/ath10k/wmi-tlv.c
index 01f2d1fa9d7d..57e6b10f7539 100644
--- a/drivers/net/wireless/ath/ath10k/wmi-tlv.c
+++ b/drivers/net/wireless/ath/ath10k/wmi-tlv.c
@@ -3713,6 +3713,51 @@ ath10k_wmi_tlv_op_gen_wow_add_wakeup_event(struct ath10k *ar,
 	return skb;
 }
 
+static struct sk_buff *
+ath10k_wmi_tlv_op_gen_wow_set_action_wake_up(struct ath10k *ar, u32 vdev_id)
+{
+	struct wmi_tlv_wow_set_action_wake_up_cmd *cmd;
+	struct wmi_tlv *tlv;
+	struct sk_buff *skb;
+	__le32 *bitmaps;
+	void *ptr;
+	size_t len;
+
+	len = sizeof(*tlv) + sizeof(*cmd) +
+	      sizeof(*tlv) +
+	      WMI_TLV_WOW_ACTION_WAKE_UP_NUM_CATEGORIES * sizeof(__le32);
+	skb = ath10k_wmi_alloc_skb(ar, len);
+	if (!skb)
+		return ERR_PTR(-ENOMEM);
+
+	ptr = (void *)skb->data;
+	tlv = ptr;
+	tlv->tag = __cpu_to_le16(WMI_TLV_TAG_STRUCT_WOW_SET_ACTION_WAKE_UP_CMD);
+	tlv->len = __cpu_to_le16(sizeof(*cmd));
+	cmd = (void *)tlv->value;
+
+	cmd->vdev_id = __cpu_to_le32(vdev_id);
+	cmd->operation = __cpu_to_le32(WMI_TLV_WOW_ACTION_WAKE_UP_OP_SET);
+	cmd->action_category_map[0] =
+		__cpu_to_le32(WMI_TLV_WOW_ACTION_WAKE_UP_CATEGORY_MAP0);
+
+	ptr += sizeof(*tlv);
+	ptr += sizeof(*cmd);
+
+	tlv = ptr;
+	tlv->tag = __cpu_to_le16(WMI_TLV_TAG_ARRAY_UINT32);
+	tlv->len = __cpu_to_le16(WMI_TLV_WOW_ACTION_WAKE_UP_NUM_CATEGORIES *
+				 sizeof(__le32));
+	bitmaps = (void *)tlv->value;
+	bitmaps[WLAN_CATEGORY_SPECTRUM_MGMT] =
+		__cpu_to_le32(WMI_TLV_WOW_ACTION_WAKE_UP_SPECTRUM_MGMT_IGNORE);
+
+	ath10k_dbg(ar, ATH10K_DBG_WMI,
+		   "wmi tlv wow set action wake up vdev_id %d category map 0x%08x\n",
+		   vdev_id, __le32_to_cpu(cmd->action_category_map[0]));
+	return skb;
+}
+
 static struct sk_buff *
 ath10k_wmi_tlv_gen_wow_host_wakeup_ind(struct ath10k *ar)
 {
@@ -4272,6 +4317,7 @@ static struct wmi_cmd_map wmi_tlv_cmd_map = {
 	.wow_enable_cmdid = WMI_TLV_WOW_ENABLE_CMDID,
 	.wow_hostwakeup_from_sleep_cmdid =
 				WMI_TLV_WOW_HOSTWAKEUP_FROM_SLEEP_CMDID,
+	.wow_set_action_wake_up_cmdid = WMI_TLV_WOW_SET_ACTION_WAKE_UP_CMDID,
 	.rtt_measreq_cmdid = WMI_TLV_RTT_MEASREQ_CMDID,
 	.rtt_tsf_cmdid = WMI_TLV_RTT_TSF_CMDID,
 	.vdev_spectral_scan_configure_cmdid = WMI_TLV_SPECTRAL_SCAN_CONF_CMDID,
@@ -4604,6 +4650,7 @@ static const struct wmi_ops wmi_tlv_ops = {
 	.gen_wow_enable = ath10k_wmi_tlv_op_gen_wow_enable,
 	.gen_wow_add_wakeup_event = ath10k_wmi_tlv_op_gen_wow_add_wakeup_event,
 	.gen_wow_host_wakeup_ind = ath10k_wmi_tlv_gen_wow_host_wakeup_ind,
+	.gen_wow_set_action_wake_up = ath10k_wmi_tlv_op_gen_wow_set_action_wake_up,
 	.gen_wow_add_pattern = ath10k_wmi_tlv_op_gen_wow_add_pattern,
 	.gen_wow_del_pattern = ath10k_wmi_tlv_op_gen_wow_del_pattern,
 	.gen_wow_config_pno = ath10k_wmi_tlv_op_gen_config_pno,
diff --git a/drivers/net/wireless/ath/ath10k/wmi-tlv.h b/drivers/net/wireless/ath/ath10k/wmi-tlv.h
index ea18ed8939db..1cb9e957658f 100644
--- a/drivers/net/wireless/ath/ath10k/wmi-tlv.h
+++ b/drivers/net/wireless/ath/ath10k/wmi-tlv.h
@@ -189,6 +189,10 @@ enum wmi_tlv_cmd_id {
 	WMI_TLV_EXTWOW_ENABLE_CMDID,
 	WMI_TLV_EXTWOW_SET_APP_TYPE1_PARAMS_CMDID,
 	WMI_TLV_EXTWOW_SET_APP_TYPE2_PARAMS_CMDID,
+	WMI_TLV_WOW_ENABLE_ICMPV6_NA_FLT_CMDID,
+	WMI_TLV_WOW_UDP_SVC_OFLD_CMDID,
+	WMI_TLV_WOW_HOSTWAKEUP_GPIO_PIN_PATTERN_CONFIG_CMDID,
+	WMI_TLV_WOW_SET_ACTION_WAKE_UP_CMDID,
 	WMI_TLV_RTT_MEASREQ_CMDID = WMI_TLV_CMD(WMI_TLV_GRP_RTT),
 	WMI_TLV_RTT_TSF_CMDID,
 	WMI_TLV_SPECTRAL_SCAN_CONF_CMDID = WMI_TLV_CMD(WMI_TLV_GRP_SPECTRAL),
@@ -2202,6 +2206,43 @@ struct wmi_tlv_wow_add_del_event_cmd {
 	__le32 event_bitmap;
 } __packed;
 
+/* Action frame categories that may wake the host from WoW, as in
+ * qcacld-3.0.
+ */
+#define WMI_TLV_WOW_ACTION_WAKE_UP_CATEGORY_MAP0		\
+	(BIT(WLAN_CATEGORY_SPECTRUM_MGMT) |			\
+	 BIT(WLAN_CATEGORY_QOS) |				\
+	 BIT(WLAN_CATEGORY_PUBLIC) |				\
+	 BIT(WLAN_CATEGORY_SA_QUERY) |				\
+	 BIT(WLAN_CATEGORY_PROTECTED_DUAL_OF_ACTION) |		\
+	 BIT(WLAN_CATEGORY_WNM) |				\
+	 BIT(WLAN_CATEGORY_WMM) |				\
+	 BIT(WLAN_CATEGORY_FST) |				\
+	 BIT(WLAN_CATEGORY_VHT))
+
+/* Per-category bitmaps of action codes to ignore (1 = ignore). Like
+ * qcacld-3.0, ignore spectrum management Measurement and TPC Requests.
+ */
+#define WMI_TLV_WOW_ACTION_WAKE_UP_NUM_CATEGORIES	32
+#define WMI_TLV_WOW_ACTION_WAKE_UP_SPECTRUM_MGMT_IGNORE		\
+	(BIT(WLAN_ACTION_SPCT_MSR_REQ) | BIT(WLAN_ACTION_SPCT_TPC_REQ))
+
+enum wmi_tlv_wow_action_wake_up_op {
+	WMI_TLV_WOW_ACTION_WAKE_UP_OP_RESET = 0,
+	WMI_TLV_WOW_ACTION_WAKE_UP_OP_SET = 1,
+	WMI_TLV_WOW_ACTION_WAKE_UP_OP_ADD_SET = 2,
+	WMI_TLV_WOW_ACTION_WAKE_UP_OP_DELETE_SET = 3,
+};
+
+/* WMI_WOW_SET_ACTION_WAKE_UP_CMD_fixed_param, followed by a
+ * WMI_TLV_TAG_ARRAY_UINT32 of per-category action code bitmaps.
+ */
+struct wmi_tlv_wow_set_action_wake_up_cmd {
+	__le32 vdev_id;
+	__le32 operation;
+	__le32 action_category_map[8];
+} __packed;
+
 struct wmi_tlv_request_peer_stats_info {
 	__le32 request_type;
 	__le32 vdev_id;
diff --git a/drivers/net/wireless/ath/ath10k/wmi.h b/drivers/net/wireless/ath/ath10k/wmi.h
index b59ec3728f13..f1a560fb3447 100644
--- a/drivers/net/wireless/ath/ath10k/wmi.h
+++ b/drivers/net/wireless/ath/ath10k/wmi.h
@@ -944,6 +944,7 @@ struct wmi_cmd_map {
 	u32 wow_enable_disable_wake_event_cmdid;
 	u32 wow_enable_cmdid;
 	u32 wow_hostwakeup_from_sleep_cmdid;
+	u32 wow_set_action_wake_up_cmdid;
 	u32 rtt_measreq_cmdid;
 	u32 rtt_tsf_cmdid;
 	u32 vdev_spectral_scan_configure_cmdid;
diff --git a/drivers/net/wireless/ath/ath10k/wow.c b/drivers/net/wireless/ath/ath10k/wow.c
index 92af8bc63362..5fc68e6cdeb6 100644
--- a/drivers/net/wireless/ath/ath10k/wow.c
+++ b/drivers/net/wireless/ath/ath10k/wow.c
@@ -380,6 +380,16 @@ static int ath10k_vif_wow_set_wakeups(struct ath10k_vif *arvif,
 		}
 	}
 
+	if (arvif->vdev_type == WMI_VDEV_TYPE_STA) {
+		/* Without this filter WCN3990 wakes the host on action
+		 * frames right after WoW is enabled.
+		 */
+		ret = ath10k_wmi_wow_set_action_wake_up(ar, arvif->vdev_id);
+		if (ret && ret != -EOPNOTSUPP)
+			ath10k_warn(ar, "failed to set action frame wakeup filter on vdev %i: %d\n",
+				    arvif->vdev_id, ret);
+	}
+
 	return 0;
 }
 
-- 
2.43.0

