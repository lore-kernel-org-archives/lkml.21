Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773913;
	b=ATAK+2vkEFGfNrMqYdYO1H92ehpCX3hFY2JxJvspFG+PZjNp0/AgdAmHrx51lqp1HgGX
	 ZPBATIcxwGqbhs1O6tR927/WNXwev9tE8XzUuZEYtBFbP67sdRwVqA3biFCVuV/urU1Ew
	 Rs34wf4RgIp5u3FlxddxFit2ZKUsrmYamvz/Tf1Mud1kTnIoIprvCE4j97KXDe3ISFkmm
	 jtYaIfbLoeSUL5SN41G0+zFtsKuSR+Pa7aJ1JOb7IA6OzcSu5/npvcEBwW+LUW/+5U2xS
	 xE8x6rGjiXc8OQZhP0Oo5/qkNhi2QWUmVzJUakdJDGfOpO5WuClpXMh2cAzqseb3wWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eS6wXlXXnrPmz7nmLSg810VDP9I3+mq/QvqC/Vzvfds=;
	b=J5tTBBwE2tn35PFrjCnRLbuIAW2lhjg74FSJMdBe/JeEY0bQAXTSJYLDbL24HIE7rt2S
	 Pifm2OH9vta/FSNM7TDWJ0OIyAIGqWi+Goy6sJ2Jwkts6XtSmazooNMid0x/Q3NEARG9C
	 Euttoc/43hVik/DGZfm+WJrms+UFX5oRlhUagKDC+O6u3rnELbHfrV1v1xdCoX8YfgrWK
	 SZl5hqSdosODA15Vqz7tHR7PCMdzIl2DZ0seY+0Y1odkCm7hBzbKIaYystKb2p/qDKiB4
	 QR1RftTbkd7Z1ZrEBrC1a/tyiDYXSsMLI8xJRQPTWpGoO1DO1NrXZrjLv7kobBdcohw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H1ePIsS6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VS9mozTV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD6C606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BD6C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H1ePIsS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VS9mozTV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9oxHe150674
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eS6wXlXXnrPmz7nmLSg810VDP9I3+mq/QvqC/Vzvfds=; b=H1ePIsS6CX/GaLKx
	qi8aDDb0zsh9jbglQQeryLDTmmOvhJNK75G3WSEnQP5AcG0NfPnOJHV6qYsDf1op
	YXiep5+DVxBcFj5s4gdJt8yIsLs1S6DbOKuhviwMi+BXTtSOKL9ID8WLBvcBFrqG
	J4D2UTiCWSqJmYvqKYYW7JkX16/u7Idn7aerOIiqiKLM2otI77PyHf2iTzWaCCyK
	+KXaRfmAKlvamk5f8ohMHQKdEifNI8T0AOssaWYYilJ7C5BX/2BzH6JeULhya7N5
	f6YgtilPwJpAGiyfMVwQdfHUldXm93P8rMbXUndV3Cd+vDAJg1/xJWnUr8pyZU16
	uvWifQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hu7gd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:30 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1dd962a3eso3544603a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773910; x=1798378710; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eS6wXlXXnrPmz7nmLSg810VDP9I3+mq/QvqC/Vzvfds=;
        b=VS9mozTV55csU6H18o20ggcPIiuqvQv7cJcgsqMC+rXGd+lvxL7MTUuh3GTVDYiEpI
         3F8w+Cnagf1cpshpdmlGgPiwXQfiU4KPKmrOccKD7PtaVBC1SfSu2UcjAO+znzFRUWl+
         fcm6eA8E20qDY7sxQZ/BLkZuWAtAN1l9lc6RfMy3E+OqMjFsataHxKqkLXWsIQbtz0u6
         kbnAf/cWxj4d1YSZlH+tAIB02J9GCY0CHPhBIvYsnNcyNhbWlnwfgB4NbOw9kf7+avsS
         IikY/3nTnknyelFdlTkIlQlbd/jY0zP8JwZi7u/OKIkj/FGs5cZiNj0e+j99Pu5zkBgI
         hOCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773910; x=1798378710;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eS6wXlXXnrPmz7nmLSg810VDP9I3+mq/QvqC/Vzvfds=;
        b=K8OYu9e8xPDNhF6wtsJZ3mNZGtChhzE2z9G8Jn10kMOKW/35SD3xWOAMxAh7/tnqE+
         oVZAch+tAtnymZYA3NO+GAeXDKNKdVBHVezwUpeizaAlC5F+8Rdg2y5qw3dtlWZJ2F4x
         Fxy7FSNagzSGX82gtACJLLDxU635nI6r5T2dNps78bseEZM1Y9ZvxOKJ1ib9lrTqDGRm
         HNPCDwIpt8WcIkmpFoJ/tdsgkR5F75aUrLS2QSh9TtiQNIpfzEbyyw+ZYCqvos2q6Z2G
         LgdhH1ePi6lWpAg+mi+/FNSAXZ6bh5gUjy5saYAfHExwmrq1VaV13pPRl1z5TjwRcUV6
         I9cA==
X-Forwarded-Encrypted: i=1; AL+hErFLK8uzYDk35rQOd64RrvUCCmuP9TUSweJMeHcDhF7+RQFEAhD7NNSX/QY1xEHaEl6Xz0+HRmHa+Y1cSC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEazdJrr+OKEGyoT9/V01kc/9p2fcbliHx5reZyz8vZsq36+1hO
	7rzdgQO+Yhl1GUERf5mbl4/T29+KKagiBQHYVRQSPG8Z7LioZC0T1oTmGJW4hKlgjhIWY7b9BiR
	Zwrg5PsRbHZqJbGlBEpozGzp8KxF6wMtExHYxHbIHQBqXV/+YQf1ymG30IL6YDba5/Jo=
X-Gm-Gg: AZFdTZfCpsTLJVM7r0G/w11+vP4uqmXfwYPeIsIrH2NVeHVwGL9zHWMQ/q8lHQgZF/3
	mOJhnDhZAjS7vbb2mrPjIn/RCbtUrqNyWsxT2UcXG5q/bVhXnNeksmtRHTr/mozH8AxUxFvOFUq
	DVYFpPwNRydGUWSsPmt+o+RjdfR3CkhIBP6iw+bZ+BUIQvAOf1s0/zJcxNGutQb35NtYcqdhZmp
	LC4RK1yCnhbqjdiupDW3zlCowJR0qmEjKShaKhumfUd3PUmSXiv4sZvBblL+S5YcevnDptoJLsk
	0IJ70rDVT7cCu1A8kFw9PTInAJGq5+L7wIJvNGLyhXAMjNwJHSWSR30Yx2FxkEJ+ANuG0ngHjPQ
	xjdyOzSxzRIWmINJoDgt+xIZSD9A57qjdTZXiDJ+6LGVx1cYwWDBq5ePHXD+rfVukHRBbQRcbYF
	MJaJbUFzF/j0dpQlxbRc7r
X-Received: by 2002:a17:90b:1d51:b0:3b9:3017:2b56 with SMTP id 98e67ed59e1d1-3b9b69225e1mr3350269a91.46.1797773909933;
        Sun, 20 Dec 2026 05:38:29 -0800 (PST)
X-Received: by 2002:a17:90b:1d51:b0:3b9:3017:2b56 with SMTP id 98e67ed59e1d1-3b9b69225e1mr3350249a91.46.1797773909438;
        Sun, 20 Dec 2026 05:38:29 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:38:29 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:12 +0530
Subject: [PATCH v2 01/15] drm/msm/dp: add configure mainlink_levels base on
 lane number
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-1-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=2593;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=P5B/7x2gCp1Mj1p+mJOpvVdXkVkseKH0xj0uZC3WfRE=;
 b=/CptKRUBiFsWRN9grM0IdYfjNb3jllhSHdDwt49OfppadNUXnmJbMqgjYB76gFCWmat3XgJep
 hfXPwQ/WIt0CEqrKMwUMwRiIYHBIZ1+jEp2JHbswfSbJulqtFZtv1vZ
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: 9BsFKg79BQtpUxIOJD1upx29b6A5Zs9W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX0oKyZ1RzrtAe
 drAizHgUJlo2loDrgDrJARplOI+YWu+i+tnhgVp0dFc5KxE939Fid8UBUx5Zcia0qtOYuN0zmwj
 4kWKaNBpFot5x1RpttF1GOR+4T/KhA4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXwM5jd8SNyks6
 ziA6fiP3xT/TJrz2+OlLWRaCb/DS5cSUZ2hXDVU5A9F9y/74jq+2c1reMDPZW0+vWbVLIFo5p1O
 +mBQN/SKExukQW2cNznzTTSdNdNAwLpLEDv5FZ0gghPGFlKjn5AO9Foi5/rUNqgK+JalbyAHiQr
 78nFjFNTbEsXRJr/vHxB/EN/0GzO9OHMfjaCKPiLwd+WH+WWEPxM+DGcgaWrt/lH97D/RuXLxo5
 3eloK2M1FEf/bSz1yHUztO5WsVDooLidT6KMYtAb5Nk3kc9lfkj/xnu5lkjcKIr0M5zhf/sHq6e
 RDaxtmdBC954TtJg0EIxwBj/MX6x4Hp4BhXWiaC7OIgciLtdKAFONvoxATfngpJpGEg/JqtS1Ub
 KQBJ13NOxTvF7SLWFDiC6Hiiu+YPQ6RGbn8B580BoNKk9IPX7g9xl8ArVToavvFnELb+dQdrLra
 CSJtqdrpQihc+SYPxxQ==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b27da57 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=QcUkzNckRiHx3UJQ_0oA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: 9BsFKg79BQtpUxIOJD1upx29b6A5Zs9W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

From: Kuogee Hsieh <quic_khsieh@quicinc.com>

Mainlink_levels determined when two actions to take place by hardware,
a new BS sequence due to start of video and a static HW MVID is sent
to panel. This patch add function to configure mainlink level properly
base on lane number.

Signed-off-by: Kuogee Hsieh <quic_khsieh@quicinc.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 25 +++++++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_reg.h  |  4 ++++
 2 files changed, 29 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 30d3ed89fa0b..8a6c600b1242 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -498,6 +498,30 @@ static void msm_dp_ctrl_mainlink_enable(struct msm_dp_ctrl_private *ctrl)
 	msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, mainlink_ctrl);
 }
 
+static void msm_dp_ctrl_configure_mainlink_levels(struct msm_dp_ctrl_private *ctrl)
+{
+	u32 value, safe_to_exit_level;
+
+	switch (ctrl->link->link_params.num_lanes) {
+	case 4:
+		safe_to_exit_level = DP_MAINLINK_SAFE_TO_EXIT_LEVEL_4_LANES;
+		break;
+	case 2:
+		safe_to_exit_level = DP_MAINLINK_SAFE_TO_EXIT_LEVEL_2_LANES;
+		break;
+	case 1:
+		safe_to_exit_level = DP_MAINLINK_SAFE_TO_EXIT_LEVEL_1_LANE;
+		break;
+	default:
+		return;
+	}
+
+	value = msm_dp_read_link(ctrl, REG_DP_MAINLINK_LEVELS);
+	value &= ~DP_MAINLINK_SAFE_TO_EXIT_LEVEL;
+	value |= FIELD_PREP(DP_MAINLINK_SAFE_TO_EXIT_LEVEL, safe_to_exit_level);
+	msm_dp_write_link(ctrl, REG_DP_MAINLINK_LEVELS, value);
+}
+
 static void msm_dp_ctrl_mainlink_disable(struct msm_dp_ctrl_private *ctrl)
 {
 	u32 mainlink_ctrl;
@@ -1915,6 +1939,7 @@ static int msm_dp_ctrl_setup_main_link(struct msm_dp_ctrl_private *ctrl,
 {
 	int ret = 0;
 
+	msm_dp_ctrl_configure_mainlink_levels(ctrl);
 	msm_dp_ctrl_mainlink_enable(ctrl);
 
 	if (ctrl->link->sink_request & DP_TEST_LINK_PHY_TEST_PATTERN)
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index 36cfd94ac162..a82261c7a19b 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -203,6 +203,10 @@
 #define DP_MAINLINK_READY_LINK_TRAINING_SHIFT	(0x00000003)
 
 #define REG_DP_MAINLINK_LEVELS			(0x00000044)
+#define DP_MAINLINK_SAFE_TO_EXIT_LEVEL		GENMASK(4, 0)
+#define DP_MAINLINK_SAFE_TO_EXIT_LEVEL_1_LANE	14
+#define DP_MAINLINK_SAFE_TO_EXIT_LEVEL_2_LANES	8
+#define DP_MAINLINK_SAFE_TO_EXIT_LEVEL_4_LANES	5
 #define DP_MAINLINK_SAFE_TO_EXIT_LEVEL_2	(0x00000002)
 
 

-- 
2.34.1

