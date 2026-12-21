Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835563;
	b=5M+1JEWVTxAuB9EC4EA3kLz57yVGfnR2ZT4ttOkczpbuTlkZlhILvTrPksYXPMWHknNy
	 ftryX7reMnNOkzDcOd5FFa7ChEdEdCQCR73C2LsTdBTwxlIacENpd6JuyjifwJMZ31JSv
	 yPQCAauvmwJw66LRLBT1c0HbymWjV/q2UIAJ/tY+/3edD9+7zAHYbVPufFu8dZhDy9Sw7
	 b1ekaMrQbohTS0aPitkQN4jdk6pCaGnSmHtwxmRI/B5btsTkeUyM9tsBmHtwXWJEW4uD3
	 /2VZ7bRJ8IxsDHvxOvxFSleQtiUZOz0kLqOOH5uQePQENTSEH8EMZ/ouC5ip2laEOEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835563;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=;
	b=ejnmaShjN8BIRk8BVLIfBwpNWM2ZVHavB1cGWnb4Gg/94goBqng2XPpeEDWFiagHPklo
	 PAbBRn1JDWHqlQz8TuhtzfCnx4KWPvSxu9Jt5ROGHPmR8OzDGq0seGmzu3KBvSHCsSxY6
	 8ZbJRSGfC4NCJ77AbD7eepn/MMntmoqsGLJ3IYLLCZSdo3xP+HZQlWW6PXAKZKDsl9WTq
	 X3s7OMC2FCvmLzNonCLyVt5BwAlSHTacVXKgVSjRzauEaK0PPLyxFtkYGRAdKZ2kuBvK2
	 M+L14S4pWgSefjElU8i85InDlOY+MWwORq+QW1u7PEK2rx8SrWuLrBlFbp308cRf8NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNAzAvAK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0mDEJSN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C41D606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C41D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNAzAvAK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0mDEJSN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4b4gd952364
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:46:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=; b=nNAzAvAK/saXB9KK
	LLjlx+u+WqFFrQZVeQjm+mb+CknKzfgVS/Hegyq9atggsJRg7AD2NkXvRfzdE0hB
	iSfpP6eE2JMpa/BtmOkw0pjqYpIwG8m6uefEWFgN7qAphG+1jNsghzCr4utkEeRF
	JIXs3xL46/8gvihno4BzCgg+Dq19MeOf1CEXpJDQkWd7a4X+7jFlqDDiEPOFI2OG
	5guNvLyFsbpgUWC0eNqex22CeQfK1X7i1NX7beSTNFLkpLUc0F5dHvIkBxbFG6gX
	yqRHobwy9EC4O0sli+YtrO7wpfmmapl8K1oq2yEK/wP5cozyWTffDQGl/cmIGFSV
	AG15hg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8mvva-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:46:00 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so5513852eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835560; x=1798440360; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=;
        b=Z0mDEJSNnEZjZhT+OdES6XE4uWmvQaMmVEf6Urs5V7F5W4K2d6yKKf6ydMaBZizq03
         mDjTlnh/g1PH6nIchIiaUOWpMyz/7CoaLrUYKCzkQ3VVMnOe0acpkNfGn/yf3/cdULKF
         JflRIYy85MLtxrPL82YJbIbjZzB5bo1p+i+8HXvpNPnPiP4HrYFGWFdG3eHCmteNOrNy
         5UNmGA5lX5iLtuvAZ/79FOt6VHNHPpYCbD5n8875n1OmOI7jEBpGg5ZDkTX2vxE/ewpb
         Flnl6cvHO2VoDP/VgsvbcPwC30FKilSEU8bhPCTlUM+ZbPhThs/2biuc7Sgga3gqh+XU
         YGXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835560; x=1798440360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=;
        b=OjnrL2uw9EzogxqGtF1bCGZ1RFprcQTSh3BNngGkQm/EOog3Qupftc3kVYvniX1Snr
         8ufEoMFE1uZAu9C1kIVgjkgRltPeaclJpKuCHSummoT/qAfC842h3DnbvGXRqBATqE1n
         V+aecg9qwjvyvqpM+p1bUSme3l4kvdGHUm0TWYMeb93LAb9GXYSrVyZP7Osy4AmlqOcP
         zdkJ6/7VC9T4sA0GfoR62gQIolax1GYtGk0i4Cskc+JCE87cvke/IQM2kn713chws22m
         kfq4A6NKm0tNTY5xZjAVP5GMpDYxAjak870lU8iUmygKfP6gVtWrqNvalrlIbYEM0vVV
         bu1w==
X-Gm-Message-State: AB4q+uFkkwnVD9boalG7fpKirndbXxFjhGcIbBCuvZfKPyQF2CJbKOiZ
	+IEyYCZACNHBRheJ9Jj/jtcBg6n/zIH9iMvIRYxWrdjUYsW3ef0rJGROVlqULSVios/HJ/y2g3G
	UzkNgEYl+DxT1kmD93FlxL8XgklypN77zgA0GoibOzdwhoX9MDYfLnWRA+zkRadCmW20=
X-Gm-Gg: AZFdTZcc+DREFExbykutHXzk7x66KdsSIY+tnyMmvEDwrcTktJ20C6RYUZv+nPYsxO5
	/TSCujQ/ikWXkADl41edP6Es6rakqguHKDcFB2OYaC9L0PhtSCwvYu5l/jpxZIblMmm8yUwRaZE
	yLOq1Q9jNP8hNHtGIpB5A8uvHyWkj9go4A87BidPdzNXc97r6N/O6aRcP3UqIQT5Bnunu5k/ZKS
	i0kWaEWHDAxGkvBgQrGu1SH6TH/c3DXdhL4GnfbhZvXUhhalFOh+Rdck3uiRrIvr3fnJ7WptJHH
	GVpDGYK8d9NFj745fuYHxoJ0Wr7hygU8S2Cfkv1Ewr13wQ5n89Ch121Dctwv4399cMye8MQTBON
	ts1wrkXrjV9mSFU0Eem2zppL9K6izR5FT6xqyTbHcFMEWuz7C5rxZhzfwA+/O6KNrE4hBAdr0c1
	cnP27/aKNTbT2oagOOpHRPzofhEkae7LRzOnFKt6zTg/E8Tn5FfEjA+ODRxkZ/diUxGMGX3tllD
	KWfrt0HVlrXJQ7Fvg==
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr9626109eec.20.1797835559624;
        Sun, 20 Dec 2026 22:45:59 -0800 (PST)
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr9626076eec.20.1797835559192;
        Sun, 20 Dec 2026 22:45:59 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:58 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:31 +0530
Subject: [PATCH v4 3/3] arm64: dts: qcom: ipq5210: Enable interconnect
 capability to clock controller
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
Message-Id: <20261221-icc-v4-3-51f95f1f668a@oss.qualcomm.com>
References: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
In-Reply-To: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: NeSbxqY2mr1sP0PIYHvBbmijsT9n6GJV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX1Rd7YhetMBQy
 rEwi7s+AiUdia6gaeZkwtpEvBO9vPt043XdmCTBSKxkdrAUeSUxgPx9kbJh28KWai4ZWwjLhjg4
 0YPnn6mFCX/kBCLA0j1zGLBme346Q0Q=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b28cb28 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=JR9XVsisKQFD673mhBYA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: NeSbxqY2mr1sP0PIYHvBbmijsT9n6GJV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXxfUN65nVfWQk
 4HhYxQ6HEQwmm7pxDyHiMhkFfJ30AEv1LoAMqGqV2hsSXUbGh0OVLlx+1/9UNXhepXe/K1FDsFS
 zZIU/pepcAf/B16jE2iHMEog6yrYvVstSa/+P/AkaUuLZcQ8RfkITHmCW4O63l7yvYuZIrcRhJw
 MmaFVXWF938/BLPCDw6D7I5jqjV8URlfrhZyQW3n0yhS0e6Nhz2tFLpjYdcRGLtCuIaFYD1uMy1
 Q1/KntUvT5c9imSMhE4aRyJ0JBGR893/PnaKRCb/Lk23CMut/M53t3ZXj+j29CY17jIiLQjXGlR
 YLN8iLG0OIYzfT/EgUSEwW6sXjaq0+ZT924cm5hm5nMyAO9OV0Vh84Yad7XGNKS0C/X2t7A/G/N
 GDpg01596dUbfBYJQRZ+ghY3hN0/KSbZYPxYVKDLVt70ZwDDvMK81iQjNw3oR2i2RQM1gDe+Lqx
 5gTpjjPDmdJcycitInQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Add 'interconnect-cells' to the clock controller node. This will be
used for enabling NOC related clocks using icc-clk framework.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 0bd878629fda..0eb8b9159616 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -177,6 +177,7 @@ gcc: clock-controller@1800000 {
 				 <0>;
 			#clock-cells = <1>;
 			#reset-cells = <1>;
+			#interconnect-cells = <1>;
 		};
 
 		tcsr_mutex: hwlock@1905000 {

-- 
2.34.1

