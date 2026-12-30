Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655635;
	b=dpIxOdvjHuf4Aarwdb6kjtBf5Qyh8NoNALRvEp5x8HLar8paHdwjzKacxg/GqA7+iH+y
	 NJ/GEnnF0YZ4G8HzRLYhe+i06KUYau1o28zs7iRPF+M30HwNW16jUSKy2N6qlc10cxix8
	 WU+SItzOW652PnO0BypLs84NKBHbvTphov1XosICSrZM3akV4OJHl2Dm3MCuXyVDit16J
	 zkPg/yKhPk5Jn64CK1VDGzn4ZLFsEIkvChww+Hl2Pp46ZQAr99ywvlL15dnQMhszGO2kN
	 b8AKvfMKmx6+CKQtU3N27T1v6CNczV1MmF0e0YZnengY18m7rNABqiiTNCXOqYwVb+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lrMVSOKl7v/qotbD4jCSb3bafWLY13NPDYsmukSfIwI=;
	b=QINjrb/GS2jtN2fjO2NC8rl5uoo33XFcR00dCjbKo6fx76O5NQMpoWKsK5LOgXQtJH+a
	 276II+cHHgiYJ8LOpWtZRWno2OZTs3YwlNRFHvhh5gpDDxFHAv8YvcueDZ1n3oh4GZOFA
	 2qIVYg6fZ6XWz0ugcKrzbnenJXoV4GGEPr02RT7yhyF9n8nqmL3nG123MH1bRxc+6KMD7
	 i8sTinkgKlMSLoBZ77+nF9qgPGoXJDx3VsnvDQAyddqc7vCz4J00MKONgbz+/KQ1u0zmc
	 4pyDHpqh/wym5FT6pjAaiC1fil1K70ZFcwi1Czz64v/ys8njilagnJotFp1wi/T6kWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X3h1DaeM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=inMUoM6n;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63BB1606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63BB1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X3h1DaeM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=inMUoM6n
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQPQJ1901941
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:33:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lrMVSOKl7v/qotbD4jCSb3bafWLY13NPDYsmukSfIwI=; b=X3h1DaeMiB1Iy5k6
	kMqrdlbQ8HM1PfWUlxgXsJg73bYpYjjQTXHMDLiL5fxfMEs3IqNQLFq7npZp3iLy
	1aqBkQjZD+V0TDKNsrKDS0bfst9ZvqJwZQMnI7Xhjt3crDsIZY9aPTQAwSmY3bMq
	YVZjx4Ujdfn4XNCziS7lCIX5SdZZ4wVgSHSDVFtCVMTfcNP0BcE0xWkYSrm6kPfG
	4fdK4SSw3ENL175UtZfBNNAnx1zs9BYY7IpudxlfBWsZrb07sMGQXDZMdUUgpiDW
	dBT3p4VMrFgd6M97nEtmmlW38BnWgevxbs3W5hWLpdstAwLru+yjbmDFobY+6WpO
	4OK3Dg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnpbp57-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:33:54 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f69fa74768so73522295ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655634; x=1799260434; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lrMVSOKl7v/qotbD4jCSb3bafWLY13NPDYsmukSfIwI=;
        b=inMUoM6ntpfF2o32HT02Yq49Uo0d/yYFrhCbmJUPVZ1NrgcMz6eatuIeidtRLxszPv
         BO4W7fiMsWKYocH7SzbiZFNPP5yyd5SOLnM/EL5KGYn5TDaJb0G/cVXkhCCWUrAK3QE4
         1Vix7wXpqc6H2DY1JKuBNT+FZ613fdDTg67XCtC8Cfx9AAVVDHRRTxKBj9xP0v58fSYN
         6gV1TtK+FUGyBiWabVNlMWB/Ry81bQg5KACT6d4S23VHi0HXiSinmEe3oSfbq/uQIszZ
         qeE8CNim4urZF8oyxMMiJH89iMmveTqHDqhNlP3i+SBP8oP/3U+qcBod9/HAIJGvDxoY
         9knQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655634; x=1799260434;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lrMVSOKl7v/qotbD4jCSb3bafWLY13NPDYsmukSfIwI=;
        b=thuicAUddDeFXNmR5vPRAa8Je3kuSQgCaEXVGh7a9qUQR5fFZxxe+6AHvT+/XFnmav
         hHC63RaAFSFFwbMWDlgktlKzuAmCF/PtBhLtvjRnv1lqwuqDPubWL7G5XwdsXihBaI2T
         8/FYBEVDtTeYV6gDRtCyToGOPa7Oq4QAFH1YiDrIaYxTzDF6jbGZaIN/iTCunV93RaEC
         CDfodacbBlskc/3aj+kyinf7/+8T0dgLqj+FT75zbXPjOQXjyrghTZP/+gA6yqbHhOjc
         vSJMo7LfV5Fe/A9F+wqifGXoJwrWVYUOZgwJMN5jgj57PAu77SoJM82QaTkz14WLrNGY
         6woA==
X-Forwarded-Encrypted: i=1; AL+hErHGG37hDt7qOE7p4gZUpmrcKcdDUH+7TBB/q2oWVG7fLlgvuGj8sS3xL90XRXcAM6rOO/w3SgyIj0wD2FM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb4E2TBUWT+1m8YN3K63ksNfgbTk4b8szGKR9rKdCZ2nh0w8ZT
	iR9E0LUr8kRUIaZkrUrIEqSQ6uUisYI6CXABh0hOU60mjqaLQ9f4uWt17jfbJwmncYO8phF5K65
	J2qsgBvNLzCXgeD9ik+zscIjSNXcTGxvUu8axHeI7EacllLTeeTmqY5DKSUd2cboFN4k=
X-Gm-Gg: AZFdTZervYMr6SmQRdz9vayD4CotRkQlmquicBbq54fsBOO3qh/yjx4fmgIKJP8OO9f
	oXCSaTkDpnF5wX774o9K/zdAysfpOuoyye93DEJPPE6gMBW4ChwwOqAedx3qRDAHRbH8F0WE0/X
	JYtRk4vU5ffja70bkZqnj/p/+x7Cvo4+8rR4w49QNDBrLuvNEt/vBg39QhKTJDn/YwBPtD1qMFQ
	LA4XB0NOgD9FZE0WsdCgN7BID7877gWDGxxxmk2jqi2bk4terWCf3UFxr5VALc0J3NustnKMoET
	jPjHprO56UimqV24GaAxsCWgZar2OAGdr5IP9MhQ7lo+09M9yO1uFRU4clZHCv6ziuWE9KSH/cF
	QcVWT3pfFKxh+uCvFukRDHm7cypEGY+EZBemVLvwG3mEC4VfDAhZEN4o/8EX5wCRMuZMKhCC1Tk
	Cc4wpUZP2xq3KbvlRaoF5h
X-Received: by 2002:a17:903:98d:b0:2f4:9ac7:e723 with SMTP id d9443c01a7336-2f772370cafmr215325505ad.42.1798655633365;
        Wed, 30 Dec 2026 10:33:53 -0800 (PST)
X-Received: by 2002:a17:903:98d:b0:2f4:9ac7:e723 with SMTP id d9443c01a7336-2f772370cafmr215325345ad.42.1798655632755;
        Wed, 30 Dec 2026 10:33:52 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:33:52 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:37 +0530
Subject: [PATCH v3 01/15] drm/msm/dp: add configure mainlink_levels base on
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-1-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=6234;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=S2kaII1HyXPOfdnU/9NdqjeCuBKkEDOVod9TjIC5Sfo=;
 b=ChYwksaIWXhn4Q7cskVLvRFUOaezv+/8KTnndK4UYOcsNteDbn8Yjb3NImtmnlA53MCsEdACp
 d75y5RGhmFRC0YQRzsTX2wR770OCkRNrQ6b6AQULMeU5jREFa2Pq6Uj
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX4bs3qYv+4rGf
 rMBYVVh5CJ5QOhv/rj7YK5XyBQrXFLf8SEeDeGfNHeH0zDW6Mn6oUsqETTwTKZD33RVM4WfIEpQ
 3XnxeFLadvQFWjbr1ZQTF6EHb+2PsQk=
X-Proofpoint-ORIG-GUID: lfR1hkerd19kjBoSH5eGOIF8AjpVg_NA
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b354e92 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=JBrycBiVwjGoFAbohf4A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX9jiIXw8Fx96y
 ueapnH12eReAuUGxEz0TDrFyUlqgeI4phNw+vKf00VXRPLQCWMaM0caDzJZd07GtX0Z3dV6SBYD
 HT2GYBh7SywCsZT8af+ntD3I2nOtG+eivffemkU1c9F1EjKg5dqLqUG7M3MTKJjIcsQlEmVLH/m
 7iHSBKNQioltn858xgxADyZWSFxueumdR8fXImh+cnvlfJrznLxF3MIfol0MHm3ed3m2IwQtv6F
 wsctaat39R/W5fJiqXE9Y6LZXCxOt20ESiFMES5ATAtyVj70A9l3spLMzVwMHZkJMVeDUwTi4E4
 a4XBHPyT6daaAa4yvlcPZBULd3Hlpod4o2SiCzcaldsvmOjXYeCwl7L8wOsqIdHjJEU4SLaNKlC
 UGYL79swS323LMRAEO6bhbUsCWoda14FG5TgNTbDRrYHRgJeaLHlROHcPbxUJRFsD4phL8WxsNC
 mDRarccf70g8MJIgRLA==
X-Proofpoint-GUID: lfR1hkerd19kjBoSH5eGOIF8AjpVg_NA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300071

From: Kuogee Hsieh <quic_khsieh@quicinc.com>

Mainlink_levels determined when two actions to take place by hardware,
a new BS sequence due to start of video and a static HW MVID is sent
to panel. This patch add function to configure mainlink level properly
base on lane number.

msm_dp_ctrl_configure_mainlink_levels() duplicates the lane-count to
safe-to-exit-level mapping already written to the same
REG_DP_MAINLINK_LEVELS register by msm_dp_audio_safe_to_exit_level()
in dp_audio.c, using a different (hardcoded) mask. The two run from
unsynchronized paths - link training/maintenance under
dp->plugged_lock versus ALSA PCM prepare - so they can race and
clobber each other's write to the register. Drop the dp_audio.c
writer and its now-unused lane_count field; msm_dp_ctrl_setup_main_link()
is the only place that needs to program this field, and it already
runs under the link's own serialization.

Signed-off-by: Kuogee Hsieh <quic_khsieh@quicinc.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_audio.c   | 34 ----------------------------------
 drivers/gpu/drm/msm/dp/dp_audio.h   |  2 --
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 25 +++++++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_display.c |  4 +---
 drivers/gpu/drm/msm/dp/dp_reg.h     |  4 ++++
 5 files changed, 30 insertions(+), 39 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_audio.c b/drivers/gpu/drm/msm/dp/dp_audio.c
index 4828b4399aaa..dee1510df802 100644
--- a/drivers/gpu/drm/msm/dp/dp_audio.c
+++ b/drivers/gpu/drm/msm/dp/dp_audio.c
@@ -201,39 +201,6 @@ static void msm_dp_audio_setup_acr(struct msm_dp_audio_private *audio)
 	msm_dp_write_link(audio, MMSS_DP_AUDIO_ACR_CTRL, acr_ctrl);
 }
 
-static void msm_dp_audio_safe_to_exit_level(struct msm_dp_audio_private *audio)
-{
-	u32 safe_to_exit_level, mainlink_levels;
-
-	switch (audio->msm_dp_audio.lane_count) {
-	case 1:
-		safe_to_exit_level = 14;
-		break;
-	case 2:
-		safe_to_exit_level = 8;
-		break;
-	case 4:
-		safe_to_exit_level = 5;
-		break;
-	default:
-		safe_to_exit_level = 14;
-		drm_dbg_dp(audio->drm_dev,
-				"setting the default safe_to_exit_level = %u\n",
-				safe_to_exit_level);
-		break;
-	}
-
-	mainlink_levels = msm_dp_read_link(audio, REG_DP_MAINLINK_LEVELS);
-	mainlink_levels &= 0xFE0;
-	mainlink_levels |= safe_to_exit_level;
-
-	drm_dbg_dp(audio->drm_dev,
-		   "mainlink_level = 0x%x, safe_to_exit_level = 0x%x\n",
-		   mainlink_levels, safe_to_exit_level);
-
-	msm_dp_write_link(audio, REG_DP_MAINLINK_LEVELS, mainlink_levels);
-}
-
 static void msm_dp_audio_enable(struct msm_dp_audio_private *audio, bool enable)
 {
 	u32 audio_ctrl;
@@ -297,7 +264,6 @@ int msm_dp_audio_prepare(struct drm_bridge *bridge,
 
 	msm_dp_audio_setup_sdp(audio);
 	msm_dp_audio_setup_acr(audio);
-	msm_dp_audio_safe_to_exit_level(audio);
 	msm_dp_audio_enable(audio, true);
 	msm_dp_display_signal_audio_start(msm_dp_display);
 	msm_dp_display->audio_enabled = true;
diff --git a/drivers/gpu/drm/msm/dp/dp_audio.h b/drivers/gpu/drm/msm/dp/dp_audio.h
index ce2342856adb..846c332857d8 100644
--- a/drivers/gpu/drm/msm/dp/dp_audio.h
+++ b/drivers/gpu/drm/msm/dp/dp_audio.h
@@ -14,11 +14,9 @@ struct drm_bridge;
 
 /**
  * struct msm_dp_audio
- * @lane_count: number of lanes configured in current session
  * @bw_code: link rate's bandwidth code for current session
  */
 struct msm_dp_audio {
-	u32 lane_count;
 	u32 bw_code;
 };
 
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index c19146163e39..b673c7b84f15 100644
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
@@ -1927,6 +1951,7 @@ static int msm_dp_ctrl_setup_main_link(struct msm_dp_ctrl_private *ctrl,
 {
 	int ret = 0;
 
+	msm_dp_ctrl_configure_mainlink_levels(ctrl);
 	msm_dp_ctrl_mainlink_enable(ctrl);
 
 	if (ctrl->link->sink_request & DP_TEST_LINK_PHY_TEST_PATTERN)
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 012b819d909b..95b00d416733 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -819,10 +819,8 @@ static int msm_dp_display_post_enable(struct msm_dp *msm_dp_display)
 
 	rate = dp->link->link_params.rate;
 
-	if (dp->audio_supported) {
+	if (dp->audio_supported)
 		dp->audio->bw_code = drm_dp_link_rate_to_bw_code(rate);
-		dp->audio->lane_count = dp->link->link_params.num_lanes;
-	}
 
 	/* signal the connect event late to synchronize video and display */
 	msm_dp_display_handle_plugged_change(msm_dp_display, true);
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

