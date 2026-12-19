Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653825;
	b=JxunTvdEll6EdYXZmlj874gavk3Cc6rRf/ybcSvG0wB1he1PcGCce9iRPECa1cbkt7Vi
	 6JiA3QZTW/OKPVCBHKKG97Cb7lDRKtN6Uh7ZYV0Op25U+v04GNqFsfc7MvBHJqplyC/xy
	 mugjcb/zUkR72WHWqmuSOMOEqOt0eeRhizuyNxuR+dNSvRLjg9Vj3V1oRG+HLRw4yzgYJ
	 S37DanoyLPdWXPZlohoT15lxvXogSTTTe+Ao5Xok3lovYhjmBG3lXrO4wp7qDZBDAqlYT
	 Bq15fwKT2WZb+jj7e2pXPNdG/pLeKWAuyt5MbQ8G0IxJ8yeBCagcM+fEfxn6tFuU0gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653825;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=;
	b=iUz/8CI5XmUOCpxzkV1zJyzJtEMvrb0QD/otlfZOOJoeO1RBF0NPTuF+ydip5FKdXjO+
	 BIiI55j3mbwTWCz7Y/yVF3j/jitYZxHpfKHg7emEYX2RJqVnyOstzgXfLUm5JMXxrQk1F
	 tqkBjhhoLqRSWo61khikl+GqM0ureZ+FMe1VajvMZ4J9BKkd+d0OxWHIiVEIi2cE9gS4Q
	 MxrZQOwx0aaAC1P0kDhRg3P0y9JaqYvGqO+fHdQKnMEWBeUlaGGK9d6RFytspS7MxCD8J
	 xENRsQwN1mprTrt9xR4IEoVsHyy34r9C5AXL1ADyya4bnXikfYX+j+fGZftlpvxN29Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MaRcdfyy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6AQ9dTi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE2B606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE2B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MaRcdfyy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6AQ9dTi
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2kvFC290444
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:17:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=; b=MaRcdfyyCveqPRpE
	pNiwHkMcP2fNDaQb7F028+e4DSHQZWcxO17g6iZ/R08j7rH4c2IJ/Oi5jJPPXCcj
	TruLqZHF5SCgNVJmX9xGiaw3C5KLYx7HzWAqTvS0afG5yBk2xn9I7WTIqyw7mrfT
	n/HD7mYjaiyQOGMXmCFtrgaoitnq9v7+dMe1iTFj3qx8O/tdcwElkEv4uh8w7Hu2
	prMtsySi6Ho/0BlpxUqEAJjjZdPztz7HFTdN9xlxggbY1ppmRdeACzUi5GhwV26z
	Lrtpg21YW6OgOSp+uz1IYNvoH1sTetKWz3lODXOIRwNvQN2OXiRozQgoXK3AEnFP
	8qjg5w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6g88d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:17:03 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so4341510eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653822; x=1798258622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=;
        b=J6AQ9dTi/b4GYFkmeFT7Qhpd/xKkj+6VUhRwwAdnLS5WqXBYLSaNlQI3vqL5IYilBB
         swu1vORJ2sI60KuqPu7dUY+qF71CZC9KqqRsicB6y78Jaczb5ibg879ECjNoG4bJ11Oq
         mupKQWtk9ZZkBdfYohJrcdz2661SVT4VaRabSVVK2qLHlpY71nmIlRzTUFQNMfZHbc6j
         40YpVnMDV9Fr/e6wrbebqR70dFo2P6XYyNpfDNCXTdhOHw4QvRyRv2Ukz2Xi7/8xGx8l
         yHZAfSAXHVBN0J0ipNJdOxvqW7MGOgYKL4Nayu+z2slstXzz244tVAQ1wRDQkD18kSA9
         xoKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653822; x=1798258622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qVZmmzQwUH32sb/VhoS9ncKDB461z3IUAo4bHE3lLwc=;
        b=cN9+Ck42dozpJZR6jJ/hvs6IaqOtgLdWrPZMz4NPRZOBFzJPg83HGFf73BKDEbxW4j
         UHOOe69DUfTNJI7PK0ii/N1Uf8d+ECKwGQLHW9s0DkXLsS1yJ+uEBYYTjZclhliYpGGk
         DKf1viAzoKuSiZnip1VV1RykCuvpgtd6SQFGHdD0n/BFAGm3Q0PYm4tUdu5RIk42/CVm
         QdUgVuazbkVrOmGW1R2HnB3bHHLp8CBDMkQs6OK91f95r3V4vrIIBgLU1zqQgvfyKvty
         hNta7cA2Tgvz/JAknoijnZWh83p9d1zZuSsFnUkMXJp+su4YqdSNNqBcgIPCHWXnSUAH
         ZFeg==
X-Gm-Message-State: AB4q+uENrnSEok6nDsJS5GJGmdszS0ly8/OuyG00bftPg8Uvwlc/jvvk
	R44Mg8K0EFK4RgC5TVCbsl+Bt8jMHzaejmekExqF6CUqpqjt2elYa6KCdVGVLi77pmZrX2JAlkS
	GUsAxtGCroJfx4mGviQ4FOfh5X4D/htfryIvOWebYUtwUMNMXJL3i9PSBtfmG1LcvZII=
X-Gm-Gg: AZFdTZfipJdHuFsUd9XV72v/6aq3Cw9+PEDdrf4eClS5AqkP0ae+x7s+N62BZjZNKTc
	BgPZtHPfT5QTKQJTxpDdji+IXno7J3x15q8JToT3F8HPCtVV3Qf8OnND960YJBX565+eXFXEVI1
	jlcbRnyEBn5CqkvkZnrBEERwrdhZknxuGi6KfS45ZdjIhfow3ynzvG0FzNyvgTf33PPT2/TW2PI
	yIYmU5dsFsjKurW/X+JaxblNu3k2MocpRKmVZE8klKuLofZB5yAMr2PcYNOJedKld8R4YDWKEJp
	89vB4SxDSUTft+meSRSOrehMrG8TEcN6WFxpS3ezdd5uQU6+s9pxZCzv9VORaw09zdZN7erH3IO
	DnD+Yzz+t8fOV7en2AGk6ZE4fuDGfwGZSAzMtxnG40Dzs12q+QKyx/h1GbOdPGN+ib/no4yfulZ
	bGVIbOReYJUlAGG2GiZptO1OB+taK8F8VB+HyQRUfAB1HHo0xkoHrWkmx8ciMMoUANDbgJGP4iz
	4Eh8RK2N3uT6HGisw==
X-Received: by 2002:a05:701a:cb86:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c1c1fd9e01mr323642c88.6.1797653822260;
        Fri, 18 Dec 2026 20:17:02 -0800 (PST)
X-Received: by 2002:a05:701a:cb86:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c1c1fd9e01mr323600c88.6.1797653821790;
        Fri, 18 Dec 2026 20:17:01 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:17:01 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 09:46:35 +0530
Subject: [PATCH v3 3/3] arm64: dts: qcom: ipq5210: Enable interconnect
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
Message-Id: <20261219-icc-v3-3-4ec48fa6559b@oss.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
In-Reply-To: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX13ijuqQuCN5N
 CfwJL8cKEHOvrgMv+nV92RCcTHetsszgLOOSjAmAFec+zGOk1urNawhiOrKEUwAccgYKCaIKJcp
 dpIcee+xNgvinfYLixiLJ4C70Q3gLmzKduPglFyIq4mHFINgvEERpqDz0iYVWy4xbN/PCIZ8DZF
 NEAqVUcAZ7m3Nyn3EOhcz2MXBXAmabGSfDNHsqlgM5E2sb+4o7lxqvJddPhc5Iusdlp7P/TShHw
 PYKOP+bYk9QRYTQ2CbQvEMSl+RUuArL/6AqH9pXzOH5yKiZrDY9IzziUEQWQywgz3ov3lsKk4Ni
 n99OK+YhUAyYEmgeOXCgYYUCb8vQCNXZhCpRBpyETyTfck6H16R1+wufuygRj+06tnOy8QgrsEd
 aOpD8qsGmANFzSFEaLX/M1AaxXI+8IRbeC8HRG4jIwJRTyXge3s/6ZU+DDnBR8xSn0tuRmNkR42
 1Xj6puh5i5YXzNCGsow==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b26053f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=JR9XVsisKQFD673mhBYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: Lkagw-WyEuqh-egyrm8de5-AY5XQihOg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfXySN1GflknlUK
 hiypCrdAKO54DnC3Gx+xS9kQmK7mLJfWb2uslXx7qSMHVEzti+dF9UY/lnhOyEdvkBiEkVn5RDK
 cCinDWV3AHIGmPRjHAtqKgtNMKWB0os=
X-Proofpoint-ORIG-GUID: Lkagw-WyEuqh-egyrm8de5-AY5XQihOg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190016

Add 'interconnect-cells' to the clock controller node. This will be
used for enabling NOC related clocks using icc-clk framework.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

