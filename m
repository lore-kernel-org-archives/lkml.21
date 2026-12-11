Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986511;
	b=WaksRIRyhGKJbH49OOJH8BAEnC8LEBlOnxmcxv0PUODqSTz4qEOzM0Ki5nRurIOtLrTJ
	 3gcGGxFegqPgEd0pvLA3dFao2rbMfapFo8CXv57XG32yz8MGDIZLO+QukQ+Y26u/eKI0v
	 iNUFSW5a6ZJUyYPPHyesdl2RJ9NjHl6iji7wIiuzgp4M4T7glUJ2KRUY/8tQu8aO4LZj8
	 gtNMfvtJi3/QN+8V5T+1hM0jRROkhWkJ8AlBr1Z+rTFYfgsIWaCHHZXRVG8UiWGZUjWSd
	 vbHJ+1pLlk69RuEgnCT9xaN7amW8wZIaQZ0MnOvzH326M9ll5C5a1jZOyJ97ljOK/XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B7vJfa9fG6vM/SeZEgKoVE/zZlVKAFKTc/twr/Y6x84=;
	b=n7jlckETmXXUKFyy/UPTx9X8EMpIk1WK9r4lwgArJP0spord18NJrLAMHBhP4CKgUW3Y
	 8fJ+B7fjjXoUa0BxgD7nTV8cFxjDX6TccbZo7+dAaaH+mGkgoWBmAlylgKOzUUXPMkw+c
	 hhbsbkYFrtlt+hTGMWD+dDA2RjeyE5jwANXw9ZTONNvns+uHNq5aj/4zGkmJ1pRVzMEXX
	 1VBG9EbByyDe5OYXr5/fg1QiGCkurgVU0mCW+8rB+1ZMkoykT1Ubuy7FnpzX4KJVhdzZ+
	 mB2/avLzVh5AMTO4ld1f+YmJzqe6xeJmhLeh3pfdTIu5AY9+yUKHzQxefH23VR07tSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="l0n/TnVK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R4S9yEZP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84DC606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84DC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l0n/TnVK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R4S9yEZP
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8ppLH904660
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:55:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B7vJfa9fG6vM/SeZEgKoVE/zZlVKAFKTc/twr/Y6x84=; b=l0n/TnVKNPKf5qy3
	GW97wapqSdV/1PF293tIneBP+kWB6BSFsS4m6ZNOsuKDWqMhcMGNadjLqDTDwBYS
	l6YTszj3plY1ZAuV2o8UM2kpgCayEX2X3xHKY8rwlHemw1Zln1CCao2Rrkc/ARb+
	RywPimxfOC1oyXxplUD7hCd+SBhA/CMPVTk6tRPPX4+92KjmixUWt0kKpYwwkolp
	khhElN9pUk80hwcGiHCO7EMLp6CNhXFqK53MlRSuhCSwZK9jhnItYXUChoHI33Op
	1tbrNZv6k+BSGyYWRlGhkrOON5ht3kn8EuabUIxJWUeUh8uvMpG8KJCZQPvbCSmW
	TOC5gQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa3pm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:55:09 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so686359a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986509; x=1797591309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B7vJfa9fG6vM/SeZEgKoVE/zZlVKAFKTc/twr/Y6x84=;
        b=R4S9yEZPdc67kICRS5nTK5kKvKZ6OX6WSkVr9MDpv2zUaeCsx/6iBZ1+H9pwoPXA4T
         6XsOYtCu2XyKk0/n4t4MSqpJlE3qNVo8wazsFQh1IlS3Yvrq1rIGty77YMD9NF/A+z1k
         ho2Kwh+F4ISlInXOst61YNFkufr3jpQWr4Xxj1M676ckiKkDd/sSx4t6Xu8Xoh5xbaX4
         JEcceADj8hW0Qhh2JDloDKkzYYtzcsqUEyo86pFR2ktEAqL4G78aTsz8QATYR3CbR9xG
         QGnEtDKdw4871gQ4ac7dlOdIFbXdSiokZGONeYwiVhXFlwrJgPL9dZjC63BdwNVI1YY1
         Z7Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986509; x=1797591309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B7vJfa9fG6vM/SeZEgKoVE/zZlVKAFKTc/twr/Y6x84=;
        b=0a6R7i3P2jMXFSm3NI+vBUy+DQSYrs1XIgmkSRfe2b+vmNFtpXJYjAYdf9opIqcHcs
         +5/dFj3g2VXyuDEPBWdOPoGGdqTC+L0mg07TBLsfTzUGqYT1PT9uURlpc9XpZmvZWLLY
         mUW0xYWBp/Pl5ygr8HhE60CCguxGyh6BMB5Ik6U+WOav/nDVTT+6caNdWqWWPwzYemmR
         JzWQjSfCCrpp+Y00qA6Wkk7Y4DPSjWTrrmZuKQ5Csw+zgRLsz5+u9ZqxeAwKJP/AYOp1
         DBB+fCsG8cv6RMHyZwMuFsLfLWLuQOpt23DpTtXEbsPqnQiAjj4GRaY/mty6qwdvAZaa
         ozeA==
X-Forwarded-Encrypted: i=1; AL+hErGE9m7dX9htOx4UMX8XOa69fgwdRHy0snuDoVlRFhxKT47KZanVKU1rkBLGQTtb+yjXaIWM/L+jYJ+Msk0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzlktxsLB0qDXGj5N331Te7uZhOJXJU5yLuDKpThemEhcB5J2e
	8cCRCgrUF5x2RRGnymgJIsqq6rhK8ptd2oKepJhYmRAekDWlIjx7aV5yX399qwyz+yR2xAoeSjO
	fCsJu7VWGupBDvP/GU4rTGmP2bvVgACUxFSICO98eqBepxQHA8wwErsI7MAavwkXBRfE=
X-Gm-Gg: AZFdTZeKY23RW3qldjlNUU6cLRCgh/YPnNuXgvl6r5SxIF7BK6j3DfF4eDERAISiduT
	ANy09XNrMh1WnFjsr12qZqe+qN6Siua00bxQVYMTiUiC6oHiRmo4v+FCVAsu59fEH9Zpr9tZ/dD
	CtjUXiwqWv5w62seFc0A7yPWGH+8nKKkQffRvP6KtePce+K+nxlZ01N5FgCM3jrunE3H01EBTlZ
	eWxfC9abyVUEEuP7LUbMz0GJarASbttFA2HyZNvrkxXkG6puFqntj/CJKpDvky7+PZO4z6AnEW+
	9FlzvCH8alOrI8saiqBqhOdQsjAC3dxYE04qk2oUi6rrnWIkkrCwX8zXjmLBa1Ol0Sskvx3dZP2
	awMcGBBM/FeqBq/oaOhWNA0ZOVddl3CiwSKbzXx6ABqPZ1Z5OdR7CUzU1qE3P14LWd9C5Qz+mBT
	8=
X-Received: by 2002:a17:90b:57cf:b0:3b8:adaf:261f with SMTP id 98e67ed59e1d1-3b8ba41b469mr1807665a91.2.1796986508670;
        Fri, 11 Dec 2026 02:55:08 -0800 (PST)
X-Received: by 2002:a17:90b:57cf:b0:3b8:adaf:261f with SMTP id 98e67ed59e1d1-3b8ba41b469mr1807636a91.2.1796986508175;
        Fri, 11 Dec 2026 02:55:08 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.55.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:55:07 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:52 +0530
Subject: [PATCH v5 08/10] drm/msm/dp: Add support for DP controllers on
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
Message-Id: <20261211-nord-drv-dt-v5-8-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1278;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=js/42ZM5TRuRKh+ceK/4EKZGO3ocdGrqDlM65lvykyM=;
 b=HvGfNxWs6zCb2vm+hPjDoZ+CBHXTgsv1A8tXRr387+sfkn/1mUSFUvg1NFjBD4+15/qyy5ham
 gzp9vE3Kbx4CQhpIqkycnbXhirMjqO/GPjBvYPBKsFOZB93pCTRcKH2
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXxLDUDpteFL9a
 Az7u/LWTy0q/cXsN/JIpkHBxbf105OBLwizOJ8gtwSA5EzV0AKzqPMFSvVacFy2ejKTYNcdtaJ3
 lGQYYg12TAv6A/yTPKALPII6ZIwc/5c=
X-Proofpoint-GUID: AAvyK4kzj7VOcq6GFitz8zOt_kiozGT1
X-Proofpoint-ORIG-GUID: AAvyK4kzj7VOcq6GFitz8zOt_kiozGT1
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bd68d cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX1PSHim2mgQj6
 kzACsuq8ngExFJUwmYU+qhNH5x6Z4581KncE3Gy6rUQeJY1VA3rsQpbWtPUkL1n4SFnyR5Spvo+
 omWiBZTxd6YrtsjNbo0bjbT/5O5UO30C2Bf6FYoy+6muPwocEIuuSakeTuBi5IcRr7e9ZEb0tAO
 NNNMeclROJ3uEIdhNKC10jAjIRSlgGhOZY7OztaJGD5db9ddnbU1Hy+qbWs78iCqvpdUAPR32S/
 RxYQyYVakGuemHdGBOze/lxlz1wReMa36GeIGFrH3nSomtOCRmZK/jasqcT1U7k8XMdJh1VPJgu
 EPcmq9rX2etK2XfBhHKfkMlMaX2AOKRSJwrbprr19SoI/GM2KIKOq4WenyWuo98MLucj9GS3nrp
 s7XbkC7XJ2ByI61jqnpYODv1qB+6vDrq134x3EX7KZYbuhgATQgAjLzTeB50s8RG3616VIRwfjl
 RbCdrprzLEXmr5queqQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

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
index bc646d172abe..1f4ff0a986e1 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -104,6 +104,8 @@ static const struct msm_dp_desc msm_dp_desc_glymur[] = {
 };
 
 static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x0af54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },

-- 
2.34.1

