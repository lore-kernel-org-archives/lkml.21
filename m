Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518295;
	b=347A4Z5D8Y6Qem6qCoqBKvYRbGplU/lnOQGHbWJLXYFzTiNYgas+zzS8Ab/tHD5NF7GZ
	 pRs/KTTtCEdkiCPrG/pZBM+HzCiPhTiI7U/54najlDahKtyw7O/xe8EQiAprOjivCwPlo
	 /APJUDzR4zauhz1rbZ2eSrD//R3aVuPFPXicbgL1GoQYq8zgYz2/l5I0wv7P+bT/mQMyv
	 ozErENXRL9UZb6mGLQaHN2/QJn0o5cA7e5mXVEWRBh1c4xMKVE59C0EzM6qZluQpX94zn
	 hkk1azkWTekct4XObUVmAPcgbKeV5WkahtPyQxyefP7gPaPRaBytXeuq/pdVuut3Eow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BZeI/vAd6dsUbE8VsP1F5D0r9sDLLb4JxBkB95BK5+g=;
	b=inUsEDIy1k7wtnxzd7k4qwBxL6aXrhm3UDrBJM+DyejyogAmPCj5bJC14OT/kPbrDoZZ
	 1XFcbD/POL/RmS9+LFbt6hUbPvh22KWVWUHgKy/Q8JsKO3Z6j3y6r8vos5Okg2Si7g6V0
	 rVfW6qgXFkKcfO2U7OSDpZyv9P66js/v2401bgrLABYJNAsBnKJ09mzdlT0yp81wBopEd
	 41dekKID6RhAfVyuJQvuvV21Ac/vf5dmgtL6dCbStTedi9WORkAjQpYaQoe4zH3ol1YKZ
	 V33M9nahOWaoFRbpAIy3lzP1mjNjFlZfo7S7dmnQ97smY+YLdV1W5zM/hJMxcQuFWmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NPcBak/w";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aPSdW5Uk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D24F606A693
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D24F606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NPcBak/w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aPSdW5Uk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQgSq3463655
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=BZeI/vAd6ds
	UbE8VsP1F5D0r9sDLLb4JxBkB95BK5+g=; b=NPcBak/wl3VL8vcdyQ72ZaTQfHS
	CFuiTEpbf10NrJEzk9nkkjDR9abMItnM9C2IE5/LFsMsski4X/2HmSWd990+/k2i
	APFSErjrMSWEN4wYo1yrwADyi84MpwFiqBADJzuVpzkGWHg6xTPSBZ9PeYS0m3IP
	/5gmUCmZj/eHnfvGQjsacZ4ZTjUG6Ph+NONoZNIDXyatcbJAoLSsbA6WWzkF1bLC
	XY/GRi2H41r+w3F8arQ3k6Kn5aFNFz7bUM/4JEM1d5Ehx68RqwBj3iE5+K2SBJ1v
	/Q689UZFozG59qsOcCwp9g8eyssOXUwZEGJ1LeU4heM43VhbRl7jOWvMeMQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgjjme-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:13 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1383723dfddso988224c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797518293; x=1798123093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BZeI/vAd6dsUbE8VsP1F5D0r9sDLLb4JxBkB95BK5+g=;
        b=aPSdW5Uk4L8tFoBngn1NIUppkw7CKdyv9lxjc6q2DIwOszpCbsW58TtMvXJiPQ8+1G
         GbaRpxvH0vRNKqVNHo8I2n8QrL4YGW/rYx2VNaurZ68EjCvJNxGFy449b00y++lojCax
         TwPxCYKJODV0af7U1BGhuL00LlE7FMsn08y3GuuP520+ZrWepArxinHOER8nW5bWMkKD
         F+MJHcMlutWCFkMrt5CCfO+ftoYob+lZYnA08JjMPCCuUHFeFrIUsRTUxaAQK6Xu0D/G
         tVz8bIw7xAttDWMX4NIhi8JcYYd2o6gUa+Hr0zLz2S4++/CMnE2LA7+pCrZ2x8zFd209
         t41Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518293; x=1798123093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BZeI/vAd6dsUbE8VsP1F5D0r9sDLLb4JxBkB95BK5+g=;
        b=YKabK7jYodossiuB2EmQbLHnYRXVAeGZiwl2lZZrwJLAw+IKlgKpMNgA23DnC+Z2s0
         Skl5zj2MAwg1I0NbxoX+N29FU7qNoH4/Zbb1rZdVEXihLr6qAoXQmk4JFTesU9x1WufJ
         Soa4gNS99+fPHKdTOSk0oyWodedCKxHPAj/Et09Z1DIlqjOswPsEyvTm9hWIgUQgqAWo
         aHSydoV4Zwuai/oBp1rUpl/fzoKTKrnu33I3Ac75fK9LFEGmgaPixAB3Te7kp3XEjkTl
         f/kpRRy/8Z+Lj/yl6HRfGYMGJZmQvJvfkiAPn4Y1dVC8jJn4JrsHAT4WVU/KSmwXjEc3
         y7GQ==
X-Forwarded-Encrypted: i=1; AL+hErG/Hw6zL/2+BVtr5G1nDJUPCDA+sLTYmGRFi4aN741kHPw2jd9wb09e7Fhg9HFw3U7y/sZM+6LQ5nOiyrs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqHKhDiSnfulmsTuoO5T+YLsQCtq3WE4hIntCXC8tkQNvwLlak
	NSjIOR9k1yPMw6MOSYS0PnTlmjp4OY4HAch4j09hx8Ikrbgk0VK3MDWUJsG+8vWc21SCiDrrJjT
	fzFcdPzSHGXru9id+hCp6CnZYF2i6aUycO1g4OHjKSmkZBxLNwqibxL3xvZO+ZVZXFdY=
X-Gm-Gg: AZFdTZc7fdJFR7HGDB5Yy1tvEA+H9qT+0wKJCoeqQaY8Or7Pbz64RlTGt63yUwPtT2f
	ubdoL4cKIDsbHniPCVX8bbo8/OgN1NszpGjiozDQg0XcI7zpNDp6SZZSE8kim8IMPCnwd+bZjrn
	pP0k2OvbV74PUi80a4XkX0KAlg+vodK0MSYUpjD3kvowDfm0h2S5oZ352i5ZlB/k4Ibh6+pgMZm
	j3Msis9zWgYSaaVqBCPsw69DBmpjdOI6Ap7RDDnuHt/0HY1gL/DhZOHL7K+N8o0L7WOSwVP33Gq
	n81J/3GBWzbWL8GI1lO9I2Yz6b7QpIRqWkNSsXb1ECxbHtn2kAMPKgO4dJBlOlCfuaYiNVT0rEj
	rzhbnNGm3sR3ZSNYQANXq1jWNpTRO9bL85LP2bbP3FrRknjTrRdSuYxmXaEUZerAhpui8VAEDbU
	3cigE3mOvriav/2K6NhbucTjmCAcjeVQLT1fQ=
X-Received: by 2002:a05:7023:c9d2:20b0:1b6:1da2:c7b2 with SMTP id a92af1059eb24-1bc0bc41ec5mr1817118c88.30.1797518292760;
        Thu, 17 Dec 2026 06:38:12 -0800 (PST)
X-Received: by 2002:a05:7023:c9d2:20b0:1b6:1da2:c7b2 with SMTP id a92af1059eb24-1bc0bc41ec5mr1817084c88.30.1797518292102;
        Thu, 17 Dec 2026 06:38:12 -0800 (PST)
Received: from hu-jinlmao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841be541sm18094635c88.10.2026.12.17.06.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:38:11 -0800 (PST)
From: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Cc: Yingchao Deng <yingchao.deng@oss.qualcomm.com>,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        jinlong.mao@oss.qualcomm.com
Subject: [PATCH v11 5/5] coresight: cti: document banked and missing base CTI sysfs registers
Date: Thu, 17 Dec 2026 06:37:57 -0800
Message-Id: <20261217143757.1367045-6-jinlong.mao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
References: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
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
X-Proofpoint-GUID: cm9oWg-OlTpsvS_pfpFfdBWcE0YH3yoa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfXxmwk/NnuPFBJ
 h4F1puNLnNGcP2Pl49RCxbxGeK2pbzFB0E/DZ4fYGY6X1UZwYBbSr0irfhBWtgkJMSbUIgcPEKC
 GQYE5ZWngl0bL4JqxJpelry+x9EurqDLtpHDeVisyrcHoxxp7vPF+DygZLxpYWcan+UdbCW/WDX
 jSU2VncNXa+bK16eRpT7A1fXVxM/mXtQ0+GGU0hXWPOThO8T5Unv7VGNqSEYqSZ3GTzdeb5BmNA
 HQCTC1Q5S0ilQzqR5dMVpQkiHx20iQlpaxNU9C8hktBwq0n4++kBLJB0shza0ANqR/CXev2+MTY
 cMkRaXf82nzj37AI2n0klWvIUrc4S6BRHcjrqsr3EnUmmtuGxs/0I1HpZgV4FIWMbJgbNUok6Ju
 YTQcvBifOkN/WxnzeNCFXSE29FKMb3c4qJRO8AP6FU6DIVNqzdXvbO3yB27jXPDLuabIJIId0xT
 7VeIGTdZ0dM1amyBc0w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfXzuC0YDOBdvSy
 uo+fPN9ETvl3cFFfcYDCKEObVFQbO7tXIBsLE7kjFvlZGige+OQJOhExe22Pya7hh+nDeFdsFf+
 gp8GFfpyaJSnt8Mm243n68gef+n7L+Y=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23f3d5 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=7CQSdrXTAAAA:8 a=KKAkSRfTAAAA:8 a=ZlVeDcQYEk3IPcOgC64A:9
 a=vBUdepa8ALXHeOFLBtFW:22 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: cm9oWg-OlTpsvS_pfpFfdBWcE0YH3yoa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170058

From: Yingchao Deng <yingchao.deng@oss.qualcomm.com>

Document the new sysfs entries triginstatus[1-3], trigoutstatus[1-3],
ittrigin[1-3], ittrigout[1-3], ittrigoutack[1-3] and ittriginack[1-3]
in the coresight-cti ABI documentation.

Also document the previously undocumented base integration test
registers itctrl, itchin, itchinack, ittrigin, ittriginack, itchout,
itchoutack, ittrigout and ittrigoutack, which were introduced in
kernel version 5.7.

Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Yingchao Deng <yingchao.deng@oss.qualcomm.com>
Signed-off-by: Mao Jinlong <jinlong.mao@oss.qualcomm.com>
---
 .../testing/sysfs-bus-coresight-devices-cti   | 90 +++++++++++++++++++
 1 file changed, 90 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-coresight-devices-cti b/Documentation/ABI/testing/sysfs-bus-coresight-devices-cti
index a2aef7f5a6d7..a8c99928b518 100644
--- a/Documentation/ABI/testing/sysfs-bus-coresight-devices-cti
+++ b/Documentation/ABI/testing/sysfs-bus-coresight-devices-cti
@@ -128,12 +128,102 @@ KernelVersion:	5.7
 Contact:	Mike Leach or Mathieu Poirier
 Description:	(Read) read current status of input trigger signals
 
+What:		/sys/bus/coresight/devices/<cti-name>/regs/triginstatus[1-3]
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>
+Description:	(Read) read current status of QCOM extended input trigger signals.
+
 What:		/sys/bus/coresight/devices/<cti-name>/regs/trigoutstatus
 Date:		March 2020
 KernelVersion:	5.7
 Contact:	Mike Leach or Mathieu Poirier
 Description:	(Read) read current status of output trigger signals.
 
+What:		/sys/bus/coresight/devices/<cti-name>/regs/trigoutstatus[1-3]
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>
+Description:	(Read) read current status of QCOM extended output trigger signals.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/itctrl
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(RW) Control integration mode.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/itchin
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(Read) Read the values of the CTCHIN inputs.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/itchinack
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(Write) Write the value of the CTCHINACK input.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/ittrigin
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(Read) Read the values of the CTTRIGIN inputs.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/ittrigin[1-3]
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>
+Description:	(Read) Read the values of the QCOM extended CTTRIGIN inputs.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/ittriginack
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(Write) Write the value of the CTTRIGINACK input.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/ittriginack[1-3]
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>
+Description:	(Write) Write the value of the QCOM extended CTTRIGINACK input.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/itchout
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(RW) Read or write the value of the CTCHOUT outputs.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/itchoutack
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(Read) Read the value of the CTCHOUTACK input.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/ittrigout
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(RW) Read or write the value of the CTTRIGOUT outputs.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/ittrigout[1-3]
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>
+Description:	(RW) Read or write the value of the QCOM extended CTTRIGOUT outputs.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/ittrigoutack
+Date:		March 2020
+KernelVersion:	5.7
+Contact:	coresight@lists.linaro.org
+Description:	(Read) Read the value of the CTTRIGOUTACK input.
+
+What:		/sys/bus/coresight/devices/<cti-name>/regs/ittrigoutack[1-3]
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	Jinlong Mao <jinlong.mao@oss.qualcomm.com>
+Description:	(Read) Read the value of the QCOM extended CTTRIGOUTACK input.
+
 What:		/sys/bus/coresight/devices/<cti-name>/channels/trigin_attach
 Date:		March 2020
 KernelVersion:	5.7
-- 
2.43.0

