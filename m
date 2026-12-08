Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728065;
	b=oUVnYXSlXqtbHwYf/gO7HTdwbSqQJA54wdz7VT/8C8iZp1/FcZZtvgAUrAKMBSBOGCGM
	 7C4WQ4b3rGbVNlZCdGa/VC9mHjPrxqWPf8jmL9x+dkZanDxxUqQD7M3AAX7cQIS4OUsqF
	 Ah6pHskTkKeiiyIpreV+YKIA4S0QWSz5drLZow8JZFJvvJr5UEIGRdrPzhJZVgtIN0WwF
	 y1Oh7YfrWqxn8zvmWMhjjTmiJyVdZ8Vuc+xG7HrVZeI5vsyalQ3eiecm4ZpV0YCrRN0do
	 /JPu5FKbWF/uieygYHr4j07TamSZiIw6I8Q64QZ9HfbpfcrV9z7vy0VcMMFSaMTynPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8NEBYoDDydnNIWVOi5QWoaNaOPRZiLjuBxh1Pv5nzs0=;
	b=TDfnB8Ja4Z/YTSZv/xcfSc+YutbLm36jfACMoKHJg0ZYvQCpD79Bh9eBkk+GRM6D5TQ8
	 Jzs/eFJBFfSc+enV0Hv03pNH81DMw7RlUrZ7nidcLUhLNXjHQZROGSF0GOPEaJ6W4Q+9b
	 jIRBUaHgctdrS5eQrO9pC0/koORZIJrYpL1ueG+Tv1fkcdm+CXzqGoIGt8J/XzYkXnXUg
	 QTMJOQ/TPJu7MYa7mQfcuB/bIycFa4ErEGDtp7wnnhCNsX6/QHq8M40yLRZbhuKbaba1o
	 4XhVLqF5dKIf264Ao8h9iAdMKvNd+vvR1vquIzZIVX3HonlsbuJ+GbtCirgai6Lv4Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmSQI8H5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b02jsA78;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8582606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8582606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmSQI8H5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b02jsA78
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8AMFfb1189723
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:07:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8NEBYoDDydnNIWVOi5QWoaNaOPRZiLjuBxh1Pv5nzs0=; b=dmSQI8H50XaSDwSW
	kEW1uM8E2ZWLsAATuqK7tN5HQA1/vrigB2q6xnaE4LMQsxD8xWkZaVc3oHiYBjuw
	LAp5+sMpVbibYdQeh8NmqYFvr5nj6XM3vym8dbEL6CMRI6f5GCJirCH3ssthBnma
	RsjG3ENYUwrXBzG3rEfIBNgEIwjxXeOuepitk8NcDcDzz1ucIK009BgTxNdrcrH8
	Wx/zW0R+DZSqsZVGwUWCW9ipNE6qKwrNSqDAw9YRZJP4dIgbBYoeUBKR6zgh6mX4
	7V0rFQj49+bQrC1jWU5UT/So7tUNpGRDPhCFVZGR5CK4yWwUvhkOd+4k7iX0nxOj
	J9Kzrg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea99rh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:43 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2005ce21so768755185a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728063; x=1797332863; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NEBYoDDydnNIWVOi5QWoaNaOPRZiLjuBxh1Pv5nzs0=;
        b=b02jsA78tUBtNzS/Cev3A2xLGfN1dMIyuymvRfnoctz2cH0RsBWG6DmRF1BtNva9VR
         TVWKYTY6mV1UYbL+fh8GSk8WQsBlBpYxEh13rm1zvYNgjmt7ek+ifUS3zd9vnhVDK4HB
         ffUR7YRnKnEZmcfvCEX2PehzeYWL1+7iFWaTY5tHjFXr7PMMCPcRbFCj1d2jdxDWP2gt
         NN4SKZ/kfptAuP30CKDQolPNZ23iprmCJP6WB8Gmh3uQtx9MZMfLecd8t5gE8YD3yjDn
         lF4N3zlJHvHi9J1LBGf0nxlt7+e1lvEztSAijPXvEQD7Jr2lbEtwfMM3zXauZZ8nZxiG
         ndUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728063; x=1797332863;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8NEBYoDDydnNIWVOi5QWoaNaOPRZiLjuBxh1Pv5nzs0=;
        b=dsEFTUipm9Eae73SeAi7oQrsEtbV1CmQI0xb5IeY+l3f8oAdywcSecEJkfks8i5dO5
         xgRG2XRgNHcdKEAMyALivUfK0r15gDiJlkUTB28oqwImw3NgPAFpnVMbS0oGe0SNKbDe
         4nVpoY/XTgMgasbBPPPw9b/0kqqb3JaGQc8CKIXoSF4kbDq5eEQAVk2c0YqEBnKCiuNI
         7cFBdn8snSlKDbAu/KfpsXCgUzrGJirdrSS9X+ts9EpZsLXCyx4cFD+qknwzchugfnF/
         Rh8cUZGP3yQmyzEqbf65zXevlKSBmAvQ7FwL6KYuHDrlm3TrB0FE6Sudx8erLk4zK33S
         88tQ==
X-Forwarded-Encrypted: i=1; AL+hErH1QzZtax9tHQBVURsQ+UTEBnFL0FJTOfj8qRSWK1RSSOI9VByyUSPiBiGoKfvM9gRrK5275qi8wjbwgHg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3jP4ORELwROZth04Dg+xiVIQge9n1BWoet8JuakdwmI+M0ZmU
	/pxgc3h4WD8ukumm6pfSh8PuehURb60zgFeLgrqXJgcgHUQf1qY8f7YSVc9NQVFSOeMLjtmAGup
	sN2Ybvz11Y1wK7yN/aBsXrCSjCjTwzY3BdqTcyhpbL/v9cVS1TSQ6yxiCYccrUmykhgcBzSHXm/
	4=
X-Gm-Gg: AZFdTZfvuLtb9PkRxnvscEr+X+N+T9bTbiGEYaJW63dHo9g43vXKLQbY7a7KFrip4MI
	10Be3W1wNTpyJefFgeHBvnaPCw6KSeN/0WHL3GHKz9bE3IZr1UMheI6evFdno99YXNuFcUKbTwi
	Ln2bdX9JuHo2G0RDVE9o9wkIBXKklp0YMQLVCCxO1eNqtH+qTGvxTaMXHK0FOUBRox3vHZOw4oz
	GvxsvU3kLdgFGpQi6nt362HJX3K/VwFvH8J6xw+jUkhEMKZmPzGzssLwxd8Bo9zc/FU9D5utI2C
	xD0PmfMeG0p3TAuaLj0oPHyPAGxx+SJNaopg183A33Liv3qSqH7CDxXoo2bQFHCF3FTzSBxtixd
	JUXE5bsGv4CQz2oWWT1pMPM0RIcEeuD1YEdZYPyY24fVuUgv3haJADZZ0NG0dt2ZGwNdV89puUp
	N1gfnImUvw3COsWOMRsJKV8Ubo++OqH6eUtQ8E
X-Received: by 2002:a05:620a:458d:b0:949:6193:acd0 with SMTP id af79cd13be357-94a82f12e31mr2011118385a.81.1796728062879;
        Tue, 08 Dec 2026 03:07:42 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:949:6193:acd0 with SMTP id af79cd13be357-94a82f12e31mr2011114485a.81.1796728062398;
        Tue, 08 Dec 2026 03:07:42 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:42 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:47 +0800
Subject: [PATCH v10 23/31] drm/msm/dp: mark the SST bridge disconnected
 when mst is active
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
Message-Id: <20261208-msm-dp-mst-v10-23-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1111;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=qqcOApmztugBxvVAeVnInPaZAko1cG+ANAr0DWi3F1A=;
 b=GiEdtZHYdEW4rnaidoIrP5SUiz7LdrfCxJGePucVy9mCMi+gvgV5O8pPS/W0UuHJffh6zBRJe
 HZpkyCumnqECWoxfPnOzUnZDqytCqdnKi37fODNUp+YUA84yW/3hIyQ
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX+tvQwzlydMQy
 lDbbe3b96oI6GQepdvkLW6v0RcmjeZvJ5VlRN6uuY9AoQ+2tG2441zJ2kcb4fRK235HP+F2Y38M
 RPUIofvqpHRZtMZT/8rWvw5anCOfQnokJeyEhmUmCb4E7tIo9TP62Nz3SAVIGa9BIj+v+nKjDza
 V0e3IU1kODudnatEp0zVG85wXH60dvgqphETrRCIGn7N72iQpNPZY48LTHW64Sku+YctSz+/z1K
 XDQB1MuT5FKIB0Vd3Xd62/6rWuYlYK9e033QzlQYJTVo/jfOa6gRtDW4EPCI62ORyqvPFc1i93G
 E7UJZdXWp2Zsi3sISwCxebr4eDujmYYstkhAxppwLwXLV//gN648KSs9mKtfpjMR0AGfsIvrDHL
 vbegPr0uKoTnCVHkBVTuNY26Si4BFiXxjKjFHeZOsCb3GEqOU/BZSAKuTiYCj3yLDCqorGosStf
 LMVAsVtSIpasIyJKleg==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17e4ff cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=ao9NmXljvuVdf-BuN7wA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX4GhqlSz8v0xL
 9mS5kDxc6YIqBoeKJ+WY0MpJi7ggyI3eIl+/jdVGgxqIZiNLNQroA7ZwUvVio9K5dyHyXQOizXx
 hUcltSTaQ85cMU0jbMhN9JrPqsu0bTk=
X-Proofpoint-ORIG-GUID: uQPSsBf5CKbvboEcPOStAa-cJOAcoiSz
X-Proofpoint-GUID: uQPSsBf5CKbvboEcPOStAa-cJOAcoiSz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

The bridge detect function is only applicable for SST. In MST mode,
connector detection is handled by MST bridges. Skip detection for the
SST bridge when MST is active, matching the behavior of other DP MST
implementations.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bed5005e0ff7..7357f20ada69 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -977,7 +977,11 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 
 	priv = container_of(dp, struct msm_dp_display_private, msm_dp_display);
 
+	if (dp->mst_active)
+		return status;
+
 	guard(mutex)(&priv->plugged_lock);
+
 	ret = pm_runtime_resume_and_get(&dp->pdev->dev);
 	if (ret) {
 		DRM_ERROR("failed to pm_runtime_resume\n");

-- 
2.43.0

