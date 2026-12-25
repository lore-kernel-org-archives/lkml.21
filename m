Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216151;
	b=WAHUsl2T2X1lmip61glKeCXknHBQ2DoHLV2MhCcon43rsmpj4oqba5N45Qe18mEp/pwh
	 f87wX0wwhgoFzXjZh5OPBtc9oW7Ip5lw+6vXNYhaQZQaypmvXpzniEUo/cEzKBmH4Hc2U
	 RGU7CHuYKGIL9SUo1az82LzAQupdHtrnhgvFTZGeiJyvG79Io8hLyHMizq4qDnVT+GnpX
	 Ev9ecLfOqRSXudbsc+4XoviC+iYbgZDkiy4m6OFdnF5urTUcnpWri9BPKMr/D03Fckj4m
	 oN6LnFHhUAQDpHdplGBZQMliwVjet3MWRgU4mBd8Bqyr0lVFFN4zOODJiOG/3636yXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216151;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3lBBpWw6Cx6cE/jsZss/pCc+GUwtVQSlL06Ty7GGEEM=;
	b=cKrZGx6Gz2HOMOcLoJfUIvW5o5Yy9kjZMXHXp7g+da5v5GtggTGEtGhx9gYl4ZvODCjf
	 CwtKtdTtNfBX38OpJYe1WAJEgT9ALoToYrXAeVfmFQ2QFZGerII0Dxq2okaprIN+XkFH5
	 D54bwsdsr4VwjFEHbKxIjemNs2tUWd2FrCJdYFtB5wYetdtEiTbRXUGYibDVbG1zsq7GY
	 rYtoSR39wrpce2/Fee/awKSYphzzX4mFxzUfwg6F6kyUvgrGzRpJZh2pX5+gBlz+DwN+R
	 6nFE0H7os+WoedGpAGaaR4Io9Wf6jDRDr2XhMyDtvYp3ro808nXJeJEoKJIQSOytiIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P44z9MGs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SnZLe4Ar;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C98606A333
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C98606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P44z9MGs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SnZLe4Ar
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG14Ib3018845
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:29:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3lBBpWw6Cx6cE/jsZss/pCc+GUwtVQSlL06Ty7GGEEM=; b=P44z9MGsK7eU3kEL
	teTLc3uPTgunCOdORFo9iB5vBBzNdOuslA1tKxC15xgebgicvJqHP1xXZypVMvOp
	dWkBw/adEU9URTatQBJQD2EMRZ1Anu9sN4jn7fC8kUN+wAqVqj+sVH13i5jBr6n8
	ZhEagCJ0gj5Dw/bfZ1KJWUhpRGtEKlBl+GujM3OEXiXNX1VMRZVM7hi5e4GaKZGJ
	i7ZbUcsO+m460bLDDFBmslgYVxo4IvhPqlNfZ6kGpSABXt//drtp5qeA2+6ZOEQU
	eErlHBuzC4AMN2QqYeqALhsK0onKxw3sjqJ6ct5/Wq/cTZLdMguhH0UaFfnGpCmT
	XbIxjg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992tb3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:29:10 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38d15a426ccso2468448eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216150; x=1798820950; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3lBBpWw6Cx6cE/jsZss/pCc+GUwtVQSlL06Ty7GGEEM=;
        b=SnZLe4ArXM8p9DYT6b9nr9A3LF8A+R9rlprm6IACiN25QMDoBQn9uyD/5gkrqlD6on
         Gy5AbilfpmQjTetXZ11Iq1ywTyXs8ursWntGmjhYXpz/Kc7+ODZAvN9YTld3JSF8LMy9
         EilmZxDsGjfaEvKKPFnz9q3qh6NxcgMCqowEVyMwlsJGkMWNF9SvmgvwE4y1t/igRWj/
         6ym8xyEbYcXudjZfX74W71ISPGCqX9mvjvsyj3FHlnpnGdf5/nfxxMiEnff4yTx1i5dd
         w2Iz/WjrYFNbbf2ciRJCwShTvBdqAzKuJwwNl6AoqM0NDlxX7n0MZgyEsojxATOfbrgz
         RXHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216150; x=1798820950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3lBBpWw6Cx6cE/jsZss/pCc+GUwtVQSlL06Ty7GGEEM=;
        b=kb0hGrKqo3Xy16rjUIgZ5/u2me5mxv3CX+snjEZYzZv8z/pHI7/bpV7r7lNXZvqf8r
         VuZJBnMbemXBMZd09kTq8QCZVtxOR9B84rQpkqMt+rUlRZErybBKNWdJYMQZPAJ7FkVE
         Fwx/9527OvEja5p8IhLMKHNPPV/1EyTi+CEbFTOQvBp2sKpce2diCGrW2TQYGBRCqhlB
         9UPqvVauGWuls8sxECXOmOBtw6Jr/GKL2teeZynSiQSeh7VWum3ju9ZpP5H2FxB29oNH
         vdfkQsq1/fbghy+51e+JuSCn1YyoAJz0doTj1CuygG7gRuFHZT7SY0seG4ri/kA+zflo
         91nQ==
X-Forwarded-Encrypted: i=1; AL+hErGNonsbi+DQsREuF7xAUGwlBGE/fKDAb/lmZOKXSH8ut96D2+hrNrza/IoV9733EHFxyuswcAC6SzXiZFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHh7THDoMiNn0BvoAjEl7BNtWdEOwcJs7NBwMcRa25Ps+p4oWoH
	zVcVt8XVz8vR/eCTc2Q8fJuN90CNS5nD5l1G9XFMpAipIW74wAWm+L89aRW1oBRfWyd5C1vSdfw
	Lvy34bpyB/97zszJx6NyAVaGBFKtfxB5JisE2dvXzbxcw5kGGhtfIzxv7WfPEhnsETVQ=
X-Gm-Gg: AZFdTZdTV4bsfmHcK31kT8a915rGYG4TBwuJ3ZwFX8nBThajE7jrHDETIH05TeEbW8b
	+Yc9xRNFbShNZhRBph8VUypDZQuyM0zcLoWXJYYgwT98ZLU3Z/VFtnpxMF5f0mXaWd5sDm/Jd2E
	Cv3P6Myg5YCnTISEvHz58AHAJ/Rq9e+QsCc0exA2JyocL+IDrLVHqt7x59VXMzvlKtLAKaN8Dtn
	wcDP1BDtm0o/6wKA6bkPRrxkh00Z/5ho+fVLC6zdlPeT5TeLyxMuAbxuYLXMtVDRlUhPjYabv/D
	eYmtfzSbyB4xf+JWpFmwqYOHuWOAOxLWt5Dn3libCL83Aji8otgcVZ4mzUjF/tW7xTSSVbxuDVI
	X+J915ztZUx3MDKYA5zf3PT4MKJ3PcNAjxk+6OxRN2RFudvsDwdSDTH2jCow9N9uca2dIAswyL/
	Ck9LtXSKJkdxmvG/c=
X-Received: by 2002:a05:7301:4b17:b0:384:2662:a7fe with SMTP id 5a478bee46e88-38b148088bamr17940788eec.1.1798216149813;
        Fri, 25 Dec 2026 08:29:09 -0800 (PST)
X-Received: by 2002:a05:7301:4b17:b0:384:2662:a7fe with SMTP id 5a478bee46e88-38b148088bamr17940740eec.1.1798216149313;
        Fri, 25 Dec 2026 08:29:09 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:29:09 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:46 +0530
Subject: [PATCH v2 10/11] arm64: dts: qcom: sm8750: Add Display CRM device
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-10-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: bzwv7hCXnRVXpwjJ6woMCNgQ8YOCX3aJ
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2e99d6 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=LIzI2DEfONJz0_dOEVsA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX5RtIcvxW7G+b
 mJKVPyB6eMFJ2W/3ZfdR4OZWRzghu9A0bOmxa41nL29nyZ/AMXdwYzKv7S2Y0h+vO1jOcAG5V7e
 1me9KR0S2RiRK6zpm16nvM6engmqXQk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX3QTS+ip10Zrn
 CjcG0VjQHWUlEOmx4dMOIxryXRM9GyO+up4r8KhGPXet2ze9hQela9dXHT8OqVyi0jBZ6yFfIC3
 TvL6MHcHuhraNAKu7JBuSRioCPgdwfht0v15GMHacvAld8G2MsyXU+Bqnm96SWaLtD0+sMbb2fn
 mrYdts4N9NtdqEG1QrgmsNIpkUBj1Ym2zONGQ2why5eCMDfe/IJzC5lay5t09T6vCRzF7mW9sqH
 sTYtfKogsUtg6w410lvcUnX4RKY8K69eIvqKCJDPYYrzDqGMN/svxhYNdSRhyJoDxHIgBNFCXnt
 R+R5y99E9aTn8eNmkpRASDszydCapMXJi7s5UrBmWJtZSwn5eVovqr9gh0fpoodQpuvuTU4ust+
 A+DkfRUNT4BwCc7jhfKsUpPCU5ZkPoVzZEvVe3r8Auq3/O0f08ckrEw/218KXaM3Syo8mHi6jmF
 fp6VPitQNQOhCmBCToQ==
X-Proofpoint-GUID: bzwv7hCXnRVXpwjJ6woMCNgQ8YOCX3aJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

From: Maulik Shah <maulik.shah@oss.qualcomm.com>

CESTA Resource Manager (CRM) device provides DRVs for global and local
resource voting. Add CRM device to vote for resources needed for display
subsytem.

Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 798936179cbf4ec7e7932e11e4fb823b418c9abc..a8e94e222f609175a3868a347ca7d7c94e3b4890 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -4007,6 +4007,22 @@ camcc: clock-controller@ade0000 {
 			#power-domain-cells = <1>;
 		};
 
+		disp_crm: resource-manager@af21000 {
+			compatible = "qcom,sm8750-disp-crm", "qcom,crm";
+			reg = <0x0 0x0af21000 0x0 0x6000>,
+			      <0x0 0x0af27800 0x0 0x2000>,
+			      <0x0 0x0af29f00 0x0 0x100>;
+			reg-names = "drv", "crmc", "cfg";
+			interrupts = <GIC_SPI 703 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 708 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 714 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 68 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 96 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 249 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "drv-0", "drv-1", "drv-2", "drv-3", "drv-4", "drv-5";
+			power-domains = <&rpmhpd RPMHPD_MMCX>;
+		};
+
 		pdc: interrupt-controller@b220000 {
 			compatible = "qcom,sm8750-pdc", "qcom,pdc";
 			reg = <0x0 0x0b220000 0x0 0x10000>, <0x0 0x164400f0 0x0 0x64>;

-- 
2.56.1

