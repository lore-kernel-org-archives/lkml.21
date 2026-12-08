Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728035;
	b=luUj4KywWctz/FbhArCv4Wzub9iyvr6iGygOCTAdB71Ple0BHmefztuGo/e/YQdt0b7l
	 Rm2/Z5f23Ui1PZsh3mzVsLAAo4gVOMnNMShy8jbnq7SD1mEfM+EArb11HRLf4Jo90duvS
	 T5CQI5RoJZ3VHb1AEstAVhbTxxwOWN0S5LjW0zxJ3D+Z/7GnmrJ+UxuX4yBmFGJzS7zS2
	 g4/w7QvrUysFe2/QoH1YjO3iu5zRCq/BSmm4JYAGzix6jOTSZrzYMnCMPIWknFoTGPrb6
	 2z5Fc/vfH27FzcEQDNLx7V/8jPS86HOtNBkWNZ05fML6FYjhKrPw0sXhSJT6WFqAjJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hzoC0OkWSjWZAOuIoB45jYNq8eGxit3xDVLk3GTMFao=;
	b=LyvkMs9+8FX747LSl6LUdLJ6fdjGRzDsN0PZae2ctwYwpwRer5Y7Rw3wlG7cNwqN7y5d
	 v6vTYCUFomo4xAzwYhI1WqM6+aVdmpkqSJUka4Xk5yWB8gV2UPn0bKe7xe1g6S7tE0FU5
	 600+rguwOa1BoHm3IcoTCeOveDv4t6jPV8MezUxIAJFFl1gWSrihMaxgU9IE+DW1qvMx1
	 cpwwswwWA1Zdl4pCO4UkSfPwUGSjbK6rhEX24LCWCn/oYY9bqJXqEJnJ2AXDWvuCxrImn
	 56ZwyGuCDPL9gOh6j6zsBEgbHNcWq55fFb6MYpws+NBz4vtQXVXf/xy6/Svw1pPOYow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="F/mgfSzp";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GEpJ9KZK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56075606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56075606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F/mgfSzp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GEpJ9KZK
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OCdG1432244
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:07:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hzoC0OkWSjWZAOuIoB45jYNq8eGxit3xDVLk3GTMFao=; b=F/mgfSzpKKmbkuLu
	aRNVoD7Fo1UKKpfhNQsJNeO2feTh0776YGID6LFtxndgzarTpl4TjZ/D39wdFoKa
	9F1KrichgWHOjluR9N9N/2SjbSK59rDNMxQtb1YYEd+7i7jbDzY1FUuMWLFBFLSR
	U09MxAoRQKlunBF+2lib0EnhSoOzsnMX0EuMl6H+cB8VC1sqbjhlUhFOknRZNpd+
	RTSMlYe7Xal/jZvIJ4kf8vVSanvGolN0MEY7CTzuW9N1DRDKblTlAFoS8rD7X4so
	VI2S1i1i397e6NIprVFGZ8oU1GHFI8NUqQ6BkN3dR6RJfkUm2sC1lpAC0YSpSxUC
	ESR0+g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8sfr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a75bc3bf3so663906285a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728032; x=1797332832; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzoC0OkWSjWZAOuIoB45jYNq8eGxit3xDVLk3GTMFao=;
        b=GEpJ9KZKBnhXKqIg/ep35ak+j4O0WK7I7tYXvimozOlsWzldXUEYBRGeCnK+gOZf9x
         oTaww5SI5OQniNI/ywX2qpcnGzohr08OltC+V63YlQ75X168foXzoIPa0cjoTNpXMx++
         b0mzPpWHYCndifjRbTI1AeRzWKttABZxSX+PBVqRgQhzPaWRA35UinRFJ9O4xUDjcs6f
         lbq7xZSMeKcEuOizzxxyF9EPje8XabPkQ1MwY8phJRkcvQK3JOw3kA1qHbix1RUqvbXs
         ILQqHZ3hH5JbToY3cjLBpPSPhX51RGu1vligXfOWfmhyfbGUZoI6dmaF88j2II3E4H2d
         vBWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728032; x=1797332832;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzoC0OkWSjWZAOuIoB45jYNq8eGxit3xDVLk3GTMFao=;
        b=VHXraws5/Zp1GrsFcOUyUuP4T1MrU8fJ42bdCofA2yRdq9hqWQmqGRoNnIi36m7Yf+
         QaHCgeIyYIotoN5glhdjimbpRT3W45ngy6aLcb/fqLCriEy0NrXuKlEhUKr87GbN9agI
         +U7v/4groLmDpQW/T+rkD1MY6u7GwHtlm7e8/xXzfili3osKvpr09j0aaaG9Lf+q5ViW
         59977qMaeQKkjgb0cc+WOvMCYYvzhDKraybwmamQmFYuLv5qE/SM1ZV5PC9nVrrQavXQ
         MLtNo9lz+6o2+HHZv8WbTOJZakin0rHICp3PE3iB1o2R2J7KPHt8W8xOOZwrgCCNvH8v
         KCKQ==
X-Forwarded-Encrypted: i=1; AL+hErGKODpZTEsFsWOpQOkp197ZpTdAwKdvwlghYZMfBbMvI+4g4U0WEa8LnimH5ykl35Mxuf6HDhUh7DlOmHQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Q7qCBI2PHCxwCMXrq6Jr3Hpukiog4lFEtvBmc6b5SwOPsprT7
	x8BrcrXnM3HBJLcRKg4pbxFRkezbPjnBSPPrzNu1KjdtI1zirlujF9mQ2QzUd6jqzzoAQhGGRH2
	koCsU2nDosiFg8oLVmKDydmUpZ7LGqks6y+5uDe1dIvLSlaBCVpIzK5tUkwng1KsIHt0Pu6Xp39
	g=
X-Gm-Gg: AZFdTZcFQ3gWqklvZw28Nt6z2O3tAOYx8CPLfztQGjOE8WAGiznxcTcLsgXvezuvk5E
	b4Ui3FWJsKbXl8zuWkM88wHU7wXeYr03XVmcW1At/CgY+P6A3AG5dD2J4p3gQBNAPd98Y2RwJYW
	8O/pW+/C3te4QAGrm2g1RjHyxBI7+Tla2RsuqxHN5/knwe2sXkhn9Bbf2+GM2N8qmZmyQNmnzYR
	hpIjrxjc1cbTe+MvORSYqvYNR0zMZrE6vF2TKSbeWZ2gZ2hmj+Saj9IEJKsGVbHUgITK60mrDUN
	Iq3u6OZHwD1XHX/eSA2byf3rGx6ehM2871fZHtLh8ops705BwUsJbDLUDdfKzwo3jx6itqXmc7E
	1K02KH+QIuxyK4jM74auch3LGSO0SReeduzvt7U4pXayAzc1YQp0fCoszKZZ2ViN2kaDa3Dpq/u
	da4tEdf8MwwU2Y9p/N7qwLHktSBAejb5DI2xST
X-Received: by 2002:a05:620a:46a9:b0:949:7b7e:c101 with SMTP id af79cd13be357-94a82692c6emr1927954485a.6.1796728032097;
        Tue, 08 Dec 2026 03:07:12 -0800 (PST)
X-Received: by 2002:a05:620a:46a9:b0:949:7b7e:c101 with SMTP id af79cd13be357-94a82692c6emr1927948385a.6.1796728031396;
        Tue, 08 Dec 2026 03:07:11 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:11 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:41 +0800
Subject: [PATCH v10 17/31] drm/msm/dp: move link capabilities to dp_link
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
Message-Id: <20261208-msm-dp-mst-v10-17-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=8871;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=L9CiFa31pEHM6yTao7ePBF6l8zDYsTQvvZ8BMD5trn4=;
 b=YSS4j76GGac4whIO+h4hEuezjr94YrU5/mXXKrGwoFPl5KfHBYBSnOLvGR3yiZz26/VY7urNO
 wbprnSPW1flD2HjLXHMI84ichymgf8W8oaEPOZUwtwHSDOFuQ8kyxvt
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX4ExKmHWuzsa8
 KzAJyTeuNPCBKaP208quouD4rYcFAkfUpQWgy2JOIw6F/AHbPCHMW1zKJuRA2KifEvJFRySpLRp
 oZMYd+nSiKT2vPQzYLcbFHwfIZ71sEQ=
X-Proofpoint-GUID: LG_QklhMjiKh_Wvl-3dvoJzhqOapOAJz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX1UWWHkAgpPUY
 I5vhJfrKTjNn0GkmLmDv2b3Y3a+2cLz/lekGiw1kXlWgjJY+mdPzH0THfBL1lSqkjKslaYqr7jL
 hVThfEq2nrG94P5RCjIHo1AdBmyCch+fokcI/QVZ5oP4Lep9B2RnshxeVz7cZrwjrnpDzTuq/Ys
 O/5CJrF9oTQt9mj4kXKqLXHQYyzW/RDd+U9u2V0qVIbTU8SnBFH7ESqJp6PvTRTKECUOFOxnTIA
 N0eMCIlzW6GHIMhVydzdGXVurYrAHC7/S2bjev/qUmVs9QHkpuYT4ktIkx/4SAhKMTKgNGJfuCp
 7luYFLqRVJa4t8Fdn0BSP1Ym4eZtBmxGbXxXNlCauO7d9RzIzKFdhD8QE5RfdJuX07Fbt3ZGE+i
 UcMJwW6P+pLXFjw3NBwy7FVR5ydUDGK+FHEy7uBVnsqvLwFCFXDW6oi2O2KXVvh/kmHKnS+hoHt
 yadGcpGM1uf4fboKKDw==
X-Proofpoint-ORIG-GUID: LG_QklhMjiKh_Wvl-3dvoJzhqOapOAJz
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17e4e2 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=_PXc0LwuVPefzUNtRYsA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

Link rate, lane count and VSC SDP support describe capabilities of
the physical DP link rather than an individual panel.

While SST has only one panel per link, MST creates multiple stream
panels sharing the same upstream link. Keeping link capabilities in
struct msm_dp_panel would require each stream panel to maintain a copy
of the same link state, mixing shared link capabilities with per-panel
state.

Move the capabilities to struct msm_dp_link so that SST and MST use
the same link state. Rename link_info to link_caps to distinguish the
link capabilities from link_params used during link training.

Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    |  6 +++---
 drivers/gpu/drm/msm/dp/dp_debug.c   |  6 +++---
 drivers/gpu/drm/msm/dp/dp_display.c |  8 ++++----
 drivers/gpu/drm/msm/dp/dp_link.h    |  2 ++
 drivers/gpu/drm/msm/dp/dp_panel.c   | 22 ++++++++++++----------
 drivers/gpu/drm/msm/dp/dp_panel.h   |  2 --
 6 files changed, 24 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 969ed095adc11..e301e54e86c46 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -1749,7 +1749,7 @@ static int msm_dp_ctrl_link_lane_down_shift(struct msm_dp_ctrl_private *ctrl,
 		return -1;
 
 	ctrl->link->link_params.num_lanes /= 2;
-	ctrl->link->link_params.rate = panel->link_info.rate;
+	ctrl->link->link_params.rate = ctrl->link->link_caps.rate;
 
 	ctrl->link->phy_params.p_level = 0;
 	ctrl->link->phy_params.v_level = 0;
@@ -2553,7 +2553,7 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 
-	rate = panel->link_info.rate;
+	rate = ctrl->link->link_caps.rate;
 	pixel_rate = panel->msm_dp_mode.drm_mode.clock;
 
 	msm_dp_ctrl_core_clk_enable(&ctrl->msm_dp_ctrl);
@@ -2566,7 +2566,7 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 	} else {
 		ctrl->link->link_params.rate = rate;
 		ctrl->link->link_params.num_lanes =
-			panel->link_info.num_lanes;
+			ctrl->link->link_caps.num_lanes;
 		if (panel->msm_dp_mode.out_fmt_is_yuv_420)
 			pixel_rate >>= 1;
 	}
diff --git a/drivers/gpu/drm/msm/dp/dp_debug.c b/drivers/gpu/drm/msm/dp/dp_debug.c
index fe164270e7892..b52734f2794c1 100644
--- a/drivers/gpu/drm/msm/dp/dp_debug.c
+++ b/drivers/gpu/drm/msm/dp/dp_debug.c
@@ -38,11 +38,11 @@ static int msm_dp_debug_show(struct seq_file *seq, void *p)
 
 	seq_printf(seq, "\tname = %s\n", DEBUG_NAME);
 	seq_printf(seq, "\tdrm_dp_link\n\t\trate = %u\n",
-			debug->panel->link_info.rate);
+			debug->link->link_caps.rate);
 	seq_printf(seq, "\t\tnum_lanes = %u\n",
-			debug->panel->link_info.num_lanes);
+			debug->link->link_caps.num_lanes);
 	seq_printf(seq, "\t\tcapabilities = %lu\n",
-			debug->panel->link_info.capabilities);
+			debug->link->link_caps.capabilities);
 	seq_printf(seq, "\tdp_panel_info:\n\t\tactive = %dx%d\n",
 			drm_mode->hdisplay,
 			drm_mode->vdisplay);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 7a80695f60f31..74a2c5e48d366 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -315,7 +315,7 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	 * set sink to normal operation mode -- D0
 	 * before dpcd read
 	 */
-	msm_dp_link_psm_config(dp->link, &dp->panel->link_info, false);
+	msm_dp_link_psm_config(dp->link, &dp->link->link_caps, false);
 
 	msm_dp_link_reset_phy_params_vx_px(dp->link);
 
@@ -814,7 +814,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	}
 
 	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
-	link_info = &msm_dp_display->panel->link_info;
+	link_info = &msm_dp_display->link->link_caps;
 
 	is_yuv_420 = drm_mode_is_420_only(info, mode);
 
@@ -822,7 +822,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	 * YUV 420 is carried over DP by signalling the colorimetry through a
 	 * VSC SDP, so a 420-only mode cannot be driven without VSC SDP support.
 	 */
-	if (is_yuv_420 && !msm_dp_display->panel->vsc_sdp_supported)
+	if (is_yuv_420 && !msm_dp_display->link->vsc_sdp_supported)
 		return MODE_NO_420;
 
 	link_pclk_khz = is_yuv_420 ? mode_pclk_khz / 2 : mode_pclk_khz;
@@ -1654,7 +1654,7 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
 
 	/* dongle is still connected but sinks are disconnected */
 	if (dp->link->sink_count == 0)
-		msm_dp_link_psm_config(dp->link, &dp->panel->link_info, true);
+		msm_dp_link_psm_config(dp->link, &dp->link->link_caps, true);
 
 	msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
 
diff --git a/drivers/gpu/drm/msm/dp/dp_link.h b/drivers/gpu/drm/msm/dp/dp_link.h
index 76125e9c07e9c..80116d5c58be1 100644
--- a/drivers/gpu/drm/msm/dp/dp_link.h
+++ b/drivers/gpu/drm/msm/dp/dp_link.h
@@ -75,7 +75,9 @@ struct msm_dp_link {
 	struct msm_dp_link_test_video test_video;
 	struct msm_dp_link_test_audio test_audio;
 	struct msm_dp_link_phy_params phy_params;
+	struct msm_dp_link_info link_caps;
 	struct msm_dp_link_info link_params;
+	bool vsc_sdp_supported;
 
 	u32 lane_map[DP_MAX_NUM_DP_LANES];
 	u32 max_dp_lanes;
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 8592166573e12..260deb56a3ea1 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -193,13 +193,14 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 	if (rc)
 		return rc;
 
-	msm_dp_panel->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
-	link_info = &msm_dp_panel->link_info;
+	link = panel->link;
+	link->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
+	link_info = &link->link_caps;
+	memset(link_info, 0, sizeof(*link_info));
 	link_info->revision = dpcd[DP_DPCD_REV];
 	major = (link_info->revision >> 4) & 0x0f;
 	minor = link_info->revision & 0x0f;
 
-	link = panel->link;
 	drm_dbg_dp(panel->drm_dev, "max_lanes=%d max_link_rate=%d\n",
 		   link->max_dp_lanes, link->max_dp_link_rate);
 
@@ -308,13 +309,15 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 static u32 msm_dp_panel_get_supported_bpp(struct msm_dp_panel *msm_dp_panel,
 		u32 mode_edid_bpp, u32 mode_pclk_khz)
 {
+	struct msm_dp_panel_private *panel =
+		container_of(msm_dp_panel, struct msm_dp_panel_private, msm_dp_panel);
 	const struct msm_dp_link_info *link_info;
 	const u32 max_supported_bpp = 30, min_supported_bpp = 18;
 	u32 bpp, data_rate_khz;
 
 	bpp = min(mode_edid_bpp, max_supported_bpp);
 
-	link_info = &msm_dp_panel->link_info;
+	link_info = &panel->link->link_caps;
 	data_rate_khz = link_info->num_lanes * link_info->rate * 8;
 
 	do {
@@ -346,12 +349,12 @@ int msm_dp_panel_read_link_caps(struct msm_dp_panel *msm_dp_panel,
 		return rc;
 	}
 
-	bw_code = drm_dp_link_rate_to_bw_code(msm_dp_panel->link_info.rate);
+	bw_code = drm_dp_link_rate_to_bw_code(panel->link->link_caps.rate);
 	if (!is_link_rate_valid(bw_code) ||
-			!is_lane_count_valid(msm_dp_panel->link_info.num_lanes) ||
+			!is_lane_count_valid(panel->link->link_caps.num_lanes) ||
 			(bw_code > msm_dp_panel->max_bw_code)) {
-		DRM_ERROR("Illegal link rate=%d lane=%d\n", msm_dp_panel->link_info.rate,
-				msm_dp_panel->link_info.num_lanes);
+		DRM_ERROR("Illegal link rate=%d lane=%d\n", panel->link->link_caps.rate,
+				panel->link->link_caps.num_lanes);
 		return -EINVAL;
 	}
 
@@ -770,7 +773,7 @@ int msm_dp_panel_init_panel_info(struct msm_dp_panel *msm_dp_panel,
 		!!(adjusted_mode->flags & DRM_MODE_FLAG_NHSYNC);
 	msm_dp_panel->msm_dp_mode.out_fmt_is_yuv_420 =
 		drm_mode_is_420_only(&msm_dp_panel->connector->display_info, adjusted_mode) &&
-		msm_dp_panel->vsc_sdp_supported;
+		panel->link->vsc_sdp_supported;
 
 	drm_mode = &msm_dp_panel->msm_dp_mode.drm_mode;
 
@@ -837,4 +840,3 @@ struct msm_dp_panel *msm_dp_panel_get(struct device *dev, struct drm_dp_aux *aux
 
 	return msm_dp_panel;
 }
-
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 9f34cc9010d38..7cb9eaeb34c7f 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -47,12 +47,10 @@ struct msm_dp_panel {
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u8 downstream_ports[DP_MAX_DOWNSTREAM_PORTS];
 
-	struct msm_dp_link_info link_info;
 	struct drm_connector *connector;
 	struct msm_dp_display_mode msm_dp_mode;
 	struct msm_dp_panel_psr psr_cap;
 	bool video_test;
-	bool vsc_sdp_supported;
 	u32 hw_revision;
 
 	enum msm_dp_stream_id stream_id;

-- 
2.43.0

