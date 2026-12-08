Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720604;
	b=JQY6ooNoK9e1q3EVV2G+Tk1k6zFxyNO00VM6c9HXl2pJI268mcvWXcMq3fzfakkpdbkZ
	 DEYv6+FMlgoWspDGQcplLKC3PhnrvstVx/XVi7UthoutnCAIOwU4lBsvD9+mATr8AmSZD
	 1TzP49xGYB9Pgz7u01FtKEf+J9KDPWnVY0e5W/cJK6olDCfaRJg9OHY7NcB3u6Az59RgA
	 udFR7ZWDFk8npIIM80khqmDw+leFQZDr2MHXq+535o+2tlz0DVJuR3DXXkZKxw4vifZ/O
	 nSTTb01qj11bRVu+qvcgh22KDauWiqVNwsmJSOHU+iSlra0K3pcvH8FMRlcqzG1+Xdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OYMJV9XEbO1yxfKR5CQzoB5WE7NhYlTi4uLlR/pWJDk=;
	b=jX2yKalxINjY5KUox4dEZnwV8A6giQJ/VfGQUNFADilvzvcI6MEmVin9Ll+CkVZLeHs0
	 n2Gnto3x+sF3/wOILkvFAJyJfL5UHG02LZm1KieNJnkW9A1dOs+sE1eq0Dzl4a8/VLSOO
	 PYNYwgUJ6Wv5I8Z8UOoHPGzhkfEnJtkWSznY4zJZKarhWr/xX0x81aIYDM4mgbzLF8fQ4
	 I0lLKOBjBq7PK+QLpBTs0yxickTohFZcIkG546dKdhxxOUjgsVmtKfBm7FusseZDfjrED
	 7Ego0VRumjEiXjf6c4fXPvM8shzvLefHMVjW0qI5/DNYZdUHvjn+NYre3+zoWyzzrpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Puw8JWdZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kRnX6BOg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62AC3606A33E
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62AC3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Puw8JWdZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kRnX6BOg
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OD661432270
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 09:03:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OYMJV9XEbO1yxfKR5CQzoB5WE7NhYlTi4uLlR/pWJDk=; b=Puw8JWdZtG3FxTG4
	1Ls2xTgFmKR0YGP4YUbi+2zXguqrfZjW/1DDxRwQZLPSr7TzCPvM0BUdhTvE0QPC
	60Z04xXZdIwfIKFjbGlWmYgPDLtyuPasF8Rm6EfrAPMtQ5wsUaMdsYrV+kctzMbE
	GaLsSmN416SMOEB32Z0OJ5DRSjo4XyRHf0cojoBB/UIpOuq12rKB+XEHUsx752Wd
	yzR38XEI7WwXwDAAlKGiu8Z7kOJIA82/mABNa8TNMJktltgNLXyGtKhHlb9FomuY
	jsR8HgbkxvpRiRSTS6slh1+G06e4lrufYLTjJxHNQrHmCJ+/6ejwkmux/ZaTM1zR
	a78myg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8cbm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:03:23 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso4705854b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720603; x=1797325403; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OYMJV9XEbO1yxfKR5CQzoB5WE7NhYlTi4uLlR/pWJDk=;
        b=kRnX6BOga5q0nYnxZGc16SRQ+u5viLOtQVOdwGFQ29JCu2zTaM1UJ+AowvFvynov8C
         0gGAjSvJuulXwTxGRC7GpjzGJahdh4UokaztK3+L5OlpEpfVi8P71ko9kSadOkC0rWXO
         P9L7KwPS+RFy4yMLntiwkfoLbCFLe8xEBlvARahK6F8LpRHp9BSDiKc8cpW3laIlhu8O
         r8vFWWqcDorBgACXYIss/qzL5eKE5K+oZO8lSmup4ZLXr5iNiJtUZhiirYrKXuwPWdPG
         wj70laaKmF6/FsGhS9oLtIYGthuOQ2IXuj4Pk0I+eWwUujKNDieVURpm4PHOmWiYbqMy
         A+tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720603; x=1797325403;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OYMJV9XEbO1yxfKR5CQzoB5WE7NhYlTi4uLlR/pWJDk=;
        b=14f/hgLWTmVEvnQzqv4mvcMzGfa0MS1hKoTo1gvT1ZGpGar7bVKgtwxlccyOddpmFd
         XLxrfwiSMoiTK4mI/c+/OgwUN5IlvRY2wHsmMoclR2EiQhh6MvNn5uCeXUH33GLEVr/y
         impLZ8f8tekzxBoXnlHf9m/Qp8dqmDvxCrB0PXBczjQw8PMH2aiahrNNhR1afQqVGiu1
         DAVEftKUv6yBVj7DdE+J8H3+XG/NiwirxosNRTK1tY88CkzZ+NeFsxkjkRQuifJjeQJW
         9BV1SXE2kZOmYhf0hJt55wRt7VaO3tfSLvlUPWKTTxD+gJjJwWYTe1gXUp/SePI2LOu0
         Xyzw==
X-Forwarded-Encrypted: i=1; AL+hErG5OEX8cW+q0s49DBKvEtCKVkFvME7h9fdW0j+jkk4Lo+cW4BjgN14J7c2toniurL4jBnjSQW+ctJumNYw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DRuYkWMzhI0Y+Hs1LkhK08iY5QXOQnK4okw5x6o6lpx5KCgml
	oU4k78VCUNyja3Ql/UW5IGlqxfTnSgMErVOAyjlgHxxpEscJpA+uygOzGjtUSL/xVceOJjbENJo
	Lr88SR+qDnYxnFIDwtIY7OiqzRAQM8s3GUCBynxaT9IPV7li4NoAUhHtK4p6lp4HAUMU=
X-Gm-Gg: AZFdTZfxybeSvCOHXvNJ1Tzf9o2ZujD6o1pWesNA/6ijSkanRPbhJt09xBjBtaRqPZe
	bXoyqmb/rSLAffqUhcr9ENcate0a6zHyN2ezHyn5RtUXaUbFbCIY7gAnkc4k0UPJXJSfipzF1OB
	q0wRliWc7ZSBhGTdHcLw1hrkDeqsJiPBeZ1Ckho7dG6zRmaYFL5fdudxjRpAq7q91553ISfmdVZ
	7/bhmxOgHeBngF7FN29Ac/iwoDLwT9nX3EEMH362EpdHq2CXvdN6AG4jFQOjHc0qJnIkAOTzhyf
	T9yirznRfk0gIdNq/78UPNcE6MZGjA/rwcwkGdVcpMb53zmyjJNqa2jZY75CZIrc4pOYw8D5rE8
	Uqr67JAXpEWY6I80w5YHJTdofOSKD8i8sbconvItzYfQYgSMRDEzpuAItH8KTGACpzrUerjXqPI
	Gm76Nt
X-Received: by 2002:a05:6a00:929e:b0:8e2:941a:7cd1 with SMTP id d2e1a72fcca58-8e2941a7db6mr3901950b3a.40.1796720602966;
        Tue, 08 Dec 2026 01:03:22 -0800 (PST)
X-Received: by 2002:a05:6a00:929e:b0:8e2:941a:7cd1 with SMTP id d2e1a72fcca58-8e2941a7db6mr3901917b3a.40.1796720602494;
        Tue, 08 Dec 2026 01:03:22 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e430b06b43sm622260b3a.41.2026.12.08.01.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:03:22 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 14:33:01 +0530
Subject: [PATCH v3 3/6] arm64: dts: qcom: glymur: Add camera MCLK pinctrl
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
Message-Id: <20261208-glymur_camss_dts-v3-3-29cfeb218683@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
In-Reply-To: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796720581; l=1495;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=qg9xhNp2b3VvCij50tXb1pHSZNJewac3KbIaE8+Y5DQ=;
 b=aG1SeesrC1h3nPIJYrWWt4cTA93ItCuT1N/nmeZH7cKph2Yr7To9RqVmKL1H/blJa2IBsqPdh
 ln7a/kgbcwUCL71k3Pk9yyr0JufRpVxjmPg4vclr87PbrZg2W5eRNAP
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX3qfchCuOPWgB
 IvRcTj5RoD8eqNscj26eZwoAUhMQanFD+KzXAxLU+7tJ4IKVwtISfyt6Arde5+z1yHeh0qFUpBq
 5urhcCp2Tc96lieZU405N9i3VxOHtN0=
X-Proofpoint-GUID: fTZvOrkf7ZriJdw2vjbdtLatxWHADXJj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX/HiSbUQDuN6W
 IiSHcaPW9RlaYksCbjqd640EUUii7cOt4oMZKtfdAx2VPYrybOWVGvbLE9dyo9vTLDd+qasmcLb
 S1brerncSspOf1P+pZ7bN0ZJChZl+XfT1eEG99b00zlO+yeR6JSb7fxA+4xRGeLm6FsSG3nDmo3
 ZAv4xISCbN6hqRjDp3qwao1bx+4cYKf35x3XQv+4HLKeKVI+PxK/rYI6AGcLY+MAEU3XeBpl4DQ
 vi7ddtSP2FYm6rrgBrpzkC6pB1xYMYVsz0Ib711yWKoNWKlKS7bqdjZrl8K1Ff3TW1uqensm0jj
 4qazTLkkUGZ6cl76U4GG09gyRXCeFRC6SwTjNw93r2FWxpaSCgnXlm504TTG92MKX17xzMWlX9H
 AqpMG2E5feMIA9YwnvC9Cdz0bb0WOT1dghlpezBCyusYBIV7UjZ+gjoSeJ6YXVeBb6IKnHH1Rwr
 7IMd8ghfLWu0xW/C/oA==
X-Proofpoint-ORIG-GUID: fTZvOrkf7ZriJdw2vjbdtLatxWHADXJj
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17c7db cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=2qnOfyfvaCOp9XAszgMA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

Add pinctrl definitions for camera master clock pins on Glymur.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index d6284ac778460aaac837c89db22f366b93a4aa9d..2e97478a994812bb74fd62a8b6c353f2906fc4b2 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -7367,6 +7367,41 @@ rx-pins {
 				};
 			};
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio96";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio97";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio98";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio99";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio100";
+				function = "cam_asc_mclk4";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
 			cci0_0_default: cci0-0-default-state {
 				sda-pins {
 					pins = "gpio101";

-- 
2.34.1

