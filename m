Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363441;
	b=CC9oYZAMQiIr/mQAdBIZOOu29+LSyx/ZqS8KqgCynX4GMAN9VfZjuuPcyavBMZGnEMgo
	 EuHBr64V2rklz0Ev++ftm+Kf8vwNb7wZ45xYAmJs1u/rajTCOH7EiOsw7uAgmHlelsv5G
	 qINzjnCMTysTlCK4x9bwMM5l5hy3fbflhzFbIlsBMhP5iuoWrFpNeU14zYFp9/iEDdoMc
	 Qua46Gk1uP+xp2U2IReDY8LUZAXhxSL9Q2KSAxJVXPFjQmvAyru9+kdLmwocmaHAfUm4y
	 dHBZNENqJZl+s4DXeOlI2+aFBtxW1KcmMa6PnlYft3cvOEG5ppOaPJqiqSSklTbEtIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363441;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0xF8iA10msndCxBzzK1V1oxFmZa0m5FuYVE87+bESfA=;
	b=NTRc21rGKrQH1XRgJSDmGT/ji8UtsSARwShoRCX9rZVL7Oxb1Yt7xam3AbfytRoG+p+g
	 aE8ovwZyBk1Sg3OrZ+iP5B589WJLChNid1k/FhE1OFkon6rs7jmWPPgtcMqJtCbsNDn07
	 59Sb+uiB9+npzjWtZAhzIIUE8JHfOGS2t8cdIl8fBaUdoyiPehHio2IG05bmgVx+yqXRL
	 7JUBeWSQHaWV/SqApFRboLoVe4eiM0UxOhAQtYN5Z2f/UPoFJ/nbh2TK8t8aRSO4f9ffY
	 gRFVOKDUiBHezTiwOU48/A13gQlIMIDAQPWedlOq7ot9kZ4obtrVM3eIMc6M6NZI4LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=moe8PorQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Zjg3gKB/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12023606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12023606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=moe8PorQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zjg3gKB/
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45IbsZ2079575
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 05:50:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0xF8iA10msndCxBzzK1V1o
	xFmZa0m5FuYVE87+bESfA=; b=moe8PorQAvSGKXgecI1uF+UZB432alEzlFSe0r
	EiIP99a4lOLYr7YcJm49VwhTzfsWxnI4ZeNWeJ96FBxi0gj59eSn4B4HEJEt5+y2
	aVk+cgjZ3dEIjkw/cGWbWmWN0cJCKhDogtRwjKfitRzHGN/QDaVgeyCtqWXJxKa7
	urWTtj4SIex8EZ3Vf+meCrRoTPr5hDFR8Glik4gL5XP/7B+CUpbzMKw2oAKUGz4i
	pt946/jeN1cY5yM0UQo1fKlGpiG/RKebUJf2EZgdJZKjqCGztMwlZvOwp10ayk1E
	TfFvhsVcBlTfdZSb6Bl2UD2ieWc2081Qw3MDBcCaxDL6njsw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qg42t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:50:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so827484a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363438; x=1796968238; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0xF8iA10msndCxBzzK1V1oxFmZa0m5FuYVE87+bESfA=;
        b=Zjg3gKB/lB8YxnfC8DxkqHWuTFIjPw7LCzXLtBZkebs/kTVCwJ3tC55+vQKWFQBY7x
         DECskRnB7YeU0vVGJZJ/z/uI6w5bPNpCjL/Q56unZB+t/39QPIj2hV2GBg+FUUZZkbis
         jTcg6ADZYZR35yQFsQfR3pE1JSCxIjcj2dCaEcbv/IwtP1MpwBAhhV09N5kcsg/eVJ9H
         q7v9gSRfyeXzO9bjPVtVKqaWAA8Ybx1FA+nvFhPCTpdqHlox7awg3mjxCkJHP4sBgGOh
         HD4nKDpcHGsVE3w+C58UGeJPX58K56mk73iDooHE3ASqj+A9uTYGIoUV5Tkn21YegEp7
         vNOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363438; x=1796968238;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0xF8iA10msndCxBzzK1V1oxFmZa0m5FuYVE87+bESfA=;
        b=kwa+ai4xHIRTMDa8z+8NlK7bOVlYIZznb9kiLyrARX3Db+BEmmL6jF7R8+TZZlo0aF
         Wm2pUn7E3I0/PKEEdZUP5LxHKhByUTetBVRK69dQeuoeQ8o3Y16h/sY+yDL4IvqvHr4i
         xIEaU5Ox3xzM/QNK8EeoWzyL2sd1KAxmItFWlQ75/gxatZkuUJhrvMnrVfsM6U+Wum6A
         cZXZ5MGXlcJVQ86pxk71fbvbDqkOlcGKgyrzjNPlKvJx8rn4GCYqfAEYt7dRrf/M+axs
         bCMGyrz6LLx5DJggOD7+ApIOu4oXzvyhBSd8LOPynqAAMYAcMCAFtGPyQX5waAFBKd/9
         1yDg==
X-Forwarded-Encrypted: i=1; AL+hErEd/EkQlUDq6bEdGTLCuho3f3rfChFHhfkZ2NzraMz/Sr550q356EWbiNARlJAkEZyWqMruLwU1bDqgGvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Px5ZTUFHFN0ThsbTU+n89NGMzRY1DXl91CpFwOe7yjO9PC5+y
	SuURuaE5kHIaL9gGMgiEBHZgW4Frt7mGw5l4vL8a/jdmuFTZrC5lRi/UQVSDEh6nW+kHOqU6agc
	JUNCOeLoGj1kTlzU/T/4BqtX28gEIJ1sqoVp8jqGHlbp+5OQQms1xEd0XnW+GBHvFV1o=
X-Gm-Gg: AZFdTZfWQc/amThDrfFtBlcv7AGYi22wWdDSKJlJpyzHr6GJSNxzxUorJawLe9qJNz6
	9bOtL6Vg1AKU8cz5pkXEEfjNk4Wn3CIe0UTQVYgSJQcf+fELsJJJEhDND1xpKoYtVzDlK6QrZ2F
	2+G8iFiH7PzV86OvkUNqMeK0I1y9Gkin/YID90ERHJS8J5eSZOywl6shbnuGeTyl4zSO6pVqxAK
	XOcDhB4Km8Gm+V+LcjnBsA8TrxVytXZoXlM3JU+UaeVD8NAWoT3MO3DyjHI3pr3UVArxklCBE/X
	GIjOTspF80FBSEwXvoJ7pA2xl8RPI8rYbovj+oUGLiBB/zcs7TxGlSYl4QV6RGiF8vvK+sWuJWS
	2U7bQVDMNaGVULDKV/gQts3sJ1PAA1HYE8J5kDrQEBZW+nzZcQ5tu5Rue32DKqcFMRgKH
X-Received: by 2002:a17:90b:53c8:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b5e0691245mr840452a91.40.1796363437994;
        Thu, 03 Dec 2026 21:50:37 -0800 (PST)
X-Received: by 2002:a17:90b:53c8:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b5e0691245mr840431a91.40.1796363437541;
        Thu, 03 Dec 2026 21:50:37 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:37 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: [PATCH v6 0/8] mfd: qcom-pm8008: Add support for PM8010 over I2C
Date: Fri, 04 Dec 2026 11:20:01 +0530
Message-Id: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIlUEmsC/3XNy07DMBAF0F+pvMaVPX7FrPgPhCq/Qo1IHewkA
 lX5d5wioAtnFiNdaebcKyohx1DQ4+GKclhiielSg3w4IHc2l9eAo68ZAQFJNBV4HDpCySmCO5V
 5HFOeMCMSOFCmwDFUH8cc+vh5Q59ffnKZ7Vtw0yZtF+dYppS/bq0L3e5+C7pWwUIxwT4w5lXXG
 6/9Uyrl+DGbd5eG4VgX2noW+JMoobwpQZUs08KDZb2U3Y7E7iRGmhKrktYieBqcMgp2JP4v1Wl
 KvEpccO2Mpa4LfEcS95JsSqJKQoK0hipHetuQ1nX9BuBaIFz1AQAA
X-Change-ID: 20260915-pm8010_i2c_support-3062421372c3
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=4809;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=8BG69mli0YPqEcjDq81tlUV7ypJ7hvYggtXwOY9q8tE=;
 b=xANAGG++MsTWGzEuWII5oN8ePNe9j49qzDtwdbir1kprSMwx7mhSNovkTpVDtu5lBgdrMcE6q
 oqZegP81QrLBmN4+RzXjOAYnR+gFPRLqXzweYk/PHfupMsTlpVY36tb
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b1254af cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=ym9mYhtHRTPdRvi3qakA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMiBTYWx0ZWRfXz2SnHgpDvzFU
 V3Tw/gsYyJtYkny7Isw8VzAepI7iK9YuIHiJ12zMxNGEYPa9CfmX+W6HJCVsReDfvpMAN0kkNQV
 DGywa6ZnxYmTN7/l9twXrXw6Qf/Ykvc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMiBTYWx0ZWRfX1PIsI51LtTQH
 yqSyokfEEXs4dSyDn40xbPbUUXQySFOkFyL5yAnWpWSuQAaKhu1q3KSElM/hAwhDdyFZw5sKh4N
 MmCRVgqVNgVc4yVYyTULT5HN+Swm81EKs9qnxSYByJ1mRkB/Q/ZWKTFYsSp8tjc/SKE2WX+ZzB8
 4AzlJf6z0MKnX2dTFColdt1Zlp7TBksW249Oc+0MJGmQhn1LX4fKyTXNTvPUZd4N3HiQ1R4VPj/
 6NpUT0JPTL5F/GhRrKU19V1zQp9kxET/CRSwhioBvfYHiwttKGh5bHLDuxS9Zcw7Nl0WbiNEFvj
 HpHP8y8c4zhfKbOjFcNLzpcTx0Ujl+wE2cGGgFCMlqLffuf1osVo032SdWyAlID7l+peN85eC/e
 M545O5l+fqoBSKe+BhwjkEthnEOO/tpNLeDChESMA8U69hj92tqJSCCnQv3DiRmojwsjNG/X/wj
 iithVudRamElWK/GmsA==
X-Proofpoint-GUID: Y25lLqg2vg-oXEAXoCx7Q50SIE6HDAi8
X-Proofpoint-ORIG-GUID: Y25lLqg2vg-oXEAXoCx7Q50SIE6HDAi8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040022

PM8010 is the next generation PMIC following PM8008 and has similar
functionality, providing 7 LDOs that power camera sensors and associated
hardware, with some differences from PM8008 LDOs. The series also adds
support for skipping interrupt configurations which is needed to support
SoCs where the PMIC's interrupt pin is grounded, such as Glymur.

Patch 1 adds the new compatible string for PM8010 over I2C

Patch 2 adds PM8010 LDO support

Patch 3 adds dt-binding macros for PM8010 regulator modes and updates
documentation for supported modes

Patch 4 adds mode voting support for PM8010, which is not supported on PM8008

Patch 5 drops GPIO support from the MFD driver, as the GPIOs have fixed
functions and don't need SW configurations

Patch 6 adds PM8010 support in the MFD driver

Patch 7 updates documentation to make interrupt configuration optional

Patch 8 updates the MFD driver to tolerate a missing interrupt

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
Changes in v6:
- Rebased series to for-mfd-next tip, fixing merge conflicts from style changes
  in of_device_id array in drivers/mfd/qcom-pm8008.c.
- Made a binding patch to add mode macros for PM8010 regulators and documented
  them, as suggested by Mark.
- Updated mode voting support driver patch to use new PM8010 mode macros in
  pm8010_regulator_of_map_mode().
- Link to v5: https://patch.msgid.link/20261116-pm8010_i2c_support-v5-0-5626ba17c0fb@oss.qualcomm.com

Changes in v5:
- Corrected value of HPM threshold load currents for L1/L2 of PM8010.
- Link to v4: https://patch.msgid.link/20261111-pm8010_i2c_support-v4-0-4549cab1c8e4@oss.qualcomm.com

Changes in v4:
- Made following changes to address Konrad's comment to implement mode voting
  through load currents set by consumers:
  - Specified threshold current values for HPM for LDOs supporting mode setting.
  - Implemented .get_optimum_mode callback in PM8010 regulator ops.
  - Assigned PM8010 regulator ops only for LDOs supporting mode setting
    (L1 and L2 of PM8010 right now).
- Removed ops member from struct pm8008_match_data and in probe, checked
  hpm_min_load_uA in place of removed ops to identify LDOs supporting mode
  voting.
- Link to v3: https://patch.msgid.link/20261030-pm8010_i2c_support-v3-0-995ed1ec7a72@oss.qualcomm.com

Changes in v3:
- Updated commit message of mode support patch and added regulator ops in match
  data as suggested by Guru.
- Updated pm8010_regulator_get_mode() to read LDO_MODE_CTL1_REG instead of
  LDO_STATUS1_REG as suggested by Sashiko.
- Added NULL check for of_device_get_match_data() as suggested by Sashiko and
  updated TYPE_PM8008 from 0 to 1 to avoid confusion with this function
  returning 0.
- Link to v2: https://patch.msgid.link/20261014-pm8010_i2c_support-v2-0-b395d2b3f668@oss.qualcomm.com

Changes in v2:
- Simplified of_device_is_compatible() call in mode support patch as
  suggested by sashiko.
- Added a change to drop GPIO support in MFD driver as suggested by Konrad.
- Replaced match_data parsing in probe in PM8010 MFD support patch with enum
  identifier and switch() statement as suggested by Lee.
- Moved interrupt configuration from probe into separate function in missing
  interrupt support patch as suggested by Lee.
- Added MFD cells for no-IRQ variants of PM8008/PM8010 and updated probe to
  use them in missing interrupt support patch as suggested by sashiko.
- Collected Rob's Acked-by tags on binding changes and Oleg's Tested-by tags
  on regulator driver changes (not on MFD changes since some significant
  changes are made in them now).
- Link to v1: https://patch.msgid.link/20260918-pm8010_i2c_support-v1-0-de33d78fad9d@oss.qualcomm.com

---
Dhruvin Rajpura (1):
      regulator: pm8008: Add mode voting support for PM8010

Jishnu Prakash (2):
      dt-bindings: mfd: pm8008: Add mode constants for PM8010 regulators
      mfd: qcom-pm8008: Drop GPIO support

Konrad Dybcio (5):
      dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c compatible
      regulator: pm8008: Add PM8010 support
      mfd: qcom-pm8008: Add PM8010 support
      dt-bindings: mfd: pm8008: Make interrupts optional
      mfd: qcom-pm8008: Tolerate missing interrupt

 .../devicetree/bindings/mfd/qcom,pm8008.yaml       |  43 ++++-
 drivers/mfd/qcom-pm8008.c                          | 172 +++++++++++++----
 drivers/regulator/qcom-pm8008-regulator.c          | 206 ++++++++++++++++++---
 .../dt-bindings/regulator/qcom,pm8008-regulator.h  |  19 ++
 4 files changed, 370 insertions(+), 70 deletions(-)
---
base-commit: 93360adf279353f5518e4afdc79a67c256dd352a
change-id: 20260915-pm8010_i2c_support-3062421372c3

Best regards,
--  
Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

