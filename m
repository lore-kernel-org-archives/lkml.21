Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148536;
	b=MfGb38P4bL0TqRcJM8z6Cvl+HpNPj4yyKjwjhx8EHSlPSFaqt3mh4wqDhUtGv0HbSbop
	 Fw/UlZr0aYg/9lFg9fv2oSyVjKxB0dQY1Q7UuDQl6+N4ZYmgnk2ey4soz0ORkv6PT/Ptj
	 TgvyaguRifnQedvdXgg8RBqy6O6RaoshiT57zX4fyII8e/3/RFCt67xIvgID6MU0djIfN
	 Uq/LmJ80oi76YURy05NQPW7vQo6T1y9SWf6Hu6UVrE3yzlWLNQB4sgsYH3PK2RYpnmkQ0
	 tG8VGJOi4GJjFz2uPwEUNDHeTqY5rhBPAiu2copFBjcBaJeAb8di/5KR4mUOfIs0Uvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148536;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2LsojZCabplztV3qYZfG4aa/iYOFgd4cB0K/bHyixLA=;
	b=NnwsWJuK6sgitgJGs58GjZIJbD+bAvvfb6TSrX+y+xGf0WYspoNADSEVkSF0uBDF4Daf
	 aWFxo7pQccmmdsRRTOK+LVT6HnCGGKxf+Bki5xcrzyxK7cF5yRZZwwOzEe7ri+vH0dYZF
	 S04d/rK3Pf4eogiPorpGvbWIxxdZE4bAItyfAMlCJqsgDKU45mjGjCT3NkUN3h58RpUq2
	 HiEQQdL1xxcVA+709aR1p3qw4f7sUB1D+WwZ3BIW9NKWuUAmAFRSUkD1GFGh10xqSKTCW
	 ZLKO3wA30kkDmSWfjVzfmEjh3PsZBAhsQmJEAsgfhlmwepsSaT4+C6+SBA98K7sYukQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpSrMy4m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=czsMj69A;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F49B606A33C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F49B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpSrMy4m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=czsMj69A
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD5jJOr3782780
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=2LsojZCabpl
	ztV3qYZfG4aa/iYOFgd4cB0K/bHyixLA=; b=jpSrMy4mmZEQh2hLMrYKXy/XqTu
	EHV+qu0GAhRRU7ksRYc1LiWu3NCH+LRxVuTXJMn4OZIfJvIyUBjUGwIHyVTEs2r7
	JgIvW/xcpw3xEwpTL6oLaO+dnDvys9elgU5E9TRNFhyXtVcfbyDkHeCxnrOjYhg6
	ftrfsgpSfgpIf6bd0wvLSnG1Lb5rMGR3jV5kYJP7t4Nbe21v2K60PwQ7M1DBfwWT
	U8huNx7OuJdjbOCf183e3BjWxfPcpN12K9Gdm4pcHKn8M38ksrqb4FpwWXCp7yA3
	4m+sdTlHj7U881QQW/GsK767yNApbGaD6z3o6mEpjDFw046g/rvYpOzMPAA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrj9ck-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:55:34 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387568f8f14so2683983eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148534; x=1797753334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2LsojZCabplztV3qYZfG4aa/iYOFgd4cB0K/bHyixLA=;
        b=czsMj69AEDjN7OfWa4vmtfvpOLylTSyvCRjv/h/1WLCNR6NRB6HWTt1C7RzfDqEhyr
         evezoyvo+9hGH459Uk2kk3def9Z0YH/oiXK1hQmO70QonbMp1VwZ8/mnILc0uQ2dsZ/W
         XBw6TophaNaV9HaOwyFdja7mbFut+nYwE2vnITVjbzyQZ9qNtA3RKERGSg0ogsUZhboP
         WMNb482opZynF3GBQSX/XcW4gf/JYht0wZEmXQsBY4fQaOQT4ZiJ8MuCkG5nTr5UhT3y
         +FnTBzunmEFrrxOD6OhL+Meg60kayeaJUFtlB0W+MlnQQHw+FWqKpBSW+EixW7ho4xXT
         xf+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148534; x=1797753334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2LsojZCabplztV3qYZfG4aa/iYOFgd4cB0K/bHyixLA=;
        b=i4YoHsgDQ+VHPFDjxjApos1ASq5I1Bij+UYmSvaKhFNv78+WqvS0DyZAcN3EAKsKmZ
         2SadxubhgSulKU5YAp5xNll4SppDNZ70uKj9yiZudDT6BWZ3ONLWrhAicPPimDrxxkqj
         TwlzmdkUQcleSthRax1d+f/LAaCCQf/k89tAp93oyTOuCLoFBxFs6VPYNAWSuyYLZ2eB
         qMObmBlUgD0bmsz6nNw5Cwi+XL4qwsA22pu/Ihx/lu1ubhAr86Sja7DZtG6nM7ST8VAj
         afg9jv1sgJSz9t79pSzHa9EQv02/phLXkAIgFfhp9vxIhrh6BP7YCVeIkkhUldT0Z70w
         uj2w==
X-Forwarded-Encrypted: i=1; AL+hErFpK5G4hSRg64+q+zAg3CnLxIXm3B/Lv1k6iNwA5YFZSkj8fxkAdRR189D8XjXvfIBsmQ0wLvTR+lH1Vok=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoJQW+h4Wp+ZvpOSLjQWWuwS0x6RJ8GVZ3rGyUJhvbAnLrVoi+
	FAhqcim3wjg76dIKjj88V+n10Zihpd2WkpIJf4xG0wl3s9F1Jlhpcumb0k19nvijZvryXoD04JO
	MoFVTf7iNi2gnKktEAG0EmCrTC+0gCKaEVys5S0SO/uJ14ehXyZiEeZ9fvu4W38MhTpg=
X-Gm-Gg: AZFdTZdKhIiVoEBEzJygXE8sFrk68zgZDPePfKiEeZTbjhrnNMi0ua06cKan3ocrOpg
	qNQ8c8+RLUwbcOXtjDjRf7m+yjBXJqAVZ4aIXoBoaCy/61FjPea3qr21CjOOvYSNy05ldy9XwqN
	3/wOp2SCsGWvEQw1KRtUFpHc4gU6HZ/LBplBeqXROBimBwDR0KtpFQiPGLbagzmx0N/Q0wtFKgA
	5geWmty0/VfNWuCK4XV10sd+WOz3SQNwpTQxCmT+LBuRx9ECkALJG0ROf0GaCoLKQ7QcC9nJkNp
	2bEqSJuxRKxZpWFUhh2bFeEiwh4KnOYoUmmvm+bhcX+dbDE/Ux5+OY/NiUN8J9oU0MVuTNa3LnP
	2PTvaI8T9HLWGJOcnoRBFOerdO3kHB//HCuqM8MKgkjSV7mS5gKDeZsQ2nrdv0kS0Yf00TgzLm9
	nVOzkpQ5GzZ+pZTuPOM6UY5YH5ldzLk4U9XhRN+yFw5yg=
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id 5a478bee46e88-389fc90cbecmr3336446eec.9.1797148533574;
        Sat, 12 Dec 2026 23:55:33 -0800 (PST)
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id 5a478bee46e88-389fc90cbecmr3336427eec.9.1797148533105;
        Sat, 12 Dec 2026 23:55:33 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:32 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 08/14] arm64: dts: qcom: maili: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:35 +0800
Message-ID: <20261213075441.37369-9-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX/Z79r8mo6RQy
 BpptnUTER4GU9BDU7syKTwwcGUSC+Qqjf2s7Ocr+/jfUMQcgzARJrU7U4wmXcPiSHNv4lNKEd/E
 ToDZ00u9o8G6/TvRozwRkHCyI16kezGcyCylGT/oA/Y7FNOc1Z+WhjMar3VyojkRtNZzE1ujSvN
 wnuwwsAcVtr7vSAeEfvVLNDcjdAMrGR6vhkUbLIwiqb4cEYFPCFhUheRJkaivbhNOAwF58JXn7e
 RoL9q1ULawlFHitLqqBihQvsPLkDY94G7qyG7dkrm9UTT9DygM6KczaHMOmBKJ00kl5hHwwmeAq
 OvX4nKpT7hW0Xb2sifMKlIjs5mO5mjbIaCqQAwvY9wMq6+CP+EWFUUYFU5fXYYVdXnHetb5e+3L
 4rH7MNxmvSzVheq45GhPa3TY4guIFwfOzborWbO/HnSeVa378lHKI4teOEQe1+A1ipcfqXFQiph
 A9NAAaErh2GMBO1oIfw==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1e4f76 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=aHFiEdbgmIEx3UihjnYA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: hgSHuGq-yYolC5hvDWdIDjAa3JocwQ1i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX7JZP5o+QKEus
 Eg9MVDAV0NEUYMHOP5Lh9FhDtKj53J7YcNSvQDk1iapZJBPGcLszNfyKarezj7xNwMHQ8N7EEam
 DvcTNPLe9O4cgFmWIZD8X3PbhgDczOw=
X-Proofpoint-ORIG-GUID: hgSHuGq-yYolC5hvDWdIDjAa3JocwQ1i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: ba8ab2e12f9d ("arm64: dts: qcom: Introduce Maili SoC")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qcom/maili.dtsi
index 081cf052c77a..b67a9d14981e 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -5725,9 +5725,9 @@ compute-cb@8 {
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 
 						iommus = <&apps_smmu 0x080c 0x40>,
 							 <&apps_smmu 0x15cc 0x0>;
-- 
2.43.0

