Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773922;
	b=HzAd+WMsnR0PePs2Iu2lXlcDwTFXC8BCE8H8/Txggi7LbYLuPCmDiO+ndV7hL23Szvta
	 HUxDnfoCQaXlekCJ5S2b99eQHHC65Y0+4ceHf8CCcFwYd+C80W2M9ZWvit3aqLXYVFLQm
	 9h/qquNnF7LA8kc7q2Mf7JgPx1mPtuz8b3NYYs0SNatiXzWt4g1ztA0mB0X+Tlbt++wf7
	 l9uTFgnGpTvMsSP9yxwTS+joDd/StPdmJ3WyoT4XgusiycJXmnSwJyleo36jCfisji0xe
	 t3odglFzaMwGlxakuBoMD404Tj6NwlGev7d44qqJQ0lXrkH3BwLOi9zHiizXKN4+gOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773922;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+jpIaE3UxXEZcr4cEQceE3atPq2DqcXfRc3cD8m5cSc=;
	b=ocJzXUAO3Iv8vjQ2VS9GjvJMTYpj2d72JYkW7v5Imp12ymfAnipIH+QgQuipWs3VwRfI
	 d13zKbsCvmxuTAbwDKkSrlPZEjWfFTZ8V3JZg0nC5QbJZV0d4FSVhj48V2iIgQrlinuit
	 KZd82HUEduhsmbIH/AF8LXJ7zsXRTwiPE7jse2WzlfmjXLEbs73pgWGH+RVilEbCWAPGf
	 s+IakVbT06IECl3bBrBgOO6R6a3RGksknrgv64WI+reEE3rLvlxOd27GL+7vuyC96bKd8
	 bUDJ7yg0Nsys35kvGPdLkm6Xa1hb8sxuJ9ZssPnvCWAvDKgWWJi473tQo5RuALJjcHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LC40DV6c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HZV3yQWv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B78606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B78606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LC40DV6c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HZV3yQWv
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9r1V41915381
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+jpIaE3UxXEZcr4cEQceE3atPq2DqcXfRc3cD8m5cSc=; b=LC40DV6cwkrQlHUC
	FOhYTcmsgKE+ajYw9fKFU4ghc2ZhQPIzP/fEnerggYBZMrrc2PYBtGgYUZoyXNN5
	TcwNygY0VbBIrbAYeW0QgI5MZkJ2on2FICgngJKdEIE1lDDgm1gGlQV2su2KJ2K9
	mpTGSWKPUOmqkTR8cze1tenr0vfLCrE75vVsdciSeXnkNI59udxz6PH1QxiZ7b8v
	cA8usDnUXXGD3PaQFWl9MmzDGu0MVBxffFpq8PATkxlgo/ZmhQDLbwGShzam2U4G
	xxXQB8neEO8BVjApSkHE1qN9gwUkBpQFoyq46GEAhEc/YHR04M5YFGBChnitTj9w
	3HrpCA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpfb2jg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:41 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e119cacab1so2322267b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773920; x=1798378720; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+jpIaE3UxXEZcr4cEQceE3atPq2DqcXfRc3cD8m5cSc=;
        b=HZV3yQWvyc6E376bQQPTjh6Pe4eV3QCvmaZ2TmBtN4gP/fdWxSboIF/XPfXLEsarpx
         C+R5u8YfcmadnK32fDAqIM2P8YISecG1pHf6nrT7fUqAm05UYIMkofUGB1b1yjJroIzb
         6SiXRAjPALf1xSwytiy32QMCT4a/XjXKjNufOsBLwBWpvNq0s5P5Fa717Jbe+Af1jKeU
         mLtUcFOwOkKY7LPziR/ZD+J1oyfqlLXJGjQFTrMX1qfnD++ZyhrJce3ZqdYT3UL0alAa
         iQfxSsfhqBX6/k9vWTvH1TrsptYcNTD603EEa0stzBTsdAXNAelxZ4Z/6nSXQKnKZtSF
         /SNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773920; x=1798378720;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+jpIaE3UxXEZcr4cEQceE3atPq2DqcXfRc3cD8m5cSc=;
        b=dBXtwndkMUY7PQ39uyyyiNiW2qgrHxlartZBJ+bhQr9LsfvEraySCGH0B4m3Be36WH
         NZwOA9VcLyZDlljJ1XKkW9COSGZRaAGly3hbGexi54T+5XngjnfM8mOqykA/JLGI0PNZ
         +ucFOwqUNPLx7CYEYtjh4gHdZ3JFysod9QII23kcrU7u+v04VgmNh442NcPZf5TUoTVb
         Z5LvMj2DXc56YBgCFxvkQeEBUsUEpADC1C00iVgYpHEi0A7hS8GL/ceaRZx9aLS7ou3a
         jcSb170D7WOziLK4Alc+Ucr2UAX890OxUn5JrWlTJEk2OEVcvOG53NACCv3txHxLFTK+
         yuQQ==
X-Forwarded-Encrypted: i=1; AL+hErETuehcQZzZOI2JtT64qOtSewwXnl6uwmrnWBuvZiv3CRzuh3ZVuNi1RKYKIRF7FgbUjVPEOHtZD/im7aw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgm/LlvieZjY5EJ+Q9fc3RpbGtLVaUst/Mvu1LUmXyo1dQQeND
	x/5ass4200itgLfKFHBfoHmRVsFDRO4QreEoMo8PI5FU1ShPEqGwKvROePwpFkVYohTkQvaPnkT
	ra+pDSY/fwlwxTLs0RJHbqbJPIGzapaYCpLEV5ADK4clpWKCjWT380MUurC9qWG4jKxM=
X-Gm-Gg: AZFdTZdrYLR5NgYoM+p5WJYzQlY8gJ1nX7fGc88qxSu2xT9EdO7V7WCH03Ppn4Iyz+8
	SNa63V302D1iKLFG4CAv53gma+n1eCIRMOqXGm05Zn7pQqYdFnQ0G7CgHEoVwo6ODqibmgd1t4w
	k8DyJESSsyLSfz5Z37XqS7ulnxfvieimV+cv0VGvM3jEsk/+s/nEpSblUsHQN9atkOw7QLjOjA1
	ClDHJMIM+kPbTjd7ZJj9hOgF/gmfNIVuErV9ic8cHq/yNyaRzftMsilmJo09v9pq3XPZStAGklN
	26xU7TQAEF9BAIzAj++FuMv/MdQM+eIFEDyz5ch8rfNJ80S6ATzBXheeL2mIhoE0bJXMBx7b912
	b68lHNvhzNHmRHy5t/0qE534hupvD8AkYdwzZ1wwaAaIqEH7PAgBYwQOWVxUmHZ+G+qJKFhdmsW
	R8Y9vxkEzeGzc+aEuhMysb
X-Received: by 2002:a17:90b:2d87:b0:3b9:5c7c:d492 with SMTP id 98e67ed59e1d1-3b9b4213069mr3342825a91.49.1797773920449;
        Sun, 20 Dec 2026 05:38:40 -0800 (PST)
X-Received: by 2002:a17:90b:2d87:b0:3b9:5c7c:d492 with SMTP id 98e67ed59e1d1-3b9b4213069mr3342808a91.49.1797773919988;
        Sun, 20 Dec 2026 05:38:39 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:38:39 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:14 +0530
Subject: [PATCH v2 03/15] drm/msm/dp: cache the sink DSC capability block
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-3-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=1909;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=dUhHATHSwS/gb6IDmX+Gk+1+4RlT6cOOp3PdZBG+b8A=;
 b=N/jo0XJE9Y4jh6qfh8XjEyc9riXCp7TuPnzA+VWSkTCN7eGROwD2CXQA0WpA/Hnm+OxBgqxOX
 WgWslPpkDNeBm7jtuDcE+YQ2lp1JvEg2yEniGaVPU6dbyXlXyeurMgy
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-ORIG-GUID: Q08cFUsY_iFfl_6ZqEfMmhnQsbqXxrhy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXyjsgv717S3Ay
 x1ZeNGcOMYl2pJORdO7in1g86CnLJjlMiuRacQOtowmKksYWJXLFKMox4w10A4XHPR32hp5WHBQ
 XhznKLvxi3YrD/wSOwmNZTTT9tf7VZo=
X-Proofpoint-GUID: Q08cFUsY_iFfl_6ZqEfMmhnQsbqXxrhy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX1gbXFywGuRnw
 pqMcN6ZicVgVS0FaD1jS0X2aodTgRyDTeXrIAW2yV6C6BwIqNQJxqy7qXzxNkvtq7Is56Tou1fH
 5AqRTVtgWwP5iz4uaSyXiEVr1QZsFf6NnsR1OLtabR/IACwHp0yCd3GcCSdbAX9dM/uJla5PZey
 GV/mrobm54xvJRa05r9R30BSjJ5oaiph2Fi7Pwm1GICoMKGWJEYN5KpSyD5KYHpQQoOjUEzjnuK
 vbWHb2nEFx2+n698biA5jCUaBaYN6AKZ6sBgVDLYMa42TOAhHr1SLTB/1PIyHGXkzE2iwZusCef
 bAA+hyH8FYoueqD+qjvNIcZoNzHmfPQwM9PeaSZOMim/x8SgzgXx7DDMNQUiU9NGCZ4Hmz/jRq1
 8y7a+Oq6f8IY1cMnGBBiWXrNK2oyuID33Y75Zb3JS2csRIT1A3HBXHyHgWsuEtd3CnylEqbL0kn
 euC6T909tLIas4L3Eyg==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b27da61 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Eivfrg3jw7WDYLyS7HMA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

From: Kuogee Hsieh <quic_khsieh@quicinc.com>

DSC mode validation needs the sink's DSC receiver capability block.

Read the sink's DSC capability DPCD and cache the raw block in the DP
panel state so later mode validation can use the standard DSC DPCD
layout directly.

Signed-off-by: Kuogee Hsieh <quic_khsieh@quicinc.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 10 ++++++++++
 drivers/gpu/drm/msm/dp/dp_panel.h |  1 +
 2 files changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 9205a5a59ee9..bc8f12f8fb09 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -195,6 +195,16 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	link = panel->link;
 	link->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
+	memset(msm_dp_panel->dsc_dpcd, 0, sizeof(msm_dp_panel->dsc_dpcd));
+	if (dpcd[DP_DPCD_REV] >= DP_DPCD_REV_14) {
+		u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE];
+
+		if (drm_dp_dpcd_read(panel->aux, DP_DSC_SUPPORT, dsc_dpcd,
+				     sizeof(dsc_dpcd)) == sizeof(dsc_dpcd))
+			memcpy(msm_dp_panel->dsc_dpcd, dsc_dpcd, sizeof(dsc_dpcd));
+		else
+			drm_dbg_dp(panel->drm_dev, "Failed to read DSC capabilities\n");
+	}
 	msm_dp_panel->fec_capability = 0;
 	if (dpcd[DP_DPCD_REV] >= DP_DPCD_REV_14) {
 		u8 fec_capability;
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 365159feb3af..38b08a157565 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -47,6 +47,7 @@ struct msm_dp_panel {
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u8 downstream_ports[DP_MAX_DOWNSTREAM_PORTS];
 	u8 fec_capability;
+	u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE];
 
 	struct drm_connector *connector;
 	struct msm_dp_display_mode msm_dp_mode;

-- 
2.34.1

