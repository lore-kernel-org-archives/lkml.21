Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918741;
	b=MO130OrPVj8xOoeKdJlligmzjkTpQma2QhWn8scvs/O84gbPRBFu0jPkhtl0PrwhGzJk
	 BEZuHEYAvpdAGMCAABoa8xPmXUDsbdMXvzw1JjF4hNE/NRbNFg3hgW87UBVA3ScKqqOSQ
	 gjnoxjpscpNdEU0yVE3+i5uUwtJaowg9Tm8W+DQzHzVyZd7rDQxoF5yPakTx+Q5iJXlDt
	 nXREFrECtDwXuyvWahWW+0kIR6dzzyJ/OZnzp5PjKrT4P70ldc/00PHwkxO62IwkxS+Zo
	 ZrjZE2LpEJsaNrXwkA6hBZUAkExlZBbjdL8eGw5bVbbgv+VL87CoZ48iJXyiOEHGphA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918741;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=qEmIqU1Wn0EX9VQWxgoCwWsQbCEb3kybBcTh9ypQy/4=;
	b=zDUELaojpfwvuDxgL4NsfhEOs0EzWgpWcSRmlkiDwFnbL1OiJXAF67djYTPxaHNUt9td
	 wU7rkPg090HTMII/XlVLqZw6o9wcCaDEaNMY0yhB/AtMvDMjApCxVdyS1mc4LZ7zYURUm
	 T3284HAN/ewKSVUUYAupvxMJ6RvFH05CWQzUPP6C/76FoOIEhRPr7C991JbmesAyWZoMh
	 kyJHUJDEVbd9t743B4Hp3OUhbm8s+OZUJCntv6a5Il0WwD197bjIja22DXQxhd0NHKLdH
	 2C4a3lwJdKDXtJx8+9tcmqmMMwy/ZXsCI9TZ9xyXfB6aZ4Z7c2OhoSSf/9oCR/G8HxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C64E606A339
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C64E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918724td0192fab
X-QQ-Originating-IP: 1VwQOCFgEpRkodh/mmYVVlXa5+rJ0TeEEYF+2tNym7w=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:22 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 576852689443966733
EX-QQ-RecipientCnt: 13
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:09 +0800
Subject: [PATCH v2 03/10] arm64: dts: qcom: kodiak: Add sound DAI prefix
 for DP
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-3-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=991; i=sophon@radxa.com;
 h=from:subject:message-id; bh=5OMKqCF75b14IO2b7H+WtmmG98fax4L/ZsXQ1x88dWs=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3cGc5XZv5zg+nC9kvnzG7nvwnVCi9fGR6lb+//RS
 ey0zrDoKGVhEONikBVTZFGIZ5jLXpl77alYqR7MHFYmkCEMXJwCMJFb6xkZtvXqCezgKdS5nrXC
 8tX1KbrNW9/LW396MvHaqYUnr+1O0WBkmCvIFDF/zVnVKa4xnx2frXjtfclDpzQjuMrUyO6Yavp
 EbgA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: ND3CPZxVFFQcYwqv7ouPAIK7Jg27AHMIKVdV4Lb0vPR8TCy9kv6HL64O
	0vsdvLtp171mHHy4gSrXuja0/d6bC8emNrfufgjpMODDM9ZL0okprhPd8Lq4x8McddiaVSe
	tyQDC5JukgR1gmx4YbUEwi1uVwgWrNrj0zxUvpv2p+8GVJU7uXZs0UCpPeyEdy03p45SoBj
	7ySQdkIhUm8rqCCbOTyusntsK7FVL0G22niM8/slRFCEImUd6voxANNCXAy7voNcG43lzuN
	FIpEjQJm/7gwCvzyc/PmIfDPsJFWCG4QMaTwNG8M/cK+rVH5aMXlRoNUdydyi0ly0ecqU3l
	pG8y63eNqEoL288l0nQw0BcixV/LX6VbwQjxR/jwzM0uCQZcHzG5ku520vshJTeVhVCVv0J
	8NK8veg84W/r52kT9Vf63PfuQisnalHSdPuL750Hf10sXzxMZRcCYBo8pBMm0h4fwVnOjdx
	gjc/5ADL5a8seTCONMsRt4BMJbeF86glqBW2ZKhfLQbXcs9Y0bNoZeBmp9Frjyv1pxEsNgc
	gpVH7ogWeNNZEpWJc0CCgc5uK55satZZaMSpHVfukv11lRq9G9zW4h/d+0/TcXsf78MDn+R
	7qeqrVfltWTvS+DX8ANWt5OVAVNC6tMhyzyQfr38oRi9xPCVupzbUawNNjszzRLkmXq9l0E
	F42YJJPPKPPhdRbwzr8ymn9PYVEeCi7A61QQh/+lDN8/pRbT1gu3goeQJq9bUyW7L9vqxRV
	UbiQ4ZQelEfCHWGQZV0GoDNHUTO1IOC+yFD982yG+At+I4JR7AMGGT0EhzADBhlM7ZaWDaA
	X14oTE5OxnerGiXNkxkizIxKg+0Sm45A0loeS4XRluq2ULzVGpaIVDsOAzGU+XMmmHRvRee
	56qoMf+T2I3B7IL+AOZxEkmXFxv/0Z/Ha4CE9vMO8L8/Nu0nhm/oBvp5c+e9j2jDSG3D5Rp
	PlZPiNDhulzzJu3epOdT6QebIGoQ5mhH8tJ0PDlTR27c9hNkj536oPlLOjOQ6X2DFEqSgTL
	uv8cp7dD3Dua4q20C65GYFFRA5QGM=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

Sound DAI devices exposing the same set of mixers, e.g. each DisplayPort
controller, need a dedicated prefix for these mixers to avoid conflicts
and to allow ALSA to properly configure a given instance.

Add the "DisplayPort0" prefix to the DP controller, as done on SM8650 and
X1E80100. No Kodiak board references the DP DAPM widgets in its audio
routing, so the existing sound cards are not affected.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..b1d56f0b04bc 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -5738,6 +5738,7 @@ mdss_dp: displayport-controller@ae90000 {
 				power-domains = <&rpmhpd SC7280_CX>;
 
 				#sound-dai-cells = <0>;
+				sound-name-prefix = "DisplayPort0";
 
 				status = "disabled";
 

-- 
2.56.1

