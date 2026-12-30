Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649606;
	b=3KI1CfC1vPAh6i6WwyFK9sO4tOtC4o/US8UkRmAoRZoglUw1rTTg6ggsoyFb7ROoMP5e
	 +h2bIcPGMWLAkuaQzK8sX8cVjeagpxf9pJDGt5CbT/hBShxeJoWQd61S4qCjX4DJZq/Ma
	 NoXykcNJ/k0SmXleZb1BaEqmT6GFSGruwG8d3rZTXdNn0sVIbUS13B2iyV7//q0otSMlz
	 kZSCI6kZjoyZRfwVsBhgqqAmkAQpFIK/wFqMt5EBVeSbQa09cBUnF4BedPXgPBUDUcCSM
	 LUTBqd1uR1SNvuOfijjqt3HD6Nj2IvrqRGLelrN23H+/L3zAfEYfAxW2EoXA90a/vXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649606;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CGW19kiMxZQiqBzNOM8ZLxf+nV6ZwlX3ar1KYXV/Qas=;
	b=2gZf24DDU5bkU6Czqpzs5zQvO4YmeRU3M4WG5NUoCLpVhOhP46luKRDwYiwPT8Iw/yHR
	 8emkgM1Evz0WKxpN7m4YCy2kqLZSrfcKNO4J97gC1LTMibQ+eOMR3CNwEx7wnA0rULnLI
	 mKUPfAbOYv2UHW1WY1uqPNZrwmE/BuD6a8tgsIm4WD2rJcKit3vH1/ho25ATt1EVI8OEx
	 0pRrADde0IwK8Itlab57c7k0TcG1O0mvvnqe5WCBSzdUgtFoUftqw6buIXQ4FTgMep9IT
	 QzJhL6Ald3l83Kvz/abJq3qtHlmYqWBu66jjMm+dRuLOpImlAkE0yE3PCReyczesPbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGrPyMhj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMWPN4p8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0A1606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A0A1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGrPyMhj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMWPN4p8
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqKPI473864
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=CGW19kiMxZQ
	iqBzNOM8ZLxf+nV6ZwlX3ar1KYXV/Qas=; b=VGrPyMhjXAoJAtWtUeP9CvAraAK
	gf46gx/IN1Nfiod31NWD87uQUYJTwgMoXEt3BQbKixSjI2Y7CXULQFxbIXWC/Bt+
	NNZycDkNYSHntpNibhfXlszZMA0nu29BoaCmolHmSGcmz29wvMoRabDGDQZb7rhX
	DOPpO1sBkj2H64KMbm9FzW3JY0GQJnLdFAuMSRdUcbAtWycHh8yZt0QbAJDDHl9v
	t1pRCa0Uv1eblAKSJdpFZ7VAf5Wy5323CooArWHY9WLJTpT6YXmnHuyiV00q/aGc
	Te9kFoflsQrfRvFoGazldOespNqRxR1++C54Fy2/NkAbqSWLdO/iKsXZxXg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevud7h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:24 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f246e6eeceso5261247b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649604; x=1799254404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CGW19kiMxZQiqBzNOM8ZLxf+nV6ZwlX3ar1KYXV/Qas=;
        b=gMWPN4p8ZWX9f5I3eD9JdUtftNM8+BdHDdyqK2fHMb0s4EpTsbYc40iy/vN7rSnvP9
         HYkGc5TnLkRqYjHIrx/84x3RGRl/2IDZ+FFtKzmsMuKhvLr+TvcMlLI7B/xB+cAcyG1K
         3GPnoKw9bI2LGAZYCKRYiN6H8HF/hQ6Vg/dNjqiVbndajE4OxZ59/gzRAn7mJ0Bm48Pf
         Jd8d2fsWIAhtmrVqemijq3ZrjXDBBt4zMcQ3JdPBxd1315IU3I99nZ2pA5j0iZIQF40P
         yBp+xPcVOxjXuFd+4Bw+YuwTOrgkj9rNDMiSytitu4zkavcmW0buM2NJGFoOC7AVwrow
         9BzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649604; x=1799254404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CGW19kiMxZQiqBzNOM8ZLxf+nV6ZwlX3ar1KYXV/Qas=;
        b=F0psu42dg2Xkt49/wCPHzyrwXBQx7bgrBoppy/EYCNx9WUIlbe9i5o595RPbDMw9Bo
         w9NvjaRi1OZeEh2HyOfPV7FCejA21cszcRvmxPE0tbI0HAe3hg1X8dbvZ2sLjq7dfjP4
         XM/A8AP6r7o61NMD4ur8LN2vLNK/ueMpagNJUNVQWQMWSIJYCqm8B7P0dP2W4caJoxrq
         naSLYRdwQj4RpGU+rO3cfoRGls3LiJgVl+b8gihXhvlTS9sfIqPXu60YFpa3Uy1V0u7l
         tKeqXtpqRq49at5gbLnHqRbSZF1aoXCrAgwKwBJ0ZK91jdaGQjmZ8DnuIs9/7BDPbCmp
         LCvw==
X-Forwarded-Encrypted: i=1; AL+hErHyf/MFHLoVETGXUKwdTNPVLo+MltMqEHka4Qt7373y+pVvDp8vCPLww2yW6Xx4bzgl9uYnV/VeEz69Hv4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt/080VdpSUOW2ZlsQRd1vg7gpKFeYaDM+bCOkg6EnlUBnLYLA
	ienMukBd6EA5jbX+GkYDNQOxAUQ80jVMvkDV3Yj5Fm0+x+twDE1QMA6Ru3rpsmMzNscG/g9JIWC
	yR1Yz7yQaJBS0PBlf6rERWJyvgIWS52tvK48zsouKrkE0kxQQKteJzhIeZtyBvMvzwdg=
X-Gm-Gg: AZFdTZfdvUZonf8jYnLpTb8drSHpFnCKW9n6kvaAFFKUS2tQuhDL0hgONRzqsdeLAfC
	V1fWlhjpqNomfaTO0dOGKNNWt4r1QOnwP3TdzG5nCn5mSDsra0ccGW+nEGRf9E/L6tYVAbcoTGq
	mrr0PZw/zw2z8tbU7JbhyV3azYODb+su91+iDsAuJmDFdmhx3l2TjuFQSZ5SFgyRqNVfLmVnkiJ
	tCNiGeQe8J7L3Ou+6lTMtvqBXBEVqA1x9osuzNdwJ/nvBbXhCJ51A58kZdk10ySrH6thGt2yjpf
	7MTf5N3WsBPJtqQ7Yztv2YSbk/RPY8snkS/wvsaUewxX1L4l6Wqmx0pUh7qw9i0pSOr7H6+3EIB
	57AIir+NUk1qB/kGax56ZYkLq/HQHDGK+sQ4/nED+T8X8DvW/oTQRuPCK4iWfTZEbC9tpRtJW68
	ONJGp+jidUyn1dm0n9+8ZecvG+2FO+MSKfKDxk4D4QyQ5SMQCKalcv91p3zLBxcS3v37jPxXt2u
	WI=
X-Received: by 2002:a05:6a00:1254:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8f26fc01d9amr17729608b3a.17.1798649604104;
        Wed, 30 Dec 2026 08:53:24 -0800 (PST)
X-Received: by 2002:a05:6a00:1254:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8f26fc01d9amr17729575b3a.17.1798649603526;
        Wed, 30 Dec 2026 08:53:23 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:23 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 7/8] arm64: dts: qcom: monaco: Extend TCSR register range
Date: Wed, 30 Dec 2026 22:22:38 +0530
Message-Id: <20261230165239.3626774-8-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXyvM2bpcYdwLg
 xBtgXVe/fv+h9bVeI7Bfvt7D6tuoeS4LfS9et8CUDYkmud1fBY6vaU0slnzq57O4MvxrsBg15Le
 WDVXv9aG72r3/onxIpUFw3k91W2nEms=
X-Proofpoint-ORIG-GUID: DZIhOMc5aA8h3QClZ_y-psZKQyMi6PB-
X-Proofpoint-GUID: DZIhOMc5aA8h3QClZ_y-psZKQyMi6PB-
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b353704 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=NwvaWw7O6pXfF_AsCtUA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX4nMNEnooG/OS
 trWoPHkhi7tZXsJl0/O2nlQKfs9lGNifqJVwSUP3fqga2mOjYmzF0aJxZx8K+R/XgtIfCPZLL+/
 rAKY1hgnZpK+168zMAWJYYcwPsHfTdBi6Vuvc3s7XDlYUadmV9jz/VE+2SLtgAK9BGCMQoqW5Hw
 ueBuwotvUcgDzfv3UYRHE9duGxk34ByBJIzys3HXKU70tda4aMfdoNeJUwlK/Z8kSJT+im2+bjJ
 GxPhdFqKISFKF58Ega7czOq+l1mtNrukAF/3ADDxprKkn0KI6UjpRovB/x/+l3el6pVKeiwKltW
 C30J4IiuYNlEFidwD7gW2tjF2fGPKq0ctOxbIZ4oN1phLy/qT6M9irfZbYR1L71bQleMbF+qxfj
 SedYXlNcQvaS/yN4snAieCIJAXzZ3ekREo/FMpWPVtMXh1ugNQjVb09oFC0y1TsJwW466tVp6PV
 RH97rIpAWmIPjIHCgpQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The TCSR hardware on monaco includes request and response
registers used for milestone communication between the HLOS
and other subsystems.

Extend the existing TCSR syscon register range from 0x30000
to 0x40000 bytes to cover these additional registers.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 074915ed2dc6..a5423d1be517 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2838,7 +2838,7 @@ tcsr_mutex: hwlock@1f40000 {
 
 		tcsr: syscon@1fc0000 {
 			compatible = "qcom,qcs8300-tcsr", "syscon";
-			reg = <0x0 0x1fc0000 0x0 0x30000>;
+			reg = <0x0 0x1fc0000 0x0 0x40000>;
 		};
 
 		remoteproc_adsp: remoteproc@3000000 {
-- 
2.34.1

