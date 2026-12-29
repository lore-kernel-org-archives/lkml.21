Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559385;
	b=Qkqn5QUSmUmHEby9cHujnykq2g+fuLcqtZHEid08H3Mb+fbwmkjBMYJkaQx7Pk5c/CGL
	 hdq5BIxQuLMErVh3rjnDzttUjxmGOIP6qOF+H5oGhGULK7Y9YqWsJMN67aqijU3aGesJj
	 Vizo+elyuprr+NciSkm6H29yo3k10Y7fzQcDjZ8PaVKduZuZgwNCp9kVvuYB4Nld9kvdr
	 UiJe17h21fmH3SbqdE68i1NHu44NuEK2EPaYsdnG/wpls8M/lhvl/rpzfWUXfUUMy/8Ux
	 uylqmS7yI597if1f93b5+0Tnpz8+A+Z3oB7CRJeGua0B5Yo2VfvQcsm7/MvIrta565w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559385;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1WeX9f31GV/bz+l55/rugx2/+hZaInQpE1FVreg0Da0=;
	b=NTsbe2EnKEY6+eNPuTsvAsiDENg5Bn69petJig3t33bbLBcvKDhuuEoIbaYh6f3VzACh
	 N1SQJ+k4bs3HX/Pwh6Y99PhZA1btec2S7a5FydGvnHkXQ4zuu+Ojpb28pLYs22le0HBOm
	 +cz0PiBM1ZSk8W9TDwmWBvg0LWP0tOk/mZ07hQdWgJutTh86XzX9GhliLqiRsZTloSlrP
	 Mttirro1XPN4SLaanDmVKG/1+Xb4Aowfp95Fwu7d989rzU/D6ang1cxSVgmYeK4LRNass
	 IAjQItBWyNNKuaaUXv6vVOB5Kw3t66YZng+R5iIV5OLk5LngVYerE9jJPpZv1CPvWdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WsIwkrfQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjI+5rGA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12183606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12183606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WsIwkrfQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjI+5rGA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFV1am3427506
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:49:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1WeX9f31GV/bz+l55/rugx2/+hZaInQpE1FVreg0Da0=; b=WsIwkrfQS4BHWTcu
	4pCIhq5aKOOaROIMIoFErZHrdl9pIuckX6KdHD1Y+XZGL/96WC+yrB5kLfOml3I6
	St4INrYFASinx0adaxf1Anph1/an9qyMFaM7TGesgLq3+mX+0c2FeMS9X5tG9Khv
	evu6v+uZeWRQwuY3y8pmZhUkLlaZA4dsZtk/v71oRbfHuWMZUEKUL7muT3cUvV1z
	IhJAx43uQ6LCWB66+zvLm8x6NhGNswo/Je3XrsDnupesI0Y+D81d/WaivTuJayLZ
	lkpjBcWDwYNvaeuLf2UmBH3OceGOJMmDMzRwdPysOGqc1MhqaeA9HJ3KekxpRDQH
	1e5Ryg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qk088-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:49:44 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bce26e95d6so80463a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798559384; x=1799164184; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1WeX9f31GV/bz+l55/rugx2/+hZaInQpE1FVreg0Da0=;
        b=cjI+5rGA9XDO/iZ1Q6Pp53Gsz7npqOLYdqOEXLehUYn4fi2NlF9q1JquFYBjQEoQOt
         kkMBGKuUCC6Keo6mJIZFJVteyIYlAlRk1VjtNioRA2lTgoBxT0Hgl0oYrGNowaSMJZ6A
         qbN7WGtBRg0QfnivRmIL5W3LNduZyLeGUV3m3aohFrD4cbfAn0dynpIlzAbRpUHO6qo8
         j4Bjt0d9vjypoJnlRGRw0x6+CdHEPYky1I/BUeHRPB8M6KMtwGP7JjizBCzKerUebNFZ
         oxt4isZXGcuB//+514k2A/y5v2socC5HConrrZES6zhVs74Zaw0leDQGmfCr36wVAPTE
         1SPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559384; x=1799164184;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1WeX9f31GV/bz+l55/rugx2/+hZaInQpE1FVreg0Da0=;
        b=qJBtcKe44VJKVVLZXKhbdyZMg4vI1OnuFOcAf+tD2Yxm0Rht6wPSWQmZqP5GG/xACR
         g2bLgrsd6HO1peKPfL9bK6fbh92mp+BEsIR0u4+f2IU9d/3I+EjTbVy6ieKCoiQJ3Q6/
         19i/a3GBRbOf/2ltnIK5VyHpMRIPV045gy9dsUKH+HP3dnF3Dmb5VanpfRQM6GBCytg3
         EB941ixifFB7W6eQ5LjzlqKdOIlcrwx/6UYzL8B20G9Di6qLisj99gC5JHfG2U2raRlg
         HYKYczpOos2F+9W74qNidxDfb5NdTrtVuug6Z249mG/l17cxjsaiywcPNvfuYOX5hwUt
         gOhQ==
X-Forwarded-Encrypted: i=1; AL+hErEM1LtFQVRStVnJbEGfYrkUonU8KK9EgTlqVXJ2zK0ahqmNVZgUuff4VtWnBK+nXu64MmEeSzT7SbcgDug=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ4yBWDIMWyxSuNe7l6EFh5Kvwy15KoHg39oK4tIOBWHJbIApm
	g266tRXr6x55uSSxdp3pEtVSRzNSsmFTRyw2zlFPoNMcTvJBGh9ll4ZKkY2xJEpHi0fbr96q+8P
	KL9nE27PC70B3nUYbfKcgwzaFBnLcLhsUNA3pmf+v9O/k924FCqhmjctEusVMzl/WxWc=
X-Gm-Gg: AZFdTZcSqIBiAgaRvggNKCh+uweLnhC5q8OOMgsYs7gXF02I9kKzXHMq29uhCY8lhTx
	jlYutWFEYs9W1sAtYhwq2dNTCnHOl0AZVgLbbLcowTmkBqkdN9gmwG6BSDBvVdrGRpGZudGpDFp
	rl7Kmrsjro/JiOXRCT1W8eH2bRO8wz/UQ08i+2qoIkg9sK3QrLA55M+8rS5a1JA0gM17Uu+t6pM
	ZyGpbCzO7nZ0UgxVBPd1nB91yG/V7I5bZfwGQiF3FLxk4ps/P04ST6dw6fI5P4pIQRnm5VjTrTu
	mainb8DfEaZhN6xZ3U0wL9VqftdXbyWDEypX2l9LbtkmMKfrZkfr9VB/18h2C7mGUHTM07tAqPk
	X7hM3vKsfJPdJSQj+9eQQ0wncmOwZpRcF8/Nd7AngkzCnDftjfJos5Dj+PT8c/zMIE3aJ0Ad6yj
	tqFLo1iXASTg==
X-Received: by 2002:a17:90b:3a43:b0:3bb:9f9d:e6af with SMTP id 98e67ed59e1d1-3bbbb4515f5mr18324767a91.19.1798559383454;
        Tue, 29 Dec 2026 07:49:43 -0800 (PST)
X-Received: by 2002:a17:90b:3a43:b0:3bb:9f9d:e6af with SMTP id 98e67ed59e1d1-3bbbb4515f5mr18324745a91.19.1798559382950;
        Tue, 29 Dec 2026 07:49:42 -0800 (PST)
Received: from hu-mahap-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm49368658a91.17.2026.12.29.07.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:49:42 -0800 (PST)
From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 21:19:20 +0530
Subject: [PATCH v5 1/6] drm/msm/dpu: split modes a single layer mixer
 cannot clock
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
Message-Id: <20261229-lm_fixes_final-v5-1-a8f2cdba78cd@oss.qualcomm.com>
References: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
In-Reply-To: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Xilin Wu <sophon@radxa.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798559372; l=2919;
 i=mahadevan.p@oss.qualcomm.com; s=20250923; h=from:subject:message-id;
 bh=P7ZYoaj0DVO5ZxaiLf2ms8L59ZeFLeuGnsYMoM9kdUc=;
 b=+eRu396lbsmOUOgX28RHF4uVyX6lOaJYy3pgz1mzSsuzhkXy9JlDC9htyHHsuTquIyfLdmMNg
 7Kemdq9cyqqCrv2jhRJF83nfNOin5csmIASK1A8H83ZHV7viAF+ICde
X-Developer-Key: i=mahadevan.p@oss.qualcomm.com; a=ed25519;
 pk=wed9wuAek0VbCYfkANx7ujIG4VY0XfCYrffFKPN2p0Y=
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b33d698 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=hBLlU2GVctrw3cDPktIA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: rvrjj8OPIjPh66EfNYZ9kDzSCzwOcbKS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX5FDCDl5IHMNJ
 xQ+7ozVgytYRHlRGt6nvnCdGf1CEmm+mBsm6KK445JJXHVOUt+fAzMYPguhhx+dkHw9Mm5ITXC7
 KbmQB2dvY0svihLMH7nKpaRZRsezhN9jvyTMqim0xZZ3bFjov9jf+08LzZ9nfBHkH8z9I+1P0ui
 kxn1+EMidGcsRbwjzo8Em1FfkUt1ojWrq5I+A1KHCsbTvuF1SDhl5oYTDzixtT9P9s6ep4tL6JX
 qQgpEFq79lfKrSwc0ri35SkDWRYaaOCApL9ZjnecLb9ijVaWRW5J+2L18ET3y5iQkP4z0iFS2Ky
 aB5N2XHWkRxndFFpZsqNx59DsrV3y1rFwc7lR8yjYq1owTznRZvP/aS8FvmtVhp5e4BFxvO26LO
 mWUKK0mTCXm/0Zq4ed/Romyolt75PTOm3dCYt1U7Nl2yqjkSVg+CV1kqTWWJJsHmRP/8Vs/ymjv
 opmySo4WTyZpZtYEYqQ==
X-Proofpoint-GUID: rvrjj8OPIjPh66EfNYZ9kDzSCzwOcbKS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX6t/x4Y+gzyy3
 g6Kj8TpETkSGQwvLu4AKjU6Ry1JfIgxvCKEy4OGjqxvZ3A6+W8JpZhbReq/g87Ksm70UMiS5F1i
 l38Yi9tU3KhpUppuEBw+L4usYh3/nI0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062

The layer mixer count is picked purely from the mode width, via the
MAX_HDISPLAY_SPLIT threshold. Width is only half of what constrains a
mixer: it also processes one pixel per core clock cycle, so a mode narrow
enough to stay under the width threshold can still demand a higher pixel
rate than one mixer sustains. A 1080 wide panel at a few hundred Hz is
enough to get there.

Such a mode is currently given a single mixer and then has to be clocked
past the maximum core clock rate, which that mixer cannot do.

Factor the decision out into dpu_crtc_num_lm_for_mode() and have it ask
for a second mixer when the adjusted mode clock does not fit the maximum
core clock rate, in addition to the existing width test. Modes that
already fit within one mixer are unaffected, so the only decisions that
change are the ones that could not be driven as they were.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index b6ef9746c2fb..241e0e5f1043 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1387,6 +1387,25 @@ static int dpu_crtc_reassign_planes(struct drm_crtc *crtc, struct drm_crtc_state
 #define MAX_CHANNELS_PER_CRTC PIPES_PER_PLANE
 #define MAX_HDISPLAY_SPLIT 1080
 
+static u32 dpu_crtc_num_lm_for_mode(struct dpu_kms *dpu_kms,
+				    const struct drm_display_mode *mode)
+{
+	u64 mode_clk;
+
+	if (!dpu_kms->catalog->caps->has_3d_merge)
+		return 1;
+
+	if (mode->hdisplay > MAX_HDISPLAY_SPLIT)
+		return 2;
+
+	mode_clk = dpu_core_perf_adjusted_mode_clk(mode->clock,
+						   dpu_kms->perf.perf_cfg);
+	if (mode_clk * 1000 > dpu_kms->perf.max_core_clk_rate)
+		return 2;
+
+	return 1;
+}
+
 static struct msm_display_topology dpu_crtc_get_topology(
 		struct drm_crtc *crtc,
 		struct dpu_kms *dpu_kms,
@@ -1420,8 +1439,8 @@ static struct msm_display_topology dpu_crtc_get_topology(
 	 * enabled. This is because in cases where CWB is enabled, num_intf will
 	 * count both the WB and real-time phys encoders.
 	 *
-	 * For non-DSC CWB usecases, have the num_lm be decided by the
-	 * (mode->hdisplay > MAX_HDISPLAY_SPLIT) check.
+	 * For non-DSC CWB usecases, have the num_lm be decided by
+	 * dpu_crtc_num_lm_for_mode().
 	 */
 
 	if (topology.num_intf == 2 && !topology.cwb_enabled)
@@ -1430,7 +1449,7 @@ static struct msm_display_topology dpu_crtc_get_topology(
 		topology.num_lm = 2;
 	else if (dpu_kms->catalog->caps->has_3d_merge &&
 		 topology.num_dsc == 0)
-		topology.num_lm = (mode->hdisplay > MAX_HDISPLAY_SPLIT) ? 2 : 1;
+		topology.num_lm = dpu_crtc_num_lm_for_mode(dpu_kms, mode);
 	else
 		topology.num_lm = 1;
 

-- 
2.34.1

