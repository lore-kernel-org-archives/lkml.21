Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214133;
	b=xwbZhqd1PBJISCCZBRe4vpyyQHISYhPpBFPQiCLzdeYejG49VKkC+fIsMfFuqdIP0FGi
	 BYivhQ9k6pReCAGgSE2dBaLG5Pen5QRaabcuwC0J/R9kryuBECz7WM34RAecE5/HQNtRH
	 GwnmDAgXuX+Z/yGMhc/KQg1EYoxz1RgQl0Aaoecf5GdseIJAmVk3O+CQfhvBi7pZtn2N/
	 W3jMYlrlFkYrJVzFnJ9mptPRaLGD/zJxJ6kR+pw3cbjE4tAU+mTCrpmg4CXF6euCyEe9Z
	 EmAS/Hj3s2B/smbknlUi5hOlZh4myyNazcTCa4WGk6h9JL+ddn5grzWt53ZMjcO41iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f7+P6j0haNK2e91fzlUh1cTIAt4CqPV+7lH/ShZmLZ8=;
	b=sSHt+SMaO9gHNqoR9LWvzCL0V/PPsxDgGXZZznas+WTQWo5iPSrS49ohxsemo23g/6KP
	 ydLnY1lhlNCkI1lf9ZC9ZLLHSwe3mGT8oacQhHPN3UjE4Fyki2CCMzOZ3cBnajsiGqRCj
	 3G82F4ytsmFcumUDY6HUlmnyTWPQ81NJpHDum+Lhna7QoIlsGxLpqhlGLSjINMUVamXcz
	 FESdpDWoUEXbBGdn77u2aOKF8xzki0NAdy75e/wriU3BWrlQeg+NSON2Q6CSasGjSPecj
	 rsgOmPOPRr0TYAgqzwzy16dvtp3AxiTbx3XjJ6xcw9dEDo31x//3c7oJHecqY3XLCow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3JLyCAS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QIpyvyKu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ADD7606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ADD7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3JLyCAS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QIpyvyKu
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5Inh4159922
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 12:22:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=f7+P6j0haNK2e91fzlUh1cTIAt4CqPV+7lH
	/ShZmLZ8=; b=i3JLyCAS18+Pn0s+y0Cf9ZU4kga8E1+64rzPK9T07llKTWzp8Vw
	OiR29lHVo86+jajT9QQSbvyFcb/qjN4wZo5T+aE/hljESIokrBRCKgWp/DlrVAxQ
	clFgd6nKfm5ErR0e0zIPhadwPU7wrVNuINPcZvUlpTg08/U4xiq1tjXtE5WQxh6+
	x9HRg3j+tN8FC8rPX8PQZAa+LqIw1JvbiGevTTvrmtA9BrXr5QMQIDjLt1WOqd1G
	RknoYCeQOzvXuGVlkqRslAukM52fZRcojiet6BEAPwzWNXv6SqGYaLt670MbOKy0
	p6g4cGqiAqjwworsgMxmAczn9b7ZOCIGzdQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a08t5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:22:11 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f040056fd0so72364215ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796214130; x=1796818930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f7+P6j0haNK2e91fzlUh1cTIAt4CqPV+7lH/ShZmLZ8=;
        b=QIpyvyKueCI0GwEvjL2KW4hTotD09YPkwdD3Nt1dgRCLFWKRxs5vAuGYB4LHehYQh5
         4m9zHUyKJLcG/pkHGbZzWzV43T7ZFdAHHSlcKXcT55CdeYaWMMtc7MVZGYJqXKbnxb3f
         WWAYyOy3SZjzDGLUNBidgp7EmS4SSBmnhaCS9TyCRKMCCdko2Yqn8cjxgccVtmjO6j0Z
         oaMb/81ECnmGbOfZzF2KUe/2VdWgKEY7Lv6d0poSA0oY+VDQzDFJJaviLw04PTuCAKNd
         eMABqyVfYZDQtE0BFgzjJNECmajY4xvMN4WoKohdazgJrT795WlzZhmbLwHuhCKrpCLs
         isDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214130; x=1796818930;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f7+P6j0haNK2e91fzlUh1cTIAt4CqPV+7lH/ShZmLZ8=;
        b=RQAckw0nUCzyewxXXvDykWYBzvDpSX9zB3m0tc8dP5QdCcP0krlG+9GMUJDNnnHaEQ
         1DW1e78qOZJgf8NgUZNC0/Gb1Lo9wArxtmD0QydE1IBzn9ziQO59uw5s+ClMIt+9gl9w
         XRajyK1j4qAxjbQgr/DU1CLzwaCdSPDewrX2HRnGlO31I85gh7X+s2HWq6tiZHZ9ghef
         MnExAIq0iDoUHyazQzZo4aqiLUBxN4sHFWotD4Dj714n0kJ1LMFB8br1ICojcm5Swar2
         AV8/ARwhEVdxrGd5KaPHtzMKTD3ENklG1/IPvCz+CehO9phTK3DYppZcB4HVoUxm6OIW
         H5qw==
X-Forwarded-Encrypted: i=1; AL+hErGIWh8+VMZYVM7ABzwLvynQWW46AeQ24WN1AAejr6325z5DiJyqnX21WF7FlykNBS1BdVAAKtvq19HFEBQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8neZM73iqG7rS3ZDH/nY6h3jX3wm6t4VYKLaG7TT1gyAj7n7Kq
	jVnJYRB2r2YnclRBGRPRHkw3WG7rPyiRYaEjU1ojL4/Cqrxx5rVPSAJs7ltvKjh95sxL5k6knMC
	wUKQcaPNKzOWF/Bg4D6EjaKsJEsgMjdVlrE6Jl0oy/f7DZqyzTcH85tUiN5iKOHEshpQ=
X-Gm-Gg: AZFdTZfinetb2YgjlDESNk2SQ1/accmPcpOAZSeFVlwbAQIN+xWFC+iirygad5EXBZw
	vTHFS08YdRtIptPJFnjOxKmZ3VCfQskIT7p6ZYtmxL0YvVHgx2NcisgPOVLo6ujTDIwO9BhBvjN
	3fRxtApwgPhl2VO90VZpiafwKFWazbal2SDrG8ONw0IjKbzUL1ySxr/WqOPPgP/eUgYbELd5MpW
	Uz5UTqYQGXwWIfgQyI60sTAeQWC1A7xFGyJnXYjXY854h3jTYzEqrvvlY13NXBRx9DoJX7vh7ue
	KkgeRY/P2PP0Q6tmO7TBDP6eGYEaBubM5Qk3fJEIfWLWUh475qmTTGiL30p1LYq2H5N1xrXSQ+O
	lOQMn7TUfbHwN0an1s9uJcM4TIcFnGNuBngPJpAns24fggK1Maz/r8IFoq1iadB81XQAUnnAQHP
	B5B30jzQ3HK5xqDvJSkGy/aDbKgcDfuEUDNmlYnroq5GS4wP0ZgfOpUfhQ
X-Received: by 2002:a17:90b:2f8f:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b41c938926mr26725931a91.25.1796214130479;
        Wed, 02 Dec 2026 04:22:10 -0800 (PST)
X-Received: by 2002:a17:90b:2f8f:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b41c938926mr26725918a91.25.1796214130045;
        Wed, 02 Dec 2026 04:22:10 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b52dsm67248260a91.5.2026.12.02.04.22.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:22:09 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: interrupt-controller: qcom,pdc: Document Seca PDC
Date: Wed,  2 Dec 2026 17:52:04 +0530
Message-ID: <c0abcd9333f66bc8a61126bf450f808e69354fb3.1796214124.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: vlv6rcrFFZUObGH8fdH0CrMlo2yvML93
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b100d73 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfXz1IrNK2FlvLD
 GRgTyzsutgpv+vE/iy4XmREecZgv6D8ZbxkXrvymaNXl+/wKVybMXfgiiIBuwZLFm8a6gpZFjh3
 hpy6rFxDl/6z16dIQdCXAVmIUJxmeXd3iwD6UNKfG4tD2kxaKkl9VYTPf+ppqteWhdAxUsYIzju
 wBBYMG+V+p2iGAyqICCJbFqgv7I38xmZ40Bh9rKc1Xtqxu9VMvelD7NGDQ82JHVrgIcmedzSmrq
 3eCa+WWM1qZkWvx4uUglvIV5KrdBp8Zj2z7Sf4jgppFsGofz6HIoNG2anJ0QG6Kl4mSrvFkGXLV
 QPFZNvVA95G+AAQtlguZ6ZZC0WKSEqrYZsbQxpOQhMzs9wxGIhkdqGG2Q4c/vgSjQnzyMzFNlZ9
 eeSlc8Wwt/B1V4SFKKSVMAVTV88l5tHcespCS0dNAxoD6EReCMzqUSc9Z2w5XOf4eJka22cbLSb
 OqCx4KY3Qe3QZCDD09g==
X-Proofpoint-GUID: vlv6rcrFFZUObGH8fdH0CrMlo2yvML93
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfXxmYuSu0Njba9
 k2OUoIhIw03a+hQk7Q6016ez8+qnf5Zdx+0qEKmrduCRs8npmol35/ZuyOtBOwC36WtRHZl5BWF
 CcqpFyD+/Gp0r0fwmA5aYctA7FVLG1g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020049

Add qcom,seca-pdc compatible string for the Power Domain Controller
in Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- Use the qcom,pdc subject prefix

v1: https://lore.kernel.org/r/69d22406d920bb2ca437604092b22648fc14384e.1795517650.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../devicetree/bindings/interrupt-controller/qcom,pdc.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..e6ff08a4e979 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -49,6 +49,7 @@ properties:
           - qcom,sdx55-pdc
           - qcom,sdx65-pdc
           - qcom,sdx75-pdc
+          - qcom,seca-pdc
           - qcom,sm4450-pdc
           - qcom,sm6350-pdc
           - qcom,sm7250-pdc

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

