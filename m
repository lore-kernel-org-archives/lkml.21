Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559390;
	b=ZaoVTnwZRN3TyRLbbf8kSejrmeuT83cDLX/VGEpxyu+Um5YvHzq+/G8eyt7lXul5AlAK
	 mjOSwoRFLIOCjM5/wg6pfhT47Tecltj4eiQQcpMnSeUH9TQZp54LFEzZU7l53v9q5rHcq
	 d5iniXM8zquqp4U2I9OUT9jHtM/5G8spIrEQcdXHI0NnAV9NqYS5MH5YG5g3jlGIcJM5+
	 Pe25oXJhsVgdHqlbgOaIJsuZXlW6T4sldmus5dLljAiZmncQknJo+WB2i42zyugRyGk+F
	 edyVkNyOEwn4BN+6TQG5IAQ6Au2plUTaJw+ZecEh/ELUWcctQWBTt3t/aKojBM2bGAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559390;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7BjT9fcMP64APzqfZHmy/GBEDLdKltt0MTU/f5z6nyM=;
	b=muI6JUkQy48IC+4YMompEnu68fKfjoB5cJ6pLn8Dc9v7c6gjJq+Ix18qpgiuwxWfmmxz
	 5qYnE5TUhNX3krhqkjkwO1ewy5VCgrzgJbOotq5tRmWwOKievmVdNhl1PlKlNBdtVWxqS
	 U08adUYKyuFvZTS2wkbbieMnLwHdIDDh3TVtgkwVg/x41sbKgsx+rE66NOSIqSojR5evO
	 Zs1vcXIu9ushSBm7ZotZbXrjgh657J7rvlV6suEickbuQixRsZClk+wr68mnkhoMzx6j7
	 FjtbLK4K8tb91YPj5nZQjeWQQV8lc16QtmveP6Dt6wH45IUkMJQp23D6S/VSZJGdu7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HthFVXA9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Fxa/YjoL";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F403D606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F403D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HthFVXA9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fxa/YjoL
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFVV9T509384
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:49:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7BjT9fcMP64APzqfZHmy/GBEDLdKltt0MTU/f5z6nyM=; b=HthFVXA9b5Dhfy+B
	DU90OmqsC7vE8mi6L7MyDz7VfZMCAIjsB/43NmAWoB2uqYS7NLs7FQ+mx2rho2Lv
	N1cmAhSUAKJI7rS6PmXLC7M86pbg8mNDcrVSgVlScCdyAy6/beYaCzSTiW+rXyJp
	sky2AlF5t3qf/06gPy6z8S62QGIfT+5VF3rnJ/MF8sVdiu/lxQTiZYpbWrzRQN+R
	qViNfzPKWJyyV0za1lxA9BTZy8+sOIYnWLnjU7QLbj2e8b0eb7DgPBfPL/D2F7vX
	UWZF8YNquknt1tq6UMwwDc2ARm+W6LnmJklv1uNT5YIanxKIiWJFdzy6GtY5RZPb
	U89e8w==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jutvqbtx8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:49:49 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so4404351b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798559389; x=1799164189; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7BjT9fcMP64APzqfZHmy/GBEDLdKltt0MTU/f5z6nyM=;
        b=Fxa/YjoLRseXugQU8cvV5bEQXi48EaVPsXmEvvDR0YuABCGwbpVMJjhGruIKK7xvzz
         F7+1C7SXpsFCQ5rHHCHKkYPVBeVKI9pIeUWxwY741Og6zjJKGyREmeFiPVpYTeXOQyP3
         b2xQY/s43tol7pYBnZPlh3SFIuNQ26i3+SICal/YxyEKFt+MN3OKrbReTV/TRhpLAhsy
         OFT+AwK5sR1dYmnocoObWRB18E2Zz7nL7/J81drVbljKcHkZ8k6+y6+olEPkT3B/evdG
         LVpab7xPwMqMG0zw7G2emwVX08snxau+Vy6O6VbW76V8J1q6RTN9LMS9ZTZH3SaO0cyN
         9YNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559389; x=1799164189;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7BjT9fcMP64APzqfZHmy/GBEDLdKltt0MTU/f5z6nyM=;
        b=k/uWA8KQ12fv+NEwPp7CA5nfzTZJyGJcGaW+Pd8aroF9hxU27D/88/ngUmY/gUsNky
         At8LATZsMm/8C0urm2RAa5DzDJsaMOvR3qBZofPBg996tP5C2fN1p3IRkhaoxG0Pliv8
         LKNAGMJNKl3pv27FLJPPwJ/yoGBPiqUrweyPgkDSHQK33l6NL8w7Uqv7zejFKkh3KlU/
         Gu6YJeV2C9sj6ny9ESUG1aGK77GKOscTlgPRAYwYgAtx7zxTmzll20OwEBebJTFCzhc1
         9KikdtbhpG6kkqu6r39eOni5Jw5HX2pmYKOES+MO5LMtFtTnQ2F3o94rLQGdMSrLRSE6
         WF+Q==
X-Forwarded-Encrypted: i=1; AL+hErGnBbOWPaNTzXmX+jSdb4+vrkJQfuhGeELtn3g/UFYJTWKO46rHDC6DTp/81rFetOu0+Igpy49p/WyYxvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPvZXqRkmgrgZHx90wucRXiSsrkEKTipEYU/HSD2cRGhmNOVfe
	2H3rnSfm2v7i+BkyEBSDQI5uAoD9+15c6smElglv1y28RcL/WTT1Hy0eEOzqUQTiVFDyBXxAubf
	oL2DDjTNyS6+0Ehx55rFJRhkBrArNlAkc6fBCzMyU0jfb5bYoJLLy7eSFkO4ZHMX+Y4M=
X-Gm-Gg: AZFdTZdw+5Vwj64IKnfzDPxSL+p5liCaiR7hqCj4jqLncx3m930YwORoT7pSIt96qlj
	3nufPIbPdhmNb1ewD3tAzwBZwopv0BtSIdvXtOPArCCWgiwjzAQ87dOJJx3iC8y7/EydCHKAs0O
	/I5uZWHiJOBCcD6Ug9G06UneuYEQCgrG3XaNgHfi90/bTJAIvyecs2sNCLmAqqL0g910U/rdGhz
	/f2FBa45Lc5sKXD3evgeUmPKrXWYfJqZwhPJm7KdTmh3pnD7e+A/DXNdUNV5cO6yCBHiQkhwEPu
	cZHPDlx2i6ncBmiiSmxhH9Nps8fqj3G7BLFShKz/Y8evF7Ed6d0tphjwMUYqokVLmIVCz83d/At
	Dk42P4+Xkqb0f+lTrU0PqYvlaLh5cCf+4/aR3L7Aw7dgzNdoMJaNwvClal3FY7EFwxzXOTm+ecf
	JnCQc9/qsQCg==
X-Received: by 2002:a17:90b:5346:b0:3b0:a7b5:c044 with SMTP id 98e67ed59e1d1-3bbbaead3b1mr11865081a91.1.1798559388594;
        Tue, 29 Dec 2026 07:49:48 -0800 (PST)
X-Received: by 2002:a17:90b:5346:b0:3b0:a7b5:c044 with SMTP id 98e67ed59e1d1-3bbbaead3b1mr11865062a91.1.1798559388078;
        Tue, 29 Dec 2026 07:49:48 -0800 (PST)
Received: from hu-mahap-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm49368658a91.17.2026.12.29.07.49.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:49:47 -0800 (PST)
From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 21:19:21 +0530
Subject: [PATCH v5 2/6] drm/msm/dpu: do not assume a merged datapath when
 validating mode clock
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
Message-Id: <20261229-lm_fixes_final-v5-2-a8f2cdba78cd@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798559372; l=1620;
 i=mahadevan.p@oss.qualcomm.com; s=20250923; h=from:subject:message-id;
 bh=7YqCy8O61Yh7IKGieQe6k5bLrfUr5QWhNz5HCLtWhPk=;
 b=pmqhWgosHqRnKqJk7FafTpAmLPt9yIp0ECJWqvU/9yhz0S/tEsRM320liSZnDRJDB3uouU9TN
 En5yl2BHArIA2zfqcY0rkJPDLMusd8PIxW6EbH6+qmheincuXjEIpWJ
X-Developer-Key: i=mahadevan.p@oss.qualcomm.com; a=ed25519;
 pk=wed9wuAek0VbCYfkANx7ujIG4VY0XfCYrffFKPN2p0Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfXzWPr+xOiHFhj
 DhlRbelBNfNcplzsl22A9k9gxg2a1JhQEDEJDQFbZFCjMYv346BMxPaD7sWSDf4fjLdRSAFThE6
 8lV0mHce+RckPKP3KMi5PoKMA/B7lawliCYFL3Dfl/fvpu0R0EJ22BUbWFJ1lcUOKL+pVpSZL8T
 NMAG4Tf10kINDbBZrXmX39G/I4hdoafGuEzLGzjy0m4W8MYVvQ/RlLjD9ximdDgusAob6q7vlIw
 r5jk+YKeoiCyx7FHrk9W1cLiTfe45W1vVNAVKooWubiaXQfb09wBC2+DR9DUus8futg5D5YyQTn
 4v2Od+bUG48+WGvWWKLdcjSEB9VeVIBwY3cZDtesUbsZwQADn+yKkyGVRf5r2DjnPiOBfF0VIc/
 G9tQuqTvwG3S1tC3HJ5Adp9R0aoowDALX0kQYvamCoI7E3m7RAMLT6T+ZDQg7OyCmeO78xiuDUB
 93KLKiaSl8pvNkKIwhw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX0RFuziGJc+Gx
 77J8/mK4F/y3vcrlu85DSCzSPAb0oXD5qg0CVUlB71bp5yJLdcpYHAQm8cvFs6iJRJrofF/ZM1L
 umfxwr282wozG3Y4/ubeSpKNB9UZFxs=
X-Proofpoint-ORIG-GUID: icp2GWpL79YKcdw6O0o0kt3JAPfUEYs3
X-Authority-Analysis: v=2.4 cv=G6iJgNk5 c=1 sm=1 tr=0 ts=6b33d69d cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=nDKeDdROtNiGmcSYc70A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: icp2GWpL79YKcdw6O0o0kt3JAPfUEYs3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062

dpu_crtc_mode_valid() halves the adjusted mode clock whenever the
hardware has a 3d_mux block, assuming the mode will be driven by two
layer mixers. Modes no wider than MAX_HDISPLAY_SPLIT are driven by a
single mixer, so for those the check permits twice the pixel rate the
datapath can sustain.

Divide by the mixer count the mode will really be driven by, as reported
by dpu_crtc_num_lm_for_mode(). Split modes still get the halved rate,
single mixer modes are held to what one mixer sustains, and parts
without a 3d_mux divide by one.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 241e0e5f1043..361d296da8b0 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -10,6 +10,7 @@
 #include <linux/sort.h>
 #include <linux/debugfs.h>
 #include <linux/ktime.h>
+#include <linux/math64.h>
 #include <linux/bits.h>
 
 #include <drm/drm_atomic.h>
@@ -1657,8 +1658,8 @@ static enum drm_mode_status dpu_crtc_mode_valid(struct drm_crtc *crtc,
 	adjusted_mode_clk = dpu_core_perf_adjusted_mode_clk(mode->clock,
 							    dpu_kms->perf.perf_cfg);
 
-	if (dpu_kms->catalog->caps->has_3d_merge)
-		adjusted_mode_clk /= 2;
+	adjusted_mode_clk = div_u64(adjusted_mode_clk,
+				    dpu_crtc_num_lm_for_mode(dpu_kms, mode));
 
 	/*
 	 * The given mode, adjusted for the perf clock factor, should not exceed

-- 
2.34.1

