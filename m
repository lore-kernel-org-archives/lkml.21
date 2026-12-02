Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198354;
	b=4rgI9453rG3BvSiXTmVmTgxAp+qNxzvjlAouyO65KlkP1EY1KGpsIDRkf+4+f5JiJy2T
	 8XvdUdfIrsM8/DgjOcSwVLMyiZe48Pr5IS5pXGIyH03uTJ/NorNcuyi4jTTM2BiFE/dBf
	 VwHUDf7FYV9LYKl6N+BfLpqnrH7MoWVDE4GjrElYYkNo9IGoNiyP9NEgLzisHf4cbmEDR
	 45i1bWIQAVZLGgaNkZqXeTUv3oSmshctGt87HQzmbEnLwKc5WsgZgYF9ugPcM+A6BN4+N
	 5dcN6vNEGt2CW1qOeM3smlJqIX3Gw0d/eYUnghY1Ot2q4Wy9qjNFGY49wZaO/ZUBJlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gnS69Thds2zbeafk7j3IXNjGjazPPBdJpuWvjeVAPgc=;
	b=NLby31VpanZbOlYBP4wJP3w1m4ogoRaQQFBo8jzsNOprEHKaMpOf8ss44vlhT6ZDOK/S
	 C3RyKHMe1veYbBmA6UwUm9xY2uPkoDJSzmKJ6I2Zk5smO7xy9hcQblcLV75Z9nq/utPn/
	 I35pusejZKLJFVuHH/sa6ZTC529nJleVP+LnT9vQeeoGt0CBxOMwj02JiEOyyKPRT/SOf
	 nLat/hKCZ6TnSYAV7kRm3aip/sptjgrtfM/Vg4L8OBRNLfyzAndDue1N3XcWCRtKDkqvG
	 VTRNMXm4G6UTU2HOI7C4mdF9BSP7ZMwl+UP6xPU7oNDZuvyOfcy1Ng7LvuJ9EAguzUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2fRMLuu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g8pPIOn3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD52606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD52606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2fRMLuu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g8pPIOn3
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qCsB1566387
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 07:59:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gnS69Thds2z
	beafk7j3IXNjGjazPPBdJpuWvjeVAPgc=; b=T2fRMLuu66QcxfiA6ztgrheyS39
	k+tKI9TbAHW3IDyLJI/ce+inTxtVJOPdLzadi2UKTUVBLTlJNX4Y6Bat6PhRXX2d
	MjqjSbuFLbezOQVDXSpxKCb7RpygAEcAFkNx96aOdmsRCsqutqxKbyZ8ym26X5iP
	f70MQ1zf4H6XJE/WoRt2QIwLHrR1d6AgILdYjB8KhGhGSdWbhN32VoBmDIWl5F9w
	E4ba6eSvpuqlvtzFsKuTGI7vTjlBPDOZm3a5CJIZrZBPSadkNqC8R9ZFd2nIAuP2
	8+UAk9ilBcK8yCpw207t3hMidL5Z7CV7MHgchAeaQfNLv/gdI5V5RgpQq8g==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8adhe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:59:12 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdec55db650so3150570a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198352; x=1796803152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnS69Thds2zbeafk7j3IXNjGjazPPBdJpuWvjeVAPgc=;
        b=g8pPIOn38sEP3fhszUdBXLI33Zbi49VQMAunLGzGmn1sGWBU85zVaY8ILmWtzSXMYt
         1uSAoztAI7wriglUmEXivZMVH3FhakPYXCJutleyiioCzDfJ1R9+edr6ABhj5BUVmpkW
         zTersU0wahnOs8TcPNJnfzyrF7CpQwaZq10oFS51lItJVqQccCBfCU0YgllWT/6W+Spw
         w30iXZGEewh9JM9ytn80MLh1DGoAhuKWlRufXhh4iuQDSDFTwCpl2OL0sgYhZgm5L4ay
         ZkgySt/Vw+UtD/JMA5qnQ+bWGo3jV/Rxd3h3+TKpSv+j3cBiohpUm6Wh/5ruCpzm9F31
         hqzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198352; x=1796803152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gnS69Thds2zbeafk7j3IXNjGjazPPBdJpuWvjeVAPgc=;
        b=i1OM6ikI3E3oPCo2f+5LFizW4uvjroPIbXEH9Jh9F77szbL+fCcptVRoFdhEV3oAid
         ab+JOmR1Uld3NuMWYFVwUeaw4YdwOjYRsTHNRoj0cJA743eFnxv+0bRhvxGCVpoHhcof
         iOOgsT5jJ7uIW4c1gJISaSFm4YqhCiMi2FKoBzh9K0YziQp7Y1Fm2Fi51wazYeKVIHk1
         uTi+F+dL/hHtTafuJn/M/7o0XkIU8nXzo/++CQWlrhpxrU7SGlupldYmyboAQyOaiatv
         maPqJ2iUQi1EHaJUpQnIhRWMynJakkmxEZXfmR8Qwggkzivhh+i6GVQNC+y5EFbmmXKM
         3WSQ==
X-Forwarded-Encrypted: i=1; AL+hErHLW2vlb81NuPfRETKkXetmoVClZ7PXhFbR+q6XYORwNMaEh/kfhuSpNz4uQj4fAq7L374yF9zp+kY5Tkg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+F7V5KT7EyaglscFR0yUKX1/zFCixgZRAFHOhFU/OQN5bKUOKZ
	INapp1XKoU5tK9kCLNWWsK9vw/DE/+0oUPtGIAsKnYvjsZK/R2A8PMaAeClylT5OEqWcwUimwka
	sVbU3MAbE0CnNT8XuV+OhI8zcaEs46qQK7gTU8SiE0BiOLI65tBykd1rebyr5mZYWoGVV+YVftP
	UE1w==
X-Gm-Gg: AZFdTZcBTjX7VF2qolookqMdLFjAsFx1HsRWG/vXoitCpMODXWLpP9irB+EQUdo0tPV
	Ks+mg3OTCgthODy8EsC3xZdJ5uWhG4QD86MI/u5Hxq6ol4AfzIpWkEt0EaoGx/1rN1KIgJShepu
	CeKQzf8VxVOA5+YTuaNEUjriY829r758TOWuwdpmOVn033/msfkDDITsiG4W3/YgQOkQZYiPtzt
	5KAn+Qu4ezDPKmCwFLH7UXTcMVOGizqyhdMdOMzxLsWGZt2fZ9DVSBHuD2RF7RT8OLNoguEp7j9
	uxU8mVwKHx0oQIWKwbMdz8aip41hJxwnRFz2nZTaM3BGUqUexupGvYJMh4Gy4yXE70jYF+21wQg
	yxq/qviAN1Yymz/wueJ759ir2XvRJexjppXuSwcU7Z3Sv4Xu4CsBaueSNqeHSYihW0u1MJIumx7
	bBgTv1DtO76kwTnt84kpLa0bEfeBpllHQ=
X-Received: by 2002:a05:6a20:b828:b0:410:cd70:188d with SMTP id adf61e73a8af0-410cd7019b5mr5272820637.40.1796198351744;
        Tue, 01 Dec 2026 23:59:11 -0800 (PST)
X-Received: by 2002:a05:6a20:b828:b0:410:cd70:188d with SMTP id adf61e73a8af0-410cd7019b5mr5272800637.40.1796198351198;
        Tue, 01 Dec 2026 23:59:11 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:10 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 5/7] wifi: ath12k: restart STA link vdev on chanctx assign if channel changed
Date: Wed,  2 Dec 2026 15:58:52 +0800
Message-Id: <20261202075854.709417-6-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
References: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfXyIPVVdTN6Vpm
 CA43QfgdyIqTOIyKtEFKMktTnI7sjJErpTcxKcU4nnSvO1sG4/tLFc4jLR6kI9PXO10SmjsLI1d
 X8pLlFLFAJ/BITN1ayyNI3piH42G0wk=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fcfd0 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=XL2xf8-uihB83E6xwaYA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: J9GncqrTzCSr_B8AtYO6uX7ffEoz7hOs
X-Proofpoint-GUID: J9GncqrTzCSr_B8AtYO6uX7ffEoz7hOs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX0lPJvMioKtGP
 7AiDUH8SOXKXosEE0UqhaUpBu/AqTdSh2N9HIWacgCXFdHQ72j9xRm4+Rbegr556cvBQDj7TFry
 WnTtgAYvYPBJgY5iBbHattL2vZy5GuZigrL3LY4laetpI7TZ3/JNPz3t+zMbRFoXImHoxk3vmtb
 jayLxjHSp59RHfdmqyVkHYeUjNxKSaB/kddWq5Wi4u41mdGy5ZkXevBo8Us7/vEh2A8nrAqCmQt
 0729oINWOKS1gCaUotpGr4SAi1DFwpPshZz/XkIu056m+GT9WbESVJPnLIGY9w+3dqW9AzZggP1
 Oxcg73ZinnbtMYXRENHAHoIQikZNpLiI7a9LtfL60XVmxTglaiOxvCWTs6wdckeKSpw7XUdcP5B
 znFgJyFfgZa7dYxXOVzlv4P53SSQvqzD0z89JHgNUF27t6pMTmSyxiH4XwFQGSTDtON4debNf3d
 mUDdE0dxRSQIXQYNLmg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020031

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
index 3a92a4b03359..7c7057468916 100644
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
index 4478a7ac5253..e3189aa96c95 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7185,6 +7185,13 @@ static int ath12k_mac_station_remove(struct ath12k *ar,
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
@@ -11556,6 +11563,7 @@ ath12k_mac_vdev_start_restart(struct ath12k_link_vif *arvif,
 	}
 
 	ar->num_started_vdevs++;
+	arvif->started_chandef = *chandef;
 	ath12k_dbg(ab, ATH12K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
 		   ahvif->vif->addr, arvif->vdev_id);
 
@@ -12462,9 +12470,32 @@ ath12k_mac_op_assign_vif_chanctx(struct ieee80211_hw *hw,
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
@@ -12529,7 +12560,7 @@ ath12k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 		   "mac chanctx unassign ptr %p vdev_id %i\n",
 		   ctx, arvif->vdev_id);
 
-	WARN_ON(!arvif->is_started);
+	WARN_ON(ahvif->vdev_type != WMI_VDEV_TYPE_STA && !arvif->is_started);
 
 	if (ahvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
 		ret = ath12k_mac_monitor_stop(ar);
@@ -12546,8 +12577,14 @@ ath12k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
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

