Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398855;
	b=RRQ6dVz2eumiXm1ZvsXdFW0T9wQ0K9wZc+WiurTqCtN3qa2j7Xz5eeZy3ZiCcA+O21ki
	 TlBYcLyEAgUO08UycP/imTLgdc0UhQ5LrXFyEexlTFJ+UM4i79QzseAVwIC5MoebwJ/gG
	 uDxdijAUBEZ/k8J5Gx2YrJ3GLjRzloZIUApT8Ap89b124N8GklEFUf/OltJGFXHzQgV9h
	 CQjzmSzRlbX0yhK7S+mVXJSrmHF8+rr+e7SJqdjODIlkM9U28zZQrICZGuk1rIspU+r1H
	 Ga2d9vWuSLo6FD9HXBXtXCwzbAWjTHjR3oKel7F8raoqamjDt+oILGXnz6njM82oBCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=;
	b=f5kPhHblvfsPllcI1z32dHmG3NnbVCNsEPelWCjApbyojXAWtgvjlasWqUGP4w2kCEse
	 u/q4joworhf04vpTX6keXwtZlTunX66HaLlJR5igqGF2FmwZcjSSQzd7zQdWupuQLRv4a
	 uYa3qBDtdnza4ihw1QbvFrlrXl5zVvf7IdV8Z3ZReJDM7WPnSwvLG4f69Fz8FCLCU9WqK
	 soCT9jmfS79C2bXlXV1aZskeY4+fdRveOBocdRpUQQaxf9pvYXhnDJq1y4/2gSgrG1hwL
	 HvoB5uiMNicGxP7zRsqlnGZRAGnVO9UWwiAxvhaplZdJ/gW0yqb01tL3X6QVlqqH+lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARVvFVem;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NiLr/D+a";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0EA606A685
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF0EA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARVvFVem;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NiLr/D+a
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG2U0x71861654
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ZiGjkaFmJSa
	byqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=; b=ARVvFVemh6AwRGBrA4xefP8YMcQ
	8aQUXvEHMwJcWLLT13mraSmYrryi2Zz/a5WAejK6LCokUKfWwKg4mPBkI/ZI3Bkm
	98pqLdCEOjVVVMCKPDpt6Bja+j8AKxIvU0n7pGYunMaJXqyuI1KMyUMJWLHmjowh
	XIRo7sygoCKB/H1e00mi5PkTL8fzmmYt2c+pHqBBKOQonA1TXKkj8dozJzVbxVG6
	ercRYpxpQr2vu6jxSDmiIRPORxh/8Ng9WFx2VZHzY60klbfpoywMkZESBKr2xKa5
	7gwv97VwINNJ8CfqpQka3qC5uYIHX6rlcpWrbSLCTUPj0tCjNXaOuDpxAYA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcft0xu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:33 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so2044543a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398853; x=1798003653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=;
        b=NiLr/D+anLbSdp3Tp/oudCeBkJWx2qE8M/8FyyhCNXB2rabyXuI5pzplLVvtoKz4+z
         i4MAL438RKGtbQSKEf87GXj1KaIyKrmN+/OpGt+aEvXrGHPGtsXMziE99wxgc9z+YawC
         Bt8TI7sS1SYN0yuXAKSdBR39h/8tiYRx3u4qgHF++QECzkJRZDbg0maYzOOqTNkFyav4
         s7THbdMgMK/bPOEc9e9xf7VRyZvIvFpI6sNCcdmWnzKpvgKBCLK09r+AAlhVr+mAOSKH
         1kB0KUr2yvIAMWc+bEH9Rp5JV9Hcy23JCos1hl/f/YwQw0sgTSgaECFfUTgz8ylsGr/T
         NYAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398853; x=1798003653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=;
        b=eTH+jGEKMBFulqoyhi/s+ij2T/CTb7LNrxhpJXnaRlpQVaic5CnZKtY0U9TMKjP50O
         SbUJqFS6TBpAZSrBziHoZIri0N+5xdO+CvoQ/3abgZEZ3vbhD7/OBc0ovWHAxb9bpp2Z
         gJWh/QJBq2rsK9Q8EeYXUm1wGPcztquKh9QDXpp7tECx3S9u+uloWPYZMoZrc0UB5kFJ
         vc5ny83Ivz5OgMnenQqbRDGBXLRfAVkN2JRaIIelwr7uPIDH/FfK5vFQWrz/oT6JB7wD
         WqL8fs/ID+dzflhOoxHtD6rKuIbpmdjfGybGDkYEB0PU76magFx9axnCJ3ys4a3TZJKl
         u1mg==
X-Forwarded-Encrypted: i=1; AL+hErG+hNRRWMI6+VlRZCs+scZiQJfz0vmylgRQfCNpKqD4nfsJtBgOBSw/00AQwemykJJpkZDfuHE9flZkyvQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+7Q6IraeLz1i5f6bDoTqLZELzg2OhJzq/QYjMG6+m++WSlg45
	kb+86sr8+3TZGAaA5FUzh+cU/AheDnJrczBOkJNNyp0CVy91IAHSR6aFP7ZKfe2/FZWkg6zdQED
	/Wcg+eubko71GYRc1sAtU4aPCz4u7iJT8GSEmbmzjUedzTx8cNNPJsK7VVr3paOakrP+5s9zU6Z
	E=
X-Gm-Gg: AZFdTZdX52PMQfPeTKpJQtj5XiSkN1yUTfPlgzSZ63J1DfgH+RVH/gVF7F7LIwjkzuM
	R9djoJOoImNlgJ/ib8WdErfJY787XkzHTFgEZR83+i6u21BYEe1YAR/5+UMxNJWKgSRGSkrR3n/
	WsIr3ARpy7SvT0EWdfZTcsIGqt4fzA6eiTIzcEl4/j8t/fgoY4+bpXhOGxPD7xJ1djTAnlreo9Q
	jrT1EVrD4WpQdKQ/LmTRUebPEt6KidoH/ZrkYA8F6r52cYc/QJa+5jRZiyIFehF78Lse1dxh9W/
	NWjgtPXdts8eoRFX19p7p3Jv51+vLFwaG8KaNt58gamgoj7YCPuIOfnG+CK2DE0H5MdP3oPKvdF
	aCsKyMhVE4TUpQO1MEnJRJojJV3IWvlQ/6D5AaduwonnX6+y5Vi7NaME7NoNb0hEYHdunkVP7LY
	nSgsA4/kb4Jkdnq3/LRygvfVhDf/FCffNlGuIxeQw/b0D6rkE=
X-Received: by 2002:a05:6a20:7485:b0:3e2:2b76:bf40 with SMTP id adf61e73a8af0-42830ae82e3mr1603726637.26.1797398852675;
        Tue, 15 Dec 2026 21:27:32 -0800 (PST)
X-Received: by 2002:a05:6a20:7485:b0:3e2:2b76:bf40 with SMTP id adf61e73a8af0-42830ae82e3mr1603710637.26.1797398852009;
        Tue, 15 Dec 2026 21:27:32 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:31 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 4/7] wifi: ath11k: track CAC per-vif and scope radar event by chanctx
Date: Wed, 16 Dec 2026 13:27:15 +0800
Message-Id: <20261216052718.796129-5-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
References: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b222145 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=n_33hBtnXxt0KsiDOsMA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: AEy4QJ8kWHyJCIigOcljUBYcT46utnIB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX6PrVFbrTvy3o
 RpVPq4FxdM62zmdtHv/yxb63Sx9nq+tuJsBdy6oY1FE6OTXSXOlPbAK4FSGlXjlnuoSb5mP5JuO
 /Hp2eJEMKCHcRIzW0k5nNQ5DEE5wLA6PD7VX+IyMWNtjtT3ygjzshUkPROKjmz9I6LEzX0OCR69
 uh3ViEZDekgsLVmnTxpCZB5pvLT8oz2C8H3zpNV5aNKR3TgcGYtQ1c2k5SfUWzZ4+5lbSVaoURi
 C8uV8SvM9tRfCLYLhbXXpTXMZSb4V8abutmezRE1bFAuVKkltec6ZjZj9kf2Agvr/g/AMhlQavL
 DwZA09tzCoXmUE0v9eW1Yvd74FNSKGSnJmzgnE/NmhKZ8+2Syk7S3RMUqSs3oXkc+3I38aR/0Lg
 itaLMCs42viWQOaDAVSZgRG6dOgk2GSkzBHMKDEapNcoErkuYElI79SmG7rbyHjmU5VabMrHEpf
 BVoYJbAxWDSak+KqzUQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX3ZfQ/ald3fjo
 e56RBurP4yl86fMrX5p3J4DHjlG/d3kwjUaBpD6URp/485bmf1I3ixGbgStlZx3Ex3TyrZYbzX1
 tBTsn0vgEPLPVUhf2epaWBd4Pxbi/IE=
X-Proofpoint-ORIG-GUID: AEy4QJ8kWHyJCIigOcljUBYcT46utnIB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160021

When a DFS AP runs CAC, ath11k suppresses RX traffic across the entire
radio. This blocks a concurrent non-DFS AP on another channel. Stopping
an unrelated interface can also clear CAC suppression before the check
completes. Radar notifications are likewise sent to all channel
contexts, disrupting APs on unaffected channels.

Associate CAC state with the AP performing it and retain its operating
channel. Starting or stopping another interface must not alter that
state. Keep CAC ownership tied to the AP's start and stop lifetime,
including failed stop attempts. This provides the channel information
needed to suppress RX traffic on the CAC channel without blocking the
concurrent AP.

Deliver radar notifications to the interfaces using the radar-enabled
channel context. Keep the global notification as a fallback when no such
context exists.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.h |  4 +++
 drivers/net/wireless/ath/ath11k/mac.c  | 50 +++++++++++++++++++++-----
 drivers/net/wireless/ath/ath11k/wmi.c  | 28 +++++++++++++--
 3 files changed, 71 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 145b8905cfa9..1c394de8b365 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -395,9 +395,11 @@ struct ath11k_vif {
 
 	bool is_started;
 	bool is_up;
+	bool cac_running;
 	bool ftm_responder;
 	bool spectral_enabled;
 	bool ps;
+	struct cfg80211_chan_def ap_chandef;
 	u32 aid;
 	u8 bssid[ETH_ALEN];
 	struct cfg80211_bitrate_mask bitrate_mask;
@@ -691,6 +693,8 @@ struct ath11k {
 	} mac;
 
 	unsigned long dev_flags;
+	u32 cac_freq;
+	u32 cac_center_freq1;
 	unsigned int filter_flags;
 	unsigned long monitor_flags;
 	u32 min_tx_power;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 1a237adaa37d..cdd0b4a1d931 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6758,6 +6758,33 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 	return ret;
 }
 
+static void ath11k_mac_recalc_cac_state(struct ath11k *ar)
+{
+	const struct cfg80211_chan_def *cac_chandef;
+	struct ath11k_vif *arvif;
+	u32 cac_center_freq1 = 0;
+	u32 cac_freq = 0;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		if (!arvif->cac_running)
+			continue;
+
+		cac_chandef = &arvif->ap_chandef;
+		cac_freq = cac_chandef->chan->center_freq;
+		cac_center_freq1 = cac_chandef->center_freq1;
+		break;
+	}
+
+	WRITE_ONCE(ar->cac_freq, cac_freq);
+	WRITE_ONCE(ar->cac_center_freq1, cac_center_freq1);
+	if (cac_freq)
+		set_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+	else
+		clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+}
+
 static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 {
 	struct ath11k *ar = hw->priv;
@@ -6773,7 +6800,6 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 		ath11k_err(ar->ab, "failed to clear rx_filter for monitor status ring: (%d)\n",
 			   ret);
 
-	clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
 	ar->state = ATH11K_STATE_OFF;
 	mutex_unlock(&ar->conf_mutex);
 
@@ -7664,6 +7690,11 @@ ath11k_mac_vdev_start_restart(struct ath11k_vif *arvif,
 	if (!restart)
 		ar->num_started_vdevs++;
 
+	if (arvif->vdev_type == WMI_VDEV_TYPE_AP)
+		arvif->ap_chandef = *chandef;
+	else
+		memset(&arvif->ap_chandef, 0, sizeof(arvif->ap_chandef));
+
 	ath11k_dbg(ab, ATH11K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
 		   arvif->vif->addr, arvif->vdev_id);
 
@@ -7673,9 +7704,11 @@ ath11k_mac_vdev_start_restart(struct ath11k_vif *arvif,
 	 * during CAC.
 	 */
 	/* TODO Set the flag for other interface types as required */
-	if (arvif->vdev_type == WMI_VDEV_TYPE_AP && ctx->radar_enabled &&
-	    cfg80211_chandef_dfs_usable(ar->hw->wiphy, chandef)) {
-		set_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+	arvif->cac_running = arvif->vdev_type == WMI_VDEV_TYPE_AP &&
+			     ctx->radar_enabled &&
+			     cfg80211_chandef_dfs_usable(ar->hw->wiphy, chandef);
+	ath11k_mac_recalc_cac_state(ar);
+	if (arvif->cac_running) {
 		dfs_cac_time = cfg80211_chandef_dfs_cac_time(ar->hw->wiphy,
 							     chandef);
 		ath11k_dbg(ab, ATH11K_DBG_MAC,
@@ -7720,15 +7753,16 @@ static int ath11k_mac_vdev_stop(struct ath11k_vif *arvif)
 	ar->num_started_vdevs--;
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "vdev %pM stopped, vdev_id %d\n",
 		   arvif->vif->addr, arvif->vdev_id);
+	memset(&arvif->ap_chandef, 0, sizeof(arvif->ap_chandef));
 
-	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags)) {
-		clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+err:
+	if (arvif->cac_running) {
+		arvif->cac_running = false;
+		ath11k_mac_recalc_cac_state(ar);
 		ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "CAC Stopped for vdev %d\n",
 			   arvif->vdev_id);
 	}
 
-	return 0;
-err:
 	return ret;
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 38c91b92ad6b..3c423bbaa574 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -8449,9 +8449,21 @@ ath11k_wmi_pdev_csa_switch_count_status_event(struct ath11k_base *ab,
 	kfree(tb);
 }
 
+static void
+ath11k_wmi_radar_chanctx_iter(struct ieee80211_hw *hw,
+			      struct ieee80211_chanctx_conf *conf,
+			      void *data)
+{
+	struct ieee80211_chanctx_conf **radar_conf = data;
+
+	if (conf->radar_enabled && !*radar_conf)
+		*radar_conf = conf;
+}
+
 static void
 ath11k_wmi_pdev_dfs_radar_detected_event(struct ath11k_base *ab, struct sk_buff *skb)
 {
+	struct ieee80211_chanctx_conf *radar_conf = NULL;
 	const void **tb;
 	const struct wmi_pdev_radar_ev *ev;
 	struct ath11k *ar;
@@ -8491,10 +8503,20 @@ ath11k_wmi_pdev_dfs_radar_detected_event(struct ath11k_base *ab, struct sk_buff
 	ath11k_dbg(ar->ab, ATH11K_DBG_REG, "DFS Radar Detected in pdev %d\n",
 		   ev->pdev_id);
 
-	if (ar->dfs_block_radar_events)
+	if (ar->dfs_block_radar_events) {
 		ath11k_info(ab, "DFS Radar detected, but ignored as requested\n");
-	else
-		ieee80211_radar_detected(ar->hw, NULL);
+		goto exit;
+	}
+
+	ieee80211_iter_chan_contexts_atomic(ar->hw,
+					    ath11k_wmi_radar_chanctx_iter,
+					    &radar_conf);
+	if (!radar_conf)
+		ath11k_warn(ab,
+			    "radar event freq %u has no radar-enabled chanctx, falling back to global radar notification\n",
+			    ev->chan_freq);
+
+	ieee80211_radar_detected(ar->hw, radar_conf);
 
 exit:
 	rcu_read_unlock();
-- 
2.25.1

