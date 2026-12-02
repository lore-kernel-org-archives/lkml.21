Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207342;
	b=KgezYVFMZ1bXHANBz97JhdKQeN84c9A8bXDvtGzahbCLxddBR90kMVaA2Z2f5kWHRvKA
	 AGEBCIejZ6++ZogQOPjoMWd+SVqGB+bo742VbIpe0Cmk1QjW5XayffurdiayJv0VSoqWd
	 QA7REb24suZlMyjE5cPrumPhs/Vfpstw5LNrdCGsjEkiNZ1paAiA8e6KO/E1D30jLF3e9
	 ZBSLygdK1lLsJnJ1Lgxf6lbVBr//yif1zG1FCVcA7QL4wxyJirrk3uFWA+P9e6GjBJ0BJ
	 1mYYZQNhbSl6Rif0RYLn1gdCsbx/WFb/9OBxn806+dEQs1YG4/vO8BgEZw6yYINuzxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207342;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=76mmWAQdfW6BQTWmZ+MJHWPAQJ3rx2Ryb2w9zJ3QhX0=;
	b=ffTcKWYX/1ox/iz+yKzmcfD0xmEPc5Hj3nruKT1w5k1eG6jOZCuuidjKA/N7JPrxks6V
	 EyMvoJPQ7mHPI+/FueGLsMN5XMznSmXrGeOWt3LAzCpUUgb0rFjkfWTJpSuFoqDvl3NVp
	 0PQ+MJk8fjQjHXf8vM36DTPjH7E/NEKhbYudvNEvAqDMNeAfpMq4CEBig+LJcJtNETPUm
	 4apVY5U3Sh5aIWK5xLjXowTt1UuH7v7uvwUY/F0mGEtBZFqm97J3pk3MVGT7K3tVPGhYN
	 8DvlGJhwt770h3MWaqaESG+lzKnvVmg9Y2WvycmUDBfb1+p2hSm4iI69a8ui1yHd0Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V6Kx8uFy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBG5BzWq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04008606A68B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04008606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V6Kx8uFy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBG5BzWq
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p0LP267783
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:29:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	76mmWAQdfW6BQTWmZ+MJHWPAQJ3rx2Ryb2w9zJ3QhX0=; b=V6Kx8uFyATbexZuv
	0vwEOZedZkjy1CYJz0qPwsASiWdBLsFPNuFQcvcKfHoSoZKUD0kGXBMYaavRuCWj
	CGV4OWqhikyhcJ/TurWV7l1I9EdJ1oHo+Nlmx8WAAB+8BiCZFLjm84345D92xjTd
	3EeULAicg5TpomRE7hCSKGL+E78Y79fjgFuOn8Okls12/bCih2m3cO+7aDn/bT2O
	B3xiOb0cIrXJjC4nHvqMosnLesQfXV/Nlmh+Dr9nxthSmYHQgHnlO1EiZ8bIUYU+
	Yb2n0oiP1h15ANea9OvpM2SHq62t09V7pjFOUHb6GFZeqJHlv7Otvo/l+MRBX7ll
	syQl/Q==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax3gua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:29:01 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a05b68f851so10316113b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207340; x=1796812140; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76mmWAQdfW6BQTWmZ+MJHWPAQJ3rx2Ryb2w9zJ3QhX0=;
        b=gBG5BzWq3p57sIrOU6n+Wmu+lFf+RBWsqEpssuWuhU9soHfEgQT8iCixM4Ac5Axxvx
         MLDIT7Qeap+OPD0UP0ZFQSoUeskSG0PdT82Dkuk067LCPTcpDhkcymCjDGxJLmR9V5Xf
         /rqSLAmlXGCr0UPGjr+P6ntkqDul3ycX38JAilwBeCiWQ8tKF7OLiRCLzB1hMKwJ+0QY
         IuzT67h3wT28voBxhIcCNRfg2nIyHvMyGam9Z5W5I6KOc/SkdicRGpAumByFdsBUc1kC
         k47yxvA1lb9KOduObDa2TQ1RB9cBRhFMqq6+DwafEe0GrRCfoQmcPF+mhhtU2mIA3x3s
         6M/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207340; x=1796812140;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=76mmWAQdfW6BQTWmZ+MJHWPAQJ3rx2Ryb2w9zJ3QhX0=;
        b=LGxngM4P1QyqVWT3aQWy9fOGU7PZTNLIo1efAmGxKreEPlmuJvHzZK89xLYOfUSmPv
         fqjI4aElyeE5dts7Zy5yE3OHrpK064mrnelB/Q8r4bJWU2MwKsSs23i3IsO1HmfXh1OF
         b48pGUAtWZ/8503sMOZg4b4ELsZbmCFKm5XDXkCXrDlW/sLfqQ8j+Jn5sITvZULVZ25m
         Q6jBc6uoUSSgdTddQjBVOr788odOD66pukgm3Mu8OtBQf+XZVdNND8xBO5yu34kj6Eur
         1ZMgXI/aqXWoEerEZM17pd7KZzRkq8/sUppzjBkpi4o9tMrjqaZ7/8mYSwYxSdnU1YWu
         6VtA==
X-Forwarded-Encrypted: i=1; AL+hErFh5UjgPd1+XFn12XQg48cF2vfDKwN58xLsgBaJjWGyLLg4k9Nyuo6uqBvomONLstNIHz5X7uF8EmoZF/E=@vger.kernel.org
X-Gm-Message-State: APuU4Z86d2UjomdNeu27Qoxx2LlVnCFP9KCLTjDm8XmGtnu1pYwv5/Jz
	rGhC3fbf/NAnLRzGsK6R9aOvOOTF8aLnOpRSmCfZtUxJmz4zyU9OnEYtYdaHnMQxUcQ60fbd4wM
	WeM7iLLDy2JVoDVgnXQigkkrTQTNmPNom2Ntpoy01NpPkqYDxOIKiULM5WTIaNwIxJ7cg6594QA
	==
X-Gm-Gg: AZFdTZdcAqf6Hu+oo8x+YEQdbXE7reN4F2rKxgQbOEM0C+4xawStOZE7J3CugncX/ff
	a1fdSoduoqPeiq3c0kmAiljVF8cTTjncuF7Y2YT3Y1yiBg2/EP8BzvT1yzZibt5sI+b9HcG7bHi
	HP0dWD7G1pUTU8tPEfg95wmt85sirNg6RmGFZd7W2GyxkSOjFspoiK1D/+EHgxcFry7E2/vAZkr
	LB8V6kvZ/HFzmeZtdKdVGjBteRpDKbINgQ9+KAYNO5GbGnCDYueOvnyvePLJrmDjo+SijTVD5tC
	jiAvJ2SG5A48+MxH1L/YPuZu8UwbL53YwB8mcXv+21Zq/T9kN8NkVSo2LSeiwo4yE/R0Yskxtx4
	aMaGat56jVwLRn9dRSDCFtzawpN/JgLYTvTW+3j9c+Y8VGdDX8hMFE/HpG0Y+AHzB3OFeNW8xYM
	3+ueew0X3MuKb99uPq1fVBtjtd9Ygpy5Vs12POpNqc/jld75oYHp678mGXnZvEk5Nat8Tksh4=
X-Received: by 2002:a05:6a20:7d9b:b0:3fa:12b9:862a with SMTP id adf61e73a8af0-400aae3c1bfmr9519431637.6.1796207340442;
        Wed, 02 Dec 2026 02:29:00 -0800 (PST)
X-Received: by 2002:a05:6a20:7d9b:b0:3fa:12b9:862a with SMTP id adf61e73a8af0-400aae3c1bfmr9519417637.6.1796207339911;
        Wed, 02 Dec 2026 02:28:59 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.28.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:28:59 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:07 +0530
Subject: [PATCH wireless-next v5 12/19] wifi: mac80211: apply SMD
 indication and ST sub-states to STA
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-smd-v5-12-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX52a+DYYD/tRF
 7yn1h3UzSRdVwncLxqlDhHN1ya+Jfbn5MIKjeHVdFYURXqQrpGkebqO0+bav8l7c9PNlJpMW/Bb
 lV4fVlW30D1aKIvBtI0/NU8AuP3AExg=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0ff2ed cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=As728ePMIqCEVjJVE-IA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: M4STQsfG2Cad-_7UvuKQSwEPk6nq01ad
X-Proofpoint-ORIG-GUID: M4STQsfG2Cad-_7UvuKQSwEPk6nq01ad
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX4fnPe6BwN5Ek
 dju+8TsNMRwlcUiAIRLzBwu7ulPKFRsJtEl24Bxa6/1mXBJaMa8hO699G/k28YvdujAxr2PBAwl
 cQP51Ve0778wv0LlURBsfdupbgxRAM9kng3LCXcxGugZ4aqXsq/Npm+KV9ief0CtqLc1zb0wnd6
 LQLMxuu+M6DA11PxpmErdrCkTlz9DJfXun8dikgUYBqaLgnDVIoJ0YmockT51z2M2S9tGFZsbpq
 XTDsJ+tbvs+UjRP9kTwSY6nl+ZeleXAEQHkopoSxOQDujJz2uSyUjCCETnuw1fVwyNs2J2Q6Xmi
 HV4hq19Oh5XvuIJElltXXDas+HfTUHYyL2RfnuJYlrhbZwI/HV0wm9a1xBNVo0Lyb4xYc14SAn3
 aSFrxvXTZJvHs7aUVZzjUBLJv1ZN1AltQuQ88Kwiq+lul/jUNXZIT/IWQzs64vxOJ4qAffiKLcT
 jgSfvUgTfZyQBIQ27Sw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

When userspace marks the non-AP MLD as SMD, mark it in mac80211 so that
SMD operations are properly routed and handled in the drivers. Such a
STA, while roaming from the current AP MLD to the target AP MLD, moves
through the new ST sub-states. Capture these state transitions to track
the station roaming.

These are transient sub-states of WLAN_STA_AUTHORIZED with the SMD-ME.
The station remains authenticated, associated, and RSNA-established
throughout. These sub-states, though, are tracked with the MLD state
machine itself. At most one of the three may be set at a time; mutual
exclusion is enforced in sta_apply_st_state_flags().

Signed-off-by: Sidhanta Sahu <sidhanta.sahu@oss.qualcomm.com>
Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 include/net/mac80211.h     |  2 ++
 net/mac80211/cfg.c         | 54 ++++++++++++++++++++++++++++++++++++++++++++++
 net/mac80211/debugfs_sta.c |  3 +++
 net/mac80211/sta_info.h    |  8 +++++++
 4 files changed, 67 insertions(+)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index f768ef9184eb..5d9b11842420 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -2738,6 +2738,7 @@ struct ieee80211_link_sta {
  * @nan_sched: NAN peer schedule for this station. Valid only for NMI stations.
  * @ext_mld_capa_ops: the MLD's extended MLD capabilities and operations
  *	NOTE: currently only tracked for AP STAs
+ * @smd_sta: STA has negotiated SMD
  */
 struct ieee80211_sta {
 	u8 addr[ETH_ALEN] __aligned(2);
@@ -2768,6 +2769,7 @@ struct ieee80211_sta {
 	u16 active_links;
 	u16 ext_mld_capa_ops;
 	bool epp_peer;
+	bool smd_sta;
 	struct ieee80211_link_sta deflink;
 	struct ieee80211_link_sta __rcu *link[IEEE80211_MLD_MAX_NUM_LINKS];
 
diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index 9e47360ee8f5..f05192a52fbb 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -2702,6 +2702,52 @@ static int sta_link_apply_parameters(struct ieee80211_local *local,
 	return 0;
 }
 
+static int sta_apply_st_state_flags(struct sta_info *sta,
+				    u32 mask, u32 set)
+{
+	bool st_prepared, st_executing, st_dl_drain;
+	u32 st_state_mask = BIT(NL80211_STA_FLAG_ST_PREPARED) |
+			    BIT(NL80211_STA_FLAG_ST_EXECUTING) |
+			    BIT(NL80211_STA_FLAG_ST_DL_DRAIN);
+	u32 st_flags;
+
+	if (!(mask & st_state_mask))
+		return 0;
+
+	st_flags = mask & st_state_mask & set;
+	if (hweight32(st_flags) > 1)
+		return -EINVAL;
+
+	st_prepared = st_flags & BIT(NL80211_STA_FLAG_ST_PREPARED);
+	st_executing = st_flags & BIT(NL80211_STA_FLAG_ST_EXECUTING);
+	st_dl_drain = st_flags & BIT(NL80211_STA_FLAG_ST_DL_DRAIN);
+
+	if (!test_sta_flag(sta, WLAN_STA_AUTHORIZED) &&
+	    (st_executing || st_dl_drain))
+		return -EINVAL;
+
+	if (st_prepared) {
+		set_sta_flag(sta, WLAN_STA_ST_PREPARED);
+		clear_sta_flag(sta, WLAN_STA_ST_EXECUTING);
+		clear_sta_flag(sta, WLAN_STA_ST_DL_DRAIN);
+	} else if (st_executing) {
+		set_sta_flag(sta, WLAN_STA_ST_EXECUTING);
+		clear_sta_flag(sta, WLAN_STA_ST_PREPARED);
+		clear_sta_flag(sta, WLAN_STA_ST_DL_DRAIN);
+	} else if (st_dl_drain) {
+		set_sta_flag(sta, WLAN_STA_ST_DL_DRAIN);
+		clear_sta_flag(sta, WLAN_STA_ST_PREPARED);
+		clear_sta_flag(sta, WLAN_STA_ST_EXECUTING);
+	} else {
+		/* all flags revert back to none being set */
+		clear_sta_flag(sta, WLAN_STA_ST_PREPARED);
+		clear_sta_flag(sta, WLAN_STA_ST_EXECUTING);
+		clear_sta_flag(sta, WLAN_STA_ST_DL_DRAIN);
+	}
+
+	return 0;
+}
+
 static int sta_apply_parameters(struct ieee80211_local *local,
 				struct sta_info *sta,
 				struct station_parameters *params)
@@ -2886,6 +2932,12 @@ static int sta_apply_parameters(struct ieee80211_local *local,
 	if (params->link_sta_params.mld_mac)
 		sta->sta.mlo = true;
 
+	if (sta->sta.smd_sta) {
+		ret = sta_apply_st_state_flags(sta, mask, set);
+		if (ret)
+			return ret;
+	}
+
 	return 0;
 }
 
@@ -2953,6 +3005,8 @@ static int ieee80211_add_station(struct wiphy *wiphy, struct wireless_dev *wdev,
 	if (params->sta_flags_set & BIT(NL80211_STA_FLAG_TDLS_PEER))
 		sta->sta.tdls = true;
 
+	sta->sta.smd_sta = params->smd_sta;
+
 	/* Though the mutex is not needed here (since the station is not
 	 * visible yet), sta_apply_parameters (and inner functions) require
 	 * the mutex due to other paths.
diff --git a/net/mac80211/debugfs_sta.c b/net/mac80211/debugfs_sta.c
index 8d6b4a1bb8d6..342b190ea6bb 100644
--- a/net/mac80211/debugfs_sta.c
+++ b/net/mac80211/debugfs_sta.c
@@ -78,6 +78,9 @@ static const char * const sta_flag_names[] = {
 	FLAG(PS_DELIVER),
 	FLAG(USES_ENCRYPTION),
 	FLAG(DECAP_OFFLOAD),
+	FLAG(ST_PREPARED),
+	FLAG(ST_EXECUTING),
+	FLAG(ST_DL_DRAIN),
 #undef FLAG
 };
 
diff --git a/net/mac80211/sta_info.h b/net/mac80211/sta_info.h
index 5fda4771eee3..da0babb15aaf 100644
--- a/net/mac80211/sta_info.h
+++ b/net/mac80211/sta_info.h
@@ -72,6 +72,11 @@
  * @WLAN_STA_USES_ENCRYPTION: This station was configured for encryption,
  *	so drop all packets without a key later.
  * @WLAN_STA_DECAP_OFFLOAD: This station uses rx decap offload
+ * @WLAN_STA_ST_PREPARED: this SMD station is prepared at the target AP MLD.
+ * @WLAN_STA_ST_EXECUTING: this SMD station has started execution at
+ *	the current AP MLD.
+ * @WLAN_STA_ST_DL_DRAIN: this SMD station has started draining at
+ *	the current AP MLD.
  *
  * @NUM_WLAN_STA_FLAGS: number of defined flags
  */
@@ -104,6 +109,9 @@ enum ieee80211_sta_info_flags {
 	WLAN_STA_PS_DELIVER,
 	WLAN_STA_USES_ENCRYPTION,
 	WLAN_STA_DECAP_OFFLOAD,
+	WLAN_STA_ST_PREPARED,
+	WLAN_STA_ST_EXECUTING,
+	WLAN_STA_ST_DL_DRAIN,
 
 	NUM_WLAN_STA_FLAGS,
 };

-- 
2.34.1

