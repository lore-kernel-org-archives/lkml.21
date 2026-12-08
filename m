Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728090;
	b=jPnKttsGloT0h95Pfo20tdSjv5dvAJ40uHg/xtLILMiX3QfgQ098mUUfpLhhBVOTPdCA
	 lO++bbSrVAtcjj70euYUeJ64jsLfuwqiP+vD2JcraTVzVzh1YisDvVUAKTwmhnGA2eHL8
	 s1m3ZKg/8uqVognDTpvvXYxyZ+/pWO49W5gYmdp+e9U96Q2fgl6JgWBZTBW06bga8JkfL
	 jm/PSwte79hTsjZIWkjGUrxvRI3rle465PN2hVti0sWoCQUd3kxrhX5GY0Nw5b6oCsGEd
	 ElpYqbwAk2MEO51mxDAbeq6Lo6AX/wCulV6VtV3xHHWk4gILgCeRORh8iLrk0X219eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JvH1RbOQRH12bR4b7JkKY0QEb0Hms5a+hhNm0EbwizA=;
	b=3BdHBfzyv2HVs0uhQTvV57fjUoq8lieJDie8iTLpI8Veg+NyfcRCpwxRsomITcgjKune
	 5SHb7lb6b9sfA5x8tIjqyQeHISec3RgKrUBs0lq8kpzHOfqFcvD/2q6Dux7bffKYCShmu
	 G9qbzV8SqvX4KwcWUDricP3JoiKLp9iE+idIKAv43GPvdLZc+QwFppbdJI7QnJMzj6mIr
	 mx+fxf/tWr8RNDvlzBMrH/vi4fwpT8MDuTtctbUhsNIlX79D7jnnGpHJEDkzDW9OJzU5R
	 mkdR5ZE6wLyDMu3tt2iOmGC7S8dkDYRUWr6Mwn1az/7eJzBhsBGgtkDpQTyp7ZOGxzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=deLpUpKv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cULA6cX8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043DD606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 043DD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=deLpUpKv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cULA6cX8
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88R0Bn2100393
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:08:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JvH1RbOQRH12bR4b7JkKY0QEb0Hms5a+hhNm0EbwizA=; b=deLpUpKvAdaouksP
	rjQbj4QdDUxrIBVV/+0/UHO350Jvue8IWgK/rqwfi9viF2X1+mFOIyvdlrLPR5+T
	xYjgxlja8JCKWh110XR/5nm3K2MTVH5eBbaaXxq61Y1g2FuVeKWG6p4tNcv7a7Jv
	92LUmb7gipMZ08WtYWTJftV8iVkrW/G6zPf399L2v6or6hsoFpofAxMkhsRdlLcR
	4Noms9l5DyE3gyOUU32Fj2uDNRSUWbJ7hRLpWTePBL5fIbeaGl9Pwco6r0B2LFUV
	BaBCWuQWRWpI20tLnLk2yhSNhyA2t3nBp2RTo5y7+YF7Jllff5YcU0h2qfuR1Jmz
	itK3MA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gj8c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:08:09 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f33438950so828611485a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:08:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728088; x=1797332888; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JvH1RbOQRH12bR4b7JkKY0QEb0Hms5a+hhNm0EbwizA=;
        b=cULA6cX8YkQn89ZFHDyQKbF194cFK9nRUewSOTHFBjp2ycCsT9y2WYOKGwgKP4v3Sb
         8+LlBzm9E57sa5ww1jXg7a/6A6lvSXNvE35r7hDP5DAAeH3Vv2GAW/JkJckt+x8nDh+x
         47tMHAqhHvLvkNjQE0aXfs3lJYas2i89cikSW1gwrzOcw7+ili/LcFQ2dVRC3a6fgCHh
         XEFf9vFLRcN46UKQBlUgz9b2sGmvQQW5kXakSjy7Qk2xui3ibnIFO0kssCD8rnDnW9Yb
         qIH28cpAn5WsRYQFTXMfvnryvJ7xx56lKzeijaboShXlQnV+tFB8jczCPBGPks3e9BhC
         XDZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728088; x=1797332888;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JvH1RbOQRH12bR4b7JkKY0QEb0Hms5a+hhNm0EbwizA=;
        b=H7rSB/yETpFpPp4hHA1ref8rgLttAlTW1MJafMGea1h7v3v86Gm4N7GKUIs0RpBzDo
         +n6ICohfabnU1FilbVQtbp6y5/bL6yCDe9DRgct1jC58pZSahUztn9SBBASh5eWdLAkO
         gwH01dLiLoein8QH2hzYy/GlwXSRkunomdESSjALYlaRqHtqq4vyWu08iPiIIrvBxtgk
         QSRva1PVm9h8jsKNNduf1KtY1hbvnIU9ObFbCvqVn39X+wOGqmdKPa+m/UF9DreDyCyY
         yG68Q3Mddl+EJVelK+HrTx633IBMf66pdWrxBzb//m2x4MU5AyTt0+JGtabE9hM+Kgsw
         Ezzg==
X-Forwarded-Encrypted: i=1; AL+hErEX6AmR6F4+zgg8Lwy3Wh9h5UW79OOSkNbeb0Yplvdl119vwPeOu6IUeHK+OxweKm/shcjuqIRhTBYDyyQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gNSR0n2QAPblgty5ayUpktnHfToBUdj4hJPAJp7yq8uWtEs0s
	vRP+AA6jHEDq4rFYVtCmssTqdgZuVg58B+7gW7FOmBdu2gVNFA4rKhY1ecLk+aMcjAY+IYJZP6Q
	ztNULiSjvMFkYwjlQFs4HEHEcjQd3MvtvcU6+t2YHS9tTBy+SU1k93zU0Gb/dwdBwv9GQ4ZD1WQ
	w=
X-Gm-Gg: AZFdTZehx+C6L3uq8df2L82jsn3NrlFWmUWA6Q2cPce7azmJsiEpVOGX6+FNPKgUJZ1
	7xq8MqsX4q6iIcxgCbmXaHi2xb5rpQU3inqnwRCvMTUExbh96eiQGr/p70joTgIOtFS/wSGx+HJ
	MkmxNS10AVqPqCpCy6dURioRqUX3jbDbjfr6m5lHBkF8KWUqmuu3ZPP5hNioH7E+ylQa19hJPWr
	DfoL/GdCtWPqA0B/sGcyZA9U4YddTl2Y/sMceCSyiNnm4WZfKjyS8UDhTiMQWwpD4dvQYrk7BdB
	vt2FyimB1VeoBgUKmSwSdK19+7ENdoen0Ae4dfa6IrmvqimF4v8w/+ZGK6NgFOLvMqDO62TQOOs
	HW5Y0NZuoGRhTgnK+buJ6Zyro5CPE9Wd/LW1j1e7rtUvjHM16Ci6DzsyoEBvqLVY17VL2RuDPxy
	7MfI9b9K3BNHmoBdEjkS/RZ5v4ufEW7adUDQfJ
X-Received: by 2002:a05:620a:4451:b0:949:6841:60d4 with SMTP id af79cd13be357-94a827e0aeemr2018773285a.24.1796728088223;
        Tue, 08 Dec 2026 03:08:08 -0800 (PST)
X-Received: by 2002:a05:620a:4451:b0:949:6841:60d4 with SMTP id af79cd13be357-94a827e0aeemr2018769285a.24.1796728087654;
        Tue, 08 Dec 2026 03:08:07 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.08.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:08:07 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:52 +0800
Subject: [PATCH v10 28/31] drm/msm/dp: select MST stream bpp during atomic
 check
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
Message-Id: <20261208-msm-dp-mst-v10-28-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=10693;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=A1lDG/IWcQDmxpz+TxbmaHkAldXAD0wh5VNbvILC/2U=;
 b=R0uppkgo1jNRypROxHZVYe7nYTvUrnvzuDUybzSBp+9H4IpGpCD/BMiJjAiaHk7mG44qUY1Rt
 BLSSi/FEyrcAj1yNlvD72hTSIkaPGmxNxbbvHrWVTaruPPEmwVmIHok
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX4LRQoo8J33be
 TuGgZsktxGw91EFmMy9adXAkF0uzXbgVnOQXuMlveXcLa8aoRQjdaWo48C1YrnXYGHjh+fYb0Gg
 fNtWNEH1NJPRpGoiaZgw6bMDoIREiuM=
X-Proofpoint-ORIG-GUID: 5UOHtYcuKWevgwBby-gv-ZQO-vXCeKDb
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17e519 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=xV3RqvF6S2BZs-veEJoA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: 5UOHtYcuKWevgwBby-gv-ZQO-vXCeKDb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX7OsLNbjER97z
 LfJ7fM6uLGjoLF/nC+51zmnrxsg2E3cQapSYTNeN7TNVxA53dMLR1IH9rAU2/BM9ngg5VwGEJDi
 smsxRTj38+MMC5CLKzLe2JszgC+PcIm2gId95kf2L5bpAtIy9HfMmSMDFh9upqPScpd0U7lU3nT
 Di31UmIfFfkknhpBfvqSy4L2rHpj/3XZyMrD31gyFjhK5uf/ZCsULw7tnoUDISicG70zEfeKkH3
 MsSm/BG8jJjuOklKCt26jRnGntGSP4xQM6110gAoAawwB4AXt9P2LJUe3N6vYSLSqrO8how4iQS
 jLBfJhYiEYWfjzppcFbjes64eYP+LFdEXbb4L0qw6QckyuIEfopn541RH+X6suwedYFv465fPUJ
 Ba7MmfW0Paj4Y/aZceYwC6kNsp3R+BziwEbZCuGgJ5srBwMVkXzCw97bPJG5QAOVUGYzIsZivXl
 Okvf6gCLC7HxxlZ6UfQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

MST streams share one link, so each stream reserves a share of the
link's time slots during the atomic check, sized from the bpp the stream
will be driven at. That size was derived from the sink's bit depth,
without checking that it fits the bandwidth of the MST port or the time
slots left on the link. When it does not fit, the modeset fails rather
than driving the stream at a lower bpp.

Try 30, 24 and 18 bpp in turn and take the first one that fits. This is
the sequence msm_dp_panel_get_supported_bpp() already walks for SST,
where the whole link belongs to a single stream. Carry the selected bpp
in a connector state subclass so the commit programs the bpp the
reservation was sized for.

drm_dp_atomic_find_time_slots() only records the request and does not
report a full link, so compare the time slots it returns against the
ones the link has. The aggregate limits are verified later by
drm_dp_mst_atomic_check().

Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c |  22 ++++---
 drivers/gpu/drm/msm/dp/dp_display.h |   3 +-
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 119 ++++++++++++++++++++++++++++++++----
 3 files changed, 122 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 30a4ddceba4a..1e34345d124a 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -697,17 +697,19 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 
 static int msm_dp_display_set_mode(struct msm_dp *msm_dp_display,
 				   const struct drm_display_mode *adjusted_mode,
-				   struct msm_dp_panel *msm_dp_panel)
+				   struct msm_dp_panel *msm_dp_panel,
+				   u32 bpp)
 {
 	struct msm_dp_display_private *dp;
-	u32 bpp;
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
-	if (msm_dp_display_check_video_test(msm_dp_display))
-		bpp = msm_dp_display_get_test_bpp(msm_dp_display);
-	else
-		bpp = msm_dp_panel->connector->display_info.bpc * 3;
+	if (!bpp) {
+		if (msm_dp_display_check_video_test(msm_dp_display))
+			bpp = msm_dp_display_get_test_bpp(msm_dp_display);
+		else
+			bpp = msm_dp_panel->connector->display_info.bpc * 3;
+	}
 
 	msm_dp_panel_init_panel_info(msm_dp_panel, adjusted_mode, bpp ? bpp : 24);
 
@@ -1607,7 +1609,8 @@ int msm_dp_modeset_init(struct msm_dp *msm_dp_display, struct drm_device *dev,
 int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
 				   struct drm_atomic_commit *state,
 				   struct drm_encoder *drm_encoder,
-				   struct msm_dp_panel *msm_dp_panel)
+				   struct msm_dp_panel *msm_dp_panel,
+				   u32 bpp)
 {
 	struct drm_crtc *crtc;
 	struct drm_crtc_state *crtc_state;
@@ -1617,7 +1620,8 @@ int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
 		return 0;
 	crtc_state = drm_atomic_get_new_crtc_state(state, crtc);
 
-	return msm_dp_display_set_mode(msm_dp_display, &crtc_state->adjusted_mode, msm_dp_panel);
+	return msm_dp_display_set_mode(msm_dp_display, &crtc_state->adjusted_mode,
+				       msm_dp_panel, bpp);
 }
 
 void msm_dp_display_atomic_pre_enable(struct msm_dp *msm_dp_display,
@@ -1629,7 +1633,7 @@ void msm_dp_display_atomic_pre_enable(struct msm_dp *msm_dp_display,
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
 	rc = msm_dp_display_set_mode_helper(msm_dp_display, state,
-					    msm_dp_display->bridge->encoder, dp->panel);
+					    msm_dp_display->bridge->encoder, dp->panel, 0);
 	if (rc) {
 		DRM_ERROR("Failed to perform a mode set, rc=%d\n", rc);
 		return;
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index 5f94755f7d1b..ee7ef45f5527 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -57,7 +57,8 @@ void msm_dp_display_atomic_post_disable_helper(struct msm_dp *msm_dp_display,
 int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
 				   struct drm_atomic_commit *state,
 				   struct drm_encoder *drm_encoder,
-				   struct msm_dp_panel *msm_dp_panel);
+				   struct msm_dp_panel *msm_dp_panel,
+				   u32 bpp);
 int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display);
 void msm_dp_display_unprepare(struct msm_dp *dp);
 
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index 0347a9456d62..a551602a8b72 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -24,6 +24,14 @@ struct msm_dp_mst_connector {
 	struct msm_dp_mst *dp_mst;
 };
 
+struct msm_dp_mst_connector_state {
+	struct drm_connector_state base;
+	u32 bpp;
+};
+
+#define to_msm_dp_mst_connector_state(x) \
+	container_of((x), struct msm_dp_mst_connector_state, base)
+
 struct msm_dp_mst_encoder {
 	struct drm_encoder *enc;
 	int stream_id;
@@ -52,12 +60,54 @@ static void dp_mst_connector_destroy(struct drm_connector *connector)
 	kfree(mst_conn);
 }
 
+static struct drm_connector_state *
+msm_dp_mst_connector_create_state(struct drm_connector *connector)
+{
+	struct msm_dp_mst_connector_state *mst_state;
+
+	mst_state = kzalloc_obj(*mst_state);
+	if (!mst_state)
+		return ERR_PTR(-ENOMEM);
+
+	__drm_atomic_helper_connector_state_init(&mst_state->base, connector);
+
+	return &mst_state->base;
+}
+
+static struct drm_connector_state *
+msm_dp_mst_connector_duplicate_state(struct drm_connector *connector)
+{
+	struct msm_dp_mst_connector_state *old_state, *new_state;
+
+	if (drm_WARN_ON(connector->dev, !connector->state))
+		return NULL;
+
+	old_state = to_msm_dp_mst_connector_state(connector->state);
+	new_state = kmemdup(old_state, sizeof(*new_state), GFP_KERNEL);
+	if (!new_state)
+		return NULL;
+
+	__drm_atomic_helper_connector_duplicate_state(connector, &new_state->base);
+
+	return &new_state->base;
+}
+
+static void msm_dp_mst_connector_destroy_state(struct drm_connector *connector,
+					       struct drm_connector_state *state)
+{
+	struct msm_dp_mst_connector_state *mst_state =
+		to_msm_dp_mst_connector_state(state);
+
+	__drm_atomic_helper_connector_destroy_state(&mst_state->base);
+	kfree(mst_state);
+}
+
 static const struct drm_connector_funcs msm_dp_drm_mst_connector_funcs = {
-	.atomic_create_state = drm_atomic_helper_connector_create_state,
+	.atomic_create_state = msm_dp_mst_connector_create_state,
 	.destroy = dp_mst_connector_destroy,
 	.fill_modes = drm_helper_probe_single_connector_modes,
-	.atomic_duplicate_state = drm_atomic_helper_connector_duplicate_state,
-	.atomic_destroy_state = drm_atomic_helper_connector_destroy_state,
+	.atomic_duplicate_state = msm_dp_mst_connector_duplicate_state,
+	.atomic_destroy_state = msm_dp_mst_connector_destroy_state,
 };
 
 /* DP MST Connector OPs */
@@ -143,6 +193,42 @@ static int msm_dp_mst_connector_atomic_check(struct drm_connector *connector,
 	return drm_dp_atomic_release_time_slots(state, &mst->mst_mgr, mst_conn->mst_port);
 }
 
+static int msm_dp_mst_select_bpp(struct drm_atomic_commit *state,
+				 struct msm_dp_mst *mst,
+				 const struct drm_dp_mst_topology_state *mst_state,
+				 struct drm_dp_mst_port *port,
+				 const struct drm_display_mode *mode,
+				 u32 max_bpp, u32 *bpp)
+{
+	static const u32 bpps[] = { 30, 24, 18 };
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(bpps); i++) {
+		int pbn, slots;
+
+		if (bpps[i] > max_bpp)
+			continue;
+
+		pbn = drm_dp_calc_pbn_mode(mode->clock, bpps[i] << 4);
+		if (pbn > port->full_pbn)
+			continue;
+
+		slots = drm_dp_atomic_find_time_slots(state, &mst->mst_mgr, port, pbn);
+		if (slots < 0)
+			return slots;
+
+		if (slots <= mst_state->total_avail_slots) {
+			drm_dbg_kms(mst->msm_dp->drm_dev,
+				    "[MST] bpp=%u pbn=%d slots=%d\n",
+				    bpps[i], pbn, slots);
+			*bpp = bpps[i];
+			return 0;
+		}
+	}
+
+	return -ENOSPC;
+}
+
 static struct msm_dp_panel *msm_dp_mst_panel_from_encoder(struct msm_dp_mst *mst,
 							   struct drm_encoder *enc)
 {
@@ -205,6 +291,9 @@ void msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 		drm_atomic_get_new_mst_topology_state(state, &mst->mst_mgr);
 	struct drm_dp_mst_atomic_payload *payload =
 		drm_atomic_get_mst_payload_state(mst_state, port);
+	struct msm_dp_mst_connector_state *mst_conn_state =
+		to_msm_dp_mst_connector_state(drm_atomic_get_new_connector_state(state,
+									 connector));
 	struct msm_dp_mst_slot_info slots[DP_STREAM_MAX] = {};
 	int rc;
 
@@ -213,7 +302,8 @@ void msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 	drm_connector_get(connector);
 	panel->connector = connector;
 
-	rc = msm_dp_display_set_mode_helper(dp_display, state, encoder, panel);
+	rc = msm_dp_display_set_mode_helper(dp_display, state, encoder, panel,
+					mst_conn_state->bpp);
 	if (rc) {
 		drm_err(dp_display->drm_dev,
 			"[MST] stream:%u set_mode failed rc=%d\n", panel->stream_id, rc);
@@ -332,9 +422,12 @@ int msm_dp_mst_stream_atomic_check(struct drm_encoder *enc,
 				   struct drm_connector_state *conn_state)
 {
 	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(conn_state->connector);
+	struct msm_dp_mst_connector_state *mst_conn_state =
+		to_msm_dp_mst_connector_state(conn_state);
 	struct msm_dp_mst *mst = mst_conn->dp_mst;
 	struct drm_dp_mst_topology_state *mst_state;
-	int bpp, pbn, slots;
+	u32 bpp, max_bpp;
+	int rc;
 
 	if (!conn_state->crtc)
 		return 0;
@@ -342,9 +435,6 @@ int msm_dp_mst_stream_atomic_check(struct drm_encoder *enc,
 	if (!drm_atomic_crtc_needs_modeset(crtc_state) || !crtc_state->enable)
 		return 0;
 
-	bpp = (conn_state->connector->display_info.bpc * 3) ?: 24; /* fallback: assume 8bpc */
-	pbn = drm_dp_calc_pbn_mode(crtc_state->mode.clock, bpp << 4);
-
 	mst_state = drm_atomic_get_mst_topology_state(crtc_state->state, &mst->mst_mgr);
 	if (IS_ERR(mst_state))
 		return PTR_ERR(mst_state);
@@ -355,10 +445,15 @@ int msm_dp_mst_stream_atomic_check(struct drm_encoder *enc,
 						 mst->link->link_caps.num_lanes);
 	}
 
-	slots = drm_dp_atomic_find_time_slots(crtc_state->state, &mst->mst_mgr,
-					      mst_conn->mst_port, pbn);
-	if (slots < 0)
-		return slots;
+	max_bpp = clamp(conn_state->connector->display_info.bpc ?: 8, 6, 10) * 3;
+
+	rc = msm_dp_mst_select_bpp(crtc_state->state, mst, mst_state,
+				   mst_conn->mst_port, &crtc_state->adjusted_mode,
+				   max_bpp, &bpp);
+	if (rc)
+		return rc;
+
+	mst_conn_state->bpp = bpp;
 
 	return 0;
 }

-- 
2.43.0

