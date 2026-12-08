Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727998;
	b=GM9mrn5MR+oGKDhCdBi0W7P8dG+dI/BMpMV2GeZOp0o8bgWclVcjh5o8ksl51LSyY/Yf
	 Nb/nlXn/a7ExdesEavjVmG4bDDMonGiHCGK40MzfB4mp4IJtqwYRbx5QFUjXT5lwOxJH8
	 uCCNhhM9EkGiQfyfcnWOibza2/vMfy5csDdafFTI6GQljZt+o0+lJ8XaJc1r1tw3ggQ6m
	 kDUVNzwzimmETPoaIBfyP4k/kF3W2SODh08qA1181x7BKT70pEGdq7KlH3g1pzAcUlwPh
	 3YvyGU+zzrWL36cO5NpDwUcEeUsMy/6RpkDdIgGKvBNOg1ONgU5z/akqxnMQxcNWKyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727998;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UcnNmxrTsE1h4lst7t9lHGcXD60g1G6r4Te5AAvchrQ=;
	b=U1/17ltrEYpp1tAdSP9eUd14P8Uvfm781pkMAa3gqtGm2Nwklg3eLVbyAi5HDos1OGs0
	 kQ64x7oI3pDQvbRn1vlfzjCaUtnH5PpJymj8AXO7K0c+x+dg9atfMOndC/fr9QJCs7hF7
	 Sxm3yQpC27r/9cNjs0s0rBnOEaBGyPKIB4sDZSRu4d1nHqI5BL0r9cBwzP0s9s//fUVkG
	 IFBnjec1KRWAoQF7ysXV++nrksqab+XtliM7DFM7nDJ1BJlw0Iti8huwJrsSJO46+TL4V
	 JmPjbRVL/+cHlGoYZk906OhneKZ4TpJmnSBimwkKlhPowPBIwDn5ZKe/hoAUxJJ06wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FyI6Kj/J";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I+wSxjuE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2CD606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC2CD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyI6Kj/J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I+wSxjuE
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87p3oX2449624
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:06:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UcnNmxrTsE1h4lst7t9lHGcXD60g1G6r4Te5AAvchrQ=; b=FyI6Kj/JvJUGPcrE
	75n2T6Ryq8EsHUMEwHqiOyshSNjZxD5CX3D/y1ofA1RF7xOEpWLIN1Ii9Wj/0vqB
	6MQvtxBUT7LaRZE9Av5Sx2YhWENmzQQTPEj4AKcD7Hv4jcG9zT1W8i/ChVPKv9FQ
	5AD2QDLGCHAXaoG1R3TqTUtfcmhDmcMaBBaXfGaigBYFhNn3XdHkg/eG3ZjHDCx2
	1vQHGS9c+3YWEDfgZOUG1cxavtqVvoRG6YicJJluj8cLtpl2YqBSJWW5S5BIXucg
	Wts5e3sJqrV6qUqLyVA9OJtQIVgzEaFI2DLenDkeXhF/69PEwY60QftM+B/iIl/d
	ni9KRQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68pw6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:06:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495af07676so655789285a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727996; x=1797332796; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UcnNmxrTsE1h4lst7t9lHGcXD60g1G6r4Te5AAvchrQ=;
        b=I+wSxjuEOLwkI5ns+6P3pjoJoB9ZL+/ekOgVAGcT9xTb4hnJd4tClVCzm2ifnAquUn
         xmfMA4V1fw1fWW3pJf4DODQGafH/Heo+s1PUo0yvPXYJf1zktuPbCTgCY0MYNgxkagdI
         7rH4CpRnS2s0MTe35/kJk3VgMvin0UaOHRlxdL6ZLZfnc+1okhXtV+17Zrqns/BrM6yU
         7IVfb0Y1SheWyr9nWqj5G+UuevIeV2LDK/fCEHQyog+gV7NMbi1Yw7on3sZ0FskzzO3b
         SCGVpd5m0m2ITWH0aXc8HCAMJLOOV2Qq3tVYWiAh1i5hMNvDv2MciaLqKCWM+J/Fv1AA
         UXZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727996; x=1797332796;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UcnNmxrTsE1h4lst7t9lHGcXD60g1G6r4Te5AAvchrQ=;
        b=ruv4gYu3rtHJZp3UDFEJfdnQWQC+l3V9YEojGZIPwKCryBQGwSSOgPkStPgrlRMMW6
         ZQ8mpLbxuZjDmho/8waxsmibngHicBroPLHX7v7bhff/5N2vCuE99chsWMTXbRPJq2E+
         j1CLSuAvNoAFsqd9yxDqZOyzsT+rsFX5apX4/lm1Tg84jghVqB/ThMdGOzlBekfixqDr
         1nQodSZSMGOuUizWpct5hkVr2bLGAyoJw++91nF1bmDJBAQYN6hfnkpTlo6YULjlL7Bn
         SM5FlhG4AhBOAhPueuScfKIXHp3UKdUoqHhKihL6vrpYsN+LkNzVa7HPa++zEyPyjTl2
         eP/A==
X-Forwarded-Encrypted: i=1; AL+hErE8BKZjAyKuxR/lqb2OrpH7lvERKfQYquP7cdykHpllygf34e4Vq4dvl5BuxuO5GBVLzxiEw8KByAedzsU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UeawnUCBS2QNw4lET8/3NKWTUTWKz5kGe+dOsBKY9yOb4tzcV
	+pwUQAZAdjfOK2MBGMN58249nsCxWXfMvpJehxhXAmZUL88FK0afOVm+k+v7qMka+45wVwVeRsr
	0/72b4Mf5yTwjlzv6TW0rcxXk/HGea+/6tb+wmBWp1+M6bAO36bgHDgbhdfJ3Ph/d5u3D5Y9hNy
	g=
X-Gm-Gg: AZFdTZfYlpeBKLhEMy8fZBMsYiJ1AYKmZQO1QVo6N3oUrAIJ2r/wm84SBYU9sAGrQij
	v/3Re7zR9mP6yJc7NhHuO9Hdyisn39cFWEuRZq9ugWXCEEwkHbfmQgpILBX+lh3GwbCNPZaqDdG
	UqHB9kfqKpPzOGOMwh+cUNRsNx1ddhpwIz7Z79DCQtSZljuu9yp7c2vZLZoCA3VCqouuI/i4gBJ
	WiKyZD0n5gtNV0gMYgYt502MRApILwqrDfnLWMTmSmFieI/9fvKOhCSvI4M/PMqaivGHrpuUCNB
	r4L20q/NkUTgK1nZ/2y7V/jkOE6OSnoj9vOYzGzUIjL3V3+D2gbbjQSEHg1lphQwqWp9l0u2e/Y
	eFuSShTWswpF3pDyZs9hm2TZqdzrw+iTmSwetsWE79u4VtOj/xIEzJr3W3uo7M6wZWfh5ulV/Zl
	orFby8afHRqzV32fV+Rszyo8GOq4Gadjito1PO
X-Received: by 2002:a05:620a:1999:b0:94a:86a:496d with SMTP id af79cd13be357-94a827d7769mr2032468785a.38.1796727996061;
        Tue, 08 Dec 2026 03:06:36 -0800 (PST)
X-Received: by 2002:a05:620a:1999:b0:94a:86a:496d with SMTP id af79cd13be357-94a827d7769mr2032462785a.38.1796727995477;
        Tue, 08 Dec 2026 03:06:35 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:06:35 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:34 +0800
Subject: [PATCH v10 10/31] drm/msm/dp: add link_ready to manage link-level
 operations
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
Message-Id: <20261208-msm-dp-mst-v10-10-22c4606f51ac@oss.qualcomm.com>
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
        Abhinav Kumar <quic_abhinavk@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=4145;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=PmRBMDU52NeTNuf8/IhQckkMEL4rnMC6iBgV3VvVQzo=;
 b=mJ4uDBSf1Vuu6Ye8CdAWNESx/zLnng0I8XrulzSKlw1e5dTuFZBY9va2z6PHsQuUc0+Hv5ywP
 G5S/pCRT8+LBnGQp+AikkVqaOmebKQqeP82LW73RhsGVrPA1jjRINXK
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-ORIG-GUID: 439VHKfhdof0cwVqGyuJqcyYOX-rDC_g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX1ocajcXghkM5
 hXpZG62tVqkbxlpI1RB3P2lEPtFRQN4f6DtOqRgdXpDc8YHLofNnCHELa5ymgcBVWNYCteH50Hv
 MKwtPjPxDjMdqMcEH9V3pR7F+c56gLU=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17e4bd cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=EJHzXNQmAnllz_DQdb0A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX0TpMHcc4n93Z
 REkofKXHn0jbYnLklc+SHpz4kUQ1ikJ70kDvEy/SLH1BTIXkrmNWr4gHIBrWCukGM+iJmqrYJGb
 TUcA+c+Rh7fO1ByTLN6ejW5uJu+U/2vQD7TeTMRfTGNCYr0MZeet1Zqv6HAr8qkNnI83+sYUbpa
 LWLkP9JZGM2vlXu9nl7rFoCglauTqV3ITkVoNpUJJhe2aWK9VjffCK0dJZ/R1W4gARGv/FaYtWL
 EvtWsLd8/kK0A2Ga4ZpPyFqrBYlueZ73WPG0VPbyvcylMabtzwNj56DN4lXgeZmuNxcxgfRqHgh
 CGDTJ006UIwVIVP9Pe9BwJ3zE/5V74OgdCcGuvLJuUEOPqR7/SN2YDc676l8LFrzvPlpgvlHH6z
 hrNmGFv+7LN3CSNpZBpIiF8AoQ7HFGnbVnBv5IcLpJgCbQggwbsuWvkEDg/TRIL2pWBazapdg56
 4YB2HR3yA8cMxoY4wMw==
X-Proofpoint-GUID: 439VHKfhdof0cwVqGyuJqcyYOX-rDC_g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080037

In MST mode, multiple streams share the same DP link. Track a link_ready
state so msm_dp_display_prepare_link() runs only once per link and
repeated calls are skipped.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 48 +++++++++++++++++++++++++++----------
 drivers/gpu/drm/msm/dp/dp_display.h |  1 +
 2 files changed, 37 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 27811304be4b..e60927d26a75 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -645,15 +645,19 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 	if (msm_dp_display->is_edp)
 		msm_dp_hpd_plug_handle(dp);
 
+	/* Serialized by modeset lock or mst_lock. */
+	if (msm_dp_display->link_ready)
+		return 0;
+
+	if (dp->link->sink_count == 0)
+		return -ENOTCONN;
+
 	rc = pm_runtime_resume_and_get(&msm_dp_display->pdev->dev);
 	if (rc) {
 		DRM_ERROR("failed to pm_runtime_resume\n");
 		return rc;
 	}
 
-	if (dp->link->sink_count == 0)
-		return -ENOTCONN;
-
 	if (!msm_dp_display->active_stream_mask) {
 		msm_dp_display_host_phy_init(dp);
 		force_link_train = true;
@@ -662,11 +666,22 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 		if (rc) {
 			DRM_ERROR("Failed link training (rc=%d)\n", rc);
 			// TODO: schedule drm_connector_set_link_status_property()
-			return rc;
+			goto err_pm_put;
 		}
 	}
 
-	return msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_train);
+	rc = msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_train);
+	if (rc)
+		goto err_pm_put;
+
+	msm_dp_display->link_ready = true;
+
+	return 0;
+
+err_pm_put:
+	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
+
+	return rc;
 }
 
 static int msm_dp_display_enable(struct msm_dp_display_private *dp,
@@ -1504,14 +1519,16 @@ void msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
-	rc = msm_dp_display_enable(dp, msm_dp_panel, slots);
-	if (rc)
-		DRM_ERROR("DP display enable failed, rc=%d\n", rc);
+	if (msm_dp_display->link_ready) {
+		rc = msm_dp_display_enable(dp, msm_dp_panel, slots);
+		if (rc)
+			DRM_ERROR("DP display enable failed, rc=%d\n", rc);
 
-	rc = msm_dp_display_post_enable(msm_dp_display);
-	if (rc) {
-		DRM_ERROR("DP display post enable failed, rc=%d\n", rc);
-		msm_dp_display_disable(dp, msm_dp_panel);
+		rc = msm_dp_display_post_enable(msm_dp_display);
+		if (rc) {
+			DRM_ERROR("DP display post enable failed, rc=%d\n", rc);
+			msm_dp_display_disable(dp, msm_dp_panel);
+		}
 	}
 
 	drm_dbg_dp(msm_dp_display->drm_dev, "type=%d Done\n", msm_dp_display->connector_type);
@@ -1570,6 +1587,11 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
+	if (!msm_dp_display->link_ready) {
+		drm_dbg_dp(dp->drm_dev, "Link already disabled, return\n");
+		return;
+	}
+
 	if (msm_dp_display->active_stream_mask) {
 		drm_dbg_dp(dp->drm_dev, "stream still active, return\n");
 		return;
@@ -1588,6 +1610,8 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
 		msm_dp_display_host_phy_exit(dp);
 
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
+
+	msm_dp_display->link_ready = false;
 }
 
 void msm_dp_display_atomic_post_disable_helper(struct msm_dp *dp, struct msm_dp_panel *msm_dp_panel)
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index f6ebb3d409cf..b0b7570cb16c 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -20,6 +20,7 @@ struct msm_dp {
 	bool audio_enabled;
 	u32 active_stream_mask;
 	bool mst_active;
+	bool link_ready;
 	unsigned int connector_type;
 	bool is_edp;
 

-- 
2.43.0

