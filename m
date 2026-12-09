Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822426;
	b=M9J5QHbBRWnMHRpWzRy7oxyARwAgKlHuBvOv1zn6VFNa6PkcJ4vaNEzstXv9l5hHQJYe
	 prUYTwyXBKtCLcVc6Wh2W1az0jDsk88/uu/H7nDdiQ9bavgO9diHgY3dGjhWQ7wDCajF9
	 Z/Fz00S2iZt6IXsUlKadtjjVn14+dVzCgIhRgAA/+/NyNGpgd++rE+ay6cXBiKwN666GH
	 YrSXXzMycdUn5JVobxBvg+9vStT5Smpo9CMpeezOmrhsU43lbpGOC7qY2wuPF4KemzBuS
	 XyE8Dmq0JTcki3Yeksdxh+3vyhXaaw/cUgkAmVJVx8qxocywxy5Hkb2yQD0dKYkYD6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822426;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nghvDBl5fBedxo+12k5v2W/izwSutY0SV8LSLKC62fc=;
	b=lBFoIgqNAjX5EruIU/Q+grkaXAQQqjoMNV0ckYOaxqMHt62dpDh43zDqWnh9wK6fQ5D3
	 Kla3nlEE6bmjj9sQsUZRvfN/XmrxGf+58fUekdImBKm0comvB6Ho9TqGVp2du1vhOX+H8
	 7vc9flw/RT90d1PeuxuN2lfwLBpbXWpHsH7J2Jy5qVTEwyHyXFLWbbK/KewhFBc/4QGM0
	 TuskS3u4UlmpTjODHRrvincK1AcyXDIbV99/qvS7g/XXkgKFOLA9NSycbxQi3Fk7Hpa8J
	 wjd72kNkUov6apyqexVsnCSgHohjVbMLVisuuWaqpaRNvNEqU+Db+bBVifuRMCeux5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Gh6w/bq/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brB2IpJq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DE9606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42DE9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gh6w/bq/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brB2IpJq
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASVlS1407104
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 13:20:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=nghvDBl5fBedxo+12k5v2W/izwSutY0SV8L
	SLKC62fc=; b=Gh6w/bq/PVpOA7VRBvi+FiMdDFKdjIoJusHfv1m7XMIOkDaZwIG
	jVrBzqq6raiptx+ISmsIBCX+lbfTC9k8CEYRC5yYfPisHEZDKI25C3Zqije95I3H
	IxuUdr15SJKmec5ESLM6ywxugrqzU6Q8NLBu7GE5Qv1VVlw5VpYKWYvndDUYIt3w
	rPlnVUmc9OrrV/qb1gmX90ddEkO5iuemYFLCc0UYQgsAF1mGRVE5X3H7dNQGbupW
	vgRajO1sutVhP3yb2Cdc3kKU/3bOVyGAxB2aYV1GA1f8NozkNqwLyLDuiG5wV7zb
	IISiiZjqBy5FRpp1OLI1dLoMUzjI0+bQnSA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresbjp5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:20:25 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-387568f8f14so1216365eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822425; x=1797427225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nghvDBl5fBedxo+12k5v2W/izwSutY0SV8LSLKC62fc=;
        b=brB2IpJqCRXrNoxl5+TKEXvq2dGaj0sbALMA5VLUS9/0rYKBQr6FivIYTVzw/zsEsL
         7hrUijapmKHuREIk2XK5n7ag2eA4FWd3yWRu2aV4h/DhbedY1hLN45jqafZHiENQCtCR
         kIIH2x2rCKFB1TLIi86pqyUXp9f4I5eid8xnXa/Uzl4hpCgDZlnyPG/jXdAeNCSFKKIO
         d7QuwiRIy8Vy1X5p/edED+iv4SfJNwJu3G5ftcF32j+BKj9C9VJK4P/pTIX1cFVbppM4
         qdVFbzV7Y1i2KvktnH+oATH6h+AMd/WtvCpKbSu8aIlrsa8psoOfpE8iTQAqrmURw8JA
         eCAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822425; x=1797427225;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nghvDBl5fBedxo+12k5v2W/izwSutY0SV8LSLKC62fc=;
        b=O8ROP8xoFdMPeQWRfQNFECiMBW32oOlFqIJOU+InpGWzGyeDwvHeVzS5rUFcebXL6m
         +SVSvPk2Sk/eiX9DUl2/wlGvvPRTrqzlIyk5bOClwFHl2C+t//ArN2uoMDciu5TaCVCZ
         8ZXUHAvKvnByB+z6WU7D2Js5hdDQpZ42H4wvTZieaB8VQ8IvctNGxpUA7dWCWW1deOEC
         lZYBDjhVjm1PN+WSdmG/A0qr29+FpgyWtoOgGJVHbV6YSk3mDfExVsbScGt1YJjd5TYe
         FXkRka3OctRJt9WFq7UXin+KUbL+J7ql/+qdhDkcY9AkeODdaI34pXoPO4Rf4t/6/ZGM
         UCtQ==
X-Forwarded-Encrypted: i=1; AL+hErFwHUkdDk9eQgC0uXxCO3JczlLZwGag8UuRXkbJD/BGw3ica+SH8bEP2x8tT0xRN2iKBYQNZumBDXd72s0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+EA4varLOAIKS5fo76sV+3mq42r0XnNyY+5NKBm3SDruJP+We
	KXOkMw++8+NxD2NxPEbNHDyqA8CYyfZc4Qv5OEWzOz/YPryWur1k8PPxe2b2w3ytMQidTZhtghS
	X2RI9b17ZPq/629ucjYoOx2kBm9sf0mQ/S278t7j9uzFk3d+b4AqPSusbxI7+udYjktk=
X-Gm-Gg: AZFdTZdorx+2r9FnMukjq2qHcPXGoPACrid7dz28umvSzIYVhza0tFrNiYTd4ZSzeCf
	D8vs+uLRJW+6ktr1UzTTyn4038/WmXrWhtsq27FT7M4jdgz73HKO6MQRMA5DE5+yZAkmfeZ12y4
	9ttDwwuf/7DMwKYGxkhFRAobfo+vRkg1VZowtqUUCBwZhAqhaT9Xum6UTKnbYglaQ5MMy7Tsk0o
	UxUaExAfBFS2XdJgQw324RadA+Da7NZWQaVJzU12sDlK5ShUafctW4Q/4ih6gsuRsbc6R4qW+Qr
	a2Cx+NJ77zxf3D5Fey6OnqQ5ZeCsrRqiSqHSEbgJcagiOtmvRYQa+HSD1yG5Ot3yDUafU76uSyL
	lg+1EYymyg8XM9cc/K/++K/EzIu7h/T6hKWPLWwOkLciNYJVVi9IY9l/pZ3JF7r7H1KWALzKbAH
	xs+S/GJXuFd2twWyuPB9DgjZq+HtTtLaFg
X-Received: by 2002:a05:693c:2a0a:b0:387:1743:6bb7 with SMTP id 5a478bee46e88-389bc40a3bamr2847026eec.41.1796822424512;
        Wed, 09 Dec 2026 05:20:24 -0800 (PST)
X-Received: by 2002:a05:693c:2a0a:b0:387:1743:6bb7 with SMTP id 5a478bee46e88-389bc40a3bamr2846985eec.41.1796822423717;
        Wed, 09 Dec 2026 05:20:23 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm18637161eec.3.2026.12.09.05.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:20:23 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] drm/msm/dp: don't skip the EDID read after detect()
Date: Wed,  9 Dec 2026 21:19:35 +0800
Message-ID: <20261209131935.604069-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX9nhFPd64AyEB
 jOJHlf2rN2T8QEzSD3EFnTAcGwrtBN0ZLHj8yh8Qlwu8VRcU/r3F2TF3RWA7/wxWCgnPOWKnXnR
 RknHsO4MVpas4VDsTvZx2GJBQIzq+fM=
X-Proofpoint-ORIG-GUID: Ums4_3VXs8r-aTB6zXwSHfn6TKIe2ouj
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b195599 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=e_a1TOhTg1W6eA6P_rkA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX7h31kNr9u8ZM
 jnu/RR64WqRRztZDy/dJIRktdebnNSgrk7VTe2ncwYDBxwSR911KgbpWhN/ASbtvDbDmteyT1CI
 +hE0rdFdr7cHhPvsra5XWURePDAQq8fCe9BCurrJEdln1qVdy7KciTk/htGKXpVw/t9+j04gkUL
 yL4yhgqwJSNEFYEYyzvFgejiKbxe0Q+MsTqpsGWeRcR75e7NenKD6Er73TzbcGfUuIJaV/ya2r5
 ZJV9OZET2v/WJTTP/4VZuKHfhSMHEcTO/c/N4UxL0f8zWAk4TMxue2xgi6eCWBywmShgtpRzPQs
 m7my2fR9dkOHMcHB91eYQbwbAa4L7XV6n9oNOXMmMwDDYfvJ0hXpoR6sxtrcQo8dteyqUKwpt+Y
 IZ5nEl4roAYKEZ7d5TW7lk2dQqHuavPx3MREqzyplhrjoqjjpIwjMwioGNJOxNVl0yaMYZC8PxZ
 Z6DzdV3HxGCZq3A5zSA==
X-Proofpoint-GUID: Ums4_3VXs8r-aTB6zXwSHfn6TKIe2ouj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090049

drm_bridge_connector_detect_ctx() calls the bridge's .detect() and then
.hpd_notify(). When msm_dp_bridge_detect() finds a DPRX, it sets
dp->plugged and keeps the runtime PM reference. Since commit c354a5ff0cef
("drm/msm/dp: don't take extra references on multiple plug events"),
msm_dp_hpd_plug_handle() returns early when dp->plugged is set, so the
following .hpd_notify() never calls msm_dp_display_process_hpd_high().
The DPCD caps and EDID of the sink are never read, and the connector
reports no modes:

  [drm:msm_dp_bridge_get_modes [msm]] *ERROR* failed to get DP sink modes, rc=0
  msm_dpu ae01000.display-controller: [drm] Cannot find any crtc or sizes

Skip only the runtime PM reference when the sink is already plugged and
process the HPD high event regardless, so that repeated plug events still
don't take extra references.

Fixes: c354a5ff0cef ("drm/msm/dp: don't take extra references on multiple plug events")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 5afe2b4037ca..cf774d7784c3 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -420,13 +420,17 @@ static int msm_dp_hpd_plug_handle(struct msm_dp_display_private *dp)
 
 	guard(mutex)(&dp->plugged_lock);
 
-	if (dp->plugged)
-		return 0;
-
-	ret = pm_runtime_resume_and_get(&pdev->dev);
-	if (ret) {
-		DRM_ERROR("failed to pm_runtime_resume\n");
-		return ret;
+	/*
+	 * .detect() runs right before .hpd_notify() and already sets
+	 * dp->plugged, holding the runtime PM reference, when it finds a DPRX.
+	 * Don't take another one, but still read the sink caps and EDID.
+	 */
+	if (!dp->plugged) {
+		ret = pm_runtime_resume_and_get(&pdev->dev);
+		if (ret) {
+			DRM_ERROR("failed to pm_runtime_resume\n");
+			return ret;
+		}
 	}
 
 	msm_dp_aux_enable_xfers(dp->aux, true);
-- 
2.43.0

