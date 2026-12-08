Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728085;
	b=3LvvpN4oty9bjHVLfoirkBSoROFSLRPksjWlwj1vDJTIGqQOUnaTFFHTl1pf/07OonoK
	 JZshrOjKazCawfmopAZHGuJx9/rBoSEYVK/Ggxf1Y9RSTHbJ+g3R+fke/N2EJXUc0dPQ1
	 2QsWV06yTsiqn/TmiF/XQLPyOUlxYjRRhbGsd5Tq/Fp/XtuGTwivrZVZhkhFlJrjsAHgY
	 xYmRec1N6kzedWUcyIAOU/pFUkAudVYzmVC/v3W5+YK4ybhdXTbFhxDw4MmNyRqHhEVWL
	 gOD3ZX9wjhIxGCR1pqhurWkNUcdI57SoyqgAq44/TkN9WbKqTK5V92bfS7GPu6xHh4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Cwe3IAwN0l0Yem0ZiSob2DjKTLXUug46GQdyfrec8hU=;
	b=YqGo5CTnvW2v1t7gPEXkPw5Ckvv3OLyZc/2UmHYffrhYumzQqzB32798514F2p1xyuYd
	 FKm1OYn9Xr6sR+F9Pw/8z09kHwcGGb64gdHhaIQk4WhkMhuGCKrEw2qZA1iqlxuobaU1b
	 IWD48pjC26GYCEcKtJ1r5gxl5QbLwBzDj+nGPvaXiw9ajGoSe3G7JvzqdhSPyGKKniJlM
	 hDbp3SoqCMeMGgqYp9AgwKQ3AQvkfyPE6CcHNEQ3Q3ZmdW26cxU3uRIZeTWpyDp6gdUNx
	 AzePySPBRWLRG7W6s6ytPt8vXAS9/3R/6Eaeow0RK2P+D5rLBeuTIsPPX46JT5DbEQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LbvtJkgj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJ8R9c7G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178EC606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 178EC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LbvtJkgj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJ8R9c7G
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8AGu5m1189763
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:08:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Cwe3IAwN0l0Yem0ZiSob2DjKTLXUug46GQdyfrec8hU=; b=LbvtJkgjrFnw2YKr
	4XXSjssF+84Y0ZcuksKlisKTwd5Z0SxUL9ulZMklrqKwXTQaQludaoXYa2Xhog7b
	7iRW/+livXTl7kIpuvX08bI4W/q6izSY1O8YhBRlG+TqBFQddcaaK7w2rspfD/P/
	Y6UXDmga6xmfspnFrA/NG7L1IJ72fmwxLgIDe1cgoBb7J4OgFq4rSRQyFdVASg5P
	brPW7THpicnmb7uDOTHo1WAnruE/XWK5uRjgawbyUJeFyzS9hHBLHeV4f3O32pkw
	hUsqOovPNzAHt45fOwTFpBhLKi/0OKtzBIMGx93Q0Bh8ASawbveWAMEZ5EVVNjMZ
	tqp3pA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea99t5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:08:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a934be4c7so304288785a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728083; x=1797332883; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cwe3IAwN0l0Yem0ZiSob2DjKTLXUug46GQdyfrec8hU=;
        b=UJ8R9c7G347TtwZKAwCz6be19snISKX7PAGSkRKv96ktYCYZLXzu/YUQ/FMlWA3xLJ
         hrlaa6o9Xke/m6cSqD1iGAyUVl15yqxlgANJv4FoqPvx8vJ4D5Ox52OJdSBKLXEJU2fM
         vZnjmtLHcAoMtJFNTgbnQD78AyAZ6e5f1UuXW6YcXCy7bBjIApsWCEaWhDG9HcJoicXG
         CcBoHBv5zNnrQDd2GNU4FXgyvdPCos28RIZ0mMzDeWShRdGjnk/E8nZrxXcOuccBG5e5
         D9kVADuJOs2cf+x5TtsJmRQ6e6ukAUZZ5x6/AL53Yk4+/6qZzhwjvZiqGprPGhkShVcp
         a6gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728083; x=1797332883;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cwe3IAwN0l0Yem0ZiSob2DjKTLXUug46GQdyfrec8hU=;
        b=D7W8oB6JwsdqoqjQ95yzdsi51k5NQar0P5Km1QhrylKHLA8onlsuE16Fc+Fw5jqEQ0
         NEXfgsy1lgURHpzoYLaAHsnIyQaB4hH9QwgUv3ZrD6c0gT8i2+5ClptXUcUJ5Cm/CZ7g
         cu7x6299c2kkc1iezPvGPnJXjUH3sO04rlfyRXtPBZvo7gvZhwYSjD9Eft7wAKzmNy5d
         Q0DAzR+pwA38fTbYDyW6ktJO13N2k2Iv0ckxia4Rm61Yd5mowuJ61306lrFaHi7V9SU2
         Lf2Z4gIk2eyRnX2XS5kOdYBIk38UNb52teY0w9jqD6Rtx7hoiB6tSfes6RgjKcbQNNrD
         f92w==
X-Forwarded-Encrypted: i=1; AL+hErG0fi9fVTPT+nEFkGGzqZj39uvo7QZR2JBF/PdoKDmBFM0UifuIFOn3NN0bzrPCfwru6V18jP4jznozkEA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9RQdhx4fb3mNMpotX4NLIAF1BGzqz24idVDZvY+5t2WMMVJ3R
	nrYwHU1qS5bFpPPTPP5o8cXoYpJrdebmLtmWrnkKmEljQgPiSr1ubws52BpRg7YeZKPuhVttgOd
	fQHsL1Ke9aKDLdWoX6C81fKcrKhHqpFJnAddTWbDmzuToi17rOFwH2aksndMyHfkT4eQyU7/R3U
	4=
X-Gm-Gg: AZFdTZeyYcUb7yO7W7mTlIYEop0kByD/kvUwLYvG4h64gSZu+BnY4ow7ErIfrIzKW4e
	5+281NLxvw0rnSRck/zEVlQs6K/6U776Qte4EOPGJda9OvrTH9wylW0mAZyVmssCoMS7i5ia3KU
	93rHLISIDc7ku/Jdezjdrj+jU19QZDPXYnT6QA1lWDNmdqOH8RFQC/PK+btt7zkj3WELuN9AhPA
	PteyiSmi67t1k0aoKdun7/INS5EaTGxrCtxyMtqHMd5WhotPqpgTrNYVcwu1IfgprGq1QJhqT+7
	ZKr1TUYkUxPz3EVtAW5JRUo39w47qZKzP2lPRslixsBIixtbDi7kkVgnopCaFgUGXR99nSQtgoK
	5+BY7XsJwV4OZaxl1VB7QzogkWDw1i+wFhjN041zDAntOYoHaL92I0lCcTTxpCXEr7AzyJenTr6
	/1f8u47RyMUVJb+JWKy/QktlVDaRRf5/nIm25h
X-Received: by 2002:a05:620a:3944:b0:949:7427:5e7c with SMTP id af79cd13be357-94a82e1811bmr1907363285a.81.1796728083298;
        Tue, 08 Dec 2026 03:08:03 -0800 (PST)
X-Received: by 2002:a05:620a:3944:b0:949:7427:5e7c with SMTP id af79cd13be357-94a82e1811bmr1907360685a.81.1796728082861;
        Tue, 08 Dec 2026 03:08:02 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:08:02 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:51 +0800
Subject: [PATCH v10 27/31] drm/msm/dp: ignore IRQ HPD latched together with
 an unplug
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
Message-Id: <20261208-msm-dp-mst-v10-27-22c4606f51ac@oss.qualcomm.com>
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
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1164;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=V6/ORxM6kpu7+T/vCVMZjZw/mcm/aebZZOdlXyJtbTA=;
 b=m+gKniGtpUTFNRMNd3vyOojvLlP6r16vUtJiG3Afvpr85nE233qYLj+WeHJyJclwq6uLUpbVv
 S4HL80UmUKiDcbKy0QU97+hGiuZr1NhXif6Wf817m9jScZgPrIXf1AN
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX+Jk5v7cwSvap
 2ZeAjH6KZomm+QoMFs/fMl+5W6nS5b1qd74dipx6HEZLGca5KIaDMWzp2h4dAbaNabiSfeQZop9
 zwGwzdqxyjMKzuufq9yuExyx8JMhsnOfxKYRi4GLufaxzp+gybNnNNNLdEo9ARtZwDV6EES/dUe
 PklMQ++XxHf5X129/Q59Ns0xrkfjU+3wrDsipdXM+f6fU9M3oje2+KmittPli6Dc1FhMTZk67iO
 9aK/E5QH+oW9H4utvrqtKIhFAn9rZBH9O/CU6r+Bk8hk+FYYEPcSgx5U1wxCWBvpWKbIYkya1om
 Qn2AoKAJFDo71hL2qmkGEaJT5FiHOkK7H5tpNbnAgyEjs0m1ZnmTdpFBcNqiUFXE7AWVN2OSfXB
 CQDFKVpr/p0fFoGqM9XBX2Rddd3InTJvk7ZNSgv+XSJKMkI7Jat/JcEcihGUmIO11ps81IlErya
 k81V11pH0m2/Z4WJU0w==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17e513 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=GWmhsmQFvB3G8ctGRoAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX79sr2/hzGprG
 M36QEeu5wH7RBW2gO/tT12sLYpOXPnBMxXDwxWZik678WxJe2nYxm/EpHzktnaGUElFnvmxBnkU
 V6xqE2AEiS/JuhljhGxZauZkjiO8rBo=
X-Proofpoint-ORIG-GUID: YUmK0H3JQCOvw_UUYNYoCvSZohfiWpCM
X-Proofpoint-GUID: YUmK0H3JQCOvw_UUYNYoCvSZohfiWpCM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

IRQ HPD can be reported with a plug or unplug event.

For unplug + IRQ HPD, ignore the IRQ because the link is being torn
down and the IRQ may be stale.

Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index ab6f4ed239c8..30a4ddceba4a 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1135,7 +1135,10 @@ static irqreturn_t msm_dp_display_irq_thread(int irq, void *dev_id)
 		drm_bridge_hpd_notify(dp->msm_dp_display.bridge,
 				      connector_status_connected);
 
-	if (hpd_isr_status & DP_DP_IRQ_HPD_INT_MASK)
+	/* Do not access a link torn down by an unplug latched after an IRQ. */
+	if ((hpd_isr_status & DP_DP_IRQ_HPD_INT_MASK) &&
+	    (!(hpd_isr_status & DP_DP_HPD_UNPLUG_INT_MASK) ||
+	     (hpd_isr_status & DP_DP_HPD_PLUG_INT_MASK)))
 		drm_bridge_hpd_notify_extra(dp->msm_dp_display.bridge,
 					    connector_status_connected,
 					    DRM_CONNECTOR_DP_IRQ_HPD);

-- 
2.43.0

