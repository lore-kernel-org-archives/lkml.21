Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728055;
	b=zZ8Qqci2Hyowir7rjXtFMWmESyg/nmt9RB8FYySrckbuJQBzDzzjtir/1D+qihY9zPAy
	 4HibK2VsrKOD7I92VG6fVEh5K0bC0jL46vvmyNqCdb2qMuZfDwMGrE41MxUOZRym+CCwh
	 L9oDINZDuCFOo4PRpu+si8xtlkMjcQzGY8DnutCxu48E4lhb/nI50zejq1W7N4tUC+m1E
	 GS7cdtDaosIG6OY4NAA7qJo6gX3zusr6fXhqiJM7ZWQNvEeFLn4WFgYppgTbIdLMUCJ8+
	 JuwVUJPE0h9G3Bhxy0if3JM3WR1Jv6lq34tePmS44hKeOVsBF9Ks3IM36BJ9aWilcuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iy3tlah+1UQ4YqP6tFe4DG1OCC2Ec7fi5cq3+6BZDow=;
	b=BFH5g11X32xOWCvIMEpC6/u823pNVOZXduZvfYTd1SByziX+RHMm6xwgRnY2+R+6vMIo
	 DeQ0GNTxTab1yoKbDnIl/8YeZHn7Ne3q9LYsH1S+tbxZhVPLPIdE7CYXz1eJR6QVT5VIC
	 GRha6M9/YvLD0jkwA2sGRZQDGQ/qb48Zhtc8e9dT7I9ax8HT93GubUSEpJYUbfMDWGVyN
	 i/r4UzH2Ze8aeY1ecxUjWBkSeCHA2+QIX1+nIn5WsdXfsIDAIiq5b9C8JCP74hGNzGcxL
	 vcUWKB/BU7DT7fQPRQt9BLJ0yx0mpTcvfEV+KGoZpGKkYPloegZ7+bXY1x+4UAx/Ejg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hO64ogEu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilqy3yxO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD57D606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD57D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hO64ogEu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilqy3yxO
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88Qxqa2100377
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:07:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iy3tlah+1UQ4YqP6tFe4DG1OCC2Ec7fi5cq3+6BZDow=; b=hO64ogEuTGcq2vqh
	2UyBLRZ+uYEPHvOFnXTLamA6/eF8rsrET2xb3ZqgA/3Uved467Ghg2EqGwENdqqo
	soKEf6VkeSunVDao3hmMJrrxy5drDjozEmeDPCYa0+BYKcX5Qj6QE6ys3rvY2VL3
	jMMqsSZ71Gb4K7s4WVsg8aUhoVhtXjuceGHgElQEeJ6sd97IGCksdN3qGIK/olJb
	TDUhn3bki4HmzN7p3m7eQJB1J3rtRk3htaSfs1UktgENry5YaeCQm0Z6bRP7TQV+
	V5m+wbH5AuB8ARiToLB/OkSrb9HSByx537yCv7dkDG/HN8RvEl9IqcpHlszNLneY
	48hGZA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gj4t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:33 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495af07676so655953985a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728052; x=1797332852; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iy3tlah+1UQ4YqP6tFe4DG1OCC2Ec7fi5cq3+6BZDow=;
        b=ilqy3yxOVmUbEcX2IH+a6CsUyxvJZFSy5B44O3WffoIwTeaAiq2+a7835DiFeWUXma
         dW7Z9SWk/yvegiRFYo0QbPm0Qw352gtzaPyRLMDTc/kZsyvmPsNkI8o/ox2A9jRFt8Ag
         UC/USyjUj/RYAusCwOc7B9xKGjjw/OA83JvFpda9SarPj8yPQYKWzAAnd8QdbnePk3va
         pD/BINcGxDn79A1SqBOWxluoBwK5oFuwWsMBDDq43zU8BX+d/Y9WoBUdlDz8dsjgb9b9
         PGvwD6kkgWoUPStybmT/2EocB4ZSmQbZI/+y58oANjiq7/v857cUVVXHbYvUPRiOFEYU
         53DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728052; x=1797332852;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iy3tlah+1UQ4YqP6tFe4DG1OCC2Ec7fi5cq3+6BZDow=;
        b=sFLLnCyb27bqQBhYiAsphi5BtjJ3W/swMDZ06cIxFVqDzpCg5g2BDarQoxwA/iV3h2
         LNKTEEfnP0gEPtSX+JVMNeqb7+WUjZRmNqSHJ2dAb0rYyprJT3+TbzU4vBYx5jSjtKrc
         /siaihvdf9fwNO8VMR/k09kJJpguDoZwexXJltNgyxPN7/mfBem2ig0pFjTuRHqluAF/
         a3A8nR0/6IPe/NXFgaJlsmF5xvJ8zHnGXHzzy8CsWEmgdP4CXHpCwtM+r0A9zQJaFjpv
         Y2aTj8S6PW0FwivR0uJ/sQzERb59FeEWGLCVbY73LXUnDvUbL9gv8MSxDDeuTxhkniFH
         aMTA==
X-Forwarded-Encrypted: i=1; AL+hErFhQBNKYiH/66iu/pD/7fgU4E+SFqpxoKLBD+mbZqfY4nw4fkL9rYyaqX+kHOVCwkF04Xs/FUQ/0sPruhM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UC5UIWKMPE6IXOleSjN1rZvfvq0oIU85h3bj2xhkDZ1DK2TY2
	nDzVIGnIx6fgxgUstFWQ3yx9fK0CBna7zT/c2UHYocQYTIuHIDMGmnxAUgEt3+d7MhS5pQSRgIf
	uhY0zjGnfKxED7oBdh3tEW0GFo3SiE53zxqwd8FDpAjI3Gtyr8PDzwN3Q26yntGAW0GnNULa16T
	0=
X-Gm-Gg: AZFdTZc8albyLkcABvmeMo58zjHu9O3zvDV7QYZcvjUwSt2A2W6+xiB0YbdmhN7Jp4k
	aFAnN4uTREsF6YoEPYwnQ5w8mUgFJE1NoXqAlee4KiDJBrZVjnbed6/uBRbiiK6+rhFLuzL3y63
	8NHWoF9R1adOJATBeiJvbfGuxBB3z6ymlUirxtcF5hyMnEJR8Yib6aH4cjc6k1Wp3/T+PAbAL0B
	9YuQScxal3zSjo6u3etcIz2lC8uP6JZEfEkWNA9vNAGn7YE7div4NT8qFzdnaCWl0OYNmRR3lyD
	m1mSyhVEynVRL1c5AeDS6MOJaC1pzd2Hh5iKoH6MwIIybdrpS2ZOQX3EVqKQXSH/DTaRaJgSvUg
	229cVy32HkOlJFAqAm4ew07+XiEGEcsiTMyrn8AgyOzQJ4/Tbfw8+AL85UYeF2KjGsSDQWaN6XB
	MpiqBYbbzxHWhGUc6r9ztCewPiDBM1BBx8j5yA
X-Received: by 2002:a05:620a:3181:b0:93e:4e1e:aafc with SMTP id af79cd13be357-94a827d72b9mr2145895385a.36.1796728052204;
        Tue, 08 Dec 2026 03:07:32 -0800 (PST)
X-Received: by 2002:a05:620a:3181:b0:93e:4e1e:aafc with SMTP id af79cd13be357-94a827d72b9mr2145891885a.36.1796728051776;
        Tue, 08 Dec 2026 03:07:31 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:31 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:45 +0800
Subject: [PATCH v10 21/31] drm/msm/dp: add HPD callback for dp MST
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
Message-Id: <20261208-msm-dp-mst-v10-21-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Abhinav Kumar <quic_abhinavk@quicinc.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=6796;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=r61RRBcWAljNru46qDkx8MJ9AsVQhYYhHF1cHR3KYNc=;
 b=nnR0alkTkrCy82DufyGwfE4VW5qIbmUeHHxf4VGbHqVx2As9u5Aev9jroqp4XPf3vjpjMZm8H
 XiorBkBIvlYAgxkbb+8wzcYXxFInOPYeZk+hpNCSF3Q8iT1DSGTc/M6
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXzyVQzmCYwQdK
 N9oyVIWvG8wMGorCdmlxQP/9jm8UBBnrg8oCG4NyqcHOVDnfrrvv8VWvbrZflCWjnD5P0wWkfY7
 EzDFHxSIT0u7pU0WX0mzbEcZSg46BI8=
X-Proofpoint-ORIG-GUID: GR5937UUHhOBx6AxYqX1CR0tb_fL-kf2
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17e4f5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=TC7KtrVTTV83HWuqwI4A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: GR5937UUHhOBx6AxYqX1CR0tb_fL-kf2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX+j8ZtnbUPPiQ
 iG/yLd+uYW/fJTTN0vIYCx0UHHHmz90dZlAWG5NlrSFSALVjLoTO351tFz9ixGRopAW+nKnqOCs
 2BjOaer/GW5msfpCuhTU1MTaw6s4bihs38Fl+bBd7g8VZU54i5wRec6RgE+gPLykBsPcM03fHZS
 dFtX4jsKqmA7ytYhzYIfuqvcBqNCftruMULq/4PIdZxEMYHKL10pTP8AkqOvFuY6HyW+uUK6ACd
 CFewSNUZraysjgkfLy6ZmtDLy4ZAp53sM3zomqBFo56sqhDiRokXPDetySvD136Sa7m3t6Mn23P
 PTRI+kch8fZOt1kd+lX+mWAaAuDti5N6ehl9CWWdb5b4bhexMMqPm7g3+6HgYzO7SUrsD4t07RW
 xmBk+XEcBXIoKmSJyTy3MSqWbSnz1jZZ+Q3OBeZ912wtn2pxt3Ub/+fx2YfklnG6t3IF+f4WuXC
 nZEUWhBPxfCkgJRoN3A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

Add HPD callback for the MST module which shall be invoked from the
dp_display's HPD handler to perform MST specific operations in case
of HPD. In MST case, route the HPD messages to MST module.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 21 ++++++++++++----
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 50 +++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.h |  1 +
 3 files changed, 67 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 6ad5c398331d..bed5005e0ff7 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -529,6 +529,11 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 			dp->msm_dp_display.connector_type,
 			dp->link->sink_count);
 
+	if (dp->msm_dp_display.mst_active) {
+		msm_dp_mst_display_hpd_irq(&dp->msm_dp_display);
+		return 0;
+	}
+
 	/* check for any test request issued by sink */
 	rc = msm_dp_link_process_request(dp->link);
 	if (!rc) {
@@ -1079,10 +1084,10 @@ static irqreturn_t msm_dp_display_irq_thread(int irq, void *dev_id)
 		drm_bridge_hpd_notify(dp->msm_dp_display.bridge,
 				      connector_status_connected);
 
-	/* Send HPD as connected and distinguish it in the notifier */
 	if (hpd_isr_status & DP_DP_IRQ_HPD_INT_MASK)
-		drm_bridge_hpd_notify(dp->msm_dp_display.bridge,
-				      connector_status_connected);
+		drm_bridge_hpd_notify_extra(dp->msm_dp_display.bridge,
+					    connector_status_connected,
+					    DRM_CONNECTOR_DP_IRQ_HPD);
 
 	ret = IRQ_HANDLED;
 
@@ -1318,9 +1323,15 @@ int msm_dp_mst_register(struct msm_dp *msm_dp_display, unsigned int max_streams)
 
 void msm_dp_mst_unregister(struct msm_dp *msm_dp_display)
 {
+	struct msm_dp_display_private *dp;
+
 	if (!msm_dp_display->msm_dp_mst)
 		return;
 
+	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
+
+	/* HPD is disabled by drm_kms_helper_poll_fini() before KMS teardown. */
+	synchronize_irq(dp->irq);
 	msm_dp_mst_mgr_destroy(msm_dp_display);
 }
 
@@ -1755,7 +1766,7 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 	struct msm_dp_bridge *msm_dp_bridge = to_dp_bridge(bridge);
 	struct msm_dp *msm_dp_display = msm_dp_bridge->msm_dp_display;
 	struct msm_dp_display_private *dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
-	u32 hpd_link_status = 0;
+	u32 hpd_link_status;
 
 	if (pm_runtime_resume_and_get(&msm_dp_display->pdev->dev)) {
 		DRM_ERROR("failed to pm_runtime_resume\n");
@@ -1778,7 +1789,7 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 		if (hpd_link_status == ISR_IRQ_HPD_PULSE_COUNT ||
 		    event == DRM_CONNECTOR_DP_IRQ_HPD)
 			msm_dp_irq_hpd_handle(dp);
-	} else {
+	} else if (status == connector_status_disconnected) {
 		msm_dp_hpd_unplug_handle(dp);
 	}
 
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index 94ab0ce4a16b..7e96339f9587 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -15,6 +15,8 @@
 #define to_dp_mst_connector(x) \
 		container_of((x), struct msm_dp_mst_connector, connector)
 
+#define MSM_DP_MST_HPD_IRQ_MAX_TRIES 30
+
 struct msm_dp_mst_connector {
 	struct drm_connector connector;
 	struct drm_dp_mst_port *mst_port;
@@ -36,6 +38,8 @@ struct msm_dp_mst {
 	u32 max_streams;
 	/* Serializes concurrent stream link-state access across streams. */
 	struct mutex mst_lock;
+	/* Serializes HPD IRQ handling between IRQ handler and poll_hpd_irq. */
+	struct mutex hpd_irq_lock;
 };
 
 static void dp_mst_connector_destroy(struct drm_connector *connector)
@@ -378,6 +382,42 @@ int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
 	return 0;
 }
 
+void msm_dp_mst_display_hpd_irq(struct msm_dp *dp_display)
+{
+	int rc;
+	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
+	unsigned int esi_res = DP_SINK_COUNT_ESI + 1;
+	int i;
+
+	guard(mutex)(&mst->hpd_irq_lock);
+
+	for (i = 0; i < MSM_DP_MST_HPD_IRQ_MAX_TRIES; i++) {
+		u8 ack[8] = {};
+		u8 esi[4];
+		bool handled;
+
+		rc = drm_dp_dpcd_read_data(mst->dp_aux, DP_SINK_COUNT_ESI, esi, 4);
+		if (rc < 0) {
+			DRM_ERROR("DPCD sink status read failed, rlen=%d\n", rc);
+			return;
+		}
+
+		rc = drm_dp_mst_hpd_irq_handle_event(&mst->mst_mgr, esi, ack, &handled);
+		if (esi[1] & DP_CP_IRQ)
+			ack[1] |= DP_CP_IRQ;
+		if (!ack[1])
+			break;
+
+		rc = drm_dp_dpcd_write_byte(mst->dp_aux, esi_res, ack[1]);
+		if (rc < 0) {
+			DRM_ERROR("DPCD esi_res failed. rc=%d\n", rc);
+			return;
+		}
+
+		drm_dp_mst_hpd_irq_send_new_request(&mst->mst_mgr);
+	}
+}
+
 /* Whether @conn is an MST connector of @mst that is enabled in @state. */
 static bool msm_dp_mst_conn_enabled(struct drm_connector *conn,
 				    struct msm_dp_mst *mst,
@@ -525,8 +565,16 @@ msm_dp_mst_add_connector(struct drm_dp_mst_topology_mgr *mgr,
 	return NULL;
 }
 
+static void msm_dp_mst_poll_hpd_irq(struct drm_dp_mst_topology_mgr *mgr)
+{
+	struct msm_dp_mst *mst = container_of(mgr, struct msm_dp_mst, mst_mgr);
+
+	msm_dp_mst_display_hpd_irq(mst->msm_dp);
+}
+
 static const struct drm_dp_mst_topology_cbs msm_dp_mst_drm_cbs = {
 	.add_connector = msm_dp_mst_add_connector,
+	.poll_hpd_irq  = msm_dp_mst_poll_hpd_irq,
 };
 
 int msm_dp_mst_mgr_init(struct msm_dp *dp_display, struct msm_dp_link *link,
@@ -558,6 +606,7 @@ int msm_dp_mst_mgr_init(struct msm_dp *dp_display, struct msm_dp_link *link,
 	}
 
 	mutex_init(&mst->mst_lock);
+	mutex_init(&mst->hpd_irq_lock);
 	dp_display->msm_dp_mst = mst;
 	return 0;
 }
@@ -570,6 +619,7 @@ void msm_dp_mst_mgr_destroy(struct msm_dp *dp_display)
 		return;
 
 	drm_dp_mst_topology_mgr_destroy(&mst->mst_mgr);
+	mutex_destroy(&mst->hpd_irq_lock);
 	mutex_destroy(&mst->mst_lock);
 	dp_display->msm_dp_mst = NULL;
 	kfree(mst);
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.h b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
index 3e0386bf09e7..7de3544ea89a 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.h
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
@@ -12,6 +12,7 @@ int msm_dp_mst_mgr_init(struct msm_dp *dp_display, struct msm_dp_link *link,
 void msm_dp_mst_mgr_destroy(struct msm_dp *dp_display);
 int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
 			      struct drm_encoder *encoder);
+void msm_dp_mst_display_hpd_irq(struct msm_dp *dp_display);
 unsigned int msm_dp_mst_get_max_streams(struct msm_dp *dp_display);
 
 #endif /* _DP_MST_DRM_H_ */

-- 
2.43.0

