Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992601;
	b=M+d1wK3dGCwoLBba7QEjKDptNw9Goz41oHm4rPpsq7+muHcRoAbACWRR1bA2NxKQJMi8
	 CqhUUgJKO72ahsGq+7uQZ7zKriPJKlsQHSyjAdQrXg3rdI5ddFkfW63Ve+7Ngr8nD+C+A
	 9EiDHMYsx5zK7eUThoPhTRgFfn2rYid3J445LNYEhHFkEo1SPtlF2NRp047PJRovkFSlH
	 gHe+DKhXrITXQnvSxYak/HVSdRkoP0CViZROQxgG4/gehRF/uLdYIaCS3nZxD5TsdBYZv
	 zk/P5lXisQiQFcNaxiNHXY7HTq/097j+0XnrPY8dCX67iTJF3igIZ0Z5mIEGb5yzInQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f56omSebSBX2Ro69afLeMTnxkhRh864Inu8Axm8G5d4=;
	b=Zfu2JxorPolEsvW9cKw1iPznC9A51IpCnizUWLZqZMsLQg4w7NfbNLQKjix/mjAuA475
	 YeJ6T8Pyk+v1syHDNhjU4ZEQN/E+fClbOQ8uQoa/vT1OmZdkE6kjSEOu+/UYMgtHOHl7N
	 HwtVbv0nRyS6xNtR1EuW1KbhcrgIZzwzIRord/hgIpy0uY30yhrkaG8S/QsAQq5HTomjx
	 pUQReC6c3gvyzWKhZK4lA6vCxGdwvMT49TpOBKCcifLPezT4sgty/xkq4G78OQAs4eZ9j
	 oR/35tfxUJKebRvTj5Cq42DkWeGE0eeYvKYyBWcWegoip935tR1XprWLC20N7/+QnhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m2SHZlfM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bT7ABGCB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FE060A3815
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90FE060A3815
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m2SHZlfM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bT7ABGCB
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p494130731
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:36:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f56omSebSBX2Ro69afLeMTnxkhRh864Inu8Axm8G5d4=; b=m2SHZlfM9aFwIL1v
	9qUaTXfDu1VhY7wWLps3NCZDk3DlFPoZ6aXnWQa0HPMe+pb499Dl5nGJdZ9o63f0
	o2aCZHkjxiuQSWDc8Q7uGb0TJsUzaxa91uueoy1C4c2P6tAV8o4vtYsF2pEppsPz
	HQLdXU2Ubwf2XHbqOQLmP+oNqTfVs3b2s+kLmuZWFZIz5qv1H1z+byxXdpB/Txk8
	Izo375AWsTmI1nfgdWAhmIXPOenwuCHHKaJUxLo26kcSXmuuKAno37iPChnW/TFC
	inKerKQ4CE6/N3jm2T7Ib+R9j1Tm7P0LVPk5zsa1T68vKrVw/wDZDDQm7bQmJjN8
	R8WJCw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8h8xp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:36:39 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f040c6e0ceso8139445ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992599; x=1797597399; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f56omSebSBX2Ro69afLeMTnxkhRh864Inu8Axm8G5d4=;
        b=bT7ABGCBaDblznuzwObG4FRqSHbkkHc+72EUV86wvO5SA6q2U8QM1RmRt+UpZ79qI9
         rj7Zs2HcwejQUCRrZyun+aJJQx7BXT4zT4U0Nbi4Q9aXm3FpP6vzt0pMFcUlvIDXmZ13
         TdoT2Q0sYET6ZZCw6y0ti0MGE1hgGWnD/n1n6CpO3Oe7QOv56e/ftH+7R8TwhA120BNM
         lZdvN9YmMBqJXkTPDXlq+f62lY+4KRnaREUdxysIMq+dBKzPkTsr9r3+OPtsRV7ErwiO
         mqVJKQk6I1R1hhk57Ey+ZaXYWBQ9Aa2y5z+v8l5xA4/3kdONFl/k6Lljyaw/nNadhVZQ
         VGOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992599; x=1797597399;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f56omSebSBX2Ro69afLeMTnxkhRh864Inu8Axm8G5d4=;
        b=K5cyNVqpULOn6gbrq+Xn/DTaL9lQTFchSMDqCua5Z98qIXDJpRXkHP+PJeBhlFJ88A
         yow+xShioPQfO1+CYk+sISABqX6FhJJD5hCEOofZ5UGItw6aYJ3OzR2zKy8JwGLxu5OX
         /zEbhza4LTQqHMCkyiwWGKnoJyvuM1ApvzjpNBGQ8CW3aDsZZvznRll2sfagjhZckpjI
         8ygesMB5zKKNAWwDWbHVr64iWw//WfN5JwZiDPAutMr7ewXiDXFzOEK4zre+L6dKH7j6
         q0c7Ex3sRsC1LGrcuMr1Mird69qnS/1V55AhPhX7O6IV4TmLqseRm7ohgTPBRbJ20560
         ooew==
X-Forwarded-Encrypted: i=1; AL+hErH1Aw6vBcreyA8jmvoAED/i2pLRStsxdxZFwSsD/XWWus6NNlz8pK3u4jJKytrsonyepY3sl+g2J1Gne+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE94GHpZtk8a6njHUcE/AhzTG3vJs1Q4Kjo2cpqja+NyPCisrF2
	3L07IEQ2JA0Z6pvZfHX67PVzOUTpXtME+vG+ejHTlqNU+tOT8zbSiCEnASJq2VTI3vRZ8iT+WAH
	LxKq4IG3qrJ1u7lBQcu5U2E536hLCo+OyD+7a78re/0w+UsMurzCNUf5I/g24qFbVjQ8=
X-Gm-Gg: AZFdTZfyVrP8lROThTn8+czrQ/2It007vf0jkTd/ACxTnDbgziZlw0D+FMj2j+e9sCf
	L3+yjY8Grr2Iws+7eMP42uonOuzbSkAIVo5FQ/+XO7SVNupqlWf/ClrDT9oNT3sddxQYyXc2ZkC
	nVmTcjNv2Cllu1IfNCzi7n/tbknK18+w0eEbWWJLBs7rNy5v9ODHtM3YzZheMvVicufzXOX6vyY
	JkHa8ZlcdjwrSTIno24D08eY+foLsRJzaqCLXz+3mrtpmlXvjrEKNRv+nfyytVzjxZGVOCtO2ti
	/uFo1eqIgCI1N9Mb+5QIbXZzHoAur5+Vuxc+I1mblWG8L7rMxtiP53YWim8PCXZbA9h2iP/1EQd
	maR6Yph9fNLo3tAMuC54B3diAzckViu3OOuCviF+SUlLI7r/H3krJ+EdejxF/IjO5uVu/CLUs5K
	gGOp8j
X-Received: by 2002:a17:902:c950:b0:2df:3b0c:a6a5 with SMTP id d9443c01a7336-2f47b58500dmr26664425ad.9.1796992599101;
        Fri, 11 Dec 2026 04:36:39 -0800 (PST)
X-Received: by 2002:a17:902:c950:b0:2df:3b0c:a6a5 with SMTP id d9443c01a7336-2f47b58500dmr26663855ad.9.1796992598516;
        Fri, 11 Dec 2026 04:36:38 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b8413sm16976125ad.75.2026.12.11.04.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:36:38 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 18:06:21 +0530
Subject: [PATCH v7 1/3] dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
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
Message-Id: <20261211-hawi-maili-camss-v7-1-708d817d7e59@oss.qualcomm.com>
References: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
In-Reply-To: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796992585; l=1476;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=zAbaGTgyayg8/ket9Mdu4R9UyQu+YJ4Esm0QwWxMFm0=;
 b=KsFQUnAms7+qib8Oiwly2hgnTxTmpehHY6+S1RAD6T+llr6GBT8dtToVoZZuAXqTg1whEaiyX
 v0RlYs2tXr+DlixReZya5RlbjaqhMoT4N4191+TKjwXO1zHGWzlpkHR
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX5gKglLatFDz5
 Iq0ojf3ufYhsu+A0UucoUASa3yO5IT33ZmmAPW0JzZ2CEvzCAckn9ie64hcDRB7CBhnA1AkjDlO
 pn2MhUvzX1fHg+vFUHEDC2mf6RqxCQpAssJk2W8p6cve2fRgShLDha37/hHIOyJp7INtUi88HKS
 zLogMOGrhzQYxP0UpazMNmozrqK8exiv4gDgVHhIQc3Jo+1esGMSNsLnoiDAc3kaeeP2haToGO/
 ZGZa/sa+48eNiZEEejPkKKlv8bIRzcXtN8boygekvRwTCtxISoLwMglQNQhv+F+xAMJxP6kF35U
 VukzsMPh7m1Qb0HOqyTsCPdEpn8bTrrjBNtG6Su1h0icHoTDN9uekY5fY7Xe3RSclwnKxr2F+6W
 LlDE+Ho5BvZ09+yTr1nQbEcxTn+QtLp0k/HbgQUy+h7GnkM4Aan582S9AnbQBlvgzfHbRc3vmtq
 WM8b0eKzIfs+RlAuqVg==
X-Proofpoint-ORIG-GUID: KOqSBLggmO0BP2ShWvu93KIeN47Ao0n4
X-Proofpoint-GUID: KOqSBLggmO0BP2ShWvu93KIeN47Ao0n4
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bee58 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=LDBv8-xUAAAA:8 a=AartCDbB9JJyHY4DVtoA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=DZeXCJrVpAJBw65Qk4Ds:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfXzq4QglnZXoeg
 GdX5WjjAhKPZ02LOS9/VsQLz1jTnRo3RKTnx5JxDutZyF3titBN11VQOqD8K3MXt57oA1OYa9mO
 7Fd2IGPJzbIFPNabiQ93w+eyfcyywb0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110050

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Document the Camera Control Interface (CCI) compatible for the Qualcomm
Hawi platform. Like other recent platforms it requires two clocks, so
add it to the corresponding clocks constraint as well.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
index f43623895dfa420a0ada0622e3011c4a60770962..41ae3829b569d5d253e20839df80967c16e60e72 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,i2c-cci.yaml
@@ -27,6 +27,7 @@ properties:
       - items:
           - enum:
               - qcom,glymur-cci
+              - qcom,hawi-cci
               - qcom,kaanapali-cci
               - qcom,milos-cci
               - qcom,qcm2290-cci
@@ -138,6 +139,7 @@ allOf:
           contains:
             enum:
               - qcom,glymur-cci
+              - qcom,hawi-cci
               - qcom,kaanapali-cci
               - qcom,qcm2290-cci
               - qcom,qcs8300-cci

-- 
2.34.1

