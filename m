Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365367;
	b=bJPyuGsBN4fe6A56e+M5SJOpbew1oFFyl2WkZvn0kUMwBgx8zHYzjyNwzJNUMiPPPoDn
	 TZwc9HOQjfRwN6zDBojLyyWFH9VOq+CTosnfFPiCCn+VpcM86XBp10HpTZRLlGMvOv4RK
	 Kyien6GtcWLp2Gg9XgjGxUMqiQLY1hpPvwN/ys73seizwZkWqGSyJf4F+E0Kg6ECeEZZ1
	 RZDVPYRs/+wRNVJCpftrra1oYuHt/fsEiHeR7woInIH9uZWR/P35M9RxCBnXR6l7mJ9K2
	 vs9Vk763EzVcHYlPfKR4+EZiCuZznVJk1s0nsQRyLRr7uhi4QbgfJi2+/cxnQbeuyDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365367;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dz0nFI/DDKpr7x3qdays6fLpfPL+47hbBYXZVqat88g=;
	b=vYAb3SJWRYYIvm5eZFl/WleFVBJe3ALnyqHW/m4imOoNnEpkkUlUYysTVzDX8387p9u4
	 uH6w1DNDRnIXkmO0RoZ879zn14DhPY680p4sKeoXXWgHXFouRn8IEY0EvXI6X2vaphYxf
	 UB9wXpRfHam2UkhFkDAo5CNM8M62wQ0XQHYjQIld5xV+eVfoqe9bSPpMup5nK8G1RL/GG
	 90px37WhgzDAfTPZ3pzB7NOwaImcoeFmF+xJ8ylMFHCvuYPpQXd7rhLGh35wrh4aHsZMZ
	 1XheRH29usNIu8mM8mNnUknmyWgxLSDI7MibI8x0PUVWOT6H5+0wGmppBfwwggk3Hkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oDLyAZMq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZjwJAzfM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5B3606A6B4
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB5B3606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oDLyAZMq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZjwJAzfM
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45ILJY1541026
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 06:22:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dz0nFI/DDKpr7x3qdays6fLpfPL+47hbBYXZVqat88g=; b=oDLyAZMqWOk3qjCb
	wPMM8vZVW/PlHAL6sB2t/8C0h+B8A156L2GzGBQBn5J29UF4kNgKJtKXIN5jPYiJ
	t/1ILd9DCuFrpnv1+o+58rXAE95sMO58d0Kwe+SKuQmENkIjV45DtB/3CkNojHh9
	V8iAUG2roiAi1q1EP9hfiOS2BHw4lf8Y4BubADDZIxcpv8zxPsFtqVzuKViZcFnx
	366wF2hSp9eKD4LRvpNNaweEcpnhpQtjVGkYYAh+/qboktGwlaNRszvrhLf3VgI0
	M5yGg34t/4yUgDsquE52LsLydvTluO4Vv1beMC+RS3txTow5WGKVkzgP86222Dqr
	riElmg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8ng6hy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:22:45 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b97460a133so436639b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796365365; x=1796970165; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dz0nFI/DDKpr7x3qdays6fLpfPL+47hbBYXZVqat88g=;
        b=ZjwJAzfM23iCJGz3vmpcSP4UJ8Yid5aIP8CYGjtc4LMZB+eFHzUl5HG1OF6bwOcUZ2
         wa6eBKF+Ym+yN+MxLJyd6execZQ8buDDPH725sJFWJEhiZREhd8Iz+lB4Uc31C64lxYR
         5bNFXqZSDc3mnptBBWN3IvwEGQWxmiLaZXkalD9gvpT9XPqIMKx+gWZRA/QVv08KAPro
         AVK7f/StiziwWIxUOYHn4ZW1WjN+USCc6orSlJHjtUILUP+9X4tRiZWKpRBcQGQmSXYd
         nsgBXJq3wopv8bzylpR5Z89mgRdYZf0JEiMLU32hnSjkCJISQCY02j/1nnVzOzMbT1dh
         5tlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365365; x=1796970165;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dz0nFI/DDKpr7x3qdays6fLpfPL+47hbBYXZVqat88g=;
        b=qRp/fCN9/NNMiuYGEeCgkClVQvywd+Cz4tvsYOGtd3T3gXMD5Q5fW3DdLvddvCwOE0
         pthBvi6Bk86aIoUsoL9nih93e2XwpBh8CnYZb9oNmLKmQ7jdnLjMhsiAg7adHXctcB8l
         81TojJQu8EzOa5Oa8TNHzOqLFWME5IMiPlCDLyjxph5p5kM61Hx/CYDDd/JefgLwy8dC
         d8WS7CGyftz/P4J5Bk4qnOukKaYlKNrgdd1qsG+za3ZJwULDpHp50gT/lwQ0Z7VA1SqW
         0fTgBT1YmA0ryKwe+8Cw9yhKFXI0GgUh9KO365ZmCfyFBc+wy5hi995f7gtO2VIgf8dI
         DIpQ==
X-Forwarded-Encrypted: i=1; AL+hErGH0Z3C08Ybbrp7+i+LYYwCiiCriqcDcThtXBOhffks2/BnUv0Tbi4XUJLUCJNkaGBRUYWBJF9W9iasTe4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9v+pjuc8ZT670G/XfUEm1nbbZYo51+1SVyAs6vDpEahpxAIHje
	fuGuTzQX6HjfRBtmsF7OJ1apN6Zt6QgwA8wVWBMJLTjV6b4llRmHc1B2TPDVG1d09RbFevPSve6
	7aPWE6WB70/daxK4Tj7ogplFr3aI331VAxbrWpa87Hbjz/nBqv2V6LmSHAavdX6HWRsfx6sney9
	E=
X-Gm-Gg: AZFdTZcZc40ixHacdzmePulT9HxRgVmZqrYaXzlk39n2Moj/SFgSl6eZlQvNEg4VCmh
	/t0yEadiY3QWfCl8KKthdgx5h2InQY58clxmKTZAnM9KiiBj2x2BmGsKnV4bxmPcUyum1BhEYK/
	6SJaRD73Y5K7kdn5LVTaFuLXJHgRvMSgvv38WdGd/3Gp3AFK5cwVMoKnYqFAAhNreczUv7bvM5O
	yvaxO9lNC19OtWivt7EEj6m7d1MOXDovAuTNus5tBr0J97pnaq9i3WPbVhdbMDFWxXTOcylKm1c
	0p6asbQ6w7iYi+B9euWmf7hq7Jg9A3jIgTJBGz7eSrBLO0k7qu6hi2sM+qW3/T1GkuIGlhdH6eh
	aeS7gtVkdTBvSpXT9OwMZPUwMrnW5EbwnHNrr2uz+Si+PZVg50iHKEgxJb7SSrckwyn037tc4wC
	ygGWX08sx1rBanHTt3cKbVsQ3NPMoQAzcc
X-Received: by 2002:a05:6a00:14d3:b0:8dc:c49f:3fc with SMTP id d2e1a72fcca58-8de2ca50777mr1038386b3a.16.1796365364681;
        Thu, 03 Dec 2026 22:22:44 -0800 (PST)
X-Received: by 2002:a05:6a00:14d3:b0:8dc:c49f:3fc with SMTP id d2e1a72fcca58-8de2ca50777mr1038365b3a.16.1796365364194;
        Thu, 03 Dec 2026 22:22:44 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1397d865sm806197b3a.56.2026.12.03.22.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:22:43 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 14:22:29 +0800
Subject: [PATCH v5 5/5] arm64: dts: qcom: Add eFuse nvmem cells for
 Ethernet MAC addresses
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
Message-Id: <20261204-nvmem-byte-mask-for-split-macaddr-v5-5-13c12a99383f@oss.qualcomm.com>
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
In-Reply-To: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796365347; l=1656;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=UcKk7elRif3m2TXfqhODQI7KMnMI7WOSakB0p82FT5Q=;
 b=4tj/lfwCBD11ZKPfVtjY2sKR34QsmRUUdziJRbTeVtrX99EJ8H1RbZlhASPQ6VnNMNqd331KQ
 4CHZVKdPkDUA0WSzT6ZObVCoCZwPq19WBKnZ/9rm8x8TOqYB4auypth
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-ORIG-GUID: a2LDajRt2sy1iZNFZh6u4HNuV60icDa9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyNSBTYWx0ZWRfXxl5pOZnvNP5y
 oc5S5uEzQAaUoZp4cFoWhbJlxGE6/oh/qCGYDnqQkWn3d7QQpqj9vZwKQjnuf6pVNNEd8A/aci/
 IZLEHKFVjpPf8f9UD0nh3mG6xvodJVY=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b125c35 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=MQD3KQrEEL3jYbjohHwA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyNSBTYWx0ZWRfX/hkPqXGlxHls
 rp7sY3yQyNQR1W02a5aJqu47iKAip45vaLydYZbXOEVUW4DaozQXSWW2PSSkAnXfcBiUYYrL/XN
 s4+4PQ1t/l2kkMa1idtP88iWsJ99alZNU4/DlGPxUWbpUAdn2Y+PGdFn7EE+6SM4aQQrNrGYC5V
 rfHpl+IYvDOzSr1gaSY9YfXTDXhXwwIE8Rfyxow441wGz533tm6ntRDKutWO5YPFM/RuMgSaZdX
 y4Pu1yYroTBNITYZycl4QETc+fG46gmOiXBCR/kZ8kPVDoWDHIzacHYnUiuPg2EF5z37+P8XzJq
 S1BfieUEJbS/mufflWP/h966OpjUiMUggcepGslZYK+A/M7DZJpPlCZEMPXmakgsfrxmjR46+Ug
 kwj/Nv2i80Su8gWtopVwzNK8aDxX2Te+tI0AMOkfMCkNYtQzlz79kjTDI+mIx18O2GhfLHuO7Yn
 dxGZx/7T12cJ1kmQM+A==
X-Proofpoint-GUID: a2LDajRt2sy1iZNFZh6u4HNuV60icDa9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040025

Add a QFPROM eFuse node to expose the Ethernet MAC addresses for
EMAC0 and EMAC1 as nvmem cells.

The MAC addresses are stored in OEM_CONFIG8/9 registers starting at
0x360d4320:
  bytes 0-4  shared by both EMACs
  byte  5    last octet of EMAC0 MAC address
  byte  6    last octet of EMAC1 MAC address

EMAC0 reads six consecutive bytes (0-5), requiring no byte selection.
EMAC1 shares bytes 0-4 but takes byte 6 as its last octet, skipping
byte 5. A byte-mask of 0x5F (0b01011111) is used to select bytes
0,1,2,3,4,6 and compact them into the six-byte output buffer.

Only 8 bytes are mapped to avoid overlapping with adjacent QFPROM
devices in the register space.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index fdbe290350dd..185db2e19c39 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2116,6 +2116,26 @@ llcc: system-cache-controller@21800000 {
 				    "llcc_broadcast_base",
 				    "llcc_broadcast_and_base";
 		};
+
+		efuse: efuse@360d4320 {
+			compatible = "qcom,nord-qfprom", "qcom,qfprom";
+			reg = <0x0 0x360d4320 0x0 0x8>;
+
+			nvmem-layout {
+				compatible = "qcom,efuse-eth-mac";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				eth0_mac: eth0-mac@0 {
+					reg = <0x0 0x6>;
+				};
+
+				eth1_mac: eth1-mac@0 {
+					reg = <0x0 0x7>;
+					byte-mask = <0x5f>;
+				};
+			};
+		};
 	};
 
 	arch_timer: timer {

-- 
2.34.1

