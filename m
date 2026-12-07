Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619639;
	b=pV0s2oJ5exMZVSdPs9B/jawsV5WlLhwSETjHxIjNYWPqSKwwYAM7n4TF2rEzG4gVkdvn
	 WwNv8CdSbslbUTo0jTCLXUksYo+mERw3bU265eC603ZfaZ8HOcF2D5syrMrKZZ6DnepZE
	 GxatwO/sO6M0lLPfwBMieyz6N8Cc8r2RUB21ZuSIxh/cTYwS6Z8Ohk+Tt8Y1TmusYm5DB
	 oMvUEfpkK495mYSXtjMxhaEdBQicSC7+PgVdtkmnn2Jv6uFQ+CjvkW28m9M3blLvlEHf8
	 47s78actFoDzFMd3YN1f4zYu4xnRysZIkLY1kB3kNNyekBBjfBgl7eKRI3j/naR24TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WfKFVOVi2O1ed4Ch5rzQr4O9YwEpp9y1kmpExF0X+ZY=;
	b=Uh7wwouz+R09hOXZ/YumFMc1IjTrNG0hJZegsSlRd6+fVmCJvT3XA/QBP5S0gF6FJBTD
	 YO5z3ayVlsJzfhy397RUmIKArKD37FT99q3owjtPfCXL36sF0of+RxW2Kg6hrhAxcEbf8
	 ByoJEIAfl3O5glIXTslTr5LtGTvBLeG0rA7v/W4K2yYIF/1n4SYWQlRh49Es/S44q236N
	 V7xljKJI5j8XwALuv4dppdjblesvuxMAIOcW7ZrVUWxY+qMqOQfwGQblTMk0cQB0cGBKO
	 YQcsvqcHbp8eiu0S1MkmgwbjMZSw8GSoyWYCm84PNJqbyQg096SBPeufj5gkVss3MWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e2V2LbLB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kCq8+agP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE17606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFE17606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e2V2LbLB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kCq8+agP
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746UYP671584
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 05:00:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WfKFVOVi2O1ed4Ch5rzQr4O9YwEpp9y1kmpExF0X+ZY=; b=e2V2LbLBsVrs4v7B
	oUoj+lJM9onxznbWKZG8SrmzRzBsVKTKkyBHDDyxY1QfsNK0x1oAndGg6cixI4FS
	A6nqwKhJWsicM0Ujatobmuo144D0tjzbteZiviaI7o7nUAKnLY1YtZ4hN4yuTEBb
	FghLTlpNbJw27wp7Y8UGwHqBpp5pIHt/8DVa4kZiQBbO5TYEwM2DyX1EY0Kdvd++
	IqM1NyvQdQoGzWSp4MEma4OfDqISzGjVerf699KH/wmyC3bgZvAHY17ShkW0joNL
	e4/zhErvLEMKnf3kCEnuQcaod1LmtrguHxB7usta1EoyzG6MGoh+LsNJPrDzdRex
	PmgYtQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshnjdh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:00:37 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so2695650b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619637; x=1797224437; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WfKFVOVi2O1ed4Ch5rzQr4O9YwEpp9y1kmpExF0X+ZY=;
        b=kCq8+agP2qevg4+QhBbcIbXga20oF/uOwQOxh1wDK11AdgCZ9FCn7lzNFPe3LsoqCP
         y2g/BgWaJOOh9kJNwZ0TImGQkW9w7yzy0bwSiy8hkTz12W0RsMRa0Il+1PV+KomPdm7l
         VeAtouV9/8t1+u9zdQN4MU0nrne1Q88DM2sMtq5PDJ44aaLozy970NzCoK6lOg9s0tAM
         T/5vYP1/Yq0q3M1FLLWC99nE5qgCspyy2990I6x+7loPLofv4hadymVnoQZgQBA00A0K
         uD4uGaQzxVvZErE+G2MdGB6jEPAZnEyTt5qRlckfKoeiy9GSFNxmfShIpUfDWbO04jV2
         Mo7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619637; x=1797224437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WfKFVOVi2O1ed4Ch5rzQr4O9YwEpp9y1kmpExF0X+ZY=;
        b=tg19zu73qJZ8RzWLRpa3aRhHHzJ48NalaS5uZ1uixgwD2JxHU8r7XBpl7h/IpfYbo+
         6UVJ+yYSj/hMh9SMeMzxxNsSU/8ZAReRTRS1lXtS3dLejUx+nSgRMAwvxftJ4VPpJYZ+
         ESapk8vRUki1hgb6yS3LQhlUCzUeIpIdB3Cnk58p6nK2kOi+g3twwz5VcYxzUJT/bOkk
         K5kr623ehGPOQUxTsnlNBhleW5SMvGC3CF9EGqUB2r0e2Hug+GfFySsxy2G4RR2/Evyo
         rcP+jzCLoXnbzM0hMCGcygyn6uIMviHEAszyw+8Lr0tEPnJiXI1LUGilHVcVKDBJX8VC
         B1vA==
X-Forwarded-Encrypted: i=1; AL+hErG+vOznyyk15Id52enTQGQu3G+QMFlfFbdNa95KK9gAbGXhJEF/t9nH+K+FOIiN0rnBn3QL4oqkw/ZbB0s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nPplgDbMsJlaqzCh0femDDevKnJ8994Me1jUFYRpgI2fARnkT
	pfIxvENmnCKJKhgoCMGuo+bPbwIIYV/5cXKZNcIyNz2Dgd/v7zTgKszGkWGPBNJPU/f1stJOkco
	xzZbw5ZYxUj6Et2OMQmIGRzGnWymyvicZWDKiOcf3GB1+WxE3fSa5UppWIeNtRuAgAak=
X-Gm-Gg: AZFdTZf56sqjVMKkjSoyDBVcOAQMAOVcqJ0NmisDlNOVrYK1hULRIGx/SQ9JiCkoD3o
	xrUR3bXXYvQGTI0McGDa73nt+nUyXP+1QHZUWV9zavlY6cfcaclrZWnbe7vZulZfB2nT/AvG29H
	GK8yqADqUYXdJbNF8mp3nQYpvRB+Ofc7iaw3vlCMZd8dcOvicIOWd6qeclldzVeD3mwj44GO5IV
	VWTLHkTHm+aZeN4I3TLd2QZXJw6a3YuQ8jgUBb0UV2nAxc4LSGwhWTbdCuM3ezzWIsbbD7Ogz3m
	rAnTVAzLmxzG7sIxny+WoHUA748Zf937hZa/tk75Y+5MPiTWcqSX0lq5qLxJskO0mrlwPqRxc5j
	guTqVrj+ykLi6dgLtsKsRaPh/9Ldh3IaOLr00gOyUzRe5jWcMTy/3pKyykJzz5XvFT6GcANsm5V
	H6CYskBS0CnlrF5kWgIKBFhLr17vjA
X-Received: by 2002:a05:6a00:c8:b0:8df:ec3b:5970 with SMTP id d2e1a72fcca58-8dfec3b5e15mr2408952b3a.3.1796619636623;
        Sun, 06 Dec 2026 21:00:36 -0800 (PST)
X-Received: by 2002:a05:6a00:c8:b0:8df:ec3b:5970 with SMTP id d2e1a72fcca58-8dfec3b5e15mr2408931b3a.3.1796619636100;
        Sun, 06 Dec 2026 21:00:36 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee41sm5174994b3a.12.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:34 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:20 +0100
Subject: [PATCH v2 3/8] drm/msm/hdmi: Split PHY init from power up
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
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-3-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6003;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=uWdb41Pa1CfefGZogLsenGIvtu+J80RDg6l9ABMXN4Y=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1rAX+BEt1v+EFi+klU2CNgQ+aB6CW2u3cLL
 WWfylo2M+6JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9awAKCRDBN2bmhouD
 1+/VD/9/mSJHOvmFI3m16lnacY2FrKHROQFcF6Pf0dy2hncqfotsQzrQjbwoXrJffr4fToNdAXA
 rxYahmN9uoWgRaSguZ5ZWEdalebHlQla6I8GTSY5ligktAqA9ovw44L6LOQhseYrcR22j8XxpzO
 oNwCwJZz7uu9xBDsnci+0ERxd3k/t27plNU0Xhv6xu0WRjnw7pjZZmSydmwFOTGOCcNsJ8A71Ht
 4zZSP6VgG7Fifqy0WSxYOykf1t8W9Ra+IOGRbd+upWAPHUovR1h1Q7aqnWz3iLzyI1dmsmD6oJw
 V8OJwhozxa1Zx/R56rPvwAG6NCK/JxXju1S47e6WwjHJIEFr4kuPA3AHJtVy1M/cFwnoWAx9fiR
 n2BolEUpneuchXsqCO49YIZ8AojdZpAYC3+JMzAYpdpf1q/6ro9LYeFH4ystyOv+pZFNbjy4ZrJ
 R4aE9Kcx5vBC9llyIR0YGcYKgsVh4SpqJbjszMMVUgthAxber+Q3yGXXF1+upQBHM03146wKdcD
 PeEti0e9qmPudkkPKerm5pPsuX0q6UXlIZZgCujVogyu3LuuxfrBu+w8WsJzLyEHz6WiZkldwAG
 Kfpn44GRBeDrakmaxjtT8iDew7MaIomub1CZbNUZw5Wxw+pYSPfdTIPCZCiAzrferMAfM9I5dgY
 mbNrMMRSFLLJs/Q==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX3xXLWWDAdYol
 HB7X94x0YdAPDhf2rLxS5VdROyfv4I9johv1q3rAfftK63ug3qkXh2u/rmvXa6h4MN5M+NQGfG1
 M/52MmAtlzndX8u6bG4CXRQkmRMwUNo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXwRcoPla24NZX
 6PFMJsdUJhC4ZbFHkCVan2iY9yy045MowPNgp3egiTO4XVqSApJhW1czKjAvxLOb1uR1oG/9tjS
 yKbj4ZYjwJdR51azqFhiC3ZZ12z+kL6W2z0Vvb9rZAbAkeb9/xrpSrTItw5KpHXTG0kdhBor6F3
 qLUz6LmDBaduIwBHU1nWC3K6JNaryhPWXEd7PTl/w6Rrwx8bFTCghM5qWCK2izcXEf8jw4MCPuu
 g6/ZlL9OfPExmRFP8cRcUJ+d6nfmc1Bz7aKzYBD9q58AWd1+U0ExI+EWZE9Q+vlEeQSxESPsAWQ
 CA6wvneBLvoGTKZT6cgq4p8uUrPOM9x0CnD6Q5NnCrXkVqHOvjMSlp6YC5ul9gGncFoFnIkSPVH
 KYT6UIr8bDG71mwjE+AK2ztLrugWZcLIHwg7zIeC0+zLl6NyEi/k/1Cni/I3N4keZ1bZ+6zxgZM
 xve1L++c47jaz0DvNOA==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b163d75 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=05d6VaHTnKNHruZ_zX4A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: TDmNvXXHtlLCXLPt3HJope-yy-Vqucf9
X-Proofpoint-GUID: TDmNvXXHtlLCXLPt3HJope-yy-Vqucf9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011

Future Eliza SoC HDMI PHY and HDMI block require certain clock
operations, like reparenting pixclok to HDMI PHY PLL, once PHY is
initialized.  Similarly to what is happening on Qualcomm MSM DSI blocks
since SM8750.

Rework and split the HDMI msm_hdmi_power_on() into smaller steps:

1. Leave untouched logic related to runtime PM (power on the domain).
   This is done only once, guarded by "if (hdmi->power_on) {" condition,

2. During every msm_hdmi_bridge_atomic_pre_enable(), initialize the HDMI
   PHY with new msm_hdmi_phy_init() as it was previously powered down.
   Currently no-op for all the PHYs,

3. Similarly, for every enable prepare and set rate of HDMI pixclock
   (extp_clk).  This will also reparent the pixclock to HDMI PHY PLL
   later and should happen after the HDMI PHY is initialized (point 2
   above).

Commit should have no practical impact on existing devices.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.h        |  4 +++
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 48 ++++++++++++++++++++++++++++------
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c    | 16 ++++++++++++
 3 files changed, 60 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.h b/drivers/gpu/drm/msm/hdmi/hdmi.h
index 436d4f9fe346..306b988bca72 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.h
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.h
@@ -151,6 +151,8 @@ enum hdmi_phy_type {
 
 struct hdmi_phy_cfg {
 	enum hdmi_phy_type type;
+	void (*init)(struct hdmi_phy *phy, unsigned long pixclock);
+	void (*deinit)(struct hdmi_phy *phy);
 	void (*powerup)(struct hdmi_phy *phy, unsigned long pixclock);
 	void (*powerdown)(struct hdmi_phy *phy);
 	const char * const *reg_names;
@@ -186,6 +188,8 @@ static inline u32 hdmi_phy_read(struct hdmi_phy *phy, u32 reg)
 
 int msm_hdmi_phy_resource_enable(struct hdmi_phy *phy);
 void msm_hdmi_phy_resource_disable(struct hdmi_phy *phy);
+void msm_hdmi_phy_init(struct hdmi_phy *phy, unsigned long pixclock);
+void msm_hdmi_phy_deinit(struct hdmi_phy *phy);
 void msm_hdmi_phy_powerup(struct hdmi_phy *phy, unsigned long pixclock);
 void msm_hdmi_phy_powerdown(struct hdmi_phy *phy);
 void __init msm_hdmi_phy_driver_register(void);
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index 49587927e8a5..760d4721b201 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -14,16 +14,20 @@
 #include "hdmi.h"
 
 static int msm_hdmi_power_on(struct drm_bridge *bridge)
+{
+	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
+	struct hdmi *hdmi = hdmi_bridge->hdmi;
+
+	return pm_runtime_resume_and_get(&hdmi->pdev->dev);
+}
+
+static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 {
 	struct drm_device *dev = bridge->dev;
 	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 	int ret;
 
-	ret = pm_runtime_resume_and_get(&hdmi->pdev->dev);
-	if (ret)
-		return ret;
-
 	if (hdmi->extp_clk) {
 		DBG("pixclock: %lu", hdmi->pixclock);
 		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
@@ -33,7 +37,6 @@ static int msm_hdmi_power_on(struct drm_bridge *bridge)
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
 			DRM_DEV_ERROR(dev->dev, "failed to enable extp clk: %d\n", ret);
-			pm_runtime_put(&hdmi->pdev->dev);
 			return ret;
 		}
 	}
@@ -51,10 +54,16 @@ static void power_off(struct drm_bridge *bridge)
 	 */
 	mdelay(16 + 4);
 
+	pm_runtime_put(&hdmi->pdev->dev);
+}
+
+static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
+{
+	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
+	struct hdmi *hdmi = hdmi_bridge->hdmi;
+
 	if (hdmi->extp_clk)
 		clk_disable_unprepare(hdmi->extp_clk);
-
-	pm_runtime_put(&hdmi->pdev->dev);
 }
 
 #define AVI_IFRAME_LINE_NUMBER 1
@@ -312,12 +321,33 @@ static void msm_hdmi_bridge_atomic_pre_enable(struct drm_bridge *bridge,
 
 	drm_atomic_helper_connector_hdmi_update_infoframes(connector, state);
 
-	msm_hdmi_phy_powerup(phy, hdmi->pixclock);
+	msm_hdmi_phy_init(phy, hdmi->pixclock);
+	/*
+	 * Re-parent clocks and set rates once phy is properly initialized.
+	 * OTOH, TX DATA on the phy should not be enabled before clocks are
+	 * configured.
+	 */
+	if (msm_hdmi_clk_prepare(bridge))
+		goto err_clk_prepare;
 
+	msm_hdmi_phy_powerup(phy, hdmi->pixclock);
 	msm_hdmi_set_mode(hdmi, true);
 
 	if (hdmi->hdcp_ctrl)
 		msm_hdmi_hdcp_on(hdmi->hdcp_ctrl);
+
+	return;
+
+err_clk_prepare:
+	msm_hdmi_phy_deinit(phy);
+	mutex_lock(&hdmi->state_mutex);
+
+	if (hdmi->power_on) {
+		power_off(bridge);
+		hdmi->power_on = false;
+		msm_hdmi_phy_resource_disable(phy);
+	}
+	mutex_unlock(&hdmi->state_mutex);
 }
 
 static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
@@ -337,6 +367,8 @@ static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
 	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled);
 
 	msm_hdmi_phy_powerdown(phy);
+	msm_hdmi_clk_unprepare(bridge);
+	msm_hdmi_phy_deinit(phy);
 
 	if (hdmi->power_on) {
 		hdmi->power_on = false;
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
index c805724dfda7..9a91151d7e4e 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
@@ -104,6 +104,22 @@ void msm_hdmi_phy_resource_disable(struct hdmi_phy *phy)
 	pm_runtime_put_sync(dev);
 }
 
+void msm_hdmi_phy_init(struct hdmi_phy *phy, unsigned long pixclock)
+{
+	if (!phy || !phy->cfg->init)
+		return;
+
+	phy->cfg->init(phy, pixclock);
+}
+
+void msm_hdmi_phy_deinit(struct hdmi_phy *phy)
+{
+	if (!phy || !phy->cfg->deinit)
+		return;
+
+	phy->cfg->deinit(phy);
+}
+
 void msm_hdmi_phy_powerup(struct hdmi_phy *phy, unsigned long pixclock)
 {
 	if (!phy || !phy->cfg->powerup)

-- 
2.53.0

