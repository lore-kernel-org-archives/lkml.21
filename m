Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655645;
	b=gz7SH2Gfv0OKpWTuWcO3fGccA9fGDOHizSWB6fqD7aNyQmy4Q54QgtUdmm9LIkYU3q+X
	 vG7q9OVqlwfVyNBBwvCirv0KRzLxDFPoMXdcTAyeri73nD0zMjYUsNQ2XhZbzuJj3am1e
	 XttP/s2SUx9jKEx4l9A3u0YO7SZJfwLfPOU5JPBKEEoApAkDGM/3mtdfHh6XPaxBA5pLf
	 WqnWrAa0Orh+3DAveOBw/9C4u9rGUPuPv2n667fgAcIHvcxsQ+cJ+mB1jeIj7xCFhubJ7
	 k6MVzua60NK1SHFwPCP+jp6ky+If/HAlZcx9buZxabqxf6zWJ+d1CL04fwtvzVVWq0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655645;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F/YHgLgNj3ENT8HV7cG4U3H0KNf+4LbJCdwqlxMy+mE=;
	b=ZqylLvCBr1qYHNffYxF6VLZ3L0pxVlKBZMFCTzMkU8Wchi+orCC+Rm/5sEv5Sit6Lkkd
	 Hk+UZG1iLM359uEu1PQ+i5yFlrz8Z5H3xvoY5xc6elo/miAuAE2FIRZC/SQ0UONWkVAC7
	 mhLO6YEfuxmfpRMrrpUKQdeF835yXLu/ayGEs3D6gFIUlWCo+2BVjon+CGPCdC8AhoXof
	 KtNxvbPNLCoO0brCj0RZEvipXa3dP4xsxX9WcfOa6efe0FXSgRGOC4/DyrCVhLqoX5xrl
	 /fynLeUT7QjA/NTFpAJIFI5if/CoSFdpVfl6KTfLeJgQ2l6F2XWRSfZxexrvha1zi8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EyNEStdh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oz5NGC2A;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F29F606A686
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F29F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EyNEStdh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oz5NGC2A
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQCti3620653
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F/YHgLgNj3ENT8HV7cG4U3H0KNf+4LbJCdwqlxMy+mE=; b=EyNEStdhjBO+xoCb
	548JFkw1pWbix7lcU8AN9GmA3S37kHhEPrRQeHukr5cmC2arMzKyRckqVLGNhObC
	JpNAEhNbA41ZhtPTvIQdMFNx8sFXbuxh4PdKENEW8HHrHiXbUwX3+JxednGq15+G
	VYAoXpjQmYJ0CerIZ+cDmLkrDPQGassUVoyvySE7/AOMebU680U4W+uVVisckGD3
	cVQ4mOV2Y0IBg4xEOm/IDKMQC8A7LCDc0zoK5Q4dwpQGW/U8P1H8DIhT2CUmA18g
	tQcENyCPt0jwxdQmYK4tqMfAm+xd9N57QypGqU9ljWbqG4u3J5ARww+UpVYzhRbp
	u9F83A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5hqe6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:03 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f59742e5d1so69246675ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655642; x=1799260442; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/YHgLgNj3ENT8HV7cG4U3H0KNf+4LbJCdwqlxMy+mE=;
        b=Oz5NGC2ARnRNasjNyQBcC5Dwq8BiAP7pzmMR65OUy0COB0nUchv2kJM4Qg3H+p+HK4
         BjR6Ustaaa//sZY6kob7c162KjQebLgqenveAd3uI0w4WG128Oz4Oo00CzJkb+s6FfqB
         Std6UWdobqhF1+3DPX5RzSFosrd53LknFEJo+SVXi7ubumZhr9wPeEGKiZ4hVbQaezta
         OQ51Z8lZmqfjlVO4k3fvtyOUNdUuznUmRBgnVdUBB6t5jWmZK12gh6AVproTnL7+r5rA
         skhnMlC4C2ctGT6Wuh0zXKUsyMulfLJTLhoyrs7H7QYx3ec3iJxZzyJhNoU/ji93nr9W
         xjbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655642; x=1799260442;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/YHgLgNj3ENT8HV7cG4U3H0KNf+4LbJCdwqlxMy+mE=;
        b=mcQfbhB89EXy23poMJ4I3yMFeU84EvsQydZSikYeM/jxn7n87O9Q409s3TVLY+TrNX
         vemq3nO+cePgvZvLvhbl3mcm8cNvun5jx5y3jHs9WA9Trf4Ew4x4h4MUAwwPezv81fzI
         t8/jDep9YYhw3KzpJ6WokBpsT9L/P1p8ifxKkDG2Ir4t7/MFWwSUjwrMrvQwDR/+L8O1
         N5x9WjFp8JOYbxWWZx+iDXU3QIH17yK0G0XYVEVOTUR8b/K/K+XlvCyMhV5EB661wyyH
         WylVi8QAwDMyVJ/koef8gQSMdH+Z1FOTodPcIKzzsQrqq6XgOVjG70Rsfq2+5XvhZZbq
         M2Mw==
X-Forwarded-Encrypted: i=1; AL+hErE5olq7uW8jmAuk9iHBuP0CuJPxCK2bEXq1h71DiBaFwG6FQKvmiBzhVa56cWZMkJUBxpUbNfqV4zu7fak=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmeNl8uZWUlsoSixs5FdCb+yqqhgrqMnop9dD/W8VIOuSu3NQN
	kmbJrXvxyJiKRc+9VzLMmTiy8+ldasrTJMD3OBtxpauV8Y41h9zB1z4DgXl4YrqbHxEFIrs3YZb
	U3ytMqcJim4Sh5A5eH+dunQ4vPDukR9zLxoqc7CWtiKb0yuqEVFDVXi2Jet/4JnWlD+A=
X-Gm-Gg: AZFdTZeKCMzZN84+phgCYYQCNPF5w9RxKld6hf1aY8jqdOMOh878h3yPNBMyzJQJH2i
	KIiVMPq31YkIyuwi3WiuMutJfyMbCHr3djRciB/6tZUe3BNYhCmqG99/Q76o+QChSilNMxKXdWm
	HE3IIDUIrRJufx2DiGNpO6QJitHTjK/o5QDsgGAplluHps+Rr7+VThAg0ZIgXVyAS/iA1V402r9
	E3jRFPllbMISdImz0I8vFGBKuFdPR/W8XhJXCldUALTMD/BbMAvtKvELBfFTOprS8C2wjCn7YHE
	+hhF2x3IlKkzMYyhoDeDunVD/WxJ4NBUxPVM2dktkVxM7CnfnHXZ5gPuFR2dl/V2vIGNKL32jrf
	E5yNt0OlSx7QEAgMOo2U6HSZDK6GJ01FcpbOcixdxe+61QQcUaJ7+Pm2EpvP3Y1GDfJAGQwvzjb
	KbhChJqHLRC0+H6APceEJ/
X-Received: by 2002:a17:902:e5c3:b0:2f7:3c06:465e with SMTP id d9443c01a7336-2f7722eac7amr216216495ad.44.1798655642396;
        Wed, 30 Dec 2026 10:34:02 -0800 (PST)
X-Received: by 2002:a17:902:e5c3:b0:2f7:3c06:465e with SMTP id d9443c01a7336-2f7722eac7amr216216395ad.44.1798655641987;
        Wed, 30 Dec 2026 10:34:01 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:34:01 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:39 +0530
Subject: [PATCH v3 03/15] drm/msm/dp: cache the sink DSC capability block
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-3-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=1894;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=0jEEJyHTa49q1062jNx2fV2S3RnWOpm56pOQAeb7aUY=;
 b=dg6slSp/P+RbZg0VgDpmdgsXqdef4MgvwdD3P21soU0QHjzkBdSkbcXo5pxuPlVc7nKDHGPws
 yEU9FuyC3S8DvCjPQolt7oomx0HBGSFLCMiHAyt30YXfKs9M1euqBzG
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: O-QiK3mW2CiYBVn0Uag6-3UEHI_5EzCi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfXxh2y6Z6i9Dhw
 bf8rXoO4utUimuWL3kBv3+4jly7WK8nmXFiSuIcTuS9IrUuHEg5th2GdDrK2ASQRJdn25WALAc7
 lGE8dqs5WtKPVpY7yNmRBcdpAWxN/p8=
X-Proofpoint-ORIG-GUID: O-QiK3mW2CiYBVn0Uag6-3UEHI_5EzCi
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b354e9b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Eivfrg3jw7WDYLyS7HMA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfXw7HG6ijJOihW
 3JEo2c3siGHk6fr8C9acMhW/US6AD+fzGYJZ6IgVGVpHE44t/VckNfUF5MYMqubVMfoG1u2BJrs
 R9mo/73L9TuZGGZVtFV9dCaENuLt15hpA1FUkE8CYY5KbIQdDUga1rkWFgmjGF39hEJ4SA9qgwW
 KuYevh6fn25lrFbFJGmnjQz5J4NcxH8m2zd+3F48lesq+tKe8YbsIN1hu66WgPWhoo6mYKzKpLc
 19izlN7LxBlJUpaNpQi/svWdnUyENl9mMSxer/5ozyJdYhvUuQkwh6r6n1UuVNvujg/WtgLWEF/
 jjGN/CNHJzlbi/URzt3eKyaZKsH0URwqwTHl5+xDfrrYA0Bc28F8yU6utGHoS1JRUaFCLi4VbR+
 iTTNKUNhqK92WkTtxXrVWSi47X/log/h8AWDuP2th8ocigcJPXIozc1KeIroC+Jimmlgc8EjmLe
 GHA4KstL0Ct8I7EwgBw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071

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
index 9205a5a59ee9..dde2b0a2fe72 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -195,6 +195,16 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	link = panel->link;
 	link->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
+	memset(msm_dp_panel->dsc_dpcd, 0, sizeof(msm_dp_panel->dsc_dpcd));
+	if (dpcd[DP_DPCD_REV] >= DP_DPCD_REV_14) {
+		u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE];
+
+		if (!drm_dp_dpcd_read_data(panel->aux, DP_DSC_SUPPORT, dsc_dpcd,
+					   sizeof(dsc_dpcd)))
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

