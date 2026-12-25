Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173445;
	b=Hh8OLObuz+0gDhtF8PYkpCxs8kmi/pOJBYfRSI1X/NePLUtcHIm1ixBFaNHbHX9qB7ZO
	 nKbYDUofGNnA9tiCUvSbpNaKsf/STKJ/PM/bgTmOZ50EdjoZGWwelTbMIrfdWdyFyCTDv
	 tyHQ3x3dS7JCoP2oCtjfCYijGz4FnoQljRbNA6smoKd1S5mkEA0deWEPoK+b/QyzKgpzd
	 cUrVjsWZra395XQTnfVUcFIL39G3pPcXRxSjgAYSuYADiTLQXt1pyLaa4Wjo0KNMG7sUA
	 WaxPaVklYgp5405S8U7pMBD/y6ilnfbtkCTCzW7Oi5MqH3Q/pW6FsKqQIi3SLpYc52w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D+qEP3R0CTGg0FnSdfT8Gqt2FaBKsIdMewWYkU6B/LQ=;
	b=g8LsfKQ7RpepjhKbWSh/l3VAvU0uNR8PDvtTNIh30BZEJ7y95gYuYl3QsQPC9Gib19Sj
	 7S4H0+zbwaecUScCBzjj6HeX41FIgnNIaMRTGILNIWoQDVfG8L3bln7p4TV8w6uaCjgO+
	 GQX47gFQKaYjPraMs1d//wx4mTUSbcN8WSNILqaomUfHCn1OatOBxIc5RJdyLgNYzEZ3a
	 yuT5B4AJt8UOINhY2tCpxhrsuD5W9PQiWgSFivS9AZR26m1mm6u9CPaDGqjX+q2gkul1x
	 YV9BmjFZFX8r6uJ2T92eVZdIwO5o37sqkZyZhGV/DnXk4nMMfPQwrlo4c1Y6qChOvPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bAm1UQKW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ktaE/51n";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCE3606A337
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDCE3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bAm1UQKW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ktaE/51n
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41a4M3195144
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=D+qEP3R0CTG
	g0FnSdfT8Gqt2FaBKsIdMewWYkU6B/LQ=; b=bAm1UQKWKLX5c3tAoKukNH3Ygdt
	nxrOcT+bg1BLLTdDxQjyxZwLQMortsinE1CxWjiKvMWWdLBMDNwYa+3a6DU5/Vmw
	Xph/lbYUQGLnOCo+lVuI2u4AwPiaaPHqYl+1MPtzSmCDewbrIGlVVqJlgBtrzmTz
	NxNIbw8QbHrX7Vj4XpSbhCH72xid5JgWvYRGk4F62347IFiBOXVQxNi9k2Af7gSd
	9VOzI+qX+QMzBWE3e0/3Ia1SJ6C7zwqW6OyQC4EKPmnsIyYWdZP4xDlvnOOeFSuk
	75MCozx5i3Ml+av1o/2k8sRe2nS6NTUUiypMQYufH8UR7sRpe8gmU6oxvRA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26wa7qx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:23 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce4049e7ab8so3183211a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173443; x=1798778243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+qEP3R0CTGg0FnSdfT8Gqt2FaBKsIdMewWYkU6B/LQ=;
        b=ktaE/51n+Lq9XpvrsznBYg3u0REgdm3tkNZZ1YqcKS3DUDAbYWfiNnhwobF9QQExWb
         9bb/UaAXFlDDOqU3XTIUcIMUHnLA1LdzDMuWP2RMLy32xRAwrDZmReZgQkGfpQ6PrsIa
         1MTdI4U5o4w60uEYIusOQwXQgmp+xIh0LUWDWAz/g61UkqZuevqVt3Y6P+mQ3EMsg05+
         08Z6LanufzdBm6pC9QwKnGDfPM5mKyTJsT0Fa+Jq7iRCCVC0vn3693WGOQITSVPETIEf
         SsLfBGRE8FZzRZ6GXdgGOVyOwm43SmCftK9b1lNNkENkPK3DDftvq3fRBQvuJsUP+z0y
         7ypA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173443; x=1798778243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+qEP3R0CTGg0FnSdfT8Gqt2FaBKsIdMewWYkU6B/LQ=;
        b=iOL+QcuRF/V9zRlgbIfl5HNmXQ9FLMxvvpp+8sMizuOtDBY84/TL/bZkMxt/qotADR
         xKIxl5h0jKYThrhLu2dYvyo9UhE4yHLPai2mgtszxX57Uh7Xm0Q3kuFk3DvIazB6c7+Q
         56OB6FDq3UH2Ro0f9o7tTmxf0f5MNeBiLNqc9FzH8fq35clGGnWyaBXV9ifCfZhJUk8l
         3bwKVn/M1F2J9PPxnGAUuuufgJtyEbj/nHkuyfrq/EHphsOx75+2PAS17PcBjUvOdFlt
         j7dDlKA8QLWaA3xdrY5IintPWX5Iy43JRkCzXzXldD6d4aDs8opMmEImtpNdNTVKW1Zt
         WSCQ==
X-Forwarded-Encrypted: i=1; AL+hErH/HhMbpst2oY7tRGU0c0PKP4Udv+D5YeGIHtOiSMyzbxxnnPTWLzni+Nuovqiof8TpAXh51oXGupWeHTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyanJXHvHtp3o7KJjd8gd6N1RQ860Ku1EHY8NhgBCXRSxzMOgj
	SsFkOoK55M7pc8vt/2ptIfz1xXFamrZoJplQuxVIH/DPRd+1nogSukHbnO9L3yfeDgvWu3CpFXp
	a/Tzp8noTn8CvoEsbyacOANP6V/r7FwfJAsGPLP6B7xLE5CpwIlEfjdf2W7kHaFxI/21esDUvOg
	k=
X-Gm-Gg: AZFdTZf+dbdgnhfnh9CgpeTDaKBmH1BqjRdCvKI+kMfSx9e0WVuzqNukybADQmxk7tB
	1FUCmkaPhnlx5n2FDAwY6rIou9XOs8aP86iD1+JeCYhLWDHxO01pVueTVKJ+s9jcQ0QhSpGiDHI
	47pf1z61U93re8NfCGat9Wqn94VdQDK02AD/1I0gL2fL4d0ViWAWAQ0thTWG+9JZGH6+xIZ399T
	ElSvP6G8CLefTrEx16JtS1dcy7MB+MDLCstYuEfYkNkC/HietXCeaIjMiNBa1Meg+xpTRdeNyjR
	syRVMkMDM07VlZ0MV80ctvJiGp6k+TfGWsNgsCjTNlAFKipk9pu+jVwhiSChM8fyAs4UGzQr/yc
	31eRsE04KZiw4ofsoINu98ykyS+AZdstKI8LXI1rNHMi/kyd3IPzsmwoa6anxOBpRiPIbA5Pthc
	lteC4Zvztwsn1kkWIjjYyFbzSxhd5alxKSRWxLjoj+pA==
X-Received: by 2002:a05:6a21:ed12:b0:3f9:7db7:735d with SMTP id adf61e73a8af0-430dd12e6cdmr10739170637.36.1798173442605;
        Thu, 24 Dec 2026 20:37:22 -0800 (PST)
X-Received: by 2002:a05:6a21:ed12:b0:3f9:7db7:735d with SMTP id adf61e73a8af0-430dd12e6cdmr10739141637.36.1798173442084;
        Thu, 24 Dec 2026 20:37:22 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:21 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 5/7] wifi: ath12k: restart STA link vdev on chanctx assign if channel changed
Date: Fri, 25 Dec 2026 12:37:02 +0800
Message-Id: <20261225043704.3915154-6-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
References: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 9YU4vrlhibdMT1CJuCkW-BG28qQKYz-2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX06TqWQ4IAkCj
 Vllkh5XGbbXzB8VHX3E80ZKMjSAeLLxeSKwt1630mSdVfXPdrbqP8ArlUxeeiHA8tnDjY2nIOp9
 W4qpdBBSdPGfBg2tx73jlyME7xEEWVw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX9iae40Qaehyf
 7yGZ3ecRdfGArUhdx30YkXuV8fvxxj7SzdjOWN+sRVUBvCB+R0PS81Any8pLlVIpgzu61AKaB7h
 ZZYA1CRfg5Mj6A57zaNFgrytIhdNhxvSQpimR1CQ1X9HKU89DirHbHVfwAiMotMZhaZeapFe1Xp
 Hk3C9zAhS43cSotV2u3gPPgalY2L4ADbUd3w7LmimQAkR7p7KqPQrJtsquipUGFWQwUdFIWhDJ2
 WtR5uhC5YGYoMfteLFH3ouZiKIRV3Lg0zzOf11+8th6yNIkpXjR42861Hcwq6nIDYrWjE16Dmzm
 af7+Da3DAGlPAzDltldYGf0nAeat1tbvYR47sZ45gRWv1FIHRwBX07EEpA0zV37k8vS1vYdzPJr
 2rhOZYOcibhOOkSeVBvXQiiMd2offq29iFm3CIbC6in6H8jFaNrtiAlAl6T5acSWLqBdZlsqmch
 GcIgBkrEOkO/4xAo/gg==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2df303 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=XL2xf8-uihB83E6xwaYA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: 9YU4vrlhibdMT1CJuCkW-BG28qQKYz-2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018

When mac80211 changes the active links on an MLO STA interface it calls
assign_vif_chanctx() and unassign_vif_chanctx() on the affected links.
A deactivated link has its channel context released, and a link that is
activated again gets one assigned.

Currently unassign_vif_chanctx() does not stop the vdev of a STA link,
but it still clears is_started. The vdev and the BSS peer therefore stay
in firmware while the driver believes the vdev is not started. When the
link gets a chanctx again, assign_vif_chanctx() starts a vdev that is
already running in firmware and counts it twice in num_started_vdevs.

Fix this by not clearing is_started for a STA vdev in
unassign_vif_chanctx(), so the driver state matches the firmware state
and the vdev and the BSS peer stay in firmware across an active links
change. Only non-STA vdevs, which are stopped there, clear is_started.
A STA vdev may already have been stopped, with is_started cleared, by
station removal, so the is_started check at entry is limited to non-STA
vdev types.

As a result, assign_vif_chanctx() can see a STA vdev that is still
started. Compare the new channel with the one the vdev was started on,
recorded in started_chandef:

 - Same channel: nothing to do, the vdev is already running on it.
 - Channel changed: restart the vdev on the new chanctx (vdev restart if
   it is up, otherwise stop and start), the same way
   switch_vif_chanctx() does.

A started vdev of any other type still hits WARN_ON() and returns
-EBUSY as before.

Since unassign_vif_chanctx() no longer clears is_started for a STA vdev,
clear it in ath12k_mac_station_remove(), where the STA vdev is actually
stopped, but only if the stop succeeded. Otherwise is_started stays set
after a disconnect although the vdev is stopped in firmware, and on
targets using vdev_start_delay (WCN7850, QCC2072)
ath12k_mac_station_add() skips ath12k_start_vdev_delay() on reconnect,
so the vdev is never started.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.h |  5 +++
 drivers/net/wireless/ath/ath12k/mac.c  | 47 +++++++++++++++++++++++---
 2 files changed, 47 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1..af12a0ba36da 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -331,6 +331,11 @@ struct ath12k_link_vif {
 	bool is_created;
 	bool is_started;
 	bool is_up;
+	/*
+	 * Channel the vdev was last started on. Used to tell whether a
+	 * still started vdev needs a restart when it gets a chanctx again.
+	 */
+	struct cfg80211_chan_def started_chandef;
 	u8 bssid[ETH_ALEN];
 	struct cfg80211_bitrate_mask bitrate_mask;
 	struct delayed_work connection_loss_work;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 69d0d147f20b..dd95007bbbd1 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7323,6 +7323,13 @@ static int ath12k_mac_station_remove(struct ath12k *ar,
 		if (ret)
 			ath12k_warn(ar->ab, "failed to stop vdev %i: %d\n",
 				    arvif->vdev_id, ret);
+		else
+			/*
+			 * vdev is stopped in firmware now; clear the flag so
+			 * ath12k_mac_station_add() starts it again on reconnect
+			 * (vdev_start_delay targets).
+			 */
+			arvif->is_started = false;
 	}
 
 	if (sta->mlo)
@@ -11721,6 +11728,7 @@ ath12k_mac_vdev_start_restart(struct ath12k_link_vif *arvif,
 
 	if (!restart)
 		ar->num_started_vdevs++;
+	arvif->started_chandef = *chandef;
 	ath12k_dbg(ab, ATH12K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
 		   ahvif->vif->addr, arvif->vdev_id);
 
@@ -12627,9 +12635,32 @@ ath12k_mac_op_assign_vif_chanctx(struct ieee80211_hw *hw,
 		goto out;
 	}
 
-	if (WARN_ON(arvif->is_started)) {
-		ret = -EBUSY;
-		goto out;
+	if (arvif->is_started) {
+		if (WARN_ON(ahvif->vdev_type != WMI_VDEV_TYPE_STA)) {
+			ret = -EBUSY;
+			goto out;
+		}
+
+		if (cfg80211_chandef_identical(&arvif->started_chandef, &ctx->def)) {
+			ath12k_dbg(ab, ATH12K_DBG_MAC,
+				   "vdev %d still started on same channel, skip restart\n",
+				   arvif->vdev_id);
+			return 0;
+		}
+
+		if (arvif->is_up) {
+			ret = ath12k_mac_vdev_restart(arvif, ctx);
+		} else {
+			ret = ath12k_mac_vdev_stop(arvif);
+			if (!ret)
+				ret = ath12k_mac_vdev_start(arvif, ctx);
+		}
+
+		if (ret)
+			ath12k_warn(ab, "failed to restart vdev %i addr %pM on freq %d: %d\n",
+				    arvif->vdev_id, vif->addr,
+				    ctx->def.chan->center_freq, ret);
+		return ret;
 	}
 
 	if (ahvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
@@ -12694,7 +12725,7 @@ ath12k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 		   "mac chanctx unassign ptr %p vdev_id %i\n",
 		   ctx, arvif->vdev_id);
 
-	WARN_ON(!arvif->is_started);
+	WARN_ON(ahvif->vdev_type != WMI_VDEV_TYPE_STA && !arvif->is_started);
 
 	if (ahvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
 		ret = ath12k_mac_monitor_stop(ar);
@@ -12711,8 +12742,14 @@ ath12k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 		if (ret)
 			ath12k_warn(ab, "failed to stop vdev %i: %d\n",
 				    arvif->vdev_id, ret);
+		arvif->is_started = false;
 	}
-	arvif->is_started = false;
+
+	/*
+	 * is_started is intentionally not cleared for a STA vdev: it is not
+	 * stopped here, so the flag has to keep matching the firmware state.
+	 * assign_vif_chanctx() restarts it if the channel changed.
+	 */
 
 	if (test_bit(WMI_TLV_SERVICE_11D_OFFLOAD, ab->wmi_ab.svc_map) &&
 	    ahvif->vdev_type == WMI_VDEV_TYPE_STA &&
-- 
2.34.1

