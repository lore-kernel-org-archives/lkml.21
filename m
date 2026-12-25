Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216081;
	b=er89xT20LRLFfBWhvL+Yi5q9hitTJ7Cn1SdG/aYf8lM21pqC6hkE/TlZw1Hig2/nAjdA
	 QUt+x9iMyxTtlPdW8gs1ZYioUo1TwyzFIC9FDZys8RTtG7CHsMGTpxE6IJCJrRe++VQXv
	 RLjdRSM8wsmgDYdziU5aH/7xb0XHO+aqp8OyCRXFAe+oCshxIwkne3zGrZkeH1QKZX3bY
	 M5mPa8dXD5sIh98WxsfVb2I5Ear2gX9LVtGGelcIFzuu5YStE5sZvDKYQCWZt+JO7pa1S
	 srUQFleDuGfrSi34tP/gBWxOHixOy+lYP0ndqCJDlmddmc0fxT7FJyB8/hdACtuJDrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DyOtz74q/yIJry62KfeG2yPp8yw0EkS8gefLDrS8GKQ=;
	b=BEoAx888W+Z0TXKSC5FDt/IegF1ZiDvcQPvAT8z+dlDxt6hd34ZH2gYCqcVUiZoHxXiF
	 usxhAPnUUOjTJRalciCCOhytkJiiGeyhHC/khZrNpcKE/ydIWm/pXAaCWSJKwPRwaBhcz
	 yUO0ETRHgFjB2ijv4/7rl+N/BR8DmOt7XGesYN4qGcpWXyG0nD6aGOHqKhyc5ld5CohyY
	 X67vxrHIS0X9PX2cU/sm7bLNiUSCjvpzz58mVHIftqcFNB7IHvtUDyw4X+WOebfPHeeTe
	 YVwFeclGgslaoKljwdkXWDKppVDeZrIcXL+thKnM5KIRA4Jlgs4V30OMyoiUleeA9jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mPPGXKJf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Psi+S1ek;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1F9606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF1F9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mPPGXKJf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Psi+S1ek
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1WGb2519978
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:27:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=DyOtz74q/yIJry62KfeG2y
	Pp8yw0EkS8gefLDrS8GKQ=; b=mPPGXKJfaSXFDY+bVFuIN1Qt8YgqEeC+QYlQCL
	A5kAQ6yh5HCr8p9h3JxEq6oiDJ9hBVD9yuDzWFKn7HkEw2fOR+yLWmxf5UFqfbFr
	UukJUwyZ3e9PivlcC3ESXFyCpNodJ7NFKRY/Yf3M4fZvVfbgCDjfiFF7h+0UjbWJ
	mcxXDK2x9d62Yfm3Qt2Zwd+VrkFkseIocTAFPyuLSDL0eKkuIVpLBHpT3jNB9LQI
	njWyIl/EvBGGj5X+UkPmJ3ypmtiykwm3oqC0nfwRHBTmJfDLeyzG7Jubp4hKiqAw
	VFB/lvJ/jDdGJrQtwoUM5BEY4o3CxZ0yg+2dg4lLKzMpU9aQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v14xh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:27:58 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso3740497c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216078; x=1798820878; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DyOtz74q/yIJry62KfeG2yPp8yw0EkS8gefLDrS8GKQ=;
        b=Psi+S1ekZG4mjtP81ZpULbEg9qY4r8uSLUmblLc19XUlTlzvP3DtSakbtUO3Hgc4/Q
         P5GAQkjRNEprApBi/dTWPje0zLSyYAlWZ8LsYQ5TsFkctR5SEiS5WjjE9LS+/4xTp2df
         gsmiAV52Hk7mUc9XZ52aFNX90hijaF3XHkZ7N6khvMvqyhV+X/zAfMy035EjzFttuDey
         ftZX7HsaTmE8hq6c2U+zRtz3yuSuwhvGiUyoAIFmJnvFXbGd/C/qeBSjRkgpQrwDBT7s
         I4DIgmGtf7tJc2GNUD7yGQkBOTkzA0zlPsJbeSiLm1sjujP8IaS/ExStDdVbaEpo0Ez5
         LhyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216078; x=1798820878;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DyOtz74q/yIJry62KfeG2yPp8yw0EkS8gefLDrS8GKQ=;
        b=FSLQR55IA9IypVZz66zOx4yYIdrTsiUT1fek12CswFz0LJ03zcxcA9hK/iZzRq7E69
         1DXuiAwKFFcsFcTuqDaIAXmDpoSW68L2kYzb23DnjxEgDdIvd55IXr2zw2Q39d6pg94J
         b7pMRdT8i5pS3FbWMDHBkJrYWlBlUgkTS/ZANSlC9sohgEfH+/zInymwNLdTJfrOCxhP
         f01yvcLcC3/rqkLkaPrH117C5vIduoLH//YaEy+Ej6QLCzsvU3g5Ttja/zLbfvvD2V8R
         FsTbfcZ1nqJw1DF/5s+4XfWVp15HvfuqWYvY8HFxDej9i8kI3m1El8oUnEkBjunYueNy
         WL3Q==
X-Forwarded-Encrypted: i=1; AL+hErFBy4GNvDnxWSa5+IwLPCx7LWu5sA8+KdRHDUFNwTGI6I9e6hYv9C8Dje5es/PDZ4T0/3UzL32sTHS1NzE=@vger.kernel.org
X-Gm-Message-State: AB4q+uExMv2uSV2WCI9Wut0VMEF+0uYCIoIgCRskLIv2/GZL7PZwman5
	dcwOg5inZrOcUUyHcLQPW/P9ZXKyfWKZHFJQa1ywMpxjaR+8mg32prDk9pb4yr5MAPSKaSphNqC
	zjuYWGS9M9MXIRpwgtmXLUJFTyb00BjU+04QFsTFPKottSebRHI/jPySU+1/uRpru/z0=
X-Gm-Gg: AZFdTZf+yIv94yrOGCp8JTnO3Delx7+U+6Y+ycoGbuTOjUnxfP3mQUSzE3cn6LaR1CQ
	BHv7cXKrWu4MlJQORTpnT+MfLY86UoYBhwoXjZOcqrWJil74TZDXQg3ZQWUlTewZlbopq6RjO1c
	jHfbCdWwoqrcrI9cph1ACQADGEuQMb3bmpVUcc89O9Rnm3bKgxOpC4ABPDDdXBM6NEALlbbmImZ
	SZvFvpir1hl1C9pK/6/C3OTbT7234d4Fz1Pw01IK2ujwU3uDIEBvpSEqWkiBUhu5nlkvK4KjQpS
	1B1gq9HKqjl8q+fmua70+6PsQcKhaEvDnvjzqCPWqdTiN10IP6Dluqqt813i8magH/wKOWxvmGi
	x+MZSLIy3qmxMFcMdbExv3DfPx/hROuhhGx/JI3UCGOGw1NOx1IDx6vLxxZxqV8AwZdtSkccbUX
	yciWvHtygLJk2Sihg=
X-Received: by 2002:a05:7022:b056:20b0:1ba:f2ac:c7af with SMTP id a92af1059eb24-1c9b7db1084mr12314134c88.21.1798216077509;
        Fri, 25 Dec 2026 08:27:57 -0800 (PST)
X-Received: by 2002:a05:7022:b056:20b0:1ba:f2ac:c7af with SMTP id a92af1059eb24-1c9b7db1084mr12314110c88.21.1798216076911;
        Fri, 25 Dec 2026 08:27:56 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.27.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:27:56 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Subject: [PATCH v2 00/11] Add support for CESTA Resource Manager & clock
 control using it
Date: Fri, 25 Dec 2026 21:57:36 +0530
Message-Id: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAHmZLmsC/22NwQ6CMBBEf4Xs2SWlgoAn/8NwKO0imwjFLhIN4
 d+txKOXSd4k82YFocAkcE5WCLSwsB8j6EMCtjfjjZBdZNBKn1Se1WhJZoMyVKVCxzJZiwXlnWl
 L3RZHgjicAnX82qXXJnLPMvvw3j+W7Nv+dFr90y0ZKqRWl67KC9fV9uJF0sfT3K0fhjQGNNu2f
 QAXfVi/uwAAAA==
X-Change-ID: 20260419-cesta-sm870-dispcc-5e4fab72b53e
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX+zmiZi6r5GB1
 sf3GckmMGl/NIPcawGkGyBPgAIA9zqXPK1jEc268lDzzBbb0s+zCiIosh+kFAV9+Nt7EmavFyno
 AvR0g3biyaZgOZs1lRTjgQ8qr4cFl0o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfXzNDGeGEMpppX
 USKGo/shiodNzctxDFgjks0wLNaQKNpuSkVufihn6w9zO75FnBGoDDmw4u9UaVn3GO+RVTxke2T
 VYF+3PYUZ+58ExMpHjs5JP4MbE0veUGsy7WLc4oW8+8c1bXNvKGqLN4K0rJDEhyXMo/HyPFZavO
 6NOtuZHSOsNmx2jz3HY/ETVk8x3T6UYXENAPTXyT4wUWjoy8Ih43K643xolBFMyJuoqMwulgUlt
 muIsgUvaBNlxVslMa8pHzsYL86qXB3iWzVBoCI8hj97H/Ikjriqn8iaELibBIDjseEciVq53SIg
 eIbwt8iyHQYf+QogSVhypCY2BxCMdXKkQnTrgcLInhY4pKxjkp1XoA9o3lkNu0A8og+Nrukgjmc
 BSqJWAUkfciQaZ6d535UhI0lYAWRh0M0A95Sua0odkGFdl+u9BpfQMBpyFVXvYVJGIhPPQzQZ3I
 CAwPp7UHdxcfjrH6ZPw==
X-Proofpoint-ORIG-GUID: dFKpulVVk7WXfjn_Ujv1cCIil9d1MGwk
X-Authority-Analysis: v=2.4 cv=Ho3jiETS c=1 sm=1 tr=0 ts=6b2e998e cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=-CMJ9jaQXLQJFwqW5vEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: dFKpulVVk7WXfjn_Ujv1cCIil9d1MGwk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 bulkscore=0 suspectscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

The CESTA (Client State Aggregation) Resource Manager (CRM) accepts
clock performance-level and interconnect bandwidth requests from
clients. CESTA aggregates these requests and adjusts the clocks,
interconnect bandwidth and associated voltage requirements.

This series adds support for base display CRM driver and managing
DISPCC MDP clocks through CESTA on Qualcomm SM8750 platform.

Without CESTA, the clock driver directly programs the clock tree (PLLs,
RCGs, CBCs). With CESTA, the clock driver instead sends a performance
level request to the CESTA Resource Manager (CRM) driver. The CESTA
hardware then aggregates requests and scales clocks to the required
frequencies.

Without CESTA (direct clock programming)
----------------------------------------

+------------------+
|   Clock driver   |
+------------------+
          |
          |  programs PLLs / RCGs / CBCs directly
          v
+------------------+      +------------------+      +------------------+
|       PLLs       | ---> |       RCGs       | ---> |       CBCs       |
+------------------+      +------------------+      +------------------+

With CESTA (clock driver invokes CRM API's)
------------------------------------

+------------------+
|   Clock driver   |
+------------------+
          |
          |   sends perf_level request
          v
+------------------+
|    CRM driver    |
+------------------+
          |
          |   sends received request to CESTA HW 
          |  (CESTA HW programs PLLs / RCGs / CBCs)
          v
+------------------+      +------------------+      +------------------+
|       PLLs       | ---> |       RCGs       | ---> |       CBCs       |
+------------------+      +------------------+      +------------------+

This series includes:
1) Base support for the CRM drivers
2) Clock drivers support to communicate with CRM and control clocks via
CESTA
3) SM8750 DISPCC changes to control the DISPCC MDP clock and display PLL0
using CESTA. The remaining display clocks continue to be controlled by
Linux.

Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
Changes in v2:

CRM document / DT binding — qcom,crm.yaml
  - Expanded the hardware description: resource voting,
    active/sleep/wake states, completion interrupts, and
    firmware-populated CRMC lookup tables.
  - Added "qcom,crm" as the fallback compatible.
  - Removed label and qcom,sw-drv-ids.
  - Defined exactly three register regions, with required
    reg-names = "drv", "crmc", "cfg".
  - Replaced the variable interrupt count with six explicitly
    described interrupts and required names drv-0 through drv-5.
  - Updated the example to use resource-manager@af21000

CRM driver — crm.c
  - Moved software voter selection from DT into SoC match data. SM8750
    now uses DRVs 0, 2 and 3, compared with all six selected by v1’s DT.
  - Added validation of voter IDs against the hardware-supported count.
  - Changed completion IRQ lookup from array index to names such as "drv-2".
    See IRQ setup.
  - Integrated CRMC register mapping into the CRM driver and added crm_read_lut()
    to return raw RCG configuration or packed PLL L/alpha values. LUT offsets and
    strides live in target data; reads validate the VCD, performance level, register
    selector and mapped-region bounds. The caller must keep CRM powered. See LUT API.
  - Changed platform matching to the generic "qcom,crm" compatible, with a separate SoC
    table selecting target data.
  - Removed DT-label handling and the local field_get() override; made register
    tables/pointers const; cleaned up comments and formatting. Firmware-disabled CRM now
    logs at debug level.
  - The existing voting APIs and active/sleep/wake vote flow remain essentially unchanged;
    trace changes are formatting only.
  - Since the CRM APIs are used by Qualcomm clock drivers (clk-rcg2.c
    and common.c) that are built into the kernel, the CRM driver is also
    enabled as built-in (y) from Kconfig to satisfy the dependency.

Clock drivers:
  - Removed the separate syscon CRMC regmap mapping and
    qcom_clk_crm_soc_data struct, as frequency lookup tables for
    CESTA-controlled RCGs are now read using the CRM driver's
    crm_read_lut() API.
  - The PLL configuration skip logic is currently limited to Taycan
    PLLs, as the PLLs configured during CESTA initialization are mostly
    of Taycan type and use clk_lucid_evo_pll_configure().

SM8750 DT — sm8750.dtsi
  - Renamed crm@af21000 to resource-manager@af21000, retaining the disp_crm label.
  - Added the fallback compatible, register names and interrupt names; removed the label
    property and qcom,sw-drv-ids.
  - Folded the former separate CRMC syscon region at 0xaf27800,
    size 0x2000, into CRM’s reg list.
  - Kept all six interrupt numbers and the MMCX power domain unchanged, although the driver
    uses only three voters.
- Link to v1: https://lore.kernel.org/r/20260420-cesta-sm870-dispcc-v1-0-eb27d845df9c@oss.qualcomm.com

---
Jagadeesh Kona (8):
      dt-bindings: clock: qcom,sm8550-dispcc: Add display CESTA support on SM8750
      clk: qcom: common: Add helpers to control clocks using CRM
      clk: qcom: clk-alpha-pll: Add support for CRM based PLL ops
      clk: qcom: clk-alpha-pll: Add support to skip PLL configuration
      clk: qcom: clk-rcg2: Add support for CRM based RCG ops
      clk: qcom: common: Add support to register and control clocks using CRM
      clk: qcom: dispcc-sm8750: Add support to control MDP clocks using CESTA
      arm64: dts: qcom: sm8750: Add CRM property to dispcc node

Maulik Shah (3):
      dt-bindings: soc: qcom: Add CESTA Resource Manager
      soc: qcom: Introduce CESTA resource manager driver
      arm64: dts: qcom: sm8750: Add Display CRM device

 .../bindings/clock/qcom,sm8550-dispcc.yaml         |   41 +
 .../devicetree/bindings/soc/qcom/qcom,crm.yaml     |   97 ++
 MAINTAINERS                                        |    9 +
 arch/arm64/boot/dts/qcom/sm8750.dtsi               |   18 +
 drivers/clk/qcom/clk-alpha-pll.c                   |   15 +-
 drivers/clk/qcom/clk-alpha-pll.h                   |    3 +
 drivers/clk/qcom/clk-rcg.h                         |   23 +-
 drivers/clk/qcom/clk-rcg2.c                        |  226 ++++
 drivers/clk/qcom/common.c                          |   87 ++
 drivers/clk/qcom/common.h                          |   39 +-
 drivers/clk/qcom/dispcc-sm8750.c                   |   79 +-
 drivers/soc/qcom/Kconfig                           |    9 +
 drivers/soc/qcom/Makefile                          |    2 +
 drivers/soc/qcom/crm.c                             | 1107 ++++++++++++++++++++
 drivers/soc/qcom/trace-crm.h                       |  115 ++
 include/soc/qcom/crm.h                             |   93 ++
 16 files changed, 1927 insertions(+), 36 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260419-cesta-sm870-dispcc-5e4fab72b53e

Best regards,
-- 
Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

