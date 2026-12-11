Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998737;
	b=CJuDCWioCsRHebPjawmnVaVB07lCktVZ2Xgplx4+g2gxbpNUB0cCreIo8/L+GZEit92g
	 HfdYt4buTe0v2bO3+TwpwmEpwi9jj74cARSMaqOlfgwlnCBew2AXJRjaZZjYCAOdvSERf
	 RFBsS1VOPlx+uPMPowOgOrAGTst8A1Xp9hjnseWSIB/8xzrcYuQwnvFPRv9Fe2eQygd25
	 G+fa6Q11hdn6+0lh08q4//PsPus6XYog2qlOofhaBFLITEg4dKMw7t/l3h14NsRCP9U5A
	 JPgfGhT8e4FhC3JcgjRptvNRqWu89UPs1XtmYyr5BSGVbaqQjRPKwFnHb9fcfz0G+Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AEfTT+L9AbZ8O67vM2UPNj7NM/VIodnAh9xOjZC6iy4=;
	b=oARUzgWH+V4eGTG/bbfYtdOUcTUzFsykeUzQhceyjc3yFknE6oMR9QW+G744IImRo4PU
	 lIoINoHJOLzLV30MHIQ+9ubt+plyS5mYhrg6BUXPzVxgFMQM3HHPBH6jBQ3lFUCPczdtS
	 75n9YXzFkAkFE2h4jZjtSkY0OOwOyhEiMKkt3iPwWYYusa/mrmlk+s3O3pViNB1FQBLxz
	 loD9GgFx/attEY5ZI6g/hy6SF3H2pTe3NIwNbj70QugnjDZhwkSNC9HkLZ4fKUYWHxXnm
	 EX+hVTnPYO/lkcVHOPEmJKUMpWTB/aEOf3MR1y8HsaWDlBTlxOs6l6Qg14g+w0ceycQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZePlnkS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TA9u1SdX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D6C3606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D6C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZePlnkS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TA9u1SdX
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pR8x3405954
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:18:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=AEfTT+L9AbZ8O67vM2UPNj
	7NM/VIodnAh9xOjZC6iy4=; b=YZePlnkS4IhlRuVGl0Si/+k+U/jlx1ju8GmSXE
	BwfoZHEwFODDV317hyZfaFyqcUlA7et0ar9WHIfwT2rA87+fuLckmw089pn+s+yA
	9+X93I/+YtZgK9JKmGNh5SnlCLDbrYAu1eDZDodTcAWckkEw0Fx97WmHZGfwDq2u
	/bFXu0JZCDmYeaAsyVlQj2OcLEazSTjK3ex4bMAnHtbCo5V5xbnxdrhyx2I4tXmt
	tlVmNTL+VXTJRwmF2ZpEjAMWkXy9y7VlYEugXHGxgv/GOEWJqVFOaSbp55Wq6ko2
	vcPSNi8oSs6JhtaFQIk44riHwBT0+Un1S3y7J31fb1q4SzTQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbatt2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:18:56 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so595623a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:18:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998736; x=1797603536; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AEfTT+L9AbZ8O67vM2UPNj7NM/VIodnAh9xOjZC6iy4=;
        b=TA9u1SdXSOshqjshYWbgLGOWntt9S9vjeIV4/KJ8pRzzW7yz5nrOihIVyaiUGnb/Vw
         lgAUnV7+60QEmoiV+vnvYiq3gj5jv7ZXfbT4ZU6wEcSQVjC7FnI//+A9ru2d/KwaFoNW
         vVyb0h+SsiFaGZ1REbf7lH1Db7JqBQYzMCsAlg2h8ABQrRL6rl8DqLLjoH0o5uKyrNgo
         xujQ3ygzpfnummm1KV7l94zFN3HjmZ1FIQg8IwqjMTTsSJU6b2IZOWuHakMWTnXSIQ4Z
         2/yeCkiRkpMSWi1+VdJUjpbZ/02ae6KwwVCvtsrJj4OTYma3Q8kMIwu4E2U1oIp0DfFP
         DHNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998736; x=1797603536;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AEfTT+L9AbZ8O67vM2UPNj7NM/VIodnAh9xOjZC6iy4=;
        b=YdARqmCOLkoG1Z1QPcvl3dvrP3cm6wOBkaPEPhsrsU+PbjtOsUrZvtObgxNqufZsMd
         bcK5gvAiOQSUxIIm43C7iLt9JjGQXm410J2Gz+Rpd+ZEO55aNE33EhTEx2/J2P7ZvuVn
         DLlKEaeq2Kdo8bzncVv+w/flxpFcOAcJ0HOcttgBIvmO6+walZGs9a7Ovy7r1NMEOI3g
         rdbCsg3foFCERlW1KYRmkXLUNb368TzuvKDhf1wITb7sc/Ws7jLUUlONVTvpKtwpJvpk
         AG45uo+urxQqabGFxaKd4+miLmmj4U/DOukLGhamJUpBTVXovwWa1c5lH2+0iaC5IMiP
         lohA==
X-Forwarded-Encrypted: i=1; AL+hErFyNtaXLWwA0HEXnlrXdXnnkB3Iz1vVSKpbhqjA1QtBBSjgVBXCEACTD0/huNJUwQNDknUdqATvNz8rI/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcUERjqnhAR8a1XqG82I//0luDMqKM5LGnRgLxKCHEjagMaYNo
	yQ2sttqRkZU5TzwiJZUVjdcmwHIgBPwvyLhv4tc7fu/45jcH2x09q4i4ciATPLZORXVrRVcxNJ3
	SXUrdh5sL/gxBK6xxIvNFf2Zg/ARjj4OZ8iaJ4g4IgWlnoHJv8kytGcFroWdFWuu0j2c=
X-Gm-Gg: AZFdTZfL3F3nAJX3r61GYbJr3m7ECQvhXtvMTUcTgbLC+Zl/QxCctxRCZZIo+J1LyY+
	6HmdgEyHoQOonJ6s/hLOPXJbSCEjPm97PZhyNMaJRJ0VyX3M0rOYJNPTGMpLyFDi+Y2E6KLiJbG
	vORtysp3XK2F7orOyk1QxEkCadKBut0y8oeoYGST6sn7fng1Q/lrUwxeI9cuXRkAOiuDvXYwEhB
	H1k1fcl82fbzmlUnWR4IVLh1M9lo++yQ53L9jzIEgfwMtY2LZIHRFWnaMpK9hmFrN0xJFr39xkr
	gTRvwd4v47X1q4XBeQP8Y9kVBYcpPPbqsK/R839Fmv+ors96H0wd0JFBezO/Qo7N1kBjoArV1eK
	ljgnFiYnq68DJisVNigkZedcYa8TmRylrtQh4WlVcdLE73w0kgUjF0NbXfFWQISzoFE/1rlPLSO
	WxWM7c+TKf
X-Received: by 2002:a17:90b:5608:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b8ba6d34fdmr2119607a91.8.1796998735616;
        Fri, 11 Dec 2026 06:18:55 -0800 (PST)
X-Received: by 2002:a17:90b:5608:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b8ba6d34fdmr2119581a91.8.1796998734935;
        Fri, 11 Dec 2026 06:18:54 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e24sm1897141b3a.10.2026.12.11.06.18.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:18:54 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Subject: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
Date: Fri, 11 Dec 2026 19:48:46 +0530
Message-Id: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEYGHGsC/4XRTWrDMBAF4KsEraOgf9ld9R6lGFkeN4I4tiVbt
 ATfPROnNJvG2QieYL6BNxeSIAZI5G13IRFySKE/Y9D7HfFHd/4CGhrMRDBhuGCGjr7vqjTAqWp
 iyBCreUhTBNdRp63ivgYlnSc4P0Row/dqf3xiPoY09fFnXZX57XdVmeblhpo5ZdRqqU3Da9uW6
 r1P6TDO7oQj3QEfcsOzeIBGsC1QIOgkgCmk9bxon4DyAVomtkCJoJKq0axlXtfsCaj+wBdFZoU
 gN4UprZUGSv0PuNwLjjDOeLPpt+VluQKKaoVI0QEAAA==
X-Change-ID: 20261206-qcom_spel_driver_upstream-a5741cbe43ac
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998730; l=5923;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=SN/ZBYqA1euB9d4z4cOAO6YjSKey+YmAe8VOHERuzEg=;
 b=C+Lzeq51qapHVVPha2P+o/b3QGyw7VWsr+CHUVDPGH8zbDTjZ6PIml95LBpyGdkCj9rTY23v4
 /bLkwYNH2J5DILYJDs/tthxlvzTi3ZV9Y/10f8L2R1ZnwKVMB1QBq3Y
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-ORIG-GUID: OxdNDeQEBiGR8x9Inlf0imuzQWgHRqTH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX0WUBoXJpqYrK
 wFJMtpr8pbSJHToc5sFko67ZZKSyfJOYneOuYK4mXgM35+Fz03EDU4yYCSIpNBlGJjuf+n/Wcwz
 eFHiZjuY1ACU0Oy3qPNeSI4iYPkksBa00iTIuBKS9vYBD5cFSp2+OMdGQlXBBhhLUMRh+v32TBd
 LjWKwiuTpYx7CvnlsL0WL9hwvZKXh1ChPmo6P2rQEeMcd2uw34vt5Ccb9oQMbJ0+jktQ+bBW5We
 37fvi1lZ/snb5hfrmi5G58I3TpdfQYB7sch5sWjSeNHufEiIBesQenbSlKvqQCsCb5P9eCcSc/R
 /mHH5aCW7XatgnVc19v5n5/RN6yeBcZNgItBoHSaydi0rKVmbTvEy1VvOksFz2MF3p7p2rAigpq
 wxJ/Y/6lRuWUKiZcMR9HH0gY5xSe97IzuEEl3i5HNz6XLp33DFOnBl1cornYvvF0fRFvdFHfgsF
 g/Et1NGhJ1GyUk0ii0w==
X-Proofpoint-GUID: OxdNDeQEBiGR8x9Inlf0imuzQWgHRqTH
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c0650 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_yJMo7Nwfqcq65rVBWsA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX2Hcs/bH1ndD+
 +XAW8ziuWRY1R+h1Vfe6QrmHbjZS1DvZm7UU2o5nrLQwKkQqYM3epn1cO6iM9DM8JZ9GrhOA/wP
 Bmhj0RIkDcfGQ1MkXGEOSNfxXL0JJjc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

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
 drivers/powercap/qcom/spel.c                       | 903 +++++++++++++++++++++
 8 files changed, 1010 insertions(+)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-qcom_spel_driver_upstream-a5741cbe43ac

Best regards,
-- 
Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

