Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962558;
	b=EJOXY8QpSEoZ5/tayuGEBelXrkiNW5XJ96QcvG67FB5Eg5kn0TWN/gLVwvm7HMByt7Of
	 I2b9oyW/FU+2FVM9hPiGDeqrlohgBfvX228i9UUzf/EMUq51TkHH/GZ+fgMATJJT992iI
	 bbTFeuUaY7yTNHAjsX8+56YjO1zqnMJeR9qMpN7wP/GdifUAX4TNzQle/sRjeIvJ6jK0a
	 U+4YHvzm1LbsmO1+2jjCmV+XoKFkji01iYBvPeXmKU/juyj3naAO3aKo2u/2orhp2h8Hd
	 0hwDn4NH98Q+a/YeWviGewBoezpMOvT6H66evBGQCBQTDSZH2/kEBMuAoTv5mwDZQBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NbtVPWxgnTrPHLUT7t8t+EfSKTw50N96CZk1oBAN+ug=;
	b=YoMWPzHaIiHyrx45uhCwTk7iyg3cs2DYIvnoV97/B2wUYmqbMsX64g28epDsDTYKKyh+
	 3LJMTaU94VN0iGrsMDGyevsGSQZp3SrEsFo7ltQ3/FG5x9la17ZyBSqNR0WhAVdMLWQkO
	 wfjGYq99KwNq0kBHOwz/s8UWB+Cr/Z18HHR9hF5DNvnZwG0uJ3xvhGHxGfEb+4xr6mGgV
	 dRCdrsH0REA/M0XPhMCSW1iRUZyRFDf3w21yyIN07svIbOjbyAC/5sLYX/HEddE37e8YX
	 FejxRhqi21WM4LPtKiMxpkoQcVeAmLS5unx4eKzwp+Eqjcaa2xklHXk5QLqlV1yd8Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UiPLYmQO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BEeFwugT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52196606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52196606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UiPLYmQO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BEeFwugT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4cSU3034464
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:02:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=NbtVPWxgnTrPHLUT7t8t+E
	fSKTw50N96CZk1oBAN+ug=; b=UiPLYmQOfG276drpGBoDzPCCq39CHBPvFvJL/y
	QYR5yrEzB/VUfd1IZp9f8VF6S8YLamVkeG+G26G6456gfCL73M6WY7uf3miIysG9
	IzdvYujlmBZu0KZErbMAz0htnSbelNO30XdTk0bSD2EaZT2UtKI8i/83sMe/1/22
	kCFXPgIX1VwOKoNISJ3aZbBkqsEFOjW4QVB/dvYdbuA+Bln0WXe5C8qazCzQFCQu
	dte89VMG8Xdo9jAzhuDHtGffCtW3pVXO/B+JwvswsX8KuUDWGzMhcETvtfbi++cf
	HrbTpDbqpo4kMUYBxurzZvIAt+d3rHrNhMQFRn2vZqFajItw==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr309dfm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:02:37 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b8f15a023fso12619787b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:02:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797962556; x=1798567356; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NbtVPWxgnTrPHLUT7t8t+EfSKTw50N96CZk1oBAN+ug=;
        b=BEeFwugTIIrD+6FhGzJ0XFLWPtmgv/4Lt+eLISoFuPbOKcv4fUilJWHq577a94gyze
         DQ7i+ZclGRDKhM4+G4mNuqCyXo6YWa2o3YKOtf8uO5+so9ytCZJaeegUbVsh6+5N9Vxc
         x5mQVAjQYN5S62mSdYHpAI/ULaMFiVZtEGBmfMZ2oXZTIQTJQOpid1sXKWvsfmlRYd9W
         P+dP4jU301pSLqb2LyP8StaEAcnhf89zmKJUJtLmGjbHWrgI60TZDzc/svV/wHoUt1ND
         F8TSknDaWCMw7CjPdH2KDXkKB3HoA93XpBneUN2wOJa/3Itg9YP3TWYssvB44m1seV8w
         TrPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962556; x=1798567356;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NbtVPWxgnTrPHLUT7t8t+EfSKTw50N96CZk1oBAN+ug=;
        b=pejj8C5leQrW4JNACI9JoyN/t5nttcQRX4/3tWE0c5PlIfnRX6GD6sMROTQZdBPXfo
         VARo9dJ7MKqagWOICmCgmCJNEuz8h0glSGd26TBAAbZQoYR+sW6MndWfiIbSVFmFJTfE
         /s0jXX4bPuHBVA8ed11/nog1Hq/aiBHwjUdkgTWFUQxzMrPrTpGjlh3jMJqUTMT1lYN9
         ziIANkXzZTcFfbiWGCI8y41MOvm7RqfaiUMbUV26O2zyb89A0qXres3ciN5IelKxEdBI
         tfhqZPcOlj50Bteiz3EYWgkTONwW35Eja77P33IO9DXz0MOW3Z0NjvliZBGMbl7NAXro
         /FwA==
X-Gm-Message-State: AB4q+uHObg3S6IuoyJB74qhH9Yt1Vcb9XjZuIi3tCMsPx2lZKdCvi60R
	7UeJMfca3/g8Wge7G3VT7KWPRNDaVCit0gTGs8ilquy2EfQ3v8rDhQYN6MPH8ZEP+cJoIpxW67D
	QkHqRHogJs+4Dr+7bh8QckL5pKoShfHGsRjWWr8Pj5ynpWg8mXwdVcNqDFhzkvIh9cA+uNKK2Y+
	U=
X-Gm-Gg: AZFdTZdGYFyiUpoX8hy5VI3ihPADsUqtE5uIzX2/gIUCTIN0TcF5wRWu8RWmL6BUBtP
	C4q1bFd6C2iwH6m0Rjx0buuwSzFgHWxLWU8gwcRUMUu15MmlYZEJnkWHuUlvDM9Si3g/MywUx73
	q8JgZZAROmoDJRI3y0da3a1KIH8DiHrU+9vhjqzAZ69bzbfZsMHWcrwQAdFPZiuhemU8CzgTUrf
	T6/EomA4PfeVjNqAoV9QnFOxYgqJrDIbRZQbUOOCcbj7Z4ohuHxMhhsSin/01wc7LXKp7CveKyK
	qyXQ4jDBK8L1bwI9arFdpWpaK/412zCrEbEWQA5hVCnc94bw6ULzUo0+SzHUhZNNZ3B+2BbEDSy
	2uQlGaTQ3p1iJHiNZJeOSwyvMmq5++0VdbVliyrmzLp8P7neCjqPqR4/LnTDJlWnyPxRePOWe3A
	EPt4CXKqjhy0rnsxUDfGOZcxFuF8FCrDpM/rwQkqQuyqXxFANEU8SzdXU=
X-Received: by 2002:a05:690c:a20c:10b0:8b5:ef1a:93b9 with SMTP id 00721157ae682-8b9191e96b7mr8694687b3.18.1797962556196;
        Tue, 22 Dec 2026 10:02:36 -0800 (PST)
X-Received: by 2002:a05:690c:a20c:10b0:8b5:ef1a:93b9 with SMTP id 00721157ae682-8b9191e96b7mr8694227b3.18.1797962554926;
        Tue, 22 Dec 2026 10:02:34 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2efc9acsm50186657b3.38.2026.12.22.10.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:02:34 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 13:02:33 -0500
Subject: [PATCH] arm64: dts: qcom: eliza: fix apps SMMU interrupts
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
Message-Id: <20261222-eliza-smmu-irq-v1-1-6c1617480de7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADi7KmsC/1XMwQ6CMAzG8VchPdu4DSTRVzEeulGlRqasYgyEd
 3fTk8df0++/gHISVjhUCyR+ico9ZthNBaGneGGULhucca11ziHfZCbUYZhQ0oi26VpT700TaAd
 59Eh8lvc3eDz9rJO/cniWSvnwpIw+UQx9ORVu/6Owrh8RExxbmAAAAA==
X-Change-ID: 20261222-eliza-smmu-irq-14d603904ca5
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Tyler Baker <tyler.baker@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: f3H9Ca_U2MYnM_K_rIUEI3FQ9H18fbNG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfXxlLV7Nitshe8
 MUV08De8ZtARkElPHNuaOgzDOINE+1YBAXCu5BmaDv89k7a6qJ34eVMN8drtQ5tryiA7Z4FWWL1
 VyogI9wS+zPzZkadAKdo6HVl8HLEDOg=
X-Proofpoint-GUID: f3H9Ca_U2MYnM_K_rIUEI3FQ9H18fbNG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfX5M82DchPL5Dv
 e5DCCyILfY/WBBkYOLvHnXFufKWizqiyHA0fgqdxAALXO4aCWGB/kqEQE24jK0hPE7f/FlSpiT2
 0T2R/rkXQqyk0r6//bRDc8TI7xDKz+JkHMPo2AQFF9Wgt/Y3HPGGF+TBX5ucoxtU3Jm72Gb8atx
 Z7/THWWvrEzkT3Lg7qZWZ4QX5MAqANPhaOzCAw+sCer93SwhsjsC/uBZFDSR+s5LVDcN7UWDZTU
 KglULg9TvcXnroZHkVBxqE3SketAPZakd4mXtTu+LXonjQseDF7G1i8OtzwmbK4H4SGBNWyBCaE
 EaAR4WO9idPqR2jYuKKTeKdCbD0SMY+71hf7Gy9HF7bsXNrclTkGUjejqhvMKT9e18ijV+RJYeH
 QD0w87NC0xaCpi4zhmCewmGNbQiFCI+fMa67QEe5RdJWmb8jl4o+ecV9u4iqZHXUV1jFdvOE8wh
 7amohAtWg/2/RFQL36Q==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2abb3d cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=6jbKIeu7AAAA:8 a=EUspDBNiAAAA:8 a=BvXGIa1VeCpza1IC4oMA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220055

Context banks 84 and 88 to 95 list the interrupt one above the one they
raise, so a fault in any of them is never reported. Linux hands out the
banks from the bottom and rarely gets that far, which hid it.

Use the right ones, the same as on SM8550 and SM8650.

Fixes: af20af39fc09 ("arm64: dts: qcom: Introduce Eliza Soc base dtsi")
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
Tested on the Eliza EVK, next-20261221, by raising a fault on each idle
context bank:

Before, 95 right and 9 wrong:
https://lava.infra.foundries.io/scheduler/job/740245#L3626
After, 104 right:
https://lava.infra.foundries.io/scheduler/job/740245#L5633

This patch was prepared with help from an AI coding assistant (Claude).
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 9d0eacadee3fe..30a98de94b360 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -4254,10 +4254,11 @@
 				     <GIC_SPI 419 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 412 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 421 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 707 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 706 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 423 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 424 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 425 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 689 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 690 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 691 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 692 IRQ_TYPE_LEVEL_HIGH>,
@@ -4265,7 +4266,6 @@
 				     <GIC_SPI 694 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 695 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 696 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 697 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 410 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 488 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 489 IRQ_TYPE_LEVEL_HIGH>,

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-eliza-smmu-irq-14d603904ca5

Best regards,
--  
Tyler Baker <tyler.baker@oss.qualcomm.com>

