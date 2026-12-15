Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347674;
	b=HzqbNjZsx/VLLCPuWG8vJNpvmeKoe3MOFXHxqeMSB08xB9pbyKKNV0TWD/GGio2Zqoch
	 2gxpu9n/q5O0U5XJgMq/L5Sm+I6xt48UnAhT0TayT7DHR5jfAU0+dYNO3ls2m5RxKNNfE
	 80sJqnGs+7IR9+bOOS36e6gIV4GWGJrpv75zMoamqrTwz3ox3E7CTGWKXAFK//EEGbeU+
	 MbixiihYtVW25AsumZvcVOyl8O1ENOtTm5naDTgzMZ/SIX6ncF7i2gNos813hr1SS2Pgv
	 0MAvm6foKmyZ0IIed9HXTj6LUob3TchoREf8xrZevYNITD5ZYVdx5KwMO+P7IK9egPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347674;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Tg0uT1ffAcm2NNqxoTAinGb6aLbFyqc/91pSnVcrI1o=;
	b=BEW4Vx3uoMlOkFDW1o3CThMYhnRoxShDmpNxJLoS6lQ3r1RxWhDnbar7vsJh1SlV07tC
	 Pn837AUEuusXqV/ExH0qcOVMX0FI1W2m3FDx3o+IhOrCYOvEH9gOVJ3497Ni5Pc8EfIKU
	 EeiC2QsJSyjVmmZweBPiFKP7biIReLOPZBnirHnAdBm2pMl3hM7HuwFLaPHRb/QhV/wCI
	 V79/m/GbrlrAsyQtFrlQHT5D0DyY1/KPf6BKzSAe71TFCcP6B0MnAev4U18G3Y+TNqq+G
	 5U/nJ1MUwfw8RO7oVBy6ouwmUF7CkhNx8m1Bdwz/VmQxn4alYdOjkS84gf8bptn8GVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cHA4gyag;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0rzdEtb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D719F606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D719F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cHA4gyag;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0rzdEtb
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1pf5469212
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:14:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Tg0uT1ffAcm2NNqxoTAinG
	b6aLbFyqc/91pSnVcrI1o=; b=cHA4gyagQ1k1DYg7dqFJStWd5g1Fe/s/eSsH4m
	EkVpojitUUBPkE3UxDEbTGJrSbUz/kwL1cmFvrX7boOjoWVOB5DqLdRArBz/Ch99
	tyryyBRuKZXITG2eQSeAtuAKF8ziZ9L1UcVZY1+atJ5Uv63reBuTCeUcJ4UH1dIU
	uMFnKz08BCMlv1yUnKyyskYtTmpfqu9gmfEmP44fx1ZWvlzuF3PzEy0ZavSukPuY
	4HXxZQ6mElZQDo4udVU8F7RJtjg/4/YBvgQLLlh7aCHfrGJjTEbBIyIj4xJItUnm
	F3UQ6GEVQOrDEf+6XDLJ1iGF5jmepHxDfHKsXGTG4MUtm+kA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt1ty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:14:31 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f053f95aadso10645325ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347671; x=1797952471; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Tg0uT1ffAcm2NNqxoTAinGb6aLbFyqc/91pSnVcrI1o=;
        b=J0rzdEtbKKhM9IK9NsDSlBzyWqDynomKVxM7e5MOgl9gkPDw7WvXB2nKYRGZMCg613
         dn0DGnX2YnHAYql2sKuA8/pZtO8BP1CpGfkg3tbwwz1hWxOwmJCFXACYcsXe3IDxhA/x
         0RWYwvdJO42OBjS1OOjJxcAwHXR/smO6MdCDi73wR1C039f8WQo3t5wm2UfBX8dDbVqX
         xq1BaNOqvYXLacz9d8pdkUn86yxVTy4TFrj6LumSf2LNXkNxQzruaXJ4UhAngqP6pivP
         QHuifkhP6eoTFgOMtKGXaO+Zjmo6MI5r3CdhM6P68fLRCTwR634PwL4cquzT6V9qeVmp
         dJ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347671; x=1797952471;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tg0uT1ffAcm2NNqxoTAinGb6aLbFyqc/91pSnVcrI1o=;
        b=bJYsPkt8MGIn+q/hKicgII4KfyOnPHKgpU0XrCs2xXXOYDDBYQnZ5c166bRrrfFaqZ
         XqcMrRh2ezMwx7JvvIKLoxTcc+09hWtD44ZrzFFM88174IMYoMHwHPuvjozFkvJQc840
         enEkDzAeC8ZQhmq3+l1PcqDZDOf/cmlche8QNuWy9cOCFWedkozqiSTiKGa21cnG1Lt4
         AsX1F5VRZT8pyW3FuZFmU7SU4fzF3xgtTCTatJ/E6ew5H3d1nqco909a663hsP1V6pGg
         g06bkF2nbB0Xb0ld8R5dU/ILrIukk8aIjgnx8F+A8P97qMUb2K6AxUBVE1UjC2liOiGd
         4lYA==
X-Forwarded-Encrypted: i=1; AL+hErH/Lz5e4RJ6vSj+Il2Im3dZNpOwaOXb7qXtUy7WreiMYRzlfCepXdNjEk16xonf4IznIRM+LjS0vw3FQfw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNXKAU5P4fKHMxVjZ3W84nHyCuMKVwUmxp6h/V+kaalttoH67f
	AaO2zl4O+2MCBmR7Y8nD/s7XNYW3UCs8hQFmAJrCEmMlNFaYUOMO9w6j+Tk3wor+wLT2tKVJRX0
	pI7mB0dZnLVptfrP4n8yA4bNmzt+y7k3kNQjc8nux8wbq6xnm4gOtCaDVdPhEI5O6vbE=
X-Gm-Gg: AZFdTZeLWFksL58IlcvwziQiijhQVRvlL9TaBFzaRydtk/xtY723Lo7ikcS6lSQE+ne
	ptpqaHBqDS16UbNa2fSw/My1FLF2CS2dxGiWmvdjMrlHIpyCV8DpFDqnm+OtpTlvgSOl0wdScoc
	dRYLsaiY9N/QH9f+4u59oGKZJuUy4194uKi/GwGD1fWiBuHqYo3e2R3cPuV56dDERn+6UfUn+YW
	5wjccQ0YfgbwW943g+wqMIKxnkajZP7r48idc8E1CTIgqHzJeQH8CLBfgMdAjukG+DqqBrUNp7L
	wbvuXm85M+wnExjeGvW9sM+bJR4Xb1rq60vwliGHr9u2eDvTqQoU9NDNJrI1d0hHbDexKo/k6LG
	CeJ11AjjFfgeS731P1Se3svwV6h2NkV5MmnbOZxzyY5lxCCrFidypj9YoWiIHV+4zeJhPa6ieI2
	XMimuOvdvg
X-Received: by 2002:a17:903:1a67:b0:2ef:e946:cdd with SMTP id d9443c01a7336-2f5047b708cmr24728975ad.53.1797347670518;
        Tue, 15 Dec 2026 07:14:30 -0800 (PST)
X-Received: by 2002:a17:903:1a67:b0:2ef:e946:cdd with SMTP id d9443c01a7336-2f5047b708cmr24728535ad.53.1797347669849;
        Tue, 15 Dec 2026 07:14:29 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm23329355ad.13.2026.12.15.07.14.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:14:29 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Subject: [PATCH v6 0/3] Add Qualcomm SPEL powercap driver
Date: Tue, 15 Dec 2026 20:43:56 +0530
Message-Id: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADRZIWsC/4XSzW6EIBAH8FfZcC4bvgZ0T32PpjGIY5dkXRWUt
 Nn47mVt0+2h2gvJn2R+M2G4kYjBYySnw40ETD76/pqDfjoQd7bXN6S+yZkIJjQXTNPR9V0VB7x
 UTfAJQzUPcQpoO2rBKO5qVNI6kuuHgK1/X+2X15zPPk59+FhbJX6/XVUGvNxRE6eMGpCgG16bt
 lTPfYzHcbaXXNId80HueBIPUAu2B4oMWomoC2kcL9oNUD5Aw8QeKDOopGqAtcxBzTZA9QP+85B
 JZZDrQpfGSI0lbIDwC+R8D4QMMiGUaxQYgL8mXL42FnCc8yeYvte2LJ8TFCAlIgIAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347664; l=6221;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=oikxgvDw8vDjyP9PxSbNIphYvO+B2CvZWxVZNuUfk+g=;
 b=ZRL1eyucZoYOB4b0m2LDsWa5ciKRNFmlBvv9Ss10VXLZ/E5KlLlo4Fp3ifmfHSLJ4IiuAZp5f
 dtR5ufViG16A/snPeyoaiths1pJ8F9lYFXbmNbWRUAl+n31tajNCvgD
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-GUID: MqTnlwH08jF5ZhI9Yl27YSm1O06P8dzI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX+A6XunJ/ypLM
 6hxK0bqFyf6Kj7oKGdMtyBrGL06IzB16K9Tfx35vBRuwPofeAAc5B2DRSCnKcE4QSTG6NgbKcBk
 gQX1YUOXOy7m0YgWkJQMcv4efc0zJB8=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b215957 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CNPjIqumcPf3v6C_RMAA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX440Yn9E98tLc
 cSWmmi67MtKi2PKKxnW+1xmzeGvnjC0Gd9xPzNnGCxta5iPU0wP9UhWSWEYwXLATMpFy1piS9zT
 y6hEnQfvGOWmV+vM26UxxV3whYaXCzDHwV3a8sWa7HrbsgqyhJtSDxfr7VpTR2ACmlq+ObSjVlM
 AJ7J0EwemStNEWZ+56y8b0NeiO6wX0aLi94VSuBaGxloxCAPhSWrpOJcH73jgW2CI1oSrMrO7VY
 zqleSDRN25SgKtLrA1wXIC3iO2DaJUipHpdmKQORXDcZC3go9mWS4bU/w1lQOUSp//eTYL/0ir4
 PHI4UWofZNdPpIck8AFBMThuxI06yJFs5TJPuheyodpPlnDZDmI1c/sK6072PzHknkaseMTwUeW
 h5/C7n5o2sajMWGIL1c/+12EhyqzFqqNICVVeZIPkg+Npw5HKy9rLD3N4E/TzaAzG7yO76yYB4Z
 0GcYBixYEgt3GgBgv3w==
X-Proofpoint-ORIG-GUID: MqTnlwH08jF5ZhI9Yl27YSm1O06P8dzI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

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

