Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599401;
	b=S9nsnMlSNT2zXE8JLF2a/ho+eWkDD0OaHhkE5vH5rv+kKzZ8mgtRBt3CIV1V16oakvdd
	 Kf5nHNi7Jn74CfXFkP8G0j4M4zhQQN0C70xQ/H4KKTTnkYjsYp5wzyn4UE4I6EkcfMy9p
	 WO8jWuqlzmqVWqOJnGHBYS3R6aNLvHms+qSdppPi8RorXoIpg/+a7xKvPUFVJ2oNVamzM
	 HWQbOofa7YoMBnk1AQcXGJf8ARK08/ErjHXXJq1tIsSZHR6qUibnY1tgvv8QLbT22QBDY
	 Q2kGGLf7R9DTtec35CfHbUY6mrmSarD/xHT2tGYWGkXtPx8cu80wFBizLAt/bctnbMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599401;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
	b=dL8C1AYc6d+8nXPtENaYsmiuiJFQd4mphAYTSEiPPBTIJk+lbntSbK4SPl0coFfnBg3D
	 PEYIl9V3pmv4zrDALBGwg45zatOmh5gWhs0e4j1KnUH9rDgZyJHxbomw/MeZ4LldO0FUE
	 PtqAbybdnuOciXjC16bersPVWOmf+j9uOgSIM34sTR90AwRs/iabNLq8Gq5GI6qqhzWWt
	 QW1/+1oOlxaLjkfsYAPLSf6lXqGFS55Puprw7qfY1aPr2BCTZtYqhS15Fb5oPO4O8nOh9
	 m07cNU72/YbPquWa5GMSBt3qdRdve6EExLY80ZuxaB91FiruGY71QwKNdSYcZz0hLOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Nwm/fXp/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="O3OD/yEK";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DF0606A6A0
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7DF0606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nwm/fXp/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O3OD/yEK
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftZG2436781
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:09:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=; b=Nwm/fXp//gsfo7ga
	Y07cBrReURJRnDJ4uTRk3IJKpHAXLv3eZOF306DUEILymeBUcKcDtAVgXt6tpZtm
	wu0LVZEuyhLBg/r/4Vq6YFtOcdhMRbG4rYsFwoMVJ5Clm6pnjDgRkBlRkv6A13mW
	ocuapTdybev0f5PufEf7n+dTRwJIvxhOEWRIVl++047xA3V/dSxVpLhBXqUr4TIl
	C0PsjKfXyYLcwkDIl/6A7SMYY92ecA/xhZYg9qOOSBMJGlpNuYLJFsY8+xBOPd/T
	88Etq6Q4gXen9HGKa0FuIsyoACyFQkt0aqwAd3xrOBOmb7aF120V356WGad15N8O
	VO+aZQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2rud-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:09:55 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8ea828e2415so1080869b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:09:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599395; x=1798204195; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
        b=O3OD/yEKz9nZgsBO1XvfjpUVCGackS5Ra+DgMmDFMuEbiZCGyTBOkKW9/5b2pxiExc
         FIgSq/IlV/VB+6x+fFZCtbDnSkAKrB5aEIDsduaZu76o/x7NylX8rwsg53SoeOjeVzxx
         19lLQoACdxjCfQSqgW1dZyWr40bamlCMEp7aExJAjug3lfi2dIxnWp4YaRK2dxXQuo8L
         ba8pcKCwH5/oGsM9qWQFUOxbtW2TT5OAQmB3apgRkItC17qHcPaOQpHbaUGY7HzQwURl
         LDigBNfyUWlhy1uJiOs9su2ulyCFe/2QZMRRij8l/JVkGSi5M8j7m9WqoouYwt0wdIEF
         G/rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599395; x=1798204195;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
        b=LEKNIfKN7cN0EhXKvIFDLuVpTdTcJwqSXWRjWjrRCudSYSkHSalNH866HkI424vhYC
         yUZnU/JCTqa8TlpYBArrTTByRn6oJW5kfdK1mhIvBhY9EDgx13HA5HGZthmD2x/D8Gde
         zE3EowGF1jcNTef08ydcliRFIB0i0QIJLUy3cq85yxW2nWwmESw1E0gtSm5JylT4oSjP
         EjUk7Sthtvd3YYQY38cfnMz8XTTRmEWN1qDcLrYVapoLBvp+H/hXnUBGBpqFoLNGt17b
         3wxgmUIoG0wO3yzA428q+6EG+YLEpRVn7Ir/u7TVD3NGrq2gsNfW0+W4bu/1QyKJ7ZOS
         Q66w==
X-Forwarded-Encrypted: i=1; AL+hErEVLmECZSUm81asDLwchCO7YMADcD1yizQegmt83V0LBGHX/yjaPcDlmTLJNrju/kc5YFO1sDtZ4AJechI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfX/37IIZkduZT1dugLxf/yU3mQwg3+DYB81s41iPKUSoTNNAn
	f0IEkriBJqixPbdtH5jhDNMtcYu+yJ/RztE5nxeRNMoqErR6o/mrBP/n2xSdkTA0vjfMrIzVQbY
	QsCNNaugF4zthV72Y18V/1ABpIGKQugcVHfGYMmV+iKBQ2nLWfgWAg6JFb181NVh4pwY=
X-Gm-Gg: AZFdTZe9hfW+qZ3Vv+KQrG2U2uRQHdMjp+9tUb9u4xmApMX6u6SV881iuk88mTJCj6I
	n4dyybp7TNIi90hdFgfoFLSdQc8ir5j2ZcPBOmR9Cc5dztSJejWEFKj+AmGr2pIRPnt9cIefDE8
	gPctmHbAv3DwuTOyiRwj/ysIH6lcMCUUlOHWH1aKj/mQb+v/wVL+bU4PWDbDIYMM5VofyNKv8SD
	lIGRsS3qCMAnCT+P86VAYTe3bp5M/rCO37M/2RAx2oOr6uAav9FlMUMxicDqolgCBIr8/XErZXU
	MtP8qVm4B4AwNWz24QY+JCu5UXNnR6E6gqokWtWhW7V0ZYVeFb4Th6EnhTAnB80QHW0zBCHQqwq
	glEosL2u9kOFpODFCwv6iTYbYiwwPv4zjMtgvRb8FGrrM8ZFe2VBS/XDycz3/yGrkyVhJGsIMOa
	fA2LXx3pU9eGw=
X-Received: by 2002:a05:6a00:2351:b0:8f2:3e79:758 with SMTP id d2e1a72fcca58-8f23e7908demr149537b3a.45.1797599395155;
        Fri, 18 Dec 2026 05:09:55 -0800 (PST)
X-Received: by 2002:a05:6a00:2351:b0:8f2:3e79:758 with SMTP id d2e1a72fcca58-8f23e7908demr149485b3a.45.1797599394690;
        Fri, 18 Dec 2026 05:09:54 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:54 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:39 +0530
Subject: [PATCH v7 08/10] drm/msm/dp: Add support for DP controllers on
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
Message-Id: <20261218-nord-drv-dt-v7-8-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1278;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=RvPNO+KwTrTfKoqbRpwW8qqFMx7Lx6FmIBXHmSwlWL0=;
 b=3vFIiM/+xM0ORfH1mvlO5g1TeezVaG1Q5fMcFkNIu5bkCptzEE45xAyFeBQ+dx7HsSmyxKchk
 Nu03Kn0SHIIBVHbpZOMUQsCgImUodNkjumYc4bS2Dm7VMQBpMHXS7sH
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b2530a3 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX0lqSTvtbLZP7
 dmsNyptqj9T49Vv2GqR7bq8LH30stCy7JtEQEH5nr0m/Ddj3EmAdoBp2tyn7BrSH5m+o7DdM/Rh
 AFQmyV3hc0cBGNmRCWL9qAFEb8Wvr8f70eDoYTgbv834RGmE8J08tiCBVWI+cv5qS3AfPa9oBf8
 T9LsdfrY9xWMuQ2Ng5ufPlIhGxHANtmhi++4r6Eaq85F1JU2vdNxvHMQfKYf2oCZHDZHOBzHgKq
 HjWDJd1lSIZN5edoRYZk/OM8GUO0DkCfvGHmQF4zaVMa98vX0p25fuz9sjbUMEXgntRy6HUlZBw
 sRzfVxcA2hy4yZYmaNqhbUOBtGr2zIA9XihKpt8xFx18f7p3uWNSRrwkXNqxAl7EhgMBoZQeCdt
 eQNSRMJJQdGZFn27O9WxsPgkUShxd50yu/On1cfTq6K2wrio4OV0C5aqG4H88ytZl/GsG5IQlbn
 E6XLcQ0vUKlVCgZ87UQ==
X-Proofpoint-ORIG-GUID: riDZV-I8XzLi59VGlFRHucssnI9DL1fN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX0jS84/bmH5Hr
 1+pma8cwfnAlTxrPLpZ6JrfcRbbMhcEL51NzhJoGalmrqWG7xFioA/F3YdPQxwInQ1rAKOAAthO
 DaucVijbosXXxeo/nocQ+I+850r6/Cw=
X-Proofpoint-GUID: riDZV-I8XzLi59VGlFRHucssnI9DL1fN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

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
index bea5fc1561e2..f482368d8a14 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -111,6 +111,8 @@ static const struct msm_dp_desc msm_dp_desc_glymur[] = {
 };
 
 static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x0af54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },

-- 
2.34.1

