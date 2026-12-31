Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710735;
	b=DmToFy9fmUn0aMUlqEDFxiDSXvbtkcvUdHjyn36onXcWqFR2MoXBKETMkoCaEF3lyU0Y
	 dKIdpM8ATidMhNoC1+ACk/nUbjfrOw3i6cybfds9rmj3QSluJiBMiaSVKxrOvydfOWSV+
	 64BJ3ImTk+xkcBb7XIaJTIJpZyGxRjrMw4rw3qUqnEsUxT+qs3rOK/VzHkapy/MaxLveY
	 L8sg6S3st8XBPQncbF5VQywAoe+8wvZ5uIy5zvEVcRaKJQrpjmK9uZSp9HYRsbUNH9xKm
	 s9IFCNSxWR9nUgz1OVL+ddz4vjGp0nyW6iu8SStiFj5jzf/BmenFE3aqNEtU4QuB7wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710735;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m1XOx578BRA3L8zYXWgA99FdOR06Y4CJQlwax45Qcmo=;
	b=RfXSoETZ/BZJ7cky8JdqqUynIBOiIGYpXpaXyJho8NmKiMZs66kj7J41VDHNAlL5aLqL
	 XW1S+VB4uqxGiZ81B/w2v+5E49dhU/vfkoUPK3BoBCAcLsBpQvADl29Lx1m0MWy60Qv+K
	 tEJ2+IQ45xQTylJebRfl1OXTylfp6YJTrjAbT6gKJ5qsC+NZ5GT4AnOkNJi1gX1/ADn2M
	 ZzqriVH3Gntu++Q5RJ9JUnD05dPm0iEz0hmoawRYpsuNxH0lIF56mUD2Nww4N/9OoOqwB
	 HYy4PJf7V9gpHSwQXtQhwDUp26PdkroCULHOsAUqxV+8QAmi0EbI6Pm8Br/urnTQ8qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWI+wiKT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBoC5OTj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D28D606A690
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D28D606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWI+wiKT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBoC5OTj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VVTe1357983
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:52:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=m1XOx578BRA3L8zYXWgA99
	FdOR06Y4CJQlwax45Qcmo=; b=EWI+wiKT48uq/TdtTgmGmn78tUoM+O6t+289IJ
	gSKejujDUOI6DXarwfhAXzvRqIKalX3mZZE0h2dEHZfMu+jSL0el08OFT2DMIBrP
	YdXVaDPRxYINF2aaCkN1Hr+9GvOe+DZn6jNqd++qPD62MVMRen2fgCZTVX3QQtGC
	9JOS/wSVwL3nVS2UXm17EzJl+HEgpZlOzLO/nz2EPuDID43TQBuLMve1hjMnSVwH
	pS979xR0RWmxA7pGvHPATB1//wrnjY9FWoXSsmm1rlvnEbmAGx7DOqkntGrssIyM
	C3Jao+UT4G9JvDTHpWLXTJuSA84RrfWbQslUo8pkT2xP8X5w==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5kja5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:52:13 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f2ea96a96bso1114731b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798710732; x=1799315532; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m1XOx578BRA3L8zYXWgA99FdOR06Y4CJQlwax45Qcmo=;
        b=EBoC5OTj4sodfOX9vWyNL5SYfp0eabijLcA3dHUyMumSFo2O8QYEwTyGI9vyuNBRdM
         NEmNmHmFwITB/ie5Ntgu794HzjrTAmGhEqHX0KvDeASYByf6vuJ9fk8unlcI7Xar6WTc
         gCfRzowmcS2G6pG/jYTazEXy9hL/Mzw1gGy8Mu0Tb8GC41nqSIlUtFSjwEkDJz5GglA0
         rDaRsegZ4VDfAkMWFcWvNlMtz14NIUZLwHKZwoKQlKhcf46Cn8gqA+ynbvFi0bhn3l9n
         Fp9E3ksFNnkgJ2el+d18SdEVV7oVa5WVOFQGEBVJkqk3Ci96HLeKuwv6OrnVCa3E9NJF
         2tcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710732; x=1799315532;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m1XOx578BRA3L8zYXWgA99FdOR06Y4CJQlwax45Qcmo=;
        b=q8wKRTiy8Des1G+ChPh4QegiqRsUe66bTCIKkuFCh8X1nr5EhZuOVpOztbrmL4xQcG
         mfgM3sdsUTgvwgX6Yca66f/1Re5zGPtgK5WDDXdbPlqULPCdJarxUIWHDsfT2+mTcUEP
         MXT1CZNab0yLh/UfqkJI6hb6hWsUpuDnW1BCuBrFlfFEJn+oGXeoDuei4aqqI3k9mqeS
         fVwqIIZj8BhV5+mYmgfAvjxkh/5a5Fpr4FjyVp4br5eEkMhkLTaBrR58KIJ0bM3HFfSv
         aSuA499OdDzUJx+po9xc7vjf5cAfJcNNt+dc2m5pVcPfKzF2uGE0xUy20evKJlPaD3v0
         s8QA==
X-Forwarded-Encrypted: i=1; AL+hErG0+Dl1xQLqqV4rB0Pb82kZ5dk4gJqiUWdTGO5ZsoXGnVGet7GqmnUiUCgVtlbGnPvTlSl39BBNnvUvlG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4gS2661ZEiC/9VymUVZLrJzbuTm9K0BS321TiR3oYLkGf8IgX
	Ok0U+JszPCaY28Ju6y+rI6rNpdInupQUIdudWFp8BO8KFX9b9jq21ROd69JScB5gwoshLqvdzmy
	mP3Wt7daIpO+6Wb5jLYlseWlK/NlkEEU8+biRhCecZSbX3lqIIbPnZBJ4ipK0/mGD2Gw=
X-Gm-Gg: AZFdTZfPrEJYL2JaWvSOxAsJ8c13a1+nfynJn3dIesYrVWsNCJy6YcV+MmRAWy67EBe
	SsaL3Xkv2k54UlKkvX0rBS21RUw+fJ4tzodclXaWvkjkFNTN8IkgT/kajDDRDGs9CMEaPsbd//g
	Z+7+8uK3gXY74GMNqrDb3+XbQGVwO2OvyXqA5jjyEPoPIYVwE7vA6YB61g/WJcq7z0mHlstgx4W
	l+42lBcr3RO5UHQbDe1R86/8Pzmom3Y5Bjjp3SvsMOrFAAdyH4/zkuwXw5zabO176BQkQDLc5+g
	T0zfHHMCIrMJdMTywXqIrUnnQXwr59y2NB+6VDBP4J6pMCbGcAsMrShoNx2yXOUrd7SeST66lAs
	xkTlRS0Ef1Z6zKbHbgCmUjgkMMLwHnGTvokBFTrnouA2fXJn+ZqChdx0uwpkhF437IGCOzZA4KF
	b2/MY=
X-Received: by 2002:a17:903:3d0e:b0:2f7:1d68:7994 with SMTP id d9443c01a7336-2f7659e9d38mr169369905ad.32.1798710732004;
        Thu, 31 Dec 2026 01:52:12 -0800 (PST)
X-Received: by 2002:a17:903:3d0e:b0:2f7:1d68:7994 with SMTP id d9443c01a7336-2f7659e9d38mr169369695ad.32.1798710731449;
        Thu, 31 Dec 2026 01:52:11 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm239143735ad.72.2026.12.31.01.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:52:11 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: [PATCH 0/7] Add support for Gen4 ADC on QCOM boards
Date: Thu, 31 Dec 2026 15:21:53 +0530
Message-Id: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALklNmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI2MD3fTUPJP4xJTk+JQSXXMzI0PjxNRUSwvzJCWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgDtmQeNbwAAAA==
X-Change-ID: 20261230-gen4_adc_dt-76213aee987b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710727; l=3048;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=/xDol1Nc79YEOu9LHxW0U6O0fMAUvotvHy9prEXJAI4=;
 b=WBAcXXwXH6i9UcJ1y99vXG1Kb0nmthZtW+YaCp1w+S4NwpouPnttVw+JY14NnCEuqxHi99P7z
 QdMeQZ1NhoPCKYbagGltgt8HKMVOdXEPRL2IHbDQDV5e3mfsDClxD6h
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: -vWRJoejzg9l3eqLjLTzybVZhzsUMtO8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX0WGast9/Fpa5
 cYNEPMGykvAisov2unWmEbUXRi7JhI73e0YdEC9/GkVKpNeTzyFfjdWNY/kfsal8ZL1D02+gRNZ
 oKAzj8QNh+CyUbwzo3lDzDvGaMUik9U=
X-Proofpoint-ORIG-GUID: -vWRJoejzg9l3eqLjLTzybVZhzsUMtO8
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b3625cd cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LxGXP2qWqTv1f_SbipAA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX4YPjjvW18ljj
 fYTRoFNWCM3zyPY3w5gL2D2iS0zaC5gUZAQoZD2skIoHWhdHV+PxbYbVJDRh15Pwp0Icf1GoUnB
 jgK173WHOfyHP37piBK0BOYXQ8zKYh06ZTL5bcAT5oxroQKGhqt1nyxy6Ykgf4sh0ySEcp5rWxs
 2XHZ2oh7SJNZi7KwEWwjvSJob78H+RV+JgYJ6UgWswBpTQT5QBZb58YgWlNga8sf/nlPHgYp+9m
 2bRysfBM+P9V9M4s5qQfTKKap0Qr7J5QizNN6Kwu5hYj9i+bO591QcNa1rdjd6kyho3QOMewgpK
 J0yhiCQeVB6AiylYF/68puCKvXMJfwxJdX3iA9k8nkYpEVTDW7zKC6A3MparpWgj9MsXpNjj1V9
 Xa3zh9BFnXsA1PbWMolAdnYaT6VXiLVI+ftF6mhl6gALtHM2vQSlk/q8R1vqPyFSpM8WL6TbNZ6
 xcG9/J5HZGQZSo+XJCA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310039

This patch series adds Gen4 ADC channel macro definitions, and ADC
support in device tree for SM8750, Glymur, Kaanapali, Hawi and Maili
boards.

Patch 1 adds ADC virtual channel macro definitions, which are used in
the "reg" property of individual ADC channels and also by ADC clients
to reference channels. These are a combination of PMIC bus ID, PMIC SID
and HW ADC channel number, which are parsed in the driver to identify
the intended PMIC and channel under it.

Patch 2 adds the top-level Gen4 ADC peripheral node under PMK8850 with
four ADC channels for the same PMIC.

Patches 3-7 add ADC nodes with channels under the PMIC instances on
SM8750, Glymur, Kaanapali, Hawi and Maili boards, in that order.

Patches 1, 2, 4 and 5 of this series were first posted with the
ADC Gen4 driver changes in this series:
https://lore.kernel.org/all/20260731-pmic5_gen4_adc-v1-0-9c49b2eea6f9@oss.qualcomm.com/.
The review comments from Konrad on those DT patches have been addressed
in this series.
Changes in this version:
- Added common channels (offset-ref and vref-1.25) present for all PMICs
  with ADCs, in all patches.
- Updated all thermal-zone names to match actual thermistor names.
- Updated ADC channels added in Glymur patch to account for PMICs
  present/absent on Mahua, Kalambo and Glymur-sip/crd boards.

This series requires the Gen4 ADC driver support series at:
https://lore.kernel.org/all/20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com/.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
Jishnu Prakash (7):
      arm64: dts: qcom: Add header file for ADC5 Gen4 channel macros
      arm64: dts: qcom: pmk8850: Add ADC5 Gen4 peripheral
      arm64: dts: qcom: sm8750: Add ADC support for SM8750 boards
      arm64: dts: qcom: glymur: Add ADC support for Glymur boards
      arm64: dts: qcom: kaanapali: Add ADC support for Kaanapali boards
      arm64: dts: qcom: hawi: Add ADC support for Hawi MTP
      arm64: dts: qcom: maili: Add ADC support for Maili MTP

 arch/arm64/boot/dts/qcom/glymur-crd.dts     |  32 ++
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi    | 192 ++++++++++++
 arch/arm64/boot/dts/qcom/glymur-sip-crd.dts |  27 ++
 arch/arm64/boot/dts/qcom/hawi-mtp.dts       | 438 ++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/kaanapali-mtp.dts  | 372 +++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/kaanapali-qrd.dts  | 372 +++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/kalambo-crd.dts    |   5 +
 arch/arm64/boot/dts/qcom/mahua-crd.dts      |   5 +
 arch/arm64/boot/dts/qcom/maili-mtp.dts      | 380 ++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/pmk8850.dtsi       |  36 +++
 arch/arm64/boot/dts/qcom/qcom-adc5-gen4.h   |  96 ++++++
 arch/arm64/boot/dts/qcom/sm8750-pmics.dtsi  | 354 ++++++++++++++++++++++
 12 files changed, 2309 insertions(+)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261230-gen4_adc_dt-76213aee987b

Best regards,
--  
Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

