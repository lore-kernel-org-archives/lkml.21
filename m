Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612386;
	b=CE9BNnSwD7oXAEZaQorQWf2jJKLT0+2jHowgS0dWlZWDhfhZeY/XgYXbULeV1nTxsbNL
	 LILbvuVMQaRuE0ClmdX5U7AnI1NO5cbmvnk/69snzf6/AeIInVoK8Anor/i5rpVGU1MZJ
	 ZtyclLpdESxCeoZBIcPb19lDoAEkbqkB3eonQPU66UfrsAoVbvSgOTbAoVt1FMjXpUFjL
	 BoQxbLQJWG7KSwsDd3LfitA+AgEbPdhpgUcfPSJJ/fAU9Bda6vtPwjoF3NNT3oQDvtY5r
	 OSdgCpaaQ2FPf33oqJwwVPRUwYAOQVzZMJd7vkAwoAGsNCG5EOgDTyQNusk8k46YCAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612386;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kqNSNqWZtBdE4KCMuOFWXD5W3ePuP7mnzMUKryq06+o=;
	b=iwf5agqYOHxrb866E7GjGZoNUcSDzTKYMcoLXN8m77RPEKtHKY9As6Eu8Q3aVZJYuAAv
	 829iSXXWsy38eDIG95mx80UxPhUjfOKNLv9JrRON8L5wdREoBHDTBNoGQ6TqlW7fmN+Ou
	 tbJj12oL90achBEaLihJt16beMHSxArljv4BekEbyzQ0BrdJLOcDI35c2TMcrqPUjBU+X
	 705mDWOPHNdRxqbQCP7IuOKeTtoJ55Xd664on5ZQvjDgriOF7eJHqr8FDwhD2Pxv5V++n
	 8LrPoUHIHjAzQGkuR+pEzDHzoiqzDHXTvwLsrNmJRb4MtBhr95PeIGkF7hsmKIhR9vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ax1bcDHw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVNXQ3rz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E437606A689
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E437606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ax1bcDHw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FVNXQ3rz
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbJlN1139028
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:33:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kqNSNqWZtBd
	E4KCMuOFWXD5W3ePuP7mnzMUKryq06+o=; b=ax1bcDHwxEA8dDJ5c2P1q0QJ4kG
	8dcX7lsUvo/YnwXsc6XjNFOvAjeTqsiTh8aji3TlmUMEJ2Q5eXtQBYrVQO2CJ6V1
	TTEY14birHazYzabQsUD8BQT2olsD/Iwk6HO8TzeRZW3UikRbdreUuXmTI2js5w+
	RIpJNS2E+vO2PMNMylonaImJoZXaT6ZWgWujj8qBucFCb7q3LhHavK3Euq4Gu8f0
	imiq8KJuxVv4Kv0ZbxFdICfOLJ920Snof9f5yWQTZiqH8K1/fACs3OoyoHf4/5BZ
	Z2iTydRgdjg+3nYeU88G54kQ82oJZAR2QOkk8yWwY8TucovxS2x1T4A2+Aw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kpbkvj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:33:05 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so4240256a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798612384; x=1799217184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqNSNqWZtBdE4KCMuOFWXD5W3ePuP7mnzMUKryq06+o=;
        b=FVNXQ3rz9BkH56Kbqr3pSm0gIKvhcTD41DmzJJPJ2YCO1FeB0BiY0GQV+JP5IfyRKE
         LbrpKdTgjZ3+tqBvyfUREwIu44hvyYCWX2vGRgob+fbbanK39Zvl3A9XecUVkjP9TucF
         FxSD36/sWS2HeUfH9tJwOxjBmXq2TnG72cTRUSiDwRfwMIiyB8ifjPpKyjnVxmHIIu+9
         mXohOi5ND3L7ttCiV5U0RzgpaNosR58Q2nAjHWiNussHcuWwYiynZQxWugwEdVt6+Qgk
         GnNPrz3WqrbCwDS4EaPYMz5cwS8OpZlWUmyw7L8jGmZbpNtdshyks1r5HFnc4GBP7Aai
         C4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612384; x=1799217184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kqNSNqWZtBdE4KCMuOFWXD5W3ePuP7mnzMUKryq06+o=;
        b=z7HSDefnD2SER4fjunkAWqnn3F/9cqRy3SBehXxVR4lQssxuUQKO0Vl17zan84Q6kg
         +9yzHCPeGVIVnQ/CaLG4cKsdB0p+qKfm4AZu560qBsiEVasK9pU2tHx0fegyNsyhdGO2
         oDapEvmQ0BpNyTKEhG9WLSdyJWuC53ldW1ximvuUiYhPb2GJsx/f6MM74HnQc45v9dOB
         B7hV2u3QzU+kzRJo/dULoDAZn1Dqg2O9d6DFOy9mR3/kBf6PwoafJ4gUDIfKwDnW5bXs
         uuEwBSXLqRdUTmkqTFEEu1euBdmlTZ/3G5R3hrdlwv12IoQG2xwphEHZckv8+yyVIWAN
         Ij4Q==
X-Forwarded-Encrypted: i=1; AL+hErHjMUUGF7kNeD+oU8P9P2+MUygsUN1ThauUuzEVhR71EZdUJc9Nw6JGwi5linmpLCNk4cLNP+XNNyNyPao=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyz1OSNFPUwCB9/Xgk7mup1ItOYRaM0/Dra3w+SqEFRwZZq1T7
	8pBC7FxFU+4I+t7POpjbiTDkNi4KooUqNRFaMW0N3kXNcscj1ICHpr3jWK07hRXD5JtJj2patVW
	+pQ75o/JpBf8qQB49vkZCtFct41kmxwy0m5sOJZi2PZs+nvm4a7O4punjsTqhfazmJOon9Yso9v
	wDOg==
X-Gm-Gg: AZFdTZfgAd/EnnOiIbjjoRXsGIoZCEuYnDnIvUELOgsXao+LGqwSNVdUFoGYLs+nmh/
	D1kq/2pI8dDVRH0pahF2tCn0XwIpX1giTf84BrCnG1zR6YoyjWJXvbeVtC0+imrjy5aMu1/ERWs
	mBXwH8L03mJbJ3tGVneB4/SSCE+7qGBCKKxyqDd/iD7vMHRHKFg3qNPmduHBGWb+Inp96CMt3p0
	Tl0E83850lIlWaaisYPf1021jEWS62oQrdbrPC7cJ2jfUZIX9z75wknJ2rO2uiIp+ieSM2W4eC1
	4gGTX0AVl68qWjPNs9Kv0oykbx4kfLVOb5Zo1B2GDcvsdSMhHXd4wNhTdrWnYK6znZqp67hgcPh
	Ek3w7eTPwRk6h1V20Mzvl2aSuGjTFGc8Spwq6n9sqyBKt+Kbvd4XT6JmEkET0nbjbgfJDMdefLy
	XonSOFit7JS/+ahbpdGJA=
X-Received: by 2002:a05:6a21:3986:b0:42e:5291:1286 with SMTP id adf61e73a8af0-430de6efd87mr22853192637.65.1798612384075;
        Tue, 29 Dec 2026 22:33:04 -0800 (PST)
X-Received: by 2002:a05:6a21:3986:b0:42e:5291:1286 with SMTP id adf61e73a8af0-430de6efd87mr22853171637.65.1798612383584;
        Tue, 29 Dec 2026 22:33:03 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm23037014a12.23.2026.12.29.22.33.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:33:03 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v3 1/2] dt-bindings: arm: qcom: Add Nord "AD" SKU boards
Date: Wed, 30 Dec 2026 14:32:45 +0800
Message-ID: <20261230063246.2151156-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230063246.2151156-1-shengchao.guo@oss.qualcomm.com>
References: <20261230063246.2151156-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: oXynObFFqxd9hXvVazTuuiObAxaTZZhz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNSBTYWx0ZWRfX1Wun/G9mLC7o
 X9O1xBiBnSz1Jzl8RqIVUe9vGrcU+Ou2YkpY30gdqn6U40lYhiXcE9+HFDv/ZDiaQKju43rImN7
 qi5qSuB3F/DsKTv9v+z7jGOLfD1iy1g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNSBTYWx0ZWRfX5m6bK4+/yEOe
 ZrmwPBmwN4IkIzahewr1qx6EH8FKVfYc1T8c7FINgZXUTIpapcby1QFwpn+LH7t8kkEAvBRz1KO
 eQfIZ/dQ+HJPXVVb4LuQTBry95sUrNeOQ6GNeHphOJp0JZADOynYMWvHXNys5Ded0qv7XVr8AXr
 tW/+r/+M/L+pfkJtrWNg78vwcIJkYgHcJmLQmykVrq27ncq0cBfunzSfYXepzRTPF21ArHOl4w2
 RImTACm1PZ33ZWHH966wsjcaz2T5CNaeu5o2d9N5Z1dhNzZnhsxZH9L1nm4vB9cx4iIwiDI5yxL
 U6d/L5BKuyNDb0rISlDeA8Ce5sco5BvLxUGzLhhFUzO8W5P+ePPYBIM/yNPUAeeEzlbU5HWLpz0
 9D/gXD6ligRUmcLnW51JmtuTq2+sKUf5Fc9gmprrH4ynDAbvgTYemFLanWJlQG3aA/6dhkQqMYw
 y49cjzqhw4ZgoqvE75A==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b34a5a1 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=vgxs_ViV84PJ_VZJSUoA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: oXynObFFqxd9hXvVazTuuiObAxaTZZhz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300025

Nord "AD" SKUs, such as QAM8797P-AD and IQ10800MD-AD, have NSP2/3 fused
off and need a different DT than the full-feature parts. Both RRD and
Ride boards are shipped with AD parts.

Document distinct compatibles for the AD variants of the IQ10 RRD,
SA8797P Ride and SA8797P Ride Embedded boards, so that firmware and
boot loaders that select a DTB by compatible (e.g. systemd-stub) can
tell them apart from the full-feature boards.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..8c5b882a67aa 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -462,8 +462,11 @@ properties:
       - items:
           - enum:
               - qcom,iq10-rrd
+              - qcom,iq10-sku-ad-rrd
               - qcom,sa8797p-ride
               - qcom,sa8797p-ride-embedded
+              - qcom,sa8797p-sku-ad-ride
+              - qcom,sa8797p-sku-ad-ride-embedded
           - const: qcom,nord
 
       - description: Qualcomm Technologies, Inc. Robotics RB1
-- 
2.43.0

