Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655698;
	b=yBwGg/TCBq0GgdN07tAl6d0w9X7TFa7S2ZgFvxth5XTtj2kQf+Oh0Doa71qqhmlAIYdu
	 fDF36cqml5MVOZEXkin/hZwZ5yxBBRd0VFKpY671hDvVBmLknr+4ESv6UJ7YKiO0GWl/7
	 JqjFagG9OuPl4XfEgoX5+/FAhpEmXiVJ/zg4lYmlBkTvd9t+DHBraE6zHomgUNdqWcyOc
	 9fy/9IZgnMA/rbL6FM2AN+kX9ffPCnrHsy3c+tisCzhQpJtmcw+1d9P7LabPR5HFUzu98
	 72oBn6ZxPRNNIslKOPNjQc6+AnQ2W9W8f5V0oL/M1U/BNLR4eUkZywGk7GQp2FhUNyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655698;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8iGi3gXRB/RjpJKbWvIMIc3o/uNfyibWLDE+b6tsqd0=;
	b=dTUlfx70SpSu8M+NhUun4QQ0GC5nSvSHwxIRWHGxM8rlUHQvSbUYiu/KSAQ78xyBB8F3
	 YRkTReGBXfheAVXsTn8Uh6D0X2OPGw0QvRhmpXQEyt7XE6vvVjCxfks98569lnl4q4ek/
	 acaf529sAa09jFbTB8PE0pFDwdcsZqQiPSqjetEUQyNSQbwir1+mGKfM5dx5aRkQCe6tm
	 1Th89HDZKyMTRKLjTlKb7mtTsPJXSA5M4VK8Ri0tOFa4c7yi1dahXRD/Is/LBOBxGMwjq
	 fXGozBKDCJ/fFJVHrTaP88AMrRTTq0GcXgTzDR45wQI8wbONQ1CH4luZuSYWpswAY+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BHPQtQSa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U3p0cbP9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32040606A68B
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32040606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BHPQtQSa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U3p0cbP9
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQKmq4097571
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8iGi3gXRB/RjpJKbWvIMIc3o/uNfyibWLDE+b6tsqd0=; b=BHPQtQSas3aKbjUo
	3ayl6ek98//sZ11PoqZN5eNM4ImQmcjNapzRdq2fRbjAJc4VFLJiP0VV8Uk6UOBh
	1y6yFTkhsDzTJWmgERHNYDUDhr37dY8yNhEOasOuYCuVGQDzLx0fvqBRx2zzcFh5
	5SBClF7DFgoHsj3yP9vkiLex5sNGhoe4/wFMl69w6WwXfQby/ctDJpCeYoPg/nnG
	Sm8gdbS3Qpr4mZuLcBaPxAWntcJBA4o9DTdcY+6oE2POP1VyRA6uiVsULmZGQ4AH
	CEDZXTrsLHebMGEX7Jm5WSVqnm0na5HiafZgpVPi1bsvIsLw8mJ8FRYlUaMUhAUp
	Fo11HQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1rn0s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:57 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f75b246980so53730375ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655696; x=1799260496; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8iGi3gXRB/RjpJKbWvIMIc3o/uNfyibWLDE+b6tsqd0=;
        b=U3p0cbP9u1uS2PzPc4RR4QhgS3qIuAfFV+MD6lgXxcKCvetEtykv5Wb8PapFXGOoCg
         nK7gEuI6M+0HcdtvrXN73MpJPoqIkVbIU0rK1H6ZvKuJle/lHgZnM8D3q4dzlSQK+o80
         nKgjEPqLr1s+Zu2H5OvCF05hTb3hhQ/iuPzKE1Z+ufZJd6WY+r50B0lUxOawO6ZbK4Xw
         CIA9BX08NKtCFsUX4QQrLkxqkoX/vBYhTxmPcbkSoXn2le+qju75PnAzlfP+tgWITIBh
         enUzITetLUkdgYaKvZ3W9ZfjMz4hP84fiD1yOGvCG5H/t9AXxQwcgmwXuLPMdWfaV35G
         MDug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655696; x=1799260496;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8iGi3gXRB/RjpJKbWvIMIc3o/uNfyibWLDE+b6tsqd0=;
        b=Tu4bdtdPjxQ2bZByhdcbS2iOdzUv+ph60RF56KtIUmQdVUSLLva16V88D0j+Ml6+gK
         CdrvlqZcGqfzUzjWUJMfV+ryTvsXlJc0Mdn9U0XTL2eVcGXCVl/MLFZ9ib/vZrXHMvjT
         CYwmc+CiAJX8ZRbsyvYbzw6ZnSVVzuHR85SSQ2LTik4OYaXcaw+yc1HgiHysImTaTRtG
         4e30b5wM8c0GDZP+cAYmtEOw1xRzPZykSrSvH2a4eVi/LLSS4jzEFDJN7SplMR9Sw1bZ
         Sjl1+r+aD976j6iNxU41FUoa4zBhrDkE/+TUFmieTvAvaxDwfH9VJMZ9iOGDYWE8x35H
         gUcA==
X-Forwarded-Encrypted: i=1; AL+hErFHHwsqfYjxuNpiJxLgyZ/s0oWnd+YewSD1rIwX9HmKlkBmJRQYLuzFb+kms5AB+ePi6UtABpk+XyPp9s0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3NrsZjorW/BjQghRaOz35C9kSG5Yju8JruKh4IOsON7YU+cFo
	uEzHsnkT+2ZHPlXJ00cbNxElatCLETD9BSrrXpJ+1gbTqfDz3vnONWDrKyqZJ9Zm9EEzvZGT7GV
	fdVPfRT4oyCMsbrqF1Iv7OqnhTUu7JPLUEeTkIeS+5tXT8n2/1mO6w3wSojRKYJqepzA=
X-Gm-Gg: AZFdTZcZIDWIdn4/rZZjqK99PW3gg1yhJ7UaVf0JsG8IF8667VmnJ2LE82dMg6c6GrA
	0i8TZcRo84FdhelrRkp1N1qBsT9h2AxqrZQvrMwemSGNJyTQLz2f0CEKgGJBANWGlXmDXdlGLJQ
	gsC4GnnT9a+hqv8j4P0qjOl0gsJOklu/TKyefDNG77qEOG6Af/0XoyzSxctmas4rPBWbcO+iiiF
	R+vOWUKHXPhNf+9sfcabcHVvT52wVbxagnAxdd6las0yNHKOEVYgaD8SPH+b71FKP8yJgTNhy1m
	OsTwaNOOQ45mQ61i9hbbivVwi1tFMXYuaIF+4zomNmEXfNaopN5OUV5c1SPihwvS/5f+7AefhzH
	4D/98HtFjnv0GngkDioxB9q8NnC9CPCbg5trOMAI10nTRdH39aZVRMAecd7kUD3PaZHp97uh0Um
	alXQhlvcgZE7dPMqz2uykM
X-Received: by 2002:a17:903:2352:b0:2e7:67ad:8e9d with SMTP id d9443c01a7336-2f77225aedemr177023225ad.30.1798655696002;
        Wed, 30 Dec 2026 10:34:56 -0800 (PST)
X-Received: by 2002:a17:903:2352:b0:2e7:67ad:8e9d with SMTP id d9443c01a7336-2f77225aedemr177022945ad.30.1798655695473;
        Wed, 30 Dec 2026 10:34:55 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:34:55 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:50 +0530
Subject: [PATCH v3 14/15] drm/msm/dp: sequence MST DSC with enable
 callbacks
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-14-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=8371;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=fOPNvqWFs9u9UU87J3+hBE7iUHPxcE8sKYbPxbD5GYk=;
 b=yeiLQNfGSYdZLlpNqpBBeroHjbXlHbrL9HOTy7bYrmhSa0J78wfR8mMjfIvcqI3ZqRszMqP/b
 Y7oPpIVZMxiDXiWsBrmwO704Iw5Di+wjeskAyDyQM4dSp/KL/kKRUsY
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: sZkCZfEj9LUy9JCNwOjZt8H0mMi831Ul
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b354ed1 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=J7UzRb8y7xYreOT9RysA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX2vJvuEXG2asR
 OOallRljLz7GUpV06YkciTtDRoinx8rpDntx8hEl1DgI1VUx9T42FL3AE+EDpvEnVPtX1nN41eT
 ATfo7JhpE2VPfkRal2nzfL4n/qO1xIEsXrCPQJjzlunydEW1S6S1q0blYnHk+2o4mmoME1v2Q2u
 fLQKBMOJ+JVeplKV0NXaXkl3WYlZbjSHvIDahOQWRlQMRUzm2ckdFHXxUDDJhWysq47ZIQx27bK
 ck9EVea9zJTIdGcJnvtOoyBFlVmgfTa1k4iHfCov15oVaWuVwpZoIK5mjoMkd0se3Sn038yPfbo
 Mvk4tE/7JfYo1qsgg+TyC7fmQMAuhvcIbtQ7m+42h30zmnC0I/3M05kHtT+D2+chD/2ib4SLg2z
 Bk82/DmYsvl+C1kTmPAcCjcMZQSf2EO9Asg9HavKv5/Xm1blI8XXFbBKDOrQbCD2DUP7z9jvh6C
 1tW5yoI5rup2unln44w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX+NNGpCOfGSeV
 mimhQGtZ0tG7ymPh7aP4sWV+Sfgj/0+yeoeqH6ssNxDBrlDhpmzC7RhB74d08PnIrRlEGHmApRU
 PBaATIhjniTtr7VvkxmGA5hn1M6IgHg=
X-Proofpoint-ORIG-GUID: sZkCZfEj9LUy9JCNwOjZt8H0mMi831Ul
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071

MST DSC has to enable branch decompression after the source stream reaches
the FEC setup point, but before DP post-enable completes.

Add a DP display enable helper variant with optional callbacks and use it
from the MST path to run decompression at that point. Keep the helper
responsible for source enable, post-enable, and error unwind, while MST
supplies only the decompression operation and matching rollback hook.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 43 ++++++++++++++++---
 drivers/gpu/drm/msm/dp/dp_display.h | 10 +++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 86 +++++++++++++++++++++++++++++++++----
 3 files changed, 123 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 9e26f13a8f47..bbbabe2dc588 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -2119,9 +2119,10 @@ void msm_dp_display_atomic_pre_enable(struct msm_dp *msm_dp_display,
 		DRM_ERROR("DP display prepare failed, rc=%d\n", rc);
 }
 
-int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
-				 struct msm_dp_panel *msm_dp_panel,
-				 const struct msm_dp_mst_slot_info *slots)
+int msm_dp_display_enable_helper_cb(struct msm_dp *msm_dp_display,
+				    struct msm_dp_panel *msm_dp_panel,
+				    const struct msm_dp_mst_slot_info *slots,
+				    const struct msm_dp_display_enable_cb *cb)
 {
 	int rc;
 	struct msm_dp_display_private *dp;
@@ -2135,21 +2136,49 @@ int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
 	rc = msm_dp_display_enable(dp, msm_dp_panel, slots);
 	if (rc) {
 		DRM_ERROR("DP display enable failed, rc=%d\n", rc);
-		msm_dp_display_set_link_status_bad(connector);
-		msm_dp_display_unprepare(msm_dp_display);
-		return rc;
+		goto fail;
+	}
+
+	if (cb && cb->pre_post_enable) {
+		rc = cb->pre_post_enable(cb->data);
+		if (rc) {
+			DRM_ERROR("DP display pre-post enable failed, rc=%d\n", rc);
+			goto disable;
+		}
 	}
 
 	rc = msm_dp_display_post_enable(msm_dp_display);
 	if (rc) {
 		DRM_ERROR("DP display post enable failed, rc=%d\n", rc);
+		/*
+		 * Disable the source stream before disabling downstream
+		 * branch decompression, mirroring the normal MST teardown
+		 * order in msm_dp_mst_stream_post_disable().
+		 */
 		msm_dp_display_disable(dp, msm_dp_panel);
-		return rc;
+		if (cb && cb->post_disable)
+			cb->post_disable(cb->data);
+		goto fail;
 	}
 
 	drm_dbg_dp(msm_dp_display->drm_dev, "type=%d Done\n", msm_dp_display->connector_type);
 
 	return 0;
+
+disable:
+	msm_dp_display_disable(dp, msm_dp_panel);
+fail:
+	msm_dp_display_set_link_status_bad(connector);
+	msm_dp_display_unprepare(msm_dp_display);
+	return rc;
+}
+
+int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
+				 struct msm_dp_panel *msm_dp_panel,
+				 const struct msm_dp_mst_slot_info *slots)
+{
+	return msm_dp_display_enable_helper_cb(msm_dp_display, msm_dp_panel,
+					     slots, NULL);
 }
 
 void msm_dp_display_atomic_enable(struct msm_dp *msm_dp_display,
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index b3b1a47de2e7..019b9a580e11 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -60,9 +60,19 @@ void msm_dp_display_atomic_enable(struct msm_dp *dp_display,
 enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 					       const struct drm_display_info *info,
 					       const struct drm_display_mode *mode);
+struct msm_dp_display_enable_cb {
+	int (*pre_post_enable)(void *data);
+	void (*post_disable)(void *data);
+	void *data;
+};
+
 int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
 				 struct msm_dp_panel *msm_dp_panel,
 				 const struct msm_dp_mst_slot_info *slots);
+int msm_dp_display_enable_helper_cb(struct msm_dp *msm_dp_display,
+				    struct msm_dp_panel *msm_dp_panel,
+				    const struct msm_dp_mst_slot_info *slots,
+				    const struct msm_dp_display_enable_cb *cb);
 void msm_dp_display_disable_helper(struct msm_dp *msm_dp_display,
 				   struct msm_dp_panel *msm_dp_panel,
 				   const struct msm_dp_mst_slot_info *slots);
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index 5e6238c02c47..b45b9445e1a8 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -11,7 +11,9 @@
 
 #include "msm_kms.h"
 #include "dp_mst_drm.h"
+#include "dp_ctrl.h"
 #include "dp_panel.h"
+#include "dp_aux.h"
 
 #define to_dp_mst_connector(x) \
 		container_of((x), struct msm_dp_mst_connector, connector)
@@ -732,6 +734,63 @@ static int msm_dp_mst_set_decompression(struct msm_dp_mst *mst,
 	return ret;
 }
 
+static void msm_dp_mst_clear_dsc_state_locked(struct msm_dp_mst *mst)
+{
+	/*
+	 * On hot-unplug the branch device is already gone, so AUX writes
+	 * below would just time out against a dead link. Skip them and only
+	 * clear the software state.
+	 */
+	bool connected = msm_dp_aux_is_link_connected(mst->dp_aux);
+	int i;
+
+	for (i = 0; i < mst->max_streams; i++) {
+		struct msm_dp_mst_encoder *enc = &mst->mst_encoders[i];
+		int ret = 0;
+
+		if (connected) {
+			if (enc->dsc_aux)
+				ret = msm_dp_mst_dsc_update(enc->dsc_aux,
+							    DP_DECOMPRESSION_EN, false);
+			if (enc->passthrough_aux) {
+				int passthrough_ret;
+
+				passthrough_ret =
+					msm_dp_mst_passthrough_update(enc->passthrough_aux, false);
+				if (!ret)
+					ret = passthrough_ret;
+			}
+			if (ret)
+				drm_warn(mst->msm_dp->drm_dev,
+					 "failed to clear MST DSC stream %d: %d\n",
+					 enc->stream_id, ret);
+		}
+
+		enc->dsc_enabled = false;
+		enc->dsc_aux = NULL;
+		enc->passthrough_aux = NULL;
+	}
+}
+
+struct msm_dp_mst_decompression_cb_data {
+	struct msm_dp_mst *mst;
+	struct msm_dp_mst_encoder *enc;
+};
+
+static int msm_dp_mst_enable_decompression_cb(void *data)
+{
+	struct msm_dp_mst_decompression_cb_data *cb_data = data;
+
+	return msm_dp_mst_set_decompression(cb_data->mst, cb_data->enc, true);
+}
+
+static void msm_dp_mst_disable_decompression_cb(void *data)
+{
+	struct msm_dp_mst_decompression_cb_data *cb_data = data;
+
+	msm_dp_mst_set_decompression(cb_data->mst, cb_data->enc, false);
+}
+
 int msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 			     struct drm_atomic_commit *state)
 {
@@ -748,6 +807,16 @@ int msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 	struct drm_dp_mst_atomic_payload *payload =
 		drm_atomic_get_mst_payload_state(mst_state, port);
 	struct msm_dp_mst_connector_state *mst_state_data;
+	struct msm_dp_mst_decompression_cb_data cb_data = {
+		.mst = mst,
+		.enc = mst_enc,
+	};
+	struct msm_dp_display_enable_cb enable_cb = {
+		.pre_post_enable = msm_dp_mst_enable_decompression_cb,
+		.post_disable = msm_dp_mst_disable_decompression_cb,
+		.data = &cb_data,
+	};
+	struct msm_dp_display_enable_cb *cb = NULL;
 	struct drm_connector_state *conn_state;
 	struct msm_dp_mst_slot_info slots[DP_STREAM_MAX] = {};
 	int rc;
@@ -789,15 +858,15 @@ int msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 		    panel->stream_id, payload->vc_start_slot,
 		    payload->time_slots, payload->pbn);
 
-	if (panel->msm_dp_mode.dsc_enabled) {
-		rc = msm_dp_mst_set_decompression(mst, mst_enc, true);
-		if (rc)
-			goto fail;
-	}
+	if (panel->msm_dp_mode.dsc_enabled)
+		cb = &enable_cb;
 
-	rc = msm_dp_display_enable_helper(dp_display, panel, slots);
-	if (rc)
+	rc = msm_dp_display_enable_helper_cb(dp_display, panel, slots, cb);
+	if (rc) {
+		if (!dp_display->active_stream_mask)
+			msm_dp_mst_clear_dsc_state_locked(mst);
 		goto fail;
+	}
 
 	drm_dp_check_act_status(&mst->mst_mgr);
 
@@ -806,8 +875,7 @@ int msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 	return 0;
 
 fail:
-	msm_dp_mst_set_decompression(mst, mst_enc, false);
-	drm_connector_set_link_status_property(connector, DRM_MODE_LINK_STATUS_BAD);
+	msm_dp_display_set_link_status_bad(connector);
 	msm_dp_display_unprepare(dp_display);
 	drm_err(dp_display->drm_dev, "MST stream %u enable failed: %d\n",
 		panel->stream_id, rc);

-- 
2.34.1

