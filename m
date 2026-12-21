Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826905;
	b=vo2VGuWtAzKMWRYHKGNxm0qD/I9/yDh9MQNOltqViGowLvJRjj95HtZp9azOsb/MvZNm
	 5u0ZzOmZACirY984gX8zxYRAxS1kaVDfo/fJUhZC071Zro5bhOYJP5bbORTdzEjKP3AxT
	 6G5FvSqCNGCNDMRjsRejXBv801PkOdEDzxwVY890DPEr2b+At1/ApZA2cH/aitmmM7fe5
	 wTMaS/HX+jNHTBoHYM8oM6psnLY5kapqHuW7WKAiSMrSTQG1IvN6b1LpJuKqXa/VOlt/4
	 xEdBcXwhhLYo39PajYnvoc1RJLsOpoXR+7VcdddD4H2rZXZizB3wAGbGHPzt03tU5Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vFExsUSIWG2QxyW3GqUFg/to9N76oZoD9i9jutjH2lo=;
	b=NWBAe1FmIzBDkxP+vEqZ3Ev4CES+i7K0zYYBnTw/ZMNfu5bbK6P40vHBLKb2iECBaXD6
	 4upOJkuhPiwkWKza9eDAA4kuLzkBse9Jpdrh+7wJNewh5YodTdA93FFPEyG/3ydmWnaZm
	 iF56satlcKoGhDUEskjEQBjnWgJiJYlrwxYebjDPc+a7ysrg9AqnfM8L5eyN2m/WcRSW+
	 7vOWbRarOg+6A1mZkfDYiKieZPX/KsBkrq9l5fOLQIPhvmL+r2TYnU5ujY6u0qqN6cyH4
	 mR7c3yWQs6z+RnldCXAjbnd49ueqAI4KS6OgzEesJID0rtrb0A01hCeLffDhvNm91uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnfhd7nU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sm9MF7L9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3253606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3253606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnfhd7nU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sm9MF7L9
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v52m3810471
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:21:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=vFExsUSIWG2
	QxyW3GqUFg/to9N76oZoD9i9jutjH2lo=; b=lnfhd7nU+0Y3Po5YTknn9uraZ7v
	EKz2u0RSIXvDM2DR5AUnuwl6I0p6CoItlg4EK2LSkaqB3g2KIAge+VIV88f+/I76
	GFsAXBCJsmTmHPixcmklf9Fcb8s7oeC/iQfAMH/LXmD7W9Hq8cQuIQajX5JPXM2S
	YQcyRRMZzwxE93HcK77VyL48jK2tGdTIWjH7A+QRrdRrXKxuMxQTnQVjjFmiAaks
	Mj/NLcm/3MfHv7ekBRaT/LU+GxD6F9JN8WAMbwtTi5hoW3LnJCwLKMtofR1gJXyb
	KJOrpc2byFi+kmRs5tiJNTXt1vLMNGLJSBGF0PhsURcvFyqYc0JXw2UTUoA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpfch9y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:21:44 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso1690489eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797826903; x=1798431703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vFExsUSIWG2QxyW3GqUFg/to9N76oZoD9i9jutjH2lo=;
        b=Sm9MF7L9PfEe6apHgYa7JTCAM7uZj8SzJv3gYgv5XzZT0MjxwphcUwBhpL8Yr5ad8K
         w0RkLVkvq0BImdzJWcQW+VlThh0VyWGallAqRjZGcPJt84bLU+OGLgFijrCBdOnLtn9M
         NcCsLEnFLXyHJEUnZwo1ob0N1F/3BFsCjEMaf/1xSZ+Hjmp9sIHD8Un46e3L/23NXiXb
         pWgeBKKsz8Zp5O6Jhm8jEwgFq7lU2AJOgccTgMb5dNLlRUzvTn1/zHjkw65lpZplfzoQ
         zGzbsYxsyH3LM9/oLbdiY2KvE9GxbAO1iD3w++QYTXPgsjVlJ4t7B6PZR/r01uT/2NrA
         JNMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826903; x=1798431703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vFExsUSIWG2QxyW3GqUFg/to9N76oZoD9i9jutjH2lo=;
        b=Zw6EAbNYCJ5kDwgqA+R5UZWi+YVPGaQlp0nXbvKkEcooPSGdm1yjH7XAcWTgWwg2ju
         S4prLmcQUjM1n7nNfpAbmYQZS+aSxK6jChLPZW/vsOzXIyXLn4MjbxH7dqGDh4Funb+M
         kYPXQvElUIRH9v2OrXJXDbe6LE+/lD9zVymdsnrg88CJEiqXeyCwaAwFatgH4g83GRW2
         XzsBPv6HD5VxW83gYxEbNyKVhzyK7ruOS+YQlxsO50NBdP7agN/y6XbPkmgbGCypyjc4
         Et6mJZtq1P/Q0amoLPgxliyjKJqhii9R9tP6lKB6DTFkmPBrHLsnjbqjJtybtsRsSJ1q
         4LSQ==
X-Forwarded-Encrypted: i=1; AL+hErGkX18w8Ucy1HftOo17UQo6Mcqq0X0JZeQyzh/Xslizma8i+iP5Kdap/w85CcniAeXoS5LEhDUTmjXyC4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPHjmA3fp54bU74EO/WLrjfsPhd1DRLQcmf3/y48SOtMsvC4YA
	3At17t7PJPzUd5goxV491ZlopoHVBfOour6vZTNslGPs3frXDfSXvtCXHM2+H24ook2ScPO93qB
	YvnzVvR7vOwmPOlZ6zC9nBhZ1miYgqz3uf8MVdjW/2XBARs+WP3bbQisOXoT39ihrXKU=
X-Gm-Gg: AZFdTZdNz+GBDC+h8i94z3N5OVCxqd/AMUGNw9bU7eBuEPe8eW9Vz3lIS1fkz4dFxMu
	iDOMDTvTEHuE6pfOHoCvYRHtzBVi6U0dBr7d319PxwqdRhfiwXp6ttp2kSclVEWK4VXCN1I8NCR
	e1ADDcdb0VAwlrE0eMWcfBHGSM0sUO/63dKhJyjzlmenMcOi0aTDZ19bfAwKS2WfewKoKBvVWBu
	0sj51vmtuYv/8xl6GAW2EkC20kgA4RpQ1ooRT63JAtCz4Ylqv202S2Mx8EbNncXOoNYpTOiOZwn
	ZtqUFs9HKF1X7Wv4lHnItqrui6qxLHWiWgR8b1ZkCjF76O0GMvdOA2UTb5DDA07Carcn808xHZW
	hX3Ml3ShY2vibwkgwSwKWW8kWRSVkMpWYQI47TgscKdknv5Ry3CCUtCEqWEUZKVe2y0z7X5Fn1X
	R1OzMGeiIUQzzXNCBx9+HAoKM1Sz6yD8zrMXJ0VJ11yvA=
X-Received: by 2002:a05:7300:d508:b0:38a:cad0:620 with SMTP id 5a478bee46e88-38acad00ed4mr357290eec.17.1797826903358;
        Sun, 20 Dec 2026 20:21:43 -0800 (PST)
X-Received: by 2002:a05:7300:d508:b0:38a:cad0:620 with SMTP id 5a478bee46e88-38acad00ed4mr357255eec.17.1797826902879;
        Sun, 20 Dec 2026 20:21:42 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm21753449eec.13.2026.12.20.20.21.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:21:42 -0800 (PST)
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
Subject: [PATCH RFC v2 1/3] arm64: dts: qcom: nord: Add remoteproc for ADSP1/2
Date: Mon, 21 Dec 2026 12:21:20 +0800
Message-ID: <20261221042122.589741-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
References: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: k_FyQIsytgaMf3myoqvdYsWJnSfb21mD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX6sw2W5zbpi/z
 i18H1SY+vbvFgdaZ8H3v3QU0cBcvXRNCoKyAvtl8a14U7lEuKJGUPMPwudRH2+3V/7vrlBR/VHA
 d1fGlUjiRy5S2GcLhTaiszpGe/Zgocw=
X-Proofpoint-GUID: k_FyQIsytgaMf3myoqvdYsWJnSfb21mD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX+mkaO8U7WSy0
 L8Y1eMQqwvw2OsyNVdQyp+gnD7beS33bAg7ZZxiFdZBk9rGEfjyssQFlwJK4XNxMaMjlheZZc/2
 5+3Scy6KKH3/35Hq5mfRcV3urCE+q8pK7Ylz3bbV/U4+QpogmnBGYUxr8bsN3GliVUScaCvffjo
 rr5eP0QOdWjVQBAHduQGm32LnvqLPGE962ZdCFI4A89eXLQl7oS6di7BiauSrPbK+v01NNJfgna
 S4j+CtO1+RWtX2k0o76jGGIpyxO+tRgVAokvZVw3+l3dPYZtS53UmQUU/XZ25BshRNJQqu9Xzqk
 tfg2QuhU2IwSGuykBosTQSaIBo2fl/4ufT85ML0YeZ9bssqxy480DpC9TkQQaXXdDShENqvkCrN
 TT27QJ4L9bSSJ4JNJVUlolfz4dCu+gli4RWroqoD6+t5kpNC8qk9I1OtMxyObTO3mMYJK2A5d5G
 kNM0X3HUqODt5CuG6TA==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b28a958 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=YBzuWTjwGWA_DxyxMcMA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210012

Add device tree nodes to support ADSP1/2 which share HPASS clock/reset/NoC
resources with ADSP0 and must boot after it. The cluster relationship and
ADSP0's ownership of the shared resources are implied by the per-instance
compatibles, so no additional property is needed.

ADSP2 is not available on the "AD" SKUs, so disable it and its SMP2P node
in nord-sku-ad.dtsi.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi |  22 ++
 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi   |   8 +
 arch/arm64/boot/dts/qcom/nord.dtsi          | 220 ++++++++++++++++++++
 3 files changed, 250 insertions(+)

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

