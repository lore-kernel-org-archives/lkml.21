Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984748;
	b=myl1CkMX0u2Novg0DFtOw9eMp9bFdndyOhLNUOz9pJZOWd5YJTeLJLYW/06L+G9+YZUd
	 KsDTUPLk9Z0kbrlW+9SnvcQ5j4B+suK5QdBoNYCf/E7scJKGIBXQjVE331XAH1rsYTqDy
	 ghQXu787jUaGIY5Vfi9Yu64dUCvCjS14bCJk7cS39apvLdRcmLrNBsbWdXje+02iicp/y
	 4hY429YV332hRFOS3gdCCKJagtsYYFwMjlPzl13E/Mj70iqJDdsa+CwPtHWxqf4AnbX9H
	 Nyea9o/Cx4TrVWI7IS9eseH09LxmS52ShArlXzS7Y9jyqC05dMJzX3To1D8uB2M0+aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hIBTL6fZHAzvmxwH6LoXQEXQxWRb3mCfkbGAXRcV/Qg=;
	b=K6QxFHuKFyNY47PucMUsXvOCRPXZXkPKeFIIbf5nwv2rFDQKBbVcYCEIGRjTZXHR2Ryd
	 iJ0OR36Fj5cYDIzIHhs5BsW2g0O0C3u2DneE1Ga9XYGExj1YJ0VZpkTfZs3LhdTtWwEaO
	 XW6xjbgChx22qldNA28fJwKXDUMNF8wKmIsMjs2npKvVH9f5cH4hKQNHEydjKLS4K8oW/
	 m4XdS2+IBUhhpRpgLY150NgmXSqWB/dRHFAN6Sb0FDhHg/7/LTuU+4EEN4DgsPm/xgCWZ
	 KxSy5tubZc3+GlDk5yVi+GyS+OSnXELaT5SYNbj8Qcbpi/v818zaj+pkZguORIt7R3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZogqjho;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iAPKwxGi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A9A3606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A9A3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZogqjho;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iAPKwxGi
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pGt73882448
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:25:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=hIBTL6fZHAzvmxwH6LoXQE
	XQxWRb3mCfkbGAXRcV/Qg=; b=aZogqjhoZ0DwR2fYwSCNmVZiSaC69qml23sRrh
	pHxA3B+Tx59TwWZMsIf28HUFZVe2lZqX5AU9ftOPgrzti2CS3qpQM5yMID2epls3
	jRFojsD0Y44aAzfCAJiSbv6PBLuRbkar/SDi+q1o5Q5dpaN9miuOkkZ8eGog/jcM
	iWpxDMe+CZpFDXtAq1Yo5e32fRKgYo8doNWJPWdIAU5hak8HF80OBHWMIDc5qONW
	I8hgJIsMshlfWJGCc6TLFNzOm11L0vRI3JpY1yJh7uS6luj4tUyP8roMeZ3+Qj9Q
	30zYuk1vAp25zQ6jwMRgqMMD4XY6HAV7wPOPD5WsWUk7jHjA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv0w89-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:25:46 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923d08a0c21so885986d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984746; x=1797589546; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hIBTL6fZHAzvmxwH6LoXQEXQxWRb3mCfkbGAXRcV/Qg=;
        b=iAPKwxGiFWfzoNOqA8iYHmaiSjukVpm9oqsojjrofEB8kAbULMgKJ+9/wQ6m7z+zVb
         fkAmIVqF1of9kwEDxjkwGEjZ0IkARcAZqUfEqGJqPkeTTucVDrVA7tiuEqxpB3zblUx0
         N7S20HEHEep0O7U4qlXk/p6AVLXzFHur6L6Y5TS6/g+Yn+X3Qi6Sml0HjlbORyUhdMEi
         krN+KsQR2baaNuG1eYFgsEv+aMnwyZFDwkw4gqGRQyH1/WOP6QksXbDag0Ysfp2ugYkm
         W/MzXREvkgoNDkbDjwgZFDX4MRHWLN11ZgeRgt8/sYQVbc7XDKuMK2Xt2FCoU2Ldr34a
         X8Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984746; x=1797589546;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hIBTL6fZHAzvmxwH6LoXQEXQxWRb3mCfkbGAXRcV/Qg=;
        b=eKJMw0uTerqlt864XpX0cr+fSthrSkrvjcwl7ZR4OORoTSa04EjArlEFaQDMBHWtNl
         HORPXl2gx+umPkCGlje+eC6LC8RWd1L+Ao49zpEcNx9AqLDcV2Tyqw6weTjMRF2Vo30x
         LdAOHg/sOSX9IB1MehIKWbnY56/S/7NGC95p0txhDBv8C8chRO3qzNzFxRQpe/292c84
         WaJlvRbLcw5FJ0LkpJ3MirI14zb7gEV1Zudycv58441H22ApSNnhOvDvmjOM2+19uCZU
         lVBfwqgKDw5bmN5UHX+Hs4mQe0lIZDnH1mfTZO56z1TW7yCzhCSsA+HWfFwNtZ9Dg8Or
         /AMw==
X-Forwarded-Encrypted: i=1; AL+hErELBrUgnHR7QksT5LcbtGHoYXKVp+dqKipYhF9T7c7sZtt3bRX7SeZgd08gRfkZfOnBBSGwjWs2hndLyNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4x5qShwWAAx0Wc1eVuBK+4yVzJC/8vMkbZjzhkPqQI+B+0sK9
	5F9RFbhblTORvRSncBrDci/+F4CUvvlc0slJAEcjzdiW+b0sJvj72dxwV9ibA9sMi6Tmi8YQHg7
	YsPFvvAghnsSt4YJIl6zbI1j01TYLPHGnbHinA+WOYa/B4gBo3AYpuKribt2hhQk9RV8=
X-Gm-Gg: AZFdTZcr9IREnBYQtMHZPW4+JAoo34/j9iXdvSvK45MMFjxoa0V3cL4hxZjdSUe8zX5
	cLQxwPodiqf+TQKrM1OmD3jrJX8qC5LNg4HqknYZIRo0E88yH6nRsTUJr9r5GJ2HDu2jg+H0Tgg
	Jf9QHU9z1OL5hUAvR1l11G94Yv0S/18V7ridlp1hLyHKeuexCKyemCm4KH8cM2yKbMHbEznoKSq
	Or/Bia+WXj3M+Hf2eYMqvUacZ2upJnD+jepXG2quRMfxAYHioEybQxI6SsugU1kEHn5Ly8T6Trk
	rfqIj0udPTjKIgCvXos/h1nSH+Y+uKUHYPcWMWvfa9vk86QITlLWLq2ePgUkjgs6rH4VVIvXjSY
	NzBmsMPGhPBe/hj2Pad8iZ+rlZAbsZlne5DEZ11xEYl/vBZa3OUAlQy8RBgRC4Iou1IyjnEDzVk
	/NrU3Ex1U=
X-Received: by 2002:ad4:5de6:0:b0:921:d284:4340 with SMTP id 6a1803df08f44-923e52c60a8mr38283626d6.3.1796984745607;
        Fri, 11 Dec 2026 02:25:45 -0800 (PST)
X-Received: by 2002:ad4:5de6:0:b0:921:d284:4340 with SMTP id 6a1803df08f44-923e52c60a8mr38283146d6.3.1796984745095;
        Fri, 11 Dec 2026 02:25:45 -0800 (PST)
Received: from KDYBCIO.eu.qualcomm.com ([2a02:2a40:15fe:b200:21bf:2c0c:798d:29ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a242sm4641578f8f.25.2026.12.11.02.25.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:25:44 -0800 (PST)
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH 0/2] RPMH regulator support for PM6450
Date: Fri, 11 Dec 2026 11:25:39 +0100
Message-Id: <20261211-topic-pm6450-v1-0-ae42ffce37d0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKPPG2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3ZL8gsxk3YJcMxNTA13z5GTzVHPT5KQUwzQloJaCotS0zAqwcdG
 xtbUAwAKViF4AAAA=
X-Change-ID: 20261211-topic-pm6450-7cc7e75cbd1f
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: SignKirigami <prcups@krgm.moe>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796984743; l=614;
 i=konrad.dybcio@oss.qualcomm.com; s=20260604; h=from:subject:message-id;
 bh=Z32nCjS7TcDbqDqqhhumWZ9d35rNCrTd6IAgGgtvHKs=;
 b=Q5a0AiIrOaiT//JTaiTs5VqDsWR6kqfmwwxCH4tZEIIeFt4FsWyNNnnhyjIe/Wo0WxqDWz4b8
 DjGF/dNsIKuCRM2rwOs5RTQ57ZndtosdTq9ZExqI9CMgkDHmBze8Fxu
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=SGRRMmlLTuP/lGKdQ0f4KPvxn8VVsXtXaTpdGc8i82c=
X-Proofpoint-GUID: _kdzPOE6OyoVf00CZuiv-IG0yinsjBC3
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1bcfaa cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=8XeYG28C-4iSAZ2U9e4A:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfXzrLaaNbp8bgj
 8NsSSukeRac07rR4HAXD8PeJd1Y0Zqv67I8StMZnikkjT5Hs4ZenvAiJ4DcOhH+f9o2nCMB3sGF
 bgAWDjHNMEzWbsSjnMNeU86Rt7eWfCEIyUH9ig4/nFqk8OwHO5DpJJxdV5mKg2QSB27HM00J2lD
 p9/qLj9CmmGLU9zhsWFVlycOh6mkQ9KAv/U11sFI7RNjv1wMBPeaR/qwrc2nTv3Hir02sbwQ+Vm
 BffdLOaiCwhDjx4PRiaoOL/StSDQhiR/xOh98yOr264uP4YUrX+jKIn1pUePcEmQjgj1hIAM2Dn
 p0H5bgLy2OTZPNdBbxtE7Qtrn2y+Y9Ym34iKU5e2BILCMzKxCxuTtg/YMfBquD+85BpJXHm0t3E
 vSO3/HATHIXjHkoAv5TL/WhhQGqP7MGS8y8JmVpu8hmsgF0buH1X0aOVfVI30IAe688fGeaBWLu
 skX0Fg8MpS6PwbVDX0Q==
X-Proofpoint-ORIG-GUID: _kdzPOE6OyoVf00CZuiv-IG0yinsjBC3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX87um53Ot83My
 kaqu1GMiMMfZaTMDMBUKkr2zhI6g0c4ZjC0My1WJEsMaS6oglTP1rKcWhIoOoUSW4KHXmTatPt5
 P2SlfL9MB6098enO64cR6XZCBg570Vg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110041

Compile-tested only, validated against the datasheets.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Konrad Dybcio (2):
      regulator: dt-bindings: qcom,rpmh: Add PM6450
      regulator: qcom-rpmh: Add PM6450 support

 .../bindings/regulator/qcom,rpmh-regulator.yaml    | 25 ++++++++++++
 drivers/regulator/qcom-rpmh-regulator.c            | 45 ++++++++++++++++++++++
 2 files changed, 70 insertions(+)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-topic-pm6450-7cc7e75cbd1f

Best regards,
-- 
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

