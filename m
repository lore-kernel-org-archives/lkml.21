Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858624;
	b=GiZL6Vz9hQa8WrUQCjhLuoxmNtUqP7Z7FBgQyFIFP10ofEMpF6dHG/kdyT24sa17lPB8
	 +YgzaT1DxC9SyZosHJQXuP5ErpxOWW9RioMpGCxIYPSd+xkiiPzgH8zNGAbsVjKJBKDrQ
	 9fYHqdkmthhc9o+RM8xq02mn4fbdLCepEqtSFtG8hBOkwfZW41RkJrNAhQwGX1XOlMIlZ
	 r1lseUuotjnKe068xjau7I+JzVckqO7F7wLJ0jkJyXkarnbAOizECHjnLwRc0NDJKVsCk
	 4ECaACo9Hqfl/keU6JHTKYIV89PdYDZsLaMsXVk1nBg0Ds9O5yZtlc+pQ6S5ee7N2tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858624;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l6HOuV9gHWE+1ZCGknhoscqFPc9RmpOBEv0gJbYpaHg=;
	b=wZWVtb9eaBPpBiFAZ/0QF9OtGM0vdOcvot6tPIqdSQVK75lspy3SsuJeC8iNXOomdDOG
	 SZNgMpoCv0+4GmzvGAVtT9lkxltuxGsdWpg0Q1/BEYI7+Rp0LR7NRApKZ4cDCDYWF+BaT
	 bEgag12to/dWcNSSA3QPGHo/LSseesbnM1ppYJNocBi+DxEA2guQfOFXptrW8hZKVnoqD
	 sntBxF5qXokxGlqNHH6sCvQ7TolaPC5f2FVhkHTd6hbNWdgOR1t8/N9WdRgHhXQrxOoc/
	 slbHqQX3AH0SVCuJvbOBFLCk0GGFCvE1wAYGln8tA/M+NNb3d2oHvwnPHhApPkk/JSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FtTKTcS5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RIRm9tiL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DC0606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0DC0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FtTKTcS5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RIRm9tiL
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV3BK345661
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:10:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=l6HOuV9gHWE+1ZCGknhoscqFPc9RmpOBEv0
	gJbYpaHg=; b=FtTKTcS5TUBIwPWXMTu+acL3jLxnt9Hc1zuNj4fYrdaxHxhq+zh
	zOAd5EI5RWjRF8TiMkAqJKNqLPr67QZg4lQnWSOjQYNwkFRDlbkZuLbDwwBotw91
	3SZiNcPqTGnueZXYBZZHLbSaTr2vI5L9g71XaWEakBjat3vwZA6tWBhAg8EofsG0
	VpwxEJGpLbEMz92tjhThE/By8T59/az7m+jtKg2XEqutcuQqan+UWybLUMxl4ujb
	GOwViNG3cqtA1miYTgWU0abRBtjIt5XEixKnCyjn9t+k1GLrRcLlmSGejWZkycFu
	QFtkgWBKZiZAz3XwPQYnRAbsPrL0ygShDbw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0e3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:10:22 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b620482f57so3282031c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797858622; x=1798463422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l6HOuV9gHWE+1ZCGknhoscqFPc9RmpOBEv0gJbYpaHg=;
        b=RIRm9tiLcR9sTmYnu9udzVcvNgDQ51kWx721ZwULPULUQNeva48Fpliw5vAA7VTfY7
         q0meiOt4g6NDwOixjQW20vAROSUw0Qfa8UOOpPNSwrRYwQ5NJW0IORbDaLUKMFXDlA28
         d1KEH1BzwBCwjWrwo5WJFs4L1criFT8dvEIJWxzvMi+01f318uXKsUfFvPcfj+OVryy9
         DfTRh/KWNASA81hL5gCXJUVoGrJx2JnSgqvTBIMBMbptW5P9aVIOUZkLzXnUeY+lMbra
         gqQCkq/PjKpiwl4Ix1emzEZU2tiKlYlFCI4c7/2dnwbuL/+/tlbrXXXSFAM1rGXisoX1
         48pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858622; x=1798463422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l6HOuV9gHWE+1ZCGknhoscqFPc9RmpOBEv0gJbYpaHg=;
        b=TCYUqvXYUuGENqfB7z3J5FrLgmJTZe4U0i5Z5DVr7voemFG+5Vao7wGVHYKHnothE6
         WW4++9pCFbZeNVSgM0PCasr/EB8rVB+qWMhOKDUco8BrBDfCO3kPK6HBACrd9VHx3/B2
         CwaaZp7947ekdk3zJ94iu7K7YuXL6d/8NmvtgtbGKJi0X0U00Qm6AOIqTZ/YQC7eE+xU
         ItW0IH+ufpThTOW4lQRn2exdAgM8fYUJ5l20oTU4XRII3eeovA0biPK3EVrDOaA4bP/L
         GyyjWo22DWSqchvC/NCJsBIm64L2mI9AhyPgYZmIKbEzcacyMDW7GzWSFIQ5hxzL3AhW
         qVDA==
X-Forwarded-Encrypted: i=1; AL+hErGpzuAU3X5GWSjIEk0jvb50fDor6h7f5WGbml78+xYVeFOIOwWL/eCAVLHCGWqMcy3wAnYcAJeBCTn75Lw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb9iaqgCBTBkEAswajDVVbyypPLIN16zNqGkLxwjukcmrj8pWQ
	9H4xqsE/ThacT7+IAqevoJcYqpvA6dD6pza3a+fd9cbSu6wwfflP6wmTdHWUP2+RFaZF6MVLWBR
	BPfCJxq0obdLlFU8iRZPEHUXDJdFQ1zXRPwiti8JkNVw7VmVpErHUfNbism/QpjJSCo0=
X-Gm-Gg: AZFdTZf092QpPk13y9Is3CDwH596Bm+s069idE7/qIfVSIesTLIgDKSWZ3uciPqk9/l
	rJd3h5dxk3VXGr/3IChxjkjrvdGtlCrwv6vR0op3Wki3mfDPhemhaJhAXXBBDLTpLBLcGyq6RKk
	zJlEEz7QVNpJHC2v7ufMBPzWI9b8OD1hVdxyQXFeWiAgVbGEJ2Db7RNW4JH4Ubs2NDJEVapRkOf
	ItOC3b/HNEYoO1mNelnGbPD2buVvIOHoq8RzU5J+bd858caTXx8C5hqBcv2Ol4AiobVn6Y3ZMG6
	fWMEkcK5/N8U9crWFQvHmj6gU0UvjmRLOZNfCeEza60yyKU923oXjCyUA3Zpv424hUUpWDrOa7y
	7UkDQtm8VTJxuQmclCwwUxdiEMY7LM9O6m1y+0LfAkGFRippFxfow5VAhK1DvRKto3Dcr57AMjV
	QZjSarZFPxJl+SiW2shgFXYKYOO2ipSGh8Xxj/AwnJ7T4=
X-Received: by 2002:a05:7300:324e:b0:361:167c:2364 with SMTP id 5a478bee46e88-38a9a0d3a82mr9994685eec.8.1797858621917;
        Mon, 21 Dec 2026 05:10:21 -0800 (PST)
X-Received: by 2002:a05:7300:324e:b0:361:167c:2364 with SMTP id 5a478bee46e88-38a9a0d3a82mr9994643eec.8.1797858621240;
        Mon, 21 Dec 2026 05:10:21 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ad0c3f7e7sm1301970eec.15.2026.12.21.05.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:10:20 -0800 (PST)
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
Subject: [PATCH RFC v3 0/3] arm64: dts: qcom: nord: Add ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 21:10:04 +0800
Message-ID: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX3jDlDjRKixbF
 gEJM57tHR1R2/jl/wx8jFL5VHayJ9vJVJXywPGkOXxfJjLgD0gQNqy6KBjPQUidtDM++k/a+PUG
 YbpCB5fenGy2e9CPlFJ5+NHTcCwC/GGUP2efihpi1TNrLc5AxcdfE+a7MbbrItP+zlPewGd24ur
 86i/VIP/L7GjSkQZrv/YklMra0XCILKBkyJskHCEN5Q4+e0D5/j/r75miffD1dHsjc4hORt4oMw
 RGPsF6Xnp5XvADTg2TOs3YA+bzpganv+TEUHSC61PxTRq8DhRh1tS92nDudTYNcccyeSvlrfgrh
 HkHJ99iQ5KdWzKCWiCRY1+M1r6q++0X6AVITJ4+t+0Kw6mIWphD7vnh7ZtuXoBOaQPEbTHdrZEo
 rlTqKB3+B+KTJc9jQ2UrtrKRoJO2mp9+KfrZjZbaXpYCuoWfQzwj7rBJLrcN9gNMiUzDmuVyvZE
 i5zabIBKZfEDCyWlSQg==
X-Proofpoint-ORIG-GUID: oz2tagt3f8JqyhjM3RWUu1gk1qMEkur_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXwPG2StcSOigK
 RxUKeLFV9wWUdhMBiGahTYtzg1GAt9IW3hDoy14UMvKqZGNLAh/yHCnWmkftZn8rIUgnzvOThbL
 XWRPMK3X/1GkGtkqxZbchy4hD2dGYHw=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b29253e cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Q38M8PDQnMUN1sKdf7MA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: oz2tagt3f8JqyhjM3RWUu1gk1qMEkur_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

Add the remoteproc and fastrpc nodes for the Nord HPASS ADSP1/2, and
enable them on the RRD and Ride Embedded boards. ADSP1/2 depend on
resources owned by ADSP0, which the remoteproc driver handles from the
per-instance compatibles, so no extra DT property is needed.

Dependencies:
- [PATCH v2 0/8] remoteproc: qcom: Support the Nord HPASS ADSP cluster
  https://lore.kernel.org/all/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/
- [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels
  https://lore.kernel.org/all/20261201090219.414376-1-shengchao.guo@oss.qualcomm.com/
- [PATCH RFC v2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
  https://lore.kernel.org/all/20261221025509.555162-1-shengchao.guo@oss.qualcomm.com/

Changes in v3:
- Add ADSP1/2 SMMU mapping in EL2 overlay
- Link to v2: https://lore.kernel.org/all/20261221042122.589741-1-shengchao.guo@oss.qualcomm.com/

Changes in v2:
- Use hex unit addresses and reg values for ADSP1 compute-cb nodes (Ekansh)
- Disable ADSP2 remoteproc and its SMP2P node in nord-sku-ad.dtsi, as
  ADSP2 is not available on "AD" SKUs
- Link to v1: https://lore.kernel.org/all/20261201091727.415871-1-shengchao.guo@oss.qualcomm.com/

Shawn Guo (3):
  arm64: dts: qcom: nord: Add remoteproc for ADSP1/2
  arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
  arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc

 arch/arm64/boot/dts/qcom/nord-el2.dtso        |   8 +
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi   |  22 ++
 .../boot/dts/qcom/nord-ride-embedded.dts      |  14 ++
 arch/arm64/boot/dts/qcom/nord-rrd.dts         |  14 ++
 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi     |   8 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 220 ++++++++++++++++++
 6 files changed, 286 insertions(+)

-- 
2.43.0

