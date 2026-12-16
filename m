Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427866;
	b=m5/ZOhNvjkZ4z2Ri3cEX/fbz4fiFURV3T5WeXg3/0HDUVhAQpctxERwTB1myoIQeJy5M
	 N7AiVG644L+plBD3td9sTXSmF2SHqnsF2jteVtscByTFtS8mt2XghlZI5ayog3nyExMKP
	 /uAokaun8UKuQP6q64AZuoydseE4PJFeGi9DMqHu9nrHkjk9KT2uJ416LXd+bUEGA1VQK
	 eL4JLmhxloC4325DHoTluVO2Hhy3ZuyB2WMaF5gpb7OpLtQoHwQ4SdMdWomNJfPtY/Sqo
	 F8XKQt+HLl69yxp39AOuwPXbh71qVlBOvNBBWH2wTIWAN3OepOBm7H5ikFItVg+h41A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q3C0PlagcQk1BlH2IhruBFEGkJBDPyVoAR0gHKxWBCw=;
	b=xIopDwc1C6AIHFDyy6a3scTi4EFczQIcLgxAKs6bjcH8e+Iiyzlzv5dmGN0+HcKor+wC
	 DtGvpDgnVh8IkYLlZezV9E+hKsKcGcVHvCkwyhXKwH0L+HmFj8cvN1wBZcxePjEL0OXez
	 ClOUJx9ZaVoZ4V//8C/YIhjhdnCPyddoiXa/ixnPnadf1IFHkw4clf7XC9xdYILgWkwD4
	 yWcWohs6vjoVVftQQTaoHRh1YA/raT0DxQYybs57+M+6S2REoc6A0Pzzv6l8rTbSEK9Nx
	 JGtNoMmVVqngxD4f1UwGWKxqAjem+/RLU5JM3Vyazp7M22eLkevrekCkr5h5eS22pPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejuEhSip;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TTLPVbRN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F1B606A6A6
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F1B606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejuEhSip;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TTLPVbRN
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbHcf258828
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:31:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Q3C0PlagcQk1BlH2IhruBF
	EGkJBDPyVoAR0gHKxWBCw=; b=ejuEhSipnjemZmqW0FLThgHi1zuLz182BegP+w
	3YdAcfq2dcbtAfiBskRVReM1CzSL/ki9tQTM0+1j8Afy+w0WIqXrx96TRvaRgssD
	HYUHJxYud3+6lUMHiMJ+V3955amGynk9MkkC7IdNigZRSKkJ6IFyQpXDBYmHYRom
	LHpijauvmDAVzZPePR1DcaATFRbHC46pxgbgiyyflceV94DgH0RdUnqwQMTlQGCR
	zLkExrGjeRxn/3h/zeHEWYqM6sA0mbFyKYQvbbZnkpK1myy1Jua4rnaixDHGZIJt
	3iO83Zbz4q5uhMzBKJfCZo6pvfWCzZd/dwhBtzZG4L+Xd3NA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gxs6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:31:00 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so1913283a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:31:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797427859; x=1798032659; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q3C0PlagcQk1BlH2IhruBFEGkJBDPyVoAR0gHKxWBCw=;
        b=TTLPVbRNwEttWoyTiVx5DJ2M/IlTKqChn+l1nj85w69PKroBiSMKGFI+SeubeMAOWh
         Q72PJHImf1P0MeTGTXuEal+HjttVV98YmmShMPo4qRb6QrtRLAhddxtyVITxB/cCT69L
         /JbGevubJHxCeNcW9L5Yz/tGtsLBU0v+2eOzj/BJrVNwyZseh5oDZIbW9M7KLRycOwNC
         dzdQDWgS870E2B8ey6oDGRL5QySF/vRfKLJL8y4riA6NHD0kcAgdRyyfFdC6719Vlu1A
         4cloHJ83cDB23juWQcldEp6CCsJIDNFZkXMROgMaDev9+Vrq8/OxF4L6Wh8MYdBj8kIC
         6jiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427859; x=1798032659;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q3C0PlagcQk1BlH2IhruBFEGkJBDPyVoAR0gHKxWBCw=;
        b=bBhHtauof4BMMiqBaSMi8PAKclLTKmzAkvE6W+CgzXu3BVO10AqbSWegbu2NXtj14D
         lnlI6feWIC46uuY+Bv3rvB5d/rC8AEUBIwwgFinyp5yEkNA+xSHWVg3Ka/4YVNtxmz3h
         trXY9P5t+lIb+u0jH0F+MmDs7DQ7Jl69OVwj+siIiZA58TIh+CitakO+yv8MHAwcVDII
         T/atD/mTQl3YeKEi39mczm0NBaD5w60pZ55cs9l0Dg2sDfLjBcBDsEKqVw3FML4b3oO5
         dDcR9fimRQibYA3uk6zLX00zxjNCTeNAM0zSDJicpWxjtBYF97a2y4Blt1VuL/NodhpZ
         D2+g==
X-Forwarded-Encrypted: i=1; AL+hErGtFVNxq98WYdeMWRjFC0ApOrBpUs1bdfJmSh7xU3j/SBcUemfFKazjclCgEyB40VWwGH0w7OLHTm7sOV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlAwielJETBq7XMZfjRnwxzEPrCwAIHj/KmDGOh3wX7wCo37Ul
	z9CMwwyjbjI16wJbe2fIrTdhG+ESVtZ2bJGrBcXlU8EmhDlhxTU/pWVt/newv7DuKsPdFVnNoo9
	q3dA0w+3qFpN7E3D4FmTUcQp88Fta4cTFQCaaPtFAMbBHg0kqpyaIppwJMKuH3XMmzcU=
X-Gm-Gg: AZFdTZdtUXg56WxbmzjitqzRbxyfLoP1oUxZ8ad1QHzh/D5VYpHU/JxEUi7dE1yTrdg
	ppLxK1niWj92XnwEbIbXQBZrN7Wyu3TQ8hblrZkbzpZ3JK6h5s7d8EZziWbxk04DOP4XQJPO57L
	Xf94uHRdjOVLUU8eNJny9tAhNBuzSBZUzOQ3tKq8R/Nt4BHbaWUUcdBDCEwdDCIrg73fQXxxtDZ
	ouF2V3p5/SKbCKphnYI04SGKRmbJgOI9jfnWswud9q+bziiH32ynt7B+3kZae0kerIkgXnT+qSK
	mNEm2+0iswLr0nzcX5J89dyN2v/FokyJybwxf8RHK5OJUzGc9qUTnKKPGYyx7CeSZIyI/bLGb/9
	3IzF0BJSuVJm5JPwn7Bnh9BQSeiW9YRnnFb3+mWmoMDqY3TP2wZKeMGI41cNO9SGLrZx8fMrCWo
	0pMsM9g7VSAJfMfMn+ug8=
X-Received: by 2002:a17:90b:3841:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b94ca22df1mr1774390a91.67.1797427859093;
        Wed, 16 Dec 2026 05:30:59 -0800 (PST)
X-Received: by 2002:a17:90b:3841:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b94ca22df1mr1774335a91.67.1797427858419;
        Wed, 16 Dec 2026 05:30:58 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970567fsm5126638b3a.12.2026.12.16.05.30.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:30:58 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Subject: [PATCH v7 0/3] Add Qualcomm SPEL powercap driver
Date: Wed, 16 Dec 2026 19:00:43 +0530
Message-Id: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAISSImsC/4XS32rDIBQG8FcpXi/Ff0eTXe09xghGT1ahaRJNZ
 KPk3WezsfZiyW6ETzg/5fBdScTgMZLnw5UETD76/pKDfjoQezKXdyy8y5lwyhXjVBWj7bs6Dni
 uXfAJQz0PcQpousKAlsw2KIWxJM8PAVv/sdqvbzmffJz68Lk+ldjtdlUpsGpHTayghQYByrFGt
 5V86WM8jrM555HumA9ywxO/g4rTPZBn0AhEVQptWdlugOIOasr3QJFBKaQD2lILDd0A5S/4zyK
 TzCBTpaq0Fgor2ADhAWRsD4QMUs6ldRI0wNYP1SMIe6DKYGMqp0rJG8ftH+DyXYGA45xbNf30Y
 Fm+AOKYpIdzAgAA
X-Change-ID: 20261206-qcom_spel_driver_upstream-a5741cbe43ac
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427853; l=6430;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=DademmpjRvC8Xm+wshOwySX/syJM29kd9yEGbb/hJps=;
 b=+FsfF9ovvn1bxIV+UVtigKQlaIzWJwZFflaOASD26wxhw73jZXaGB++nR6TekeR+u4TZu0hRV
 yP86iR6XdkdB51dLaLl1YhtYlUbfPe85TbsVUfnbbEnGIASKQPZsMuE
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-ORIG-GUID: GYcvZCPvEXaa4ZEw3ZYlkbx_JqSHV_4F
X-Proofpoint-GUID: GYcvZCPvEXaa4ZEw3ZYlkbx_JqSHV_4F
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b229294 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CNPjIqumcPf3v6C_RMAA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX5n5XlycRWzro
 T7yat/ICZDGaB/oBlG2QudrNrCg01bCYMb8sDTUgTFAg0UbfumpC0s6eA23AE59nSnBvfMcPRSD
 my+Qp3GXW0K2ORsfEzxs+jWgUa+aFxM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX7CxV3JYV0cNk
 BtdIm30OXoddczupeBffIt/0I693CJvsA1C63vGXNZVjmx/8b32F2TgsVdVzuL98FuoJvODiDHU
 92k3utBoeFsSlcGLS0dXQ2wEgIpc2ZwH66ivsLF+I59puHuzagK03csXjLmZp9t6/mcwcrdxBjv
 flQlkXkpJuyEzTJyJUGX24UF2mIUhITiTq5GK+dzTpjSwmoMvNb2Z9Qo77ymhEoKhDKIT/RBKVk
 uasLt8dcPp2vww1VPlIE+MP9OfXfwE56JFHTy5m1ihGwJHamQyIN6vujfAj8I2dtq/3Ew4nqE21
 UCXzwAbutXPU4XJfPu9bPYnppJadUJGgDVvE0JfLvcUzLJgBECElRhvzC6Ss1S3CAA+NgOfa+OD
 iuEm19XM95ZSMsQDUPtLm125wydX+oWla9eccB1zKg8+Yz9diELAPCStmJnM4RFSzXdhuIZuk8j
 1is9lk7QSa3i1LQqrZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053

This patch series introduces support for Qualcomm's SPEL (SoC Power
and Electrical Limits) hardware, which provides power monitoring and
limiting capabilities for various power domains in Qualcomm SoCs.

The SPEL hardware enables:
- Real-time energy consumption monitoring across multiple power domains
- Hardware-enforced power limits with configurable time windows
- Support for up to 4 power limits (PL1-PL4) per domain
- Hierarchical power domain organization (SYS -> SOC -> subsystems)

The driver integrates with the Linux powercap framework, exposing SPEL
capabilities through standard sysfs interfaces. This allows userspace
applications and thermal management daemons to monitor energy consumption
and configure power limits for optimal power/performance balance.

This series is based on top of the powercap hierarchy patchset [1], which
is already part of linux-next.

[1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
---
Changes in v7:
- Drop the Tested-by tags from the DT bindings documentation patch.(Krzysztof)
- Link to v6: https://lore.kernel.org/r/20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com

Changes in v6:
- Dropped the platform-specific zones (wlan, mdm, dgpu, dram) from glymur powercap hierarchy,
  keeping only the accurately-named sys/soc zones for now.(Daniel/Troels)
- Link to v5: https://lore.kernel.org/r/20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com

Changes in v5:
- dt-bindings: Added Reviewed-by from Krzysztof Kozlowski.
- Removed unconditionally seeding POWER_LIMIT1 for all domains.(Sashiko)
- Clamp a non-zero power limit or time window that rounds down to 0 to the
  minimum representable value. (Sashiko)
- Check POWER_LIMIT_ENABLE before extracting the limit field, so a disabled PL
  reads back as 0 instead of a stale previous value. (Sashiko)
- Simplify energy counter handling: drop the hibernation snapshot/
  restore and the software wrap accumulator for the energy counter. (Sashiko)
- Scope the Kconfig "independent power limits" claim to the SYS/SoC
  domains, matching the dt-bindings fix. (Sashiko)
- Expanded the commit message to describe the driver's architecture. (Daniel)
- Replace get_pl_ops_offset() with spel_find_constraint().
- Thread the power zone hierarchy template through OF match data
  instead of hardcoding Glymur's template.
- Removed single-use functions for freeze/restore.(Konrad)
- Fixed a u32 truncation issue in spel_write_pl_data().(Sashiko)
- Link to v4: https://lore.kernel.org/r/20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com

Changes in v4:
- Reworked the driver onto that generic powercap hierarchy API.(Daniel)
- Single self-contained qcom,glymur-spel.yaml moved to Documentation/devicetree/bindings/soc/qcom/
  and dropped the separate power-limit-controller.yaml and the power/limits/ path.
- Moved the driver file under powercap/qcom path and added MAINTAINERS update.(Daniel)
- Added hibernation support: spel_domain_pm_freeze()/spel_domain_pm_restore() snapshot and
  replay per-domain power limits, time windows, and cumulative energy across a hibernation cycle.
- Fixed two use-after-free bugs: dangling released pointer in spel_create_zone()/spel_probe()
  after successful registration, plus a u64 overflow in spel_unit_xlate()'s unit conversion (Sashiko).
- Addressed v3 other review feedback from Daniel/Krzysztof/Konrad/Sashiko/Uwe.
- Preserved fractional unit precision.(Daniel)
- Updated glymur powercap hierarchy nodes and removed usb* nodes.
- Link to v3: https://lore.kernel.org/r/20260702-qcom_spel_driver_upstream-v3-0-434d50f0c5b0@oss.qualcomm.com

Changes in v3:
- Created common power-limit-controller schema under power/limits and described
  power-limit-controller device common capabilities.(Krzysztof)
- Created SoC-specific qcom,glymur-spel.yaml file instead of generic one and updated
  description and commit.(Krzysztof)
- Used FIELD_MODIFY() macro at different places.(Konrad)
- Updated glymur specific domain info table.(Konrad)
- Updated all for-loops iterator declaration to C99 style.(Konrad)
- Fixed use-after-free bugs.(Sashiko)
- Corrected time_unit documention to reflect the logic.(Sashiko)
- Link to v2: https://lore.kernel.org/r/20260620-qcom_spel_driver_upstream-v2-0-a3ee6837c18f@oss.qualcomm.com

Changes in v2:
- Fixed DT issues: corrected unit-address mismatch and made compatible
  platform-specific.(Konrad/Krzysztof)
- Cleaned up bitfield handling: switched to GENMASK, FIELD_* macros.(Konrad)
- Converted hex values to lowercase and simplified array definitions.(Konrad)
- used devm_platform_ioremap_resource_byname().(Konrad)
- Refactored data structures: merged domain data into spel_domain_info
  and removed hardcoded limits using ARRAY_SIZE().(Daniel)
- Added bounds checks (TIME_WINDOW_MAX) and fixed time window RMW
  handling (preserving reserved bits + firmware notify).(Sashiko)
- Resolved use-after-free, replaced allocation strategy, and
  added proper cleanup in .release().(Sashiko)
- Updated time window calculation logic.
- Removed cyclic dependency, improved validation logic, and aligned
  naming consistency.(Daniel)
- Link to v1: https://lore.kernel.org/r/20260519-qcom_spel_driver_upstream-v1-0-75356d1b7f94@oss.qualcomm.com

---
Manaf Meethalavalappu Pallikunhi (3):
      dt-bindings: soc: qcom: Describe Qualcomm SPEL hardware
      powercap: qcom: Add SPEL powercap driver
      arm64: dts: qcom: glymur: Add SPEL node

 .../bindings/soc/qcom/qcom,glymur-spel.yaml        |  64 ++
 MAINTAINERS                                        |  13 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |  10 +
 drivers/powercap/Kconfig                           |   3 +
 drivers/powercap/Makefile                          |   1 +
 drivers/powercap/qcom/Kconfig                      |  14 +
 drivers/powercap/qcom/Makefile                     |   2 +
 drivers/powercap/qcom/spel.c                       | 879 +++++++++++++++++++++
 8 files changed, 986 insertions(+)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-qcom_spel_driver_upstream-a5741cbe43ac

Best regards,
-- 
Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

