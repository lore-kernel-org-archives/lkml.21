Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649595;
	b=i+cYfLutjvMHpVogUUFUXItsmUoYWxq3cB04AYV4rvpayuwHP3K+46x6G2HeS6jkm0dJ
	 1GWVAatwX0H0JB5qD9uZ9RN4nZHgCt+05wuWyXmHc7u0PIgzgHN7USSK21K/oieZRNiMd
	 KvCsjmkNXVuCnhLRPOqeo6rlxmyvdjiJgADL6LLoPLu1PcncvMwtHrCgf56tKUOSCQcy7
	 4vtwUmA9sY5wBrlvKqpevi4f6EfjEXDvRDF+3/Dvq/w7JN4ZA0PZVWiLSG+g97fCfqrJ/
	 vSg3aPTASgFByflPXL5Q8VhJzTusL0wBWIwFDfEAGwgV4Jxpv8IdFg/COEjKHaqj3pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649595;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CB5qglNqUO4FNq1q+YwNcV0YgOilOAagdGZpIQDwyMg=;
	b=oPufWJb/BdM3tHGBWottONRhqrVusT7g6zZ2dxnK/qvGVc7spVO4G6jsW3aY+ED2u16h
	 X+TVby1U3OoDDiPdampEsdPGHaCN2pI9CSJIE8XaFJg4uj3tM7oYHbX5F4+eVkgeGywop
	 2yluwJ5MuvNicKxRuWHWPFF6T9Xxq4pQnHkASN4rWhxbDkFIJP4gD4ePYOOVtOebwcMQG
	 mUIxoyU2XcLdGOwUwq6CfUtaEsKFVge02NQwCGxW3ZymOmT0JGisct6iFTiiJq6dv0pv0
	 b0JzAFR6a/QYTeClnr131nksbqAwB8oPXdMgxQk9mNpuEu+QGuhTIofm8CYBFoRdh6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f+RCsVZ6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iPbH18PL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C317606A68A
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C317606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f+RCsVZ6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iPbH18PL
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGq8SK2675746
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=CB5qglNqUO4
	FNq1q+YwNcV0YgOilOAagdGZpIQDwyMg=; b=f+RCsVZ6WcsBOx/EfrpudMO43JI
	R0WsC2gEaN+3Fl7OMzxpcAo8lmXV5e2WTi9HA9+FZ9j+aXhTtjTr6/JKKeMMfPn3
	nstlxu9Vz/s4MoH5WVmWbYTorWSVFMEJaAzU5mnBfHhA1sJPZoSBnvU9UfHxXDHw
	yV6ITFlAznxrKlTFmMHp6sBRCKWqIlsjDLlNpPqrZlXmSRZ38MNHV7PeyEO9rcHd
	nzkCSPRNZ376B1xztOcc/gt9dRqgUoZ0AfNAOUGDIz1ammvQmqISijUxQg96BorX
	x5RpZzExp4TZ2a7zFbtfBhTs50kJPaWET8PGa9LVG1LH8YBQ+s1R9K/9Vww==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm3et8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:14 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f775b08b46so54653655ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649593; x=1799254393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CB5qglNqUO4FNq1q+YwNcV0YgOilOAagdGZpIQDwyMg=;
        b=iPbH18PLBkySm4a+ou6etd+rW07DbhzZqB0F0P0omIWsuPJdP/NIqqLmHYQgQ0KE3l
         iqr7a1ou/WN7F4xwOmguoU5ZpYdQFReznmckvjvhOWSiW6gbZxqRqVkZR76iiKW5L8/h
         rW8nDtncAb8U61e9pyoRQAQi/mUe3GKYKKQj7Ul0/j4Yww1cf4o2s59F6YyKksDrMlAP
         TEUOreTJlacIYpEZSJlUIeCmoG18jFZ2XthreVMQgDTQWv4aJInDipKntHNeCLONkZtn
         bBhM3yyfPBYFlrjcPQjI96Go1auhHVAbV46lkmZAa1VvNhmZH8VYz47nmB1aEH/4y0Ns
         9ROg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649593; x=1799254393;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CB5qglNqUO4FNq1q+YwNcV0YgOilOAagdGZpIQDwyMg=;
        b=Y9Yo08v0AD4njNhq6wKU7ELWbxrdGKBFz/AxgUEB2D0ORTnvuo3GA7OIOHyzGLBJPu
         kXSND//o278RpePWq+JwDX2ejRuRyjjC7zNgYcwI8/wurrU3NeeasNJK4VRPFHCI2EA3
         V2io6jXJE7j/4vinqT0R4auA8T8rCaRu7/2q2AaDhfX2EJ7ymQGn19bzFsJv0dssJ9PY
         FnLyvjKPMsMZCRPhd5d1Ej4dzWiryXKF7iaYu9Kq4J75DEyKBdZt82zZnZGOesJUdYib
         NNkw/8WiLQD2qPjseevUOJUooCNr5tM0YhM/lPSBdW7SlB1IcIOa76lFaDSGeqZdH+hw
         zfMA==
X-Forwarded-Encrypted: i=1; AL+hErFJFKaEAD9/E9ynx5y4FpOsi0KhHPC8yLsHlPyAy2QefeoAjH5Y7I4zS0P5WmpIaHYtjLAPFfs9SvLArLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE62cqGqAzM0yTApkHViVzoPYNYLLwyJPFN2rAKo1lzDOzfdu1
	NUe/NewZ5A2aI87n5kXJgHBE00NZYVO9lJw83JX76pN4UevIagUoXWdNj3NmdATm3VCajhrokck
	2pcraxMfdNJlbdxYPw0X0v3CxsFGynKQS9GWN6kDVniPGB9kXdP521zPxPhBqyqlfG4xUZ3y3rZ
	s=
X-Gm-Gg: AZFdTZcIgk2vnglvcHNCBVqLjvgrQGBkW+h82VvVSACWGJ1nWTMKVoiM9aSpXQmUWTS
	N2XAGHRq5qoaYCqbg5rSJKK74sSDgCJIwhxAbFmKpYg9qYLTzsZ9ljXqUjEY3EEZzHU477hUMk8
	Q9isXpQzNU0fjrX0fs7HVTGK64bLGY2lBkgMYzKs8iR9U/QAYkZ99bc7i1AjJ/9nni2v8aO7FNb
	PmgPghkK5s+RVEWwrIqW/SMHkR03s4xRm7Bk4XVOL59+YwXVUw8Xwn/VpMeFxjPRK/HUkDBcDCf
	8qgC5F8YVMqcABJckHL4W0IDL2q1lOCRRY59gTLmcv/edkKrAeYZobNeS2qGYBXVAt45rE6s9z3
	ujSaJdP4bTstKsxg69lezCb/qfmbwva/2VUNiKCMMZYRWEDye/uYr73wpb2ZLTlvx1n1LUA6lkg
	GUmA0yIspfa5qKAxrxNcPghPcHE4L5fOG2JWTGPKZPLA30I1CGTUJsEKb0rOttjCwk0ZwsC1UGD
	6Y=
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id 98e67ed59e1d1-3bbbb7bffaamr20526194a91.34.1798649593469;
        Wed, 30 Dec 2026 08:53:13 -0800 (PST)
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id 98e67ed59e1d1-3bbbb7bffaamr20526177a91.34.1798649593019;
        Wed, 30 Dec 2026 08:53:13 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:12 -0800 (PST)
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
Subject: [PATCH 5/8] arm64: dts: qcom: lemans: Add APSS shared interrupt unit
Date: Wed, 30 Dec 2026 22:22:36 +0530
Message-Id: <20261230165239.3626774-6-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX8CyZk52NwPMn
 Lt/siqqefOIzHpE7MSmchd9UhcgFXF4iCGzwp7lH/ecjdO2stSXceiXeKAxl/m8rmAlevlXGOtf
 LFL1cPtZddzG48CF0SSKY59DDole1hI=
X-Proofpoint-ORIG-GUID: TnnEgnXq0IFxw5Hfk44RoXf3a9vRqRjw
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b3536fa cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=ErG64RBXvffCc7K7nskA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: TnnEgnXq0IFxw5Hfk44RoXf3a9vRqRjw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXzfyX9VdlPJaR
 1ErlZgHYCyOQYWfhlpYwa6tn+8gDevbWF31HHYBsnLXF2lqmtxpkc+eG6jBUr2IgD5e/ZfwaAZT
 pVa3YZQejwu7jobCRPZchJ0XVaZ6EthMuSVOs2uTMMhzDXJ/ZsUmMIL2eShrQb083PHuCVXOLJh
 Mj2NoKMBpboYJCmPwOvudoWLsovMsWI7eeIKjnWNzQPIJHF0TO1nWl/QUEHH0C1BdnOI7VH3BA7
 m2KLkMDRoO97PWR8j/j+VCst15GcMdQwUdBfN2yoNIHLA4xhc9dbR4KTTlLnCojkoK1RauzI30E
 2Ebb2lbkKE+VrwqtcfDSPmrPnM5RetRLS5EJrqQTjTpjz9CeJWSOqvU+zS6LCvZSIN4surAo8Dv
 OllAGD5/qOH5K7cJtPs2ZL0kLHWRNRe6XqFRV7C85QpT3Q7Lf4DV/UhCs4x9Y+gsK6kg7NCKBn7
 C7o2Tl9n+L1IggHaO1w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The lemans SoC includes an APSS Shared Memory Interrupt
Notification Unit providing doorbell notification registers
for communication with other subsystems.

Add the corresponding Device Tree node to describe the
hardware block and its register resources.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 7d915023814f..acfa383b6d1e 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -4096,6 +4096,11 @@ intc: interrupt-controller@17a00000 {
 			redistributor-stride = <0x0 0x20000>;
 		};
 
+		apsshm_shared_intu: syscon@17c00000 {
+			compatible = "qcom,sa8775p-apsshm-shared-intu", "syscon";
+			reg = <0x0 0x17c00000 0x0 0x38>;
+		};
+
 		watchdog@17c10000 {
 			compatible = "qcom,apss-wdt-sa8775p", "qcom,kpss-wdt";
 			reg = <0x0 0x17c10000 0x0 0x1000>;
-- 
2.34.1

