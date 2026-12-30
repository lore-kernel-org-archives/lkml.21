Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649612;
	b=DbzCv1flcEvBT+Ndl01yV0J5eDppPNP/5v+dVCO7J6OWFKRTfyXLY6WKWNO4Kdnv4wj/
	 wKpcYZBzHcIuZ5AGyQb32Z65Db7qs+7XpKvXNGoKPny16MfjbXjimaGNhrxRI7LreR8hh
	 HdmOu/K/9Os/me0zmOKbidYOt0vI/SLS8vVI4EliDGNQZahlS5y9WBhiJMdxZ1U80VpyH
	 o9dQkSQUQ3dQ8Z4ab5xGrL9Yo+T0N/yVXCpN+b0X56G6V2jrzUBtDnrKbEACq7MFyiDYm
	 Si2yevtDoZr48H8p27G5ILRMzlhw9G1gGy0sKVxEPM4k40fM0nzttRxU+05FMrVqwwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649612;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wixJSAWsXpL3oGxi58/JaHDZkddykJmwGF8xAROVGM8=;
	b=aIwiMfcSQd4NLSYmj2l6v7uZaMLPhfpKZEOmJzJZgfds+R01li9OHV7M+FSFIV0rEATG
	 UEgZRWIKuDzUHYeunK3WkhOXuPlJKJvXUK4M+etem87q+fThCV4U4AtiU9RGfHZkUoCO5
	 q0m/VSSSbjrqbtECkRoFrR3i4MBA9FWyDRXcEXfoQXY0ctE76q35826kZV9tDBiRHRo3S
	 R8eLT50QoyNwq4cTDrd4c81k1h9wyNYu+RXE/G2AZ2nZPc2vGWZ7ycg6JpMkropF5XDQu
	 Bg/JE2M3yupCCREhGDl/71Dx0mhJXx9P0VHVtrlWwLs1YtgBF0GAqL5FkmRkevrE8+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dXh/DhYK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=faGkm2fA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83340606A689
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83340606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dXh/DhYK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=faGkm2fA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGq7EL3646989
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=wixJSAWsXpL
	3oGxi58/JaHDZkddykJmwGF8xAROVGM8=; b=dXh/DhYKH0fUER7Pjv96kMF6KEG
	e4ZUJdBMuSlQr+gpbm+J32uDUMk0AlxY61hFhsx3L8JcRYziV8FT71328qwZZOgx
	KEuTSHvVwOSAl1Q5ulP5rO0Y0u+ybi0BCaWZnaM4s5mVfcGJG+S9O6A/6asohT6N
	8yN7h52VVTW1mOLuBvlLavJTwQ0VQLb2rhazHN8WALmqIDRtvM7Iua0mKPjLA/r7
	VXcma9Y7LWMxsbj1qPCsmBzDyWKD/oFrB14h8EsNUHuYFUB3XXc2kP1OSubFMSw2
	1OcJo4JZaXntL7pjwxt/ZkScDF+2tsFMg4iXcngcWAlGxusDHCk76syr+7A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m38d4y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:53:30 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f71af31576so67125375ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649609; x=1799254409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wixJSAWsXpL3oGxi58/JaHDZkddykJmwGF8xAROVGM8=;
        b=faGkm2fA0T/e83khI0KMzYWnCkG1ghgISfyW97ZvuiazE1npd0QkFq2G45mvftP1/k
         YD9gQaAy+xnF9+7X2nwl8CsLIRqe5pGAUs0wIbiF8eZDMhNW3FqwBbAcNX4tyABOFg55
         mpHnmaRDtFqRy3eWhSmROLZ3m8cdsOOIPtrVaQ3IwDUP6njpDMNC7Ck8D1GWLPGOBAOs
         z2K1hH+2dCPezNulvHsZu55H3k/oE+wFnWu3ShZ8rMoLMA6NVvGnsRM+4McsBVMjXVvS
         y+lEJVtgputzp/qypVRZlOVKUtrdmQzG0+8tA47Kf2XmF15LDNQnClVk3S2k4Lj1tSRR
         U62Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649609; x=1799254409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wixJSAWsXpL3oGxi58/JaHDZkddykJmwGF8xAROVGM8=;
        b=1LTOu+guX0KyYcyoGZuvGLFtDr+XTenTEm1n9clQ1Z6VbOM78H4So3gQy+E1Lj8JAy
         rbJyq32HDTeo+pwq0rSeIWC9X1Apqhjjuk4k9wtDHJ4nN3VekDXVD8yeRMyyNx/sbGIL
         IqHqY+l+WHytO4xpzpZuO8It9nEF96EG8VwEM4XazJBU1DqBEji0Mz5wf/jyDtxpHN14
         A0JqgZ/iL1aajN9fRs1i15rt5vydDwoHls6XVSmIh/RwMreNGVmKgoeARwMFFGGBjVZS
         3tyLfhSHXAgjjMuaeQcXd6Zdjubfk4jW4fYoL8HhGoENxAn55t/TG3IQr5t8sb3OuQcF
         4SKQ==
X-Forwarded-Encrypted: i=1; AL+hErEWlGiKTXvTgtZBNIsHOKEoLRtKiG1pRk5vJPAkvS2UrCgQHGrv8qm18apqdUcUw9A754BA1nrZjsjsca8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKXcTJcB53YXejL9MX66sm8lyA86Jn43sQT36VMjFX5v0LOkTd
	0N7RNS4xPcamVNaOgiCnGlHQXSSCmw2r0pJ8X9cPZRGdOlZLiqhXBueUvDOq9cLh9NgWAYMVk0p
	4K/D1bBxnUXXugj30KdPufusRHtgrwqnxSRDH3VHeM94nOXE+sLP/ASZh4nG5iwGQi4M=
X-Gm-Gg: AZFdTZf6AuH7LDPd+yUpAwS2MJnNuh6aVnyL0v4atoEl2bHGw0zVjVDiqXdx2cuZzs6
	lNO5fsH6K+JKHbaxWEBdv3daP4apJ1KsDk9HkH4Vr5LfOQ3Jwjy96lrgSt//R/9zUsIdXa4HiCO
	A7EFF0hXz2tBf0YLeQa/rm1GglqaUQHlFeQfV2G2W+RhHQ/7byNpxQUAVlvJPXXvIqhPRP8l/WU
	FwmJcuXDX3T6VKQYvbJsrrSrzFTLTYbjHplINP3gwCR2qqm7Es27kxFHZwIp/Vl9CIWcdqv1pPP
	TgiscNz9WdDbcv5XojPha4YAwi45AaLaZju5uB4sxv3kcKUPBdD8PT0RU39aIjtQcLEzWzta8q4
	yNoG4sqbNJM9wJb3ERm47/Xh5kHbUBI215UY5I+nT1LjGRnIWLEbbuAk6wk84Q1SHOLiesPXzXr
	mhIgncuRsgoTU2CYwnn4cDzmld/hb1Mv0l+TkA2gP5+16s/qAH0p+6gLSD1oSm7PnbVdqgOlIA5
	+I=
X-Received: by 2002:a17:902:e54d:b0:2f7:5d3d:43c6 with SMTP id d9443c01a7336-2f77210a41emr239448205ad.4.1798649609343;
        Wed, 30 Dec 2026 08:53:29 -0800 (PST)
X-Received: by 2002:a17:902:e54d:b0:2f7:5d3d:43c6 with SMTP id d9443c01a7336-2f77210a41emr239447985ad.4.1798649608866;
        Wed, 30 Dec 2026 08:53:28 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:28 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 8/8] arm64: dts: qcom: monaco: Add APSS shared interrupt unit
Date: Wed, 30 Dec 2026 22:22:39 +0530
Message-Id: <20261230165239.3626774-9-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b35370a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=QiB73tGq6AciPErsXrEA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX/OVgDGlMHS4X
 YanHDXqIQ81vMCdVOdaSx/gLYBx6AdnHOE4JXrQOtssB6vUoeEcNZc1v/7aUbC4Sh1XiCTC6nKV
 tgW0Y+Wnajsr91wUYFDUSzulij+9m5E=
X-Proofpoint-ORIG-GUID: gjrMqrKzQI63aOYKU8mOrDqv0jXE4OoU
X-Proofpoint-GUID: gjrMqrKzQI63aOYKU8mOrDqv0jXE4OoU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXy/4Lair5qJ4b
 frcCzfN3ZwY5JC/Ey1nNc1/LdOhhAKHhS46NTwvR3uSh/E0HzS6t6IuT5ZTnD6oEuDFTAC74t+L
 kceCWu0KMBKT5hPmwSDJcUJNzT02bKwOyMRkygDNfTuU2Iy20oW8TJEAQxfdLQhtKcbQFcLpURC
 L7N3BZwlQ31L6MQc3fDZsdZ0MxpcK6WFJmL8aIK+5I0nlJ53S7ubUJ9LvLhTYHqTg5vGO3+kW4H
 2pg926UOv6W3knYPfIZu39SNG4TISBAFHxeEnOOTVPzUsKMkYP6CgYj2YTi6QBMz2IXz+4nPpU8
 jZ+X/wWh9Sq1CfXR2/NjPRfgliGdqJ+u7T806pO2I8KdaXaDojou3eP2oZ1sUsJ4mR9JyRNTWEE
 PbXvpLzQCRFOLC5qEh8x4giZJlqXLM24pIPUNOzbpWGI+wQOmp16Bh+JhZlsGFrTdHNXpi43eNl
 YX7BNVX5/u1bPM8JYdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300065

The monaco SoC includes an APSS Shared Memory Interrupt
Notification Unit providing doorbell notification registers
for communication with other subsystems.

Add the corresponding Device Tree node to describe the
hardware block and its register resources.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a5423d1be517..7463ac7f29b8 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -7507,6 +7507,11 @@ intc: interrupt-controller@17a00000 {
 			#address-cells = <0>;
 		};
 
+		apsshm_shared_intu: syscon@17c00000 {
+			compatible = "qcom,qcs8300-apsshm-shared-intu", "syscon";
+			reg = <0x0 0x17c00000 0x0 0x38>;
+		};
+
 		watchdog@17c10000 {
 			compatible = "qcom,apss-wdt-qcs8300", "qcom,kpss-wdt";
 			reg = <0x0 0x17c10000 0x0 0x1000>;
-- 
2.34.1

