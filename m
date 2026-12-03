Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294269;
	b=ncE6NqX9nUndSQDtOirw8OJFN+GhhAzyVMyloRtgoPkbWd3dVLB6KqwUYgy4gbwlTVmx
	 QRlZKaSG9AnPF+ykCmpaIUdEnuq380JoJ7h0Fsto7s0GE5eghNt/mvXSjO2pk8/2jWD9s
	 MA57mspTDAajtffTaus1m0FZdqu+8zFMxbgSq/nG7T30AcvULQFwkSNfDA8H90xBshXjV
	 puF85hucEhYR8zjta1CketeUuyTUM9wj7wlCMnv9uXqth6dybUR4g2hhmhqoxqN4A9COE
	 D/E17Mbez15feFZZ9h8DMShmJ1sY1DqcB1rWRTisBvFCtG7UMozDQAL68vnbH3YgfxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t2gbUgDpflbrc/m4hWyeER2/DcJMobhjIE5yYWx4KBs=;
	b=1t28FDxP5+ft2/g9J2fsQhN7wv81VGFORNdtJDDqN9N37XShYawJDtqNCQ8/hMEsHLQe
	 RZIYGWw52Q8O/MUOEWb17/+tCV+4XiBpt0bu2tNS5nG909sYMc0JNV9CuIjET5NBurvuA
	 pmuHWOIuiS9PJLc8t7z1DDHyF4gz6qMJVQ+ftMBCXW9S1v1J7HlLklH1+y99zD5xNQuPo
	 sZ4tWfc6QE8H8bWR3vZ3WEJILHbaj1oyQAk1H3lo8kMF8uCIdoBqp0seMAPfZeuhVVM2S
	 zrXm/IAXQfPySRMxeVDMqM+VFpJn3uluZKQsVwCCMXBGqUlxJVtDAVJjf/BymlbfmkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bTiLGfk5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQ0Jr91b;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5938E606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5938E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bTiLGfk5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQ0Jr91b
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGRcr3073051
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 10:37:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t2gbUgDpflbrc/m4hWyeER2/DcJMobhjIE5yYWx4KBs=; b=bTiLGfk5iV3js8hL
	a2CWD2OTgQ0+idiIzqyv4kjbw4td2hzj+ME23LOmzlif8f24G5vb/LHUXzNmhR8N
	LVpuva7L9vwT11tauAvqdjFFOLtytTI4IcqfMcrUgPLLE9Ia/a1kkR67xTs/zfmF
	/5Xd6QWKrPRKxQJ8gEw62S0uNqGdHYD/MaP1HhE2QlnvyfRdk7Bj7dZdKPqodL2I
	70FNmiCzQVT1Q2hEzD6p5ALXOBVE77iXJVTKAENOr8TOcf5T3E5Z32BaobAspKwm
	rRmx1d2LZ4JCDLLJ9kVt3Bhs9CLoi1KXXlRxaAHZmGUnA6AiBc3lF6jCqXTwbhQy
	b2OyeQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41013-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:37:48 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b97460a133so11091491b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294268; x=1796899068; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t2gbUgDpflbrc/m4hWyeER2/DcJMobhjIE5yYWx4KBs=;
        b=iQ0Jr91bQgZ49MipAVWNIAK6FIzE7kLzFjGXjLbeITrtLYxsHU+zCNOiVTjwQFOoW1
         gNb7zlfADHgxMe+aUGhvAc5iwcUJBJQFNiCEQzrd5fRpYwJK+UmVXvlUNNsFv932n+l1
         LSlq3/eZWKvMKgHJptanihZRpelXouYxChDTF0NV5kLwi4W9S24x/iSGVLwiMsS6iYGE
         9WfDnrMSEPYNo4iREix+37fj5me8DeuukNdTtHOn/ClSYiUKt/ml4E82gPmB2xMHRG/f
         TNNqNOAvQ7ctkKDQlQ4JCRUltPyxqXE3iLHNFtIILFZb87cNw1G+CZxNVmPFSKsT1M33
         W+xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294268; x=1796899068;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t2gbUgDpflbrc/m4hWyeER2/DcJMobhjIE5yYWx4KBs=;
        b=ICS6eIRM77uZlAiICxT68OTcsekuEQO0L0j7MEi3ZFzzYIoa8kNTYkzXqw/SDKRI36
         WCWq+biarRYESbGZyOKdYPKZuFn0sGmOfEuINoddhdycS+66Ja0m46SmUuA3e03vzo/L
         ykN9N8jggfyXJ0PxZCsVgYOfVFLVJD5xR1pL9sLidomqXb3qDpgQb5nz5yxxs3SwsSyH
         A8mEIndPoHswhA41/geRMn/u+aM7S4YKF1WB5q99xWgP1/9zFduCT/iwp4rsjFGc3ztx
         OzWBxiFMG7A1t/XBXHZJw92Tov60CuF90M6IaXw0H7+MUIkPAmJFFafg4aqq6gJvEtz7
         kqFg==
X-Forwarded-Encrypted: i=1; AL+hErHWBHdPAyFU5MrhJVFPKDbyUlvlhMjIYAK1bMYZIuyjA996vxL05UwU0X+HfoirYiVrSFpkSy0l/mFzGTM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/q3H0sGe6prN2D3q0saWXxhEbFe3f3WqeLA8oAvaefbe5Ds73C
	rufyinEtTRZCSY64kB16GlnTSV6TjIL6Y+Rb20NBFAynxFpAD8HjSRHCy7ZdTyDZdbPdgXFXHwE
	Uct8/2wy1SiL4Sa9uVxZfzQxlEPjbKsLZkPt6Xdnl+IC3Y8u/9+xfpOBXhaDMhKvg4DA=
X-Gm-Gg: AZFdTZejNxtg0gLM4UmBGmk/ZyHW5sfDJy2MY2bScmmNcMgu+yf0SsLcnullqUWcNw6
	RvlBOGdijSyLCTmYHeJF6e+se9WPyipHShT1rO5uV/5i40IZXVQnfc4zGYxKUwgtn7BmSVV/U8r
	6y2qxY8UlG4Qg9IomVb5b/amOx7tHZ44JblDDmJC5lQE6jpR9Y78D8FNxdFThpwsUmfCuCWVK3v
	k4zX3T6EVDMgIg/uzDjWXlA0Ca+j+1a9h+mItTdJSge6IpHd8jo8IZZqiMq+IM0PZgq2cP/AW/y
	lOqilg1/bwOFxcyyVjIeCFrQ8aRUrhdjik3WZ9fwM7C4mzMyVT0r67tCt6JIX1xuMCr8y8sa8Oe
	0fBuIw1kex/jcQ54Q2tz14TbhDRZhhH/GfmJA0MvDaRVxVLdvxRH4BgdB/I9L/dYyHQ675XPYMB
	sj
X-Received: by 2002:a05:6a00:2d28:b0:880:5fe5:a818 with SMTP id d2e1a72fcca58-8c87d80b5f6mr40181950b3a.59.1796294267829;
        Thu, 03 Dec 2026 02:37:47 -0800 (PST)
X-Received: by 2002:a05:6a00:2d28:b0:880:5fe5:a818 with SMTP id d2e1a72fcca58-8c87d80b5f6mr40181920b3a.59.1796294267329;
        Thu, 03 Dec 2026 02:37:47 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:37:46 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:18 +0530
Subject: [PATCH v4 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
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
Message-Id: <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=1225;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=XJxZ9JOwZTbboBKfrzjZDalKlNgV2kQ+8L218FILiig=;
 b=TWA0SI3tj2G2DXKoDxwQT8qWO+E0RLM0C31yXFIOU1HmIe8LmlEhfeYOGJYfxglypUjaQaMD6
 +C1LtfJWuMJDaPDo/x+drPxwXjmJQ4+velDZ5X3EQPLHQQmFu/1Jit6
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b11467c cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXwi9pv+e0Tt9C
 4gGeUJRF2h6Dh8WXdJHb7Lrv8nK2XruVCuS8ggN0Saighceert15Ox51IiajRvdMj5s49tDs1/k
 2xCdZIMD+sgAyb4Pg6Ka9hYHOvw1Eu4W1dnjoARscxRUKLV0zuQpSJYNIbJjPTtpcGNqoGwJBOm
 4HWg4pFl3zxI2ym/ypNPdhnSBGyAWu4anfdihpw0+ehEK+2Zxdo+g3mkMg0yFSAn46YtWvzcdn3
 9Umjnh/RrwGWnfoCNVxh8gD9US/cmluwanIsRBniaQfiven2ryZcGD2woBFJwnoDRp5Qi0uzRmr
 MFFAxs5RNFg0MCKI462LOKb5II6+Al0kRh7I0Ot5e4JbnzjOZWOmIJRx3KqZj2GMdCW5zid/eVM
 ZXPocwTZSnR/H6p05a5dOc8PxqC30mftHCmqriTN4S8zDxDO+pmMAZAQSPDtkREdT5ek4y0NcGC
 1QNojWihP9k9hDRucCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX9GUlfyM86bPj
 0uDURL5RrTdmkEqlYml2Bi8Xdpjr9/0DCkRW8M2XBZj1yHxXOdAV77AbiAImWp6+zfSaP8+N33u
 7h8IOYTLU77Kr+3/cqweDkF2Ra97vLc=
X-Proofpoint-GUID: dM54Rh_b6vPJOb2YI3gXZdtvU911Dp5u
X-Proofpoint-ORIG-GUID: dM54Rh_b6vPJOb2YI3gXZdtvU911Dp5u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030042

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord has two MDSS instances, each with two DP controllers. The IO
start addresses for the first MDSS instance's DP controllers are
already covered by the existing SA8775P descriptor table. Add the
IO start addresses for the second MDSS instance's DP controller.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bc646d172abe..8b1b01af11cf 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -108,6 +108,8 @@ static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x2215c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{}
 };
 

-- 
2.34.1

