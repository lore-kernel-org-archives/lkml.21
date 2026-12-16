Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423994;
	b=ff1EgMvBzda/cTh8yulyfP1Pa/nS/TL7QCce3k6061y/eEdlSAO1vq7q01cmK/9y1ZN1
	 RciMT91uTHB3xnCom+1RF4QwITmsmlkyypQX31NYC89n6Qloyl01vCuW2wV0l3lGKSD+A
	 I0aTe9GDm66873p6Mm6OWCmDnur5m7h2rAalFOpvrmat6hhe1FJgV56YPS0TGn3yGHhN0
	 I37bmz+rpi6glf1vnhmYo7Png+FLROfjQ+M57AlTRAJvI61VPscSYbeTJ0eJztG5a2ndi
	 JpTG1+hRGJVMHw8W0OKeGOsoDzM6ePyJH0gS69JoLXy1TPt3GelUIa8JbMfujA9pqiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423994;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XAfYPKB8WGuiUzm+MEROZGxrNhlP6ABPiVA2+fwSdfI=;
	b=3gtbv+em35/LNMO/iaETq34gD4+CQzF74a63TrxWUMMuzJpNOYpj8iAw37rIPkylDXNG
	 EUPhY+C8NSVuZEBTGtca2uTRPam9L9US9Bb3qkfqe3rmYDFHRn5ncuS12qfjPbpYflIgv
	 41gdAnQFj6sryaGrXeJAwSyNKwah3F3uPOGm3/CbpatMSSMXpVTLPUt2ngUGHh9POpXeE
	 BOexPf15XEWiyNfGne6jJEnR0x/NR2dEqvjJoInGL3qMXO/VlXydTqrQEFAQ0ngeVt7L4
	 ERNjSAPAnAHin43rq0TsJseD3QpZETAirhh31hXHk5oFVK2W4JN+SGecxBTp0lJQGpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HubM43qz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fa3pcrgB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE895606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE895606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HubM43qz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fa3pcrgB
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbfmf900149
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XAfYPKB8WGuiUzm+MEROZGxrNhlP6ABPiVA2+fwSdfI=; b=HubM43qz/gSj4a25
	NCdvjXyYfhYFdHFhNMcutRLXLoxXlnx+GmU3wpMnzLCTdKxh2zPk6tqJvzx12Gwb
	fX+LuK6+kkLf9GAnypI7bqcs5SjhhkK6ymR36zQlUlCtXNiAWcXPZKL9wb2TfDXY
	vpS+/qjWBlInE0sxHhKmjFGkuSw4eK148yf8qn9YgMaeWEN9N+m31bmWlcybL2+f
	wmoP9kdSuXYenZN4oTXy4p4qN2uLFJPBISyPuqbnRY76YR4Wzp+NhRxaeb+YLy1S
	L5u3O6OG9+xzM/46ik9NOIBIA6OJApRl4oOtsjdA3P+u38ajEOlkc+IQGNoO8RtD
	DtRSmA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1ssrp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:26:32 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so1753727a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423991; x=1798028791; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAfYPKB8WGuiUzm+MEROZGxrNhlP6ABPiVA2+fwSdfI=;
        b=fa3pcrgBOKQ5BcwPo5LlxcIUYJ3Bt63qWXmCXNZXdmdsu3uLXTKsf8p+kQ4kDEbqyw
         BNix2zgG1oCYwWa60oJb9tLhgvxSy9+4F1LyUwcPfVmqDWRVsOu5AAxbJ66brAnmvhVi
         fQNjZs47wbdp5Fgfz29w6TgOHhSoLfEf0rGJZKICFmkAmXBsiva6pBaIIPdXRWg85PmQ
         ruf7lnG1Xd8wpew74SZnvpGUDUvUr5mgQ1Q2YwAoy5Pr3yGxA11XOshr5M5onukPuDaY
         OkakvsyPxnvIULkQZ/ECDzDCqSi3q25T3ZUOgfyPtxgmYht8B35vSrSFmWTsC3jGsAwf
         Yzhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423991; x=1798028791;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XAfYPKB8WGuiUzm+MEROZGxrNhlP6ABPiVA2+fwSdfI=;
        b=S2DpKgEQC2DfNEbM/mGcR+BeClg0gcMGUuukEDh7Zr9lkQr0pgYOcmyIfFPQdHmX7K
         wB5xCWJJifkYK135/713LGuEFNtm+ocVJoxWmH9UvfIZMTvPPAVXmDgWExk6utKsxyTp
         HHuEprPY9hf8A54Wc1f9kpljWyxVB2slm/0ApKPvfbPWsTfJOCpT7utzJG63afniEWN6
         J6xGr86JhWXyZN2PdQZDdczNrffKgU/B51Wl0+7JJ/TKUoRFlX+Qa+Pl80Tspb7Gjzh8
         8Y5pzEjaVb+dzkNc5b5Yg3B0AwCRyurPQUWJ38cNYCEvxblRUp8JRJLjkTMqYHGS/gkG
         TsAQ==
X-Forwarded-Encrypted: i=1; AL+hErG8RYp80DgPfTeC/skmyxjLRLZJBKlseTE7UM6+luT9ygU36NCukKhwKldXDN2lk/H0gI9GDNl+czJwggg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo1gBweAczZX4iwQ7+Z19ynby76gAOVRx2Cs8eCawJu6sP6YW0
	fLGjjtVJZDuT7CXyiK3q+Rsmr8l7vQOdPeDKhLA5RTzwjaV1TIbKj+dfA8sy1uyKVE1Ab+5Ti4f
	6Uc24C0UFJNXdvFN08N0tONOwOPLxsl0nhVf8FZLqfmcCaxM2R+e+DK8EPscPcA+Omoc=
X-Gm-Gg: AZFdTZetwUYbbAlQx3BTWa4hJwJjh1w10hMWWxHYBrhI+2Pcl3TN5azDz8yrhpcSTSG
	rjnKBtgIJ+mTPXj1c8SjiAjj8muObJ3N/HuncHUPMF1KV8Q/7vMjHxI6pdQcP5Cxc7nVJtNG6bu
	xzA4RhBUS9P37aHnQMwXIE8fPltimi/HWbeu/lkDMriLQw9ZAgR/KlKG6a+lKTn3trlt/MI7WSr
	DGjMl5JAdpHGhC327cDpMdm038JibfRKQpSbBKIG5h3RubcBg6if2lCIBhr6lLCh9juGP7rbGx+
	iR9d0Du0Oo1dBtGQ+Ih3pBjznxouA5gaTtO4zKhaB63ryWrlF8q/59kDPnO9wfB4Qpoho5f131E
	RfPB+xxB8Cjs9SyJa2uGcb8hb/ftEPnBqY8BpsBZQUTa0rNs4eaA9caMEa1HW8VlwcpCJLOVAoi
	mDxDHkv2sFCbqnorY=
X-Received: by 2002:a17:90b:1f8d:b0:3b0:a37a:230a with SMTP id 98e67ed59e1d1-3b94607909amr2244305a91.25.1797423991347;
        Wed, 16 Dec 2026 04:26:31 -0800 (PST)
X-Received: by 2002:a17:90b:1f8d:b0:3b0:a37a:230a with SMTP id 98e67ed59e1d1-3b94607909amr2244256a91.25.1797423990599;
        Wed, 16 Dec 2026 04:26:30 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:30 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:42 +0530
Subject: [PATCH v3 07/10] arm64: dts: qcom: monaco: Add support for TSCSS
 node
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
Message-Id: <20261216-tscss-v3-7-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX6qpRuc9H4Wzh
 EEhY2fsJpAc2pfz6psMk1K7L3WQjtECtDq8WjF/DJMseuL8RbUY4Z6yh1bVqQl4Mv9fL9wU0KpJ
 lh0oyofdyuts+X23hDygViegIDwWgQn8uitbV0xm3oM4FZApmUDd2JfADLxbLu+5hGMY7CXsBGA
 +kObjivuOfXeYqRJpsLCMXFRInrsNWMSWFLbRlw1r9HQn/rWouJutMqGBCjZ88xGixLn9kPNdHM
 3Lqb0XlY057HVzpRbmezNW5SI2lCFLuJPNEyECJyexUJ1Qt+4SlecMqn3hRFtH48x1G37OKIJqK
 Mq+u0JLwliMjaZmob6KX/Scia0Gprh49fGzs5B750RqzQ80qfU/8g6QgRp4gu9LeugO3+5FBLQI
 CnrFCvjUliFyxwD4zMsdadekNTVr0YuX2SeTw66c5WoPU7CILMam5FFcFpCaehNQOl5D3gBCKDw
 iH/NSJIpfiI/jL6Lyhg==
X-Proofpoint-ORIG-GUID: 99U0jlOa7Qvs3BelfPMK0xNdVW7PIHOt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXzltpTBd045GF
 00cqnh6uXZd2yw9iM94Cl5QloYG4hCMRc/x6073LHwx9dUpTMn7o4pX3hV+ZCtA8tnNlEWCZM93
 YMkxtRp+7RdpNxP50ojpkYcIsqePcAI=
X-Proofpoint-GUID: 99U0jlOa7Qvs3BelfPMK0xNdVW7PIHOt
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b228378 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=03a50ROZyo0H9j-jB2QA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm Monaco
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c..c3ccbeb769c5 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2684,6 +2684,19 @@ pcie1_phy: phy@1c14000 {
 			status = "disabled";
 		};
 
+		ptp@1c80000 {
+			compatible = "qcom,qcs8300-tscss", "qcom,sa8775p-tscss";
+			reg = <0x0 0x01c80000 0x0 0x2000>,
+			      <0x0 0x01c90000 0x0 0x10000>;
+			reg-names = "tsc", "etu";
+			clocks = <&gcc GCC_TSCSS_AHB_CLK>,
+				 <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>,
+				 <&gcc GCC_TSCSS_ETU_CLK>;
+			clock-names = "ahb", "cntr", "etu";
+			assigned-clocks = <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>;
+			assigned-clock-rates = <15625000>;
+		};
+
 		ufs_mem_hc: ufs@1d84000 {
 			compatible = "qcom,qcs8300-ufshc", "qcom,ufshc", "jedec,ufs-2.0";
 			reg = <0x0 0x01d84000 0x0 0x3000>;

-- 
2.34.1

