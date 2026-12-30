Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655706;
	b=wvpWlvt8I/LBSe9YYdRqzqFCPFzqorSyuFmbPCRlAOSoszmKWtIt5Lt15PJuOmIaOvti
	 QjMRq/adVls9YSNqExSET//TrvKjv8YjJQrxxVS2B14SOn7oyTQWKDeqXLlGYrWDnhOL+
	 cRnQw/k6fo7UvhuiF6IeF7qYCHQ1YoY3pzaga89fFaw0Os+VFQ4Jwi2nqLjaDNOs9XM6y
	 H+XwaTDxOl0qGqd0+2JWvvBqkQf+/TJgYdN1uHkuSxhSvag1Gf8+0DLRZ1MwyclcNpjud
	 qiEG5fQxV49QoHGGCbnHWejpIfCz/0hZJzl56r72yRrg30GJLm4M8zbAOCOKHnvGoQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655706;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YyOwwLot5YOS1LmAT42DSWbu2hiX+Gxsk9UbEZMhLWw=;
	b=VLTXQWVc83DfGZcpkk4kMz/yB1Vf4VPr0W2dgy4UlvzyqGc1ea+xMbPufZxp3IIouyMx
	 31cCjOqCENxSQII0JAdRVzyk+NRKBfY2rgLfthkA7VzR4UbVMGqzbzyzMTmDxdUwLbkqp
	 WXbOsAEaTl3Ob8WkEqVZ/DQBt60SuzYgbkvctnXW3450hXASNbGrEW1ayK0Hq6BGNh6CL
	 pWFzNB3l1OuKFxRv6NYvQ1cJhjkPQG/iqur17460Gg7uYhUtHVT/205vlQ9zol9J6rPYl
	 YrCryho5ekH0u/QlgMGwrr2KV8c9xfhim6KndpoIBg+yd28zcFvNwS6GJtJCrhET21Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gmLSOA/n";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxrkrhbB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513AA606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 513AA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gmLSOA/n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxrkrhbB
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQ3V03851913
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YyOwwLot5YOS1LmAT42DSWbu2hiX+Gxsk9UbEZMhLWw=; b=gmLSOA/nDS4o4rIy
	La96CpCz5nqlfbL160R4I9KzFSTDKCC0Q8zGGHyNAu+/mySl9UA8kcBZtDWmNDQd
	UfsQIJVSafoklpynEDkgLYseCmzgVC9RobNGm0ABjv4ph7IsfkdzvR60TzHKAEeR
	ojNU2RVesJ96HiHuBNREto3sDO5YbF4N5k2nEEby5HO/A77u1H3TjotFbt841z4/
	H7S76s2hPzHscOHgBoQWaP2qMCpG+G1ntgmpeZflqKW1ezt77GD4/076KdX2qH/e
	vBNnMnBgBsXJRjwTp+Z2e6fqypT4fxqqKI70fIy3xYfXyOrguSPJ04gOU+M0P6SG
	RaKpDw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m38n8f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:35:01 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7e7a760e0so27374725ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655701; x=1799260501; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YyOwwLot5YOS1LmAT42DSWbu2hiX+Gxsk9UbEZMhLWw=;
        b=ZxrkrhbBAfaZKWJ4pSRJphjoJxX8xulBoYxqmx1lu/QmBieQEa3fdrbvo7nUC6r2gE
         xWlPvXq07V/K5djhWHDlcKjIDjHnu4qg2/fDdsOetUpfHXwfcZkuAckoyne2TdUn5Sfb
         8CkhHz1aQOBUTJvpaXMUzKKn8WbxDZsX3xA5EZ56wUs+qgPZdGVmn7aHJQxD0ZkCV2db
         Gfueex3JtImMCbkzyvEy5IMst29vAS+LGqsVRx/AzR0LFczFnYL2ogsMW4KPNcQk9jbz
         SI5JqBu5bLePaQQXKRkckjJFtJy9I+NqxyTgtfa6udNMMyBG+QFmHFK0Lq+T41ZkixGO
         GUQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655701; x=1799260501;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YyOwwLot5YOS1LmAT42DSWbu2hiX+Gxsk9UbEZMhLWw=;
        b=m7BJSpBp5s73gFQQk3sMnbHeUFPR0dzcFTQICPfSOa0ybqMi4qI27VR05e61ZQNYOH
         o7l/bnIEtqYNTuLTzHPePD+evnlHgPVcDmpBsMNo8oisAJKFUkaMV52D1ujleRVMkbbX
         mAEjIduSRYG38+5URjEOZd6mr3/nySWGboXhZhrW2CNjLpOJ119TjY1+EOZAnYrI+iza
         PI1M4yLUWOnv6VRL2QysOgrj2oCeAe0aDZkmlthkeT5WM2PyyQvuroaojjTrT+GBmQ50
         QhjG4SjdEMP33xs4k8fQV5RE6/f3IEGuHtQXeplJMHj8+qGH+PJh7Yx9nR6b2Q1izrL2
         uJyw==
X-Forwarded-Encrypted: i=1; AL+hErEWSeseP6VsYh3WVKTdnqYRH8YMpIi6hpznThJjRo532CkILUr84iC6+YfjC7yncTj3GYsNsgmXFZiLbZk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3GrZrSF9Y7qd0/UDgIyZQSKjk+Z1E/qYu8TDMUDpPVjGIMZI4
	filQe1LtU3aQW1b6SbdY7/JZ8Zw2L+0WQaDLWSI899tBRuIzPjsU1vi+Zj1z2phO9HutipAHkdP
	ruHSdMwhyyH2aKEyvQmQICoU/fyGSjJWbfHDciC5kQoIdk6z8hzlN4eoVwlnxkQpZtwM=
X-Gm-Gg: AZFdTZfavBZQVuoHtRlz9W6dAOn+rs1hHY9NviWplk6DEM8vAsmhoYAUHbXI6s1p8KG
	eLsDa8qflsxKHQQR0LM+zXq6oephY7sRoiGWcsp57xrf0grB1s7wcWfC7Wbk/8NkO85mbmO9QX7
	2jum4cTj9qsncLd8VrN8EewAKCt+UKjWudmvKqkmD+K86hBqVjZ1HrmrCvY6mFlwTszajvrpkU1
	DYNX4DOdl48gvcaXswUmep5txvVsKa1hmAsgjGtuFhKGcc2lzWJ3HTFhmbys5DyS0YUm9s5U/WL
	m0dGNAaHAOB6Tcb7e4VJ81oXv+SvMEi0vpeI7MU2h4IB9e7LF0TBfEH42hb312iVIscZJkhHy1p
	h8EqzUAPBhljGocKKFK7GhGuEi/+VTYyc7DNrBrakTdH23LePmeF7BwU1IlGgOLcFL2rRLBRxUr
	/i6aoakloqERXUJNk+zphk
X-Received: by 2002:a17:903:41c1:b0:2f7:5b24:36b7 with SMTP id d9443c01a7336-2f772129431mr197300935ad.37.1798655700721;
        Wed, 30 Dec 2026 10:35:00 -0800 (PST)
X-Received: by 2002:a17:903:41c1:b0:2f7:5b24:36b7 with SMTP id d9443c01a7336-2f772129431mr197300645ad.37.1798655700080;
        Wed, 30 Dec 2026 10:35:00 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:34:59 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:51 +0530
Subject: [PATCH v3 15/15] drm/msm/dp: clear MST DSC state before AUX
 teardown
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-15-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=6392;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=FUGlRY17omq8RtRO+fbOtnsACGR82AE0pA5DEDvRrKA=;
 b=xBkJMUiD3uF2TcdiMWZhBBJcWxXxx3/E02b2UAiLJUGJ5mrL3j6WtdyKIJMQHezSdh2xseOGL
 xFvpxwJMFPXAKpE5IPsUB58qU2lt0pvQs6im1qwpefAFtg/9gYOB4MW
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b354ed5 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=O8rkq3X0JvQfXlpbtD0A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX6W2l5bSr1yEm
 YSdjOwgZPFcJ3+/XI7lOTVVw8qN6EflDaLQr+8f4ldnDkOTrniXpU054wrtupRyykKRfGraFWhg
 zI+eIYcQt+8x2ro++eC66VfjKMtfsgE=
X-Proofpoint-ORIG-GUID: cWct4BIYGwh9_V9fqVQjeqqvY6D3B1Tv
X-Proofpoint-GUID: cWct4BIYGwh9_V9fqVQjeqqvY6D3B1Tv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX6VkAdTH29qNe
 gryctYSUCeMpwypZWXTdu1JC2b29sGnqRDCj5+8aOZhRSb1e/4kEad9bnFLPwd5Rma9sLb/zQnp
 x2rj65yPkm5ayNWyTFCG8O5r5wRTRN0Bkvb0hQQo1O1H1N2URx3OtLPLGwnRCYlUcbAKXwatPKD
 vEvDS0v2RU23haORpfoocYIsNPb3P4Q7KNbHACqgslJ+yLChhDP7Ig7JdsCGoD5uSDHqi470lDj
 /dHSRXcYgdqFMuESD0kpHoVvGb71IKNDw5J6hVFv3uGeMmjEi0EkCvmktbRUlFGQLxBIbcTPZfX
 53jfhbejvPFxa2QPsg6l/HkmNNAFkwmkqoglqmZ4razuSgr1QYM630WfvO6DcBZ1Ni3p/1UCj9d
 yXMEe0K9brVLHXC8mEoOMLco8Rxw1trmiUcPgGARuLREfwgDcvC9SbhPVgbixpiVHP8Inl5pTLk
 4KpIhbB/+SsGXcDVYpQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300071

MST topology disable and HPD unplug need AUX transactions to clear branch
decompression and pass-through state. Disable the MST topology before
turning off AUX transfers, clear cached DSC state while AUX is still
available, and avoid redundant DP_DSC_ENABLE writes.

Keep physical branch decompression enabled while individual streams are
modeset and clear it only during full MST teardown.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 25 +++++++++++++++-------
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 42 ++++++++++++++++++++++++++++++++++---
 2 files changed, 56 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bbbabe2dc588..6a110f98bbe4 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -560,19 +560,33 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	dp->link->link_params.num_lanes = 0;
 	dp->link->link_params.rate = 0;
 
-	msm_dp_aux_enable_xfers(dp->aux, false);
-
 	drm_dbg_dp(dp->drm_dev, "Before, type=%d sink_count=%d\n",
 			dp->msm_dp_display.connector_type,
 			dp->link->sink_count);
 
-	if (!dp->plugged)
+	if (!dp->plugged) {
+		msm_dp_aux_enable_xfers(dp->aux, false);
 		return 0;
+	}
 
 	/* Don't forget modes for eDP */
 	if (!dp->msm_dp_display.is_edp)
 		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
 
+	/*
+	 * This handler only runs on physical unplug, so the sink is already
+	 * gone by the time we get here. Disable AUX transfers before tearing
+	 * down the MST topology so drm_dp_mst_topology_mgr_set_mst()'s
+	 * DP_MSTM_CTRL write (and any DSC-clear writes) fast-fail with
+	 * -ENXIO instead of retrying against a dead link for seconds.
+	 */
+	msm_dp_aux_enable_xfers(dp->aux, false);
+
+	if (dp->msm_dp_display.mst_active) {
+		msm_dp_mst_display_set_mgr_state(&dp->msm_dp_display, false);
+		dp->msm_dp_display.mst_active = false;
+	}
+
 	/* triggered by irq_hdp with sink_count = 0 */
 	if (dp->link->sink_count == 0 || !dp->msm_dp_display.link_ready)
 		msm_dp_display_host_phy_exit(dp);
@@ -587,11 +601,6 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 						 dp->panel->dpcd,
 						 dp->panel->downstream_ports);
 
-	if (dp->msm_dp_display.mst_active) {
-		msm_dp_mst_display_set_mgr_state(&dp->msm_dp_display, false);
-		dp->msm_dp_display.mst_active = false;
-	}
-
 	/* signal the disconnect event early to ensure proper teardown */
 	msm_dp_display_handle_plugged_change(&dp->msm_dp_display, false);
 
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index b45b9445e1a8..c0ca50930860 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -662,18 +662,22 @@ static bool msm_dp_mst_aux_in_use(struct msm_dp_mst *mst,
 
 static int msm_dp_mst_dsc_update(struct drm_dp_aux *aux, u8 flag, bool enable)
 {
-	u8 value;
+	u8 old, value;
 	int ret;
 
-	ret = drm_dp_dpcd_read_byte(aux, DP_DSC_ENABLE, &value);
+	ret = drm_dp_dpcd_read_byte(aux, DP_DSC_ENABLE, &old);
 	if (ret)
 		return ret;
 
+	value = old;
 	if (enable)
 		value |= flag;
 	else
 		value &= ~flag;
 
+	if (value == old)
+		return 0;
+
 	return drm_dp_dpcd_write_byte(aux, DP_DSC_ENABLE, value);
 }
 
@@ -716,7 +720,8 @@ static int msm_dp_mst_set_decompression(struct msm_dp_mst *mst,
 		enc->dsc_enabled = true;
 	} else {
 		enc->dsc_enabled = false;
-		if (!msm_dp_mst_aux_in_use(mst, aux, false))
+		/* Keep physical branch decompression on until link teardown. */
+		if (aux != mst->dp_aux && !msm_dp_mst_aux_in_use(mst, aux, false))
 			ret = msm_dp_mst_dsc_update(aux, DP_DECOMPRESSION_EN, false);
 		if (passthrough && !msm_dp_mst_aux_in_use(mst, passthrough, true)) {
 			int passthrough_ret;
@@ -958,6 +963,7 @@ void msm_dp_mst_stream_post_disable(struct drm_encoder *encoder,
 	struct drm_connector *connector = drm_atomic_get_old_connector_for_encoder(state, encoder);
 	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(connector);
 	struct msm_dp_mst *mst = mst_conn->dp_mst;
+	struct msm_dp *dp_display = mst->msm_dp;
 	struct msm_dp_panel *panel = msm_dp_mst_panel_from_encoder(mst, encoder);
 	struct msm_dp_mst_encoder *mst_enc = &mst->mst_encoders[panel->stream_id];
 
@@ -965,6 +971,26 @@ void msm_dp_mst_stream_post_disable(struct drm_encoder *encoder,
 
 	msm_dp_display_atomic_post_disable_helper(mst->msm_dp, panel);
 	msm_dp_mst_set_decompression(mst, mst_enc, false);
+
+	/*
+	 * msm_dp_mst_set_decompression() deliberately leaves the physical
+	 * branch's own DP_DECOMPRESSION_EN set across stream teardown so a
+	 * sibling stream sharing that branch AUX doesn't see it toggled off
+	 * and back on. But once this was the last active stream, no sibling
+	 * is coming to turn it off later: msm_dp_mst_clear_dsc_state() only
+	 * runs on full unplug, not on an ordinary DPMS-off/suspend that
+	 * leaves the hub connected. Clear it here instead of leaking it on
+	 * until the next hot-unplug.
+	 */
+	if (!dp_display->active_stream_mask && mst_enc->dsc_aux == mst->dp_aux &&
+	    msm_dp_aux_is_link_connected(mst->dp_aux)) {
+		int ret = msm_dp_mst_dsc_update(mst->dp_aux, DP_DECOMPRESSION_EN, false);
+
+		if (ret)
+			drm_warn(dp_display->drm_dev,
+				 "failed to clear physical branch decompression: %d\n", ret);
+	}
+
 	/*
 	 * The port's dsc_aux/passthrough_aux can be freed on hot-unplug; drop
 	 * these cached pointers now so a later clear-all pass can't dereference
@@ -1219,12 +1245,22 @@ int msm_dp_mst_resume(struct msm_dp *dp_display)
 	return drm_dp_mst_topology_mgr_resume(&mst->mst_mgr, true);
 }
 
+static void msm_dp_mst_clear_dsc_state(struct msm_dp_mst *mst)
+{
+	guard(mutex)(&mst->mst_lock);
+
+	msm_dp_mst_clear_dsc_state_locked(mst);
+}
+
 int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state)
 {
 	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
 	int rc;
 	bool mst_fec;
 
+	if (!state)
+		msm_dp_mst_clear_dsc_state(mst);
+
 	mst_fec = state && drm_dp_sink_supports_fec(mst->panel->fec_capability) &&
 		dp_display->dsc_caps.num_encoders &&
 		msm_dp_wide_bus_available(dp_display);

-- 
2.34.1

