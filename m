Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218523;
	b=dyvdFAcjVMDMg9bB3jeaKgTdDNwrHvtl+76O27ywyD5KWiKjB0IwGcZZNh4GwP8ZVpPE
	 vXjIiSOiXW3WGqKmEoixjA1ng7rLBNpipp371RqCNdE255ZrClwk6n2WlRHgW+bvVtMm9
	 KQTdpJE/WywbSn0Stx4lOu3kFQIDaInyvMg21aWE6btTwiBu6w88aUMkDpnLzcKDIMqOp
	 NtTtoyNvjg+iAqdBaZ+IncXRk98xLq1nMA4XfhvCfiGDvjF+LDFXF1+lgLjacuLNAenVn
	 IGrNIioWbFbuem3lNfqqsANo1DItoKEYJGHEgBvcih7olMdY+W2dK1v9pEgvkySauhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218523;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6jcCTAx7v5CN/gpJIn5PXY6sGK0FVCL8juhu2mjHNJo=;
	b=h4FTPM6Viss8D8B61axUDrrKlRaI8c/b6MxVnkIYPgRMmdogUsRZvqn6h6UeS/d1n00Y
	 W+BeW1UKEstuakM+OWm02eRoOgapLGf6D5R5xiGcfxr0dqGwpfigoEFh9AwpH0luzBJ++
	 1zu+jXI4Q81ei6kUm0VJzd1emXtQRbSE9afi3Oj4EWTdkAoKWWDElkU1evg4o8WhqNZVh
	 vLPLCLCoEZDrZpH4avj4iJf36xvjYslyr03mnEiSZehUYYbKhYhmYFQbJLAl0kNPAPdso
	 m4IF6CXs0vgzuqcMDTtTG/JPdNwSt2WkcUh8eTHZ0H07Ws3lNlKRZGCndluNrbq9uyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9Z15W2g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="F/2hA3DA";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E715606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E715606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9Z15W2g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F/2hA3DA
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BtlBg672446
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 13:35:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=6jcCTAx7v5CN/gpJIn5PXY6sGK0FVCL8juh
	u2mjHNJo=; b=d9Z15W2gr8ojR1nzXZP97ml7L5Ufw7igWlYG8mYCGBqa5K9GRCZ
	ks9L6zyFxctFoZqm7zI2jYq881dfqDBBPZY8V4xGOReQjCrjAUZYf0L9KWMkoWSl
	VaQ3bDo7hwF2IHD7ZndNFzrxHPoalw8TXd/zHwhMPWXP7xhE6JrImHJCD4Z+PY+E
	1zzlZ26UWo3kD4uic9yYYNvXNeLKL9c1oIKIgm1ePAnjNhkdTBleSAnR6NyOevAH
	ZIiMGRmNsTHewHKnlC5q1VT4Z9864kB4dCmNgZeyE0f80nHuHiksNpOjzYrPRPR0
	JeBctXvShSXcRma/MoVFL27gb5HuCGlKMHw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm3rwu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:35:22 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94967c6d4f4so1498600785a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796218521; x=1796823321; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6jcCTAx7v5CN/gpJIn5PXY6sGK0FVCL8juhu2mjHNJo=;
        b=F/2hA3DAtTcLw6jwoyE8HrcRuUsUenYBoUTGYaMfAne5V5WHKrS77+0vpZ8gWKIdtj
         KyepgjasKN1gnnypdhcuZLq/UnlWo5lxkg3pEUaPfbmw19dJNRD09mwMYDcCl1YmFZvb
         BE8gfDbni3Lb/C+E9cFjpNWcgOb8iuqBu21Lmr0fHROMh4qbhuSklO6bcg5xg+zdaHtM
         HtNgSyVv6HLrijoelIANLnIx3qWktxTnr26laXoZY1QQ1FiKZAdmP4jNtMOa2jDEfdtW
         PGTEJzI+6ByIRUstApgZa51gJ6mQtwpmFk2dYlro3Hr9a763uVLb5JJjMEUDRb8GKAYP
         ding==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796218521; x=1796823321;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6jcCTAx7v5CN/gpJIn5PXY6sGK0FVCL8juhu2mjHNJo=;
        b=VoI1mRYvlLBQXDDkaMxrvhedhN2NftW0ZaakJPT7h7tIzwCcsYTUnNPzjoHngTl7Qi
         Ga/4OSixwE8koSx/JlK2fRIfI1kR+U3ySEGWCObPSkODBNDSAR7cdmhjMqj8TmuHhCvh
         gGRSZ0LgTe1dIvl6cIVHljShFt5odRIDFswoTNbsTyPFQXyN5zIOytw+5Uelmqd/Y+bh
         U+WUB6VkNv7WHfowzm08zkcLzKixVweD/cGshzTBrL4Wz/C58dI1UYLslakeVQd0+uxD
         mHclAGuXXvg08xKCs/utFQNVsHcXRuPq0TOR3OXhfFcZaMbo6Xy/qplA/pDNZE+GakYn
         vtEw==
X-Forwarded-Encrypted: i=1; AL+hErHgzyky/q4sdT5w7BcGTKWhKhu4IkUBduS/+mSubic1g6ngHCtBd+1aVdLMlx9zqEwMkqpdqkmeRrY7zjo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8qQynlA1ZKMb5dhFY/V8Qg1Bu3zus4CglLli2bVVyJ+QcSZ86
	ePXqiW6O8wvnowBnWVXvWdKxXg3jn01YJvQb7sim6vzCC0shYTB1/whTw8I1k+F5wYr0rPnKc4C
	KdRpkMNofUGHFIoeS2XuVu2GRwx+aAVXFnftBBLWwW0AQVSI9USDhJhvDtyWEFEimTlY=
X-Gm-Gg: AZFdTZebaZO0QL5sIwM9KTot1KJwVthk6SqfUqQUfKb9eKrYWEwgenK1/wekH7gDSyE
	klpQmWx+NsACUMxPm80AVHvESpVolD/cmopWvySv8q53JMMs5iFu/kNXPr2VRz1Cn9EvDAUZiZO
	5IbhAvk19yTDP0OP0svYDncUQ6oKITC2SG9PAGFBH22xTgw7MMIyfjUpv4jbT70CCf6lN6V+Xmy
	FuHsFUVapJCp5y5huOAKRekeqZ7l9uygfHH26RKKYbRoTVBZYS/kYuhRrcGdRtdWJVibAbEFRck
	tJVYwQw+Q4wVZ3ww4KiaxxJCx9vL7ET+qqWTNOkVa6+LcdSZAAE1smkkYgpdpKlO+GkUx0bqK7I
	L418oZMZr/kyXrLQeMtbv0EbXWbfIVRX15i03ELSlH47auxnmXpYAw4r57cKXbi59q1zOTGo2Er
	yufN5jSXqsg94pwhL4fGbjC+3ND3lh6JORD80Y4dHzPAY47R9bLSw9Lfc=
X-Received: by 2002:a05:620a:6482:b0:949:35ae:6458 with SMTP id af79cd13be357-949bab0c169mr7838548285a.43.1796218521299;
        Wed, 02 Dec 2026 05:35:21 -0800 (PST)
X-Received: by 2002:a05:620a:6482:b0:949:35ae:6458 with SMTP id af79cd13be357-949bab0c169mr7838542685a.43.1796218520790;
        Wed, 02 Dec 2026 05:35:20 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a55f9f41csm438047085a.1.2026.12.02.05.35.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:35:20 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: serial: Add compatible for Qualcomm Seca SoC
Date: Wed,  2 Dec 2026 19:05:13 +0530
Message-ID: <d41a6a0104cc10d450c23ab5790c009b940044fb.1796218513.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX8Wf7vVwmtBU0
 +yQlN+v+vWSQ+svJ5iUZemagL2jxaa4EHjELkOZryRJzwWgo3gKg2xGqgIUf2B3KLCU2LszrYjC
 jFsF/WniJvOEnF2W86NjsVGC/kUoM98=
X-Proofpoint-ORIG-GUID: hF-KvZgoBnLFjgLbClxpQUD7SzsIzYWg
X-Proofpoint-GUID: hF-KvZgoBnLFjgLbClxpQUD7SzsIzYWg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MyBTYWx0ZWRfX4JD+jAKpmZVF
 h8vav4O55rDwBfdjQHN3h2ILuChsE46qu0sj/O4ErccCPLag4WBT3hG9OpcvuwjqhsgSG/u2235
 acllduO+/xYDZlh6OJhJ88ygviqR16cYpPZNuMOWW1OhiEhAtTWhX/0DNkcr2D65tFbGNam9ans
 Ckd07Ay2gC1NawqkwsYUjXJlIrl40U58zQSUZw9WJr/VdGGPmY4nZE5KiMcv06SS6mD4K+uiUap
 TDrp0lNV7iSmx282K7EJgbmLzgxI1CdSll5c2RypBvXWB3Z9Z3e45u9MZ4/1V8Vn2bCzXdrzThl
 fAKEtjhZv82FdfBQ8mrA5n/FKOU4T+8D35RgAKfoNc7bXLQQWfdCHDb9KPkyTLL3Wb5hzJJkP8r
 WvJlCmEozcYGL7iq/kUGxWkURFk9O/+kbkDPlfe/5Qxn8N41kWCngCArI6GnXSxsEHxcy046jFH
 sm7GqhG5TClR5zQM43Q==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b101e9a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KiTKUbYwaCXuUAD60eIA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020053

Document QUP GENI UART controller on Qualcomm Seca SoC which is
compatible with the SA8255P controller.

On the Seca automotive (SecaAU) variant this controller is managed by
firmware over SCMI, so it uses the qcom,secaau- prefix. Blocks managed
by Linux on Seca use the qcom,seca- prefix.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using these compatibles will be posted
separately, once the bindings are in place.

Changes in v2:
- Fold the new compatibles into enums with the SA8797P entries
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v1: https://lore.kernel.org/r/9ec98ffd6cec85ad77738128329ec77777a1f69d.1795517676.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../bindings/serial/qcom,sa8255p-geni-uart.yaml           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
index 8496f822dfa5..89fcddbd6adf 100644
--- a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
@@ -19,10 +19,14 @@ properties:
           - qcom,sa8255p-geni-uart
           - qcom,sa8255p-geni-debug-uart
       - items:
-          - const: qcom,sa8797p-geni-uart
+          - enum:
+              - qcom,sa8797p-geni-uart
+              - qcom,secaau-geni-uart
           - const: qcom,sa8255p-geni-uart
       - items:
-          - const: qcom,sa8797p-geni-debug-uart
+          - enum:
+              - qcom,sa8797p-geni-debug-uart
+              - qcom,secaau-geni-debug-uart
           - const: qcom,sa8255p-geni-debug-uart
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

