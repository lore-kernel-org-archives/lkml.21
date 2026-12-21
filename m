Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858629;
	b=JdNIHAV70nWnamgn1hOgNpJrjTevWAWvNgEniWU985y7c+fpIvwpbbXlh7elEXREB1tB
	 9Iog/xTYm/QfBmL9SiY4yzRxtRsPPlTGUt+PQ0QeW2WjOZuD27aummQdOl7ZCVI36iTdK
	 iKQwMMOUazD/wv2VQ48QH9p/08tWUaSrC79SiRriEARGzcg6vYWApel4Pg2g+rMNezpbL
	 9oJ+TMSh33uDiV4VdlNM9Je0z1iLreUXxMG92fmqyPJ5mIKrVC/vwfnuVvUnEwmWogsbi
	 Y6/pijj1Led+9Qa2m9O4MNY+j5TBt/vw/K0HOzANDLjyzilNiQvUebm7ELWR9qOCZoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858629;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WVFlOyFTV0W163a0oaWxpnHOXyoSoXve1r4DWSUI+tM=;
	b=vfj1+HVMV5XDR5rapQKNP9qAq6rhKN6aHqUzTIjG7m1sJ6vVx1eqDGrZ7VjjU8Ldy5wD
	 XZskP3cf4YmydAc0Nkii7MzJOlw6HqVxTW/p+3mQllaohsmGgJmE7YLhdU1moUAG04yBK
	 PWXrttoLjoVUEBrw6kPvVQQXtqtNDwjB+cE6kwp8puypOraGTVLz9hhHHGIEEadfexH12
	 K3ps+VafOSKSZLXWzNFcrp71CWoKwcHC3ZV4qH9XliHSXiENEP6eAuZyaTyMG84KW68e9
	 6IUW80gQ+6L6w2ZDRkyhUVjW4gXQNeCNqIBwU6vXmfTNw4m4VYN8+yHVakuEdFxSEfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EvVlHS42;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j67Kzx4C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05ED606A685
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D05ED606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EvVlHS42;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j67Kzx4C
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVAeu3295014
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:10:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=WVFlOyFTV0W
	163a0oaWxpnHOXyoSoXve1r4DWSUI+tM=; b=EvVlHS426j8AlbEF05kTXUzrP/1
	FFTOyXnY4V5gZw9gwPrAB1/7isY8qbO7fOlRXH50if5aQawXefuosSAwNbmJrp6Z
	205G5TrErx2j+q+ZfMPwiToHN1CYuCYEUxC8NMIQgdt3R+boiisUZORbwmqmUrA/
	C/U78fAfa4LTzkipWniAmuvQlnT8D8ZDiFF9/SEiITbL3mFim8nROkflhhq1L/na
	iegFSKYpxDP2CmWifg/O3vXrFJNUAJ19DroO5eXjx/82as9Cs3A+n4Um5Zg+Nvt+
	kT0roOsp5T65/l6SHQC+I0wXfPwiueMWiEZz1kavs6Rwv/TxZI+ouITCjHQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qsaqc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:10:27 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so8652425eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797858627; x=1798463427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WVFlOyFTV0W163a0oaWxpnHOXyoSoXve1r4DWSUI+tM=;
        b=j67Kzx4C2ENItH7ShMJJfazg17r1bFC2nSml6d4Uifr1tymXwfXfGUG3HKKw67qOiY
         gZPmdfXK9wYV5a8jOhkrwFouNVT7KmCN2dvIpjDJo9qLHPv3C51whWGWbp3AH6VWpitJ
         38WOgLxrfI2OTZK/LKBWOR8nQQP/gkwZkP7TCbYQPGCyAdUk7BNr5dRNdOZkItYsvqOd
         RXqaRUDhZ8eRjrgoQyJcyvbS8X4nrGa5FCBi4i/oun5j1Ts2T0zaRFOgzqHuKitB2JUE
         HL6GjUk1sU6Yto8r3926r0XMqbF1EzfLWSuqnFvY4yt71ZB7hbnZPNNnamHH4KNuvDsK
         /bWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858627; x=1798463427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVFlOyFTV0W163a0oaWxpnHOXyoSoXve1r4DWSUI+tM=;
        b=2soOuHWfmEArXksngiBt5ic31baWsEvAEOnAjxTnw4vYVx7t/FYzRxmwnQv/Nud4OT
         vJ1c2vtipyI+Az1rAtPpC+UWSOMrLD+MpUvulvib0SRA7GGsnNDJweX26XAnvpIlcmRK
         Hbc+kUsJhdJsvtDzzqk5ZHDlufkCdFN27Za1ztyql5sTFN3A6M454TRbCw4OyBo3kV0s
         QZcgEzbH1OizwbEYKgi92EwbVeZy0nSevUNlTVYQqZoG+ekM85zuvrr7bYo+Nne+B1Mr
         +kg+4O4EV8vYyGm6MFtqHM0UrTl8VKDwyBY0pCCGO/GV2vLmWksyc9bOV2MF4XZeLLec
         ulDg==
X-Forwarded-Encrypted: i=1; AL+hErFfCi61VPiMT1cjmJ9aq00Kw7xrcO0YwmJO30ry42Athj0HHWDShy6tkdlUu6ISSrDzXptbc8lA5zK/93U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+/DkGkf+o4Dm7gdoOkLs90g5VosuZTOOjf6Ue5MXsFvEL/czY
	uIiAqGNmZ7GnfuEC3qhfVTeBFu5KKsjRG0pso86oZQa14NXr+dmGiRzsPv39SD3HtyO+Kw0soZI
	+duiOj2mlPWtjVp/Ouy4N7qRg0eiaNUnp4vCC3IngH4Fi6WuXP7QS/oppRjwDAqiAiHs=
X-Gm-Gg: AZFdTZcq6i4gaJiAvhYWZPA9MPJjuvlHAnULvDzuz0JtZ4sH88/yIRBr6laZCM/9g3I
	lq8UyhmXaAw95kbdjg0XAtJ4UixMUHaYaEkIlBZbrQmC+vjrJJ7uLc9GUCiCJnDmU555N/wovtC
	IxGk3aJe/6X548B5lAA26tEbTYn33u9/lq4xznKx+YvxDWiuiB96swvfeZpV1RgPcHWOFqDFWUj
	GPKHSG4xkIBFixb9Qhv7jKFWj85d4yFh768dYTImqTkEnTc+aGynp7Pfcw0LMlJY6TlMQur1/Xk
	io47rA7Z9ZpyesUu0chocjkwPYvJ1wh8SXfUxBTAfq/Xf1hpZfILCPJc18/K/6uVvczEsjFIhVm
	iSI3RnRtrFnPz/vpRKxQ/q4gLoPiCbz92+wxYb3rG4S49CmV8XLKK4EO5nCu7leQZ+7ewsdnAGF
	g2hZ4TK+0+Nz/bVwwt3G8vZ8SYW4LMuPeltqzLYqwV4P0=
X-Received: by 2002:a05:7300:3244:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a9d0b3032mr10053569eec.30.1797858626464;
        Mon, 21 Dec 2026 05:10:26 -0800 (PST)
X-Received: by 2002:a05:7300:3244:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a9d0b3032mr10053509eec.30.1797858625726;
        Mon, 21 Dec 2026 05:10:25 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ad0c3f7e7sm1301970eec.15.2026.12.21.05.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:10:25 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v3 1/3] arm64: dts: qcom: nord: Add remoteproc for ADSP1/2
Date: Mon, 21 Dec 2026 21:10:05 +0800
Message-ID: <20261221131007.639348-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
References: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: ObspD5fRTLIpnuoFh_0w7dyx7rshmfy7
X-Proofpoint-ORIG-GUID: ObspD5fRTLIpnuoFh_0w7dyx7rshmfy7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX9mNTxZ0HRl/A
 +qrmF+umm71BGtvWSmg75er3Yj/kb8UGY4Kj15fPlr/hRppufFLf9muA22ouChRkqJMQ0AeQKQx
 D6QyFDnqOFpZ+vYwRX5YOMsachsaY1Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX8f5oYMMRHHEr
 d0ixvammNswHf7OP3D4w57rgdD8Q2sLH8C4VfVkDK9MrCzlxyeCtUOm28IDX5/rwzVaoTZ8wZJ2
 ewDb5WoHvtSS6jwNva2D+BaXnbDjQtvVoCWhR/iYx562Fp4E8a/HdzUJwPKoKj4o3wFJc96+rW+
 w94BgOwJAHIyJDIMYWzgQDqWePMHbkd+FpPjazqfTokLP4nA09OXSWEANNII7LqQaFlgBjNapMn
 yarG5P4P99dlN0giYlUfXOiPeaMcYJzpoqEo94tDdnfsICBWlSarU7Y/hw99kL65t/+mgt9D3Kh
 Azt26/EdtZdQdQfe2dJMKML6nQOC3KrZVkJE1+VEgVEqMLjKwZMM8bKqfXP82/V8i5Rc2eTH1r0
 R/qcMWsjDkqFfqhdF4OLpa5r+6JB0viQ+xlJrh91uCmyk7KcDxSjNmionbYhJ1KE/vnpAMh2Ai6
 DZ1pBFlECdx2gdnjfvA==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b292543 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=vUxZuXp-Vobmbb4WxFkA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

Add device tree nodes to support ADSP1/2 which share HPASS clock/reset/NoC
resources with ADSP0 and must boot after it. The cluster relationship and
ADSP0's ownership of the shared resources are implied by the per-instance
compatibles, so no additional property is needed.

ADSP2 is not available on the "AD" SKUs, so disable it and its SMP2P node
in nord-sku-ad.dtsi.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-el2.dtso      |   8 +
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi |  22 ++
 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi   |   8 +
 arch/arm64/boot/dts/qcom/nord.dtsi          | 220 ++++++++++++++++++++
 4 files changed, 258 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-el2.dtso b/arch/arm64/boot/dts/qcom/nord-el2.dtso
index 2bd816ef8703..93a9eef82d23 100644
--- a/arch/arm64/boot/dts/qcom/nord-el2.dtso
+++ b/arch/arm64/boot/dts/qcom/nord-el2.dtso
@@ -10,6 +10,14 @@ &remoteproc_adsp {
 	iommus = <&apps_smmu_0 0x09e0 0x0>;
 };
 
+&remoteproc_adsp1 {
+	iommus = <&apps_smmu_0 0x0a08 0x0>;
+};
+
+&remoteproc_adsp2 {
+	iommus = <&apps_smmu_0 0x0a30 0x0>;
+};
+
 &remoteproc_cdsp0 {
 	iommus = <&apps_smmu_2 0x0360 0x0>;
 };
diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index bedbdac1dbde..135694e9da3a 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -1144,6 +1144,28 @@ &remoteproc_adsp {
 			     "mx";
 };
 
+&remoteproc_adsp1 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+	clock-names = "xo";
+	interconnects = <&hpass_ag_noc MASTER_HPASS_PROC_1 QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	power-domains = <&rpmhpd RPMHPD_CX>,
+			<&rpmhpd RPMHPD_MX>;
+	power-domain-names = "cx",
+			     "mx";
+};
+
+&remoteproc_adsp2 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+	clock-names = "xo";
+	interconnects = <&hpass_ag_noc MASTER_HPASS_PROC_2 QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	power-domains = <&rpmhpd RPMHPD_CX>,
+			<&rpmhpd RPMHPD_MX>;
+	power-domain-names = "cx",
+			     "mx";
+};
+
 &remoteproc_cdsp0 {
 	clocks = <&rpmhcc RPMH_CXO_CLK>;
 	clock-names = "xo";
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi b/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi
index 7c3e976bc14e..df194693263d 100644
--- a/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi
@@ -35,6 +35,10 @@ &nsp3_tpdm1 {
 	status = "disabled";
 };
 
+&remoteproc_adsp2 {
+	status = "disabled";
+};
+
 &remoteproc_cdsp2 {
 	status = "disabled";
 };
@@ -43,6 +47,10 @@ &remoteproc_cdsp3 {
 	status = "disabled";
 };
 
+&smp2p_adsp2 {
+	status = "disabled";
+};
+
 &smp2p_cdsp2 {
 	status = "disabled";
 };
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ff290136bdf3..1ea451cbe4a1 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -969,6 +969,52 @@ smp2p_adsp_in: slave-kernel {
 		};
 	};
 
+	smp2p-adsp1 {
+		compatible = "qcom,smp2p";
+		interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP1
+					      IPCC_MPROC_SIGNAL_SMP2P
+					      IRQ_TYPE_EDGE_RISING>;
+		mboxes = <&ipcc0 IPCC_MPROC_ADSP1
+				 IPCC_MPROC_SIGNAL_SMP2P>;
+		qcom,smem = <617>, <616>;
+		qcom,local-pid = <0>;
+		qcom,remote-pid = <66>;
+
+		smp2p_adsp1_out: master-kernel {
+			qcom,entry-name = "master-kernel";
+			#qcom,smem-state-cells = <1>;
+		};
+
+		smp2p_adsp1_in: slave-kernel {
+			qcom,entry-name = "slave-kernel";
+			interrupt-controller;
+			#interrupt-cells = <2>;
+		};
+	};
+
+	smp2p_adsp2: smp2p-adsp2 {
+		compatible = "qcom,smp2p";
+		interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP2
+					      IPCC_MPROC_SIGNAL_SMP2P
+					      IRQ_TYPE_EDGE_RISING>;
+		mboxes = <&ipcc0 IPCC_MPROC_ADSP2
+				 IPCC_MPROC_SIGNAL_SMP2P>;
+		qcom,smem = <617>, <616>;
+		qcom,local-pid = <0>;
+		qcom,remote-pid = <130>;
+
+		smp2p_adsp2_out: master-kernel {
+			qcom,entry-name = "master-kernel";
+			#qcom,smem-state-cells = <1>;
+		};
+
+		smp2p_adsp2_in: slave-kernel {
+			qcom,entry-name = "slave-kernel";
+			interrupt-controller;
+			#interrupt-cells = <2>;
+		};
+	};
+
 	smp2p-cdsp0 {
 		compatible = "qcom,smp2p";
 		interrupts-extended = <&ipcc0 IPCC_MPROC_NSP0
@@ -2405,6 +2451,180 @@ q6prmcc: clock-controller {
 			};
 		};
 
+		remoteproc_adsp1: remoteproc@6000000 {
+			compatible = "qcom,nord-adsp1-pas";
+			reg = <0x0 0x06000000 0x0 0x10000>;
+
+			interrupts-extended = <&intc GIC_SPI 155 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 3 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 7 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog",
+					  "fatal",
+					  "ready",
+					  "handover",
+					  "stop-ack",
+					  "shutdown-ack";
+
+			memory-region = <&hpass_dsp1_mem>,
+					<&hpass_dsp1_dtb_mem>;
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&smp2p_adsp1_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP1
+							      IPCC_MPROC_SIGNAL_GLINK_QMP
+							      IRQ_TYPE_EDGE_RISING>;
+				mboxes = <&ipcc0 IPCC_MPROC_ADSP1
+						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
+				qcom,remote-pid = <66>;
+				label = "adsp1";
+
+				fastrpc {
+					compatible = "qcom,nord-fastrpc",
+						     "qcom,kaanapali-fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "adsp1";
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@b {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <0xb>;
+						iommus = <&apps_smmu_0 0x0a0b 0x0040>,
+							 <&apps_smmu_0 0x0a4b 0x0040>,
+							 <&apps_smmu_0 0x0a6b 0x0000>,
+							 <&apps_smmu_0 0x0a8b 0x0000>;
+						dma-coherent;
+					};
+
+					compute-cb@c {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <0xc>;
+						iommus = <&apps_smmu_0 0x0a0c 0x0080>,
+							 <&apps_smmu_0 0x0a4c 0x0020>,
+							 <&apps_smmu_0 0x0a6c 0x0020>,
+							 <&apps_smmu_0 0x0a8c 0x0080>;
+						dma-coherent;
+					};
+
+					compute-cb@d {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <0xd>;
+						iommus = <&apps_smmu_0 0x0a0d 0x0080>,
+							 <&apps_smmu_0 0x0a4d 0x0020>,
+							 <&apps_smmu_0 0x0a6d 0x0020>,
+							 <&apps_smmu_0 0x0a8d 0x0080>;
+						dma-coherent;
+					};
+
+					compute-cb@e {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <0xe>;
+						iommus = <&apps_smmu_0 0x0a0e 0x0080>,
+							 <&apps_smmu_0 0x0a4e 0x0020>,
+							 <&apps_smmu_0 0x0a6e 0x0020>,
+							 <&apps_smmu_0 0x0a8e 0x0080>;
+						dma-coherent;
+					};
+				};
+			};
+		};
+
+		remoteproc_adsp2: remoteproc@6100000 {
+			compatible = "qcom,nord-adsp2-pas";
+			reg = <0x0 0x06100000 0x0 0x10000>;
+
+			interrupts-extended = <&intc GIC_SPI 178 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 3 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 7 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog",
+					  "fatal",
+					  "ready",
+					  "handover",
+					  "stop-ack",
+					  "shutdown-ack";
+
+			memory-region = <&hpass_dsp2_mem>,
+					<&hpass_dsp2_dtb_mem>;
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&smp2p_adsp2_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP2
+							      IPCC_MPROC_SIGNAL_GLINK_QMP
+							      IRQ_TYPE_EDGE_RISING>;
+				mboxes = <&ipcc0 IPCC_MPROC_ADSP2
+						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
+				qcom,remote-pid = <130>;
+				label = "adsp2";
+
+				fastrpc {
+					compatible = "qcom,nord-fastrpc",
+						     "qcom,kaanapali-fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "adsp2";
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu_0 0x0a33 0x0040>,
+							 <&apps_smmu_0 0x0a53 0x0000>,
+							 <&apps_smmu_0 0x0a73 0x0040>,
+							 <&apps_smmu_0 0x0a93 0x0000>;
+						dma-coherent;
+					};
+
+					compute-cb@4 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <4>;
+						iommus = <&apps_smmu_0 0x0a34 0x0040>,
+							 <&apps_smmu_0 0x0a54 0x0000>,
+							 <&apps_smmu_0 0x0a74 0x0040>,
+							 <&apps_smmu_0 0x0a94 0x0000>;
+						dma-coherent;
+					};
+
+					compute-cb@5 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <5>;
+						iommus = <&apps_smmu_0 0x0a35 0x0000>,
+							 <&apps_smmu_0 0x0a55 0x0020>,
+							 <&apps_smmu_0 0x0a75 0x0020>,
+							 <&apps_smmu_0 0x0a95 0x0000>;
+						dma-coherent;
+					};
+
+					compute-cb@6 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <6>;
+						iommus = <&apps_smmu_0 0x0a36 0x0000>,
+							 <&apps_smmu_0 0x0a56 0x0020>,
+							 <&apps_smmu_0 0x0a76 0x0020>,
+							 <&apps_smmu_0 0x0a96 0x0000>;
+						dma-coherent;
+					};
+				};
+			};
+		};
+
 		ipcc0: mailbox@9007000 {
 			compatible = "qcom,nord-ipcc",
 				     "qcom,ipcc";
-- 
2.43.0

