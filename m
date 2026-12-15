Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336546;
	b=G3AYucY5E3ri7VUvr07YgENvPBghfRCaBzH2trrMcQduzp8D2x40JrF2ZJEzujb0u7N7
	 67DqWKwJ7uDBG5H0XGimzPgYRNxlxKdMtzuCz86czKbf5RymkthPoVEIPhO97+X6114r/
	 zx61OYmXbBzDaeEHs8Qml4irbiz608UgT2ZUC1xUDUhTF5MFaoA90IBKe4RVOWsD+BgcT
	 XnDqtqIC1BWJKKAvkF+I6iR9urD7fcpCfYsfqRELuao22/GGcuEn6PemGHV3VHP8zfGZI
	 Sd+W54Ve/j1d1giyBCSWmgRPGiKAXJTwiA5DskEFKZlYKQ65iuuwmQ2J/PUl9wPFgww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336546;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r7/0nz2ZrG4ZwkP3I0S4cLYVnFCY5mSjeFFX/vh+Azg=;
	b=HXBq/Bi1ZAUGIGfxH4uZ3aTgtIJ1GmpkfQ7dr37RmGkXJVYwboKnUhLw60InPGEAOyeW
	 jq00dnleXUIsh+/+E6R8pnZ7trvdVeXRiOK4m5DjNRpjXBtkiph+zSIk04P9GzMKMgmVQ
	 0gaLnEEiClzW8LYU4ARdwgMpELaJMPC/OJESR27cI0i6zsZjMdHeGGJqKstC2zDpvOoH8
	 thcAFPzUMfjOzUalQ9FigqCIaG3CBUygHYHsa/X6aax0t/ccKcZc4L2qVzvI+OscGuZAn
	 3xM8E1TlSNMCZugHYX0N4GlsH5zgQTFmnteS44+mCQ8tH1AAFaKMdLHtEGgHz16YoeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RvhRjeI0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5mhEVkv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0C7606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC0C7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RvhRjeI0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N5mhEVkv
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8n1Yk2170125
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=r7/0nz2ZrG4ZwkP3I0S4cL
	YVnFCY5mSjeFFX/vh+Azg=; b=RvhRjeI01dpXIliwNGbm2x2+IPCfMFT23elE6N
	57Gt0i8NXr/4Iejar9qOoiTpTmpXAqxYJH80JrawRS58Y4mAkyIImNwtTmphLuU8
	Jft1DUUqYzztwL+jjncLQ2ePq5hm0p3IiYctKFo5jq+E0tZb73yjjLKbQ2ibO/2U
	uCZRaeDZDNDHZ/HbWtV38KeBK8Zu4Amal0gscehInfuozc97akyOVi9+ZJlzbqdC
	RyMDk+Fcs6sOHFzHsiE57hVswypa3foZiLLc5D+gyYErDJQO2zfLd1JxSvz1r8Id
	hUZK4ojaQd8djJPVRGFnXXiDuiWW3AXGzjRNetGC3EJThTfA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaa9nx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:04 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so622440a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336544; x=1797941344; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r7/0nz2ZrG4ZwkP3I0S4cLYVnFCY5mSjeFFX/vh+Azg=;
        b=N5mhEVkvFvUiieJXWkOoWHxR9LKrePW1yBhlQwudN1ClzwBOjuZCKTiIxa9E23aWL9
         yGgnFrdAuiduyQhQOBitOyXnKRNhHDxllmaQOi9GV+rBekLMHBjoEEYJLia7rO5jvJUb
         vNFDBWOLlwWZe4gtMnQLpRXxLoDyJA/sdxgjUgEtK5tk68DoqHSMAsg29itrfubIc3oj
         mEYI3IZeoVqDqPvsxyttcBqvq0bHF+WMw5lv5NxEdcczIVw1olnWvBWORNXnKCadA6yx
         0qalIIpNS4EaRxWCbIwnTtF1TknijZ95mCYfYvxinEi3c5L2t2Sk0w+bw8DVfwbEVjmX
         CtJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336544; x=1797941344;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r7/0nz2ZrG4ZwkP3I0S4cLYVnFCY5mSjeFFX/vh+Azg=;
        b=fvMKRZ9Y6DM+IiWqVRdrL0ytLaogFzym/bjPCRZOjXcyj37Uknefjzu58q/Pg5iOLh
         xrEF19kyBVZgeZiWTl5kDNHtFOibG8xcW0iMMKuNSXwfOaYjJ+5ib8jZ7Jx4h61SvIc6
         bab6DyGUI/V8P8MYL1xB/gfh5VUK3ZqM2skXldWEmzOzEN5FxhjfQCQqnhQm4Q3lZKHn
         jWkuvyWxmdd/5DjYmuHExYwDks8Czzhj5WNIbn81zQTMZb6DJfR4ak2o//ll14oDqsO5
         Bsxm+2NTM2ghoIbKDUQVwfqJpsnfSj/Qx43uJPmGLF7kep9bHnV7FjyCbtBymGuDfjaB
         PshA==
X-Forwarded-Encrypted: i=1; AL+hErGLMUdAdY4EIkbC+yRU0GPbWoB6NhqacRlsFCgi3TX0/iReV7pcUkzIIMsfrIHS2lq3np7JV40MeugiixU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY+9TBRc5hFTWVLPPgjs7VV/dJXxg6WfXhNuTwtaVVSjh0U2QR
	Fp7Z/ua1Q2ru2U5HksG2l8Ke+bhPQjljX9vg2PnYJTBHbKpCGgz2IhhZpcgYx+RQn9KbvSNJwMg
	ystPtOqNM+X0WS0WNLeceJtZNv26cm8JYhpeeM/Rf+RATS1RswwjLE9OiKdavzimJBYg=
X-Gm-Gg: AZFdTZdSsnXqpEXdJ33h34+mHRsFRvcByuoZlBwZWAjOvFuGUreuKg/8hgO/R/8krGX
	t0LH0rRhMTTTzTW9oBRN3RiouPWBizJ2XFxyfCnpKwviho+ZZme6P6NjqspAfCCnYxy5yJ7vTqV
	93V0EVapqXMs3tUNP1PtoivOgoGUYsRicnYgKm0ekVJKZkwb+TFRrz6FerxnG6IoDZopdfrVs3f
	yNs0bOCCHN2QAW0waUID3iMzvN5lRFEz1o0RdA4y4pBGXHiTd7THo8+v+HJ39EVG1IqypSkUU28
	HkevW7uNyCuR/0S+AaUKKkLItB1c7KldcahbaAX19x4x9DfD1LXoumLs2GBFNE04F9CtnJVG/OR
	+oG0pNHb/wPNYn0Za/RoMHp/xmOp8XW6Xt31d2ytG38U9SFtbHiso2F+Pn0bPDcPNdq0rFqpz41
	Jif7w=
X-Received: by 2002:a17:90b:4b84:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b931b15ea8mr1777284a91.34.1797336543437;
        Tue, 15 Dec 2026 04:09:03 -0800 (PST)
X-Received: by 2002:a17:90b:4b84:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b931b15ea8mr1777244a91.34.1797336542886;
        Tue, 15 Dec 2026 04:09:02 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:02 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH 0/9] Add CAMSS and S5KJN5 Sensor DT support for Qualcomm
 Hawi and Maili
Date: Tue, 15 Dec 2026 17:38:47 +0530
Message-Id: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIANAtIWsC/yWNywrCMBBFf6XM2oE8ShV/RbqYpFM7YFrNpCqU/
 rvBLs+Be+4GyllY4dpskPktKstcwZ4aiBPNd0YZKoMzrrPWeZzoI5hIHoKRkioORdFzZ0Pr7dm
 Qgzp9Zh7l+8/e+oMzv9ZaL4eEQMoYl5Sk1LdLiN5YN7o2Qr/vP9RLhaOWAAAA
X-Change-ID: 20261123-hawi-maili-camss-dts-3e61b43170a2
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336537; l=4145;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=zO9w8q4fC9yZaptLLQQuNdWGoTcWkWDm09y6AgZ4ISQ=;
 b=jdLieIGnrZN8gUCkG0kzBjS72bbMSzvcK9//bvxL1IiZlD988E95vkFZ8eEgtFGgvuMgu/lyP
 YYVmstnkf7eAQIblF0btsMb2Ddo74q48HswjlXXd3SLYcOTC+9JbLdO
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX/iXVpYzDaDGt
 LXdE/FZedgsdU/R++es3+czZCmUOAKdSOuNH7i+K2I6z6jETk7ZFaNlTOtgwX3Si5HhSPlB3s2m
 E3fXaX0VPG7z8itV0A2wVCgCwqTxdjk=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b212de0 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ETi28isEjJcgAAb20b0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: rGnqQhW1eFMdHucXYPxIZNeRoYergYOy
X-Proofpoint-GUID: rGnqQhW1eFMdHucXYPxIZNeRoYergYOy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX5KvGGVQnTY9c
 vAjmF6jEC151yLepwWrfR2Kse8yyHaOQA2YaLMd/7gv4/R04NAsc8z+y7IATDojVTVFYekKokns
 HZ6LaHHPIXl8fKK4VchuUkPeLJV32MCaZHa0yc5kYzY0tHv08p/IAJhaCTL7KUbZEqKv/3/Ak+u
 tYMJMcZ2WdHUumM//aEaUzQCwaB0P2/j+UHP/rDf51DrAUEePPEAlaGeJWHM+Na/yGnoIUwyGjM
 w3koKMGrQztkE1LDWyqx6n/hs5wnzUA0lTp4XcqPytU1WEHFZNqyE1So4m13Wr9Q2enzF7OBi4/
 52z7JN10DC0PvbAQf43JqI0LnmgYyn99PTa1KInUFY6mF6T+h+VVSCNZwOB3PnqE/HWVf0evVUx
 I+RHcAH+6JSESg64LIIeIMbXrcAbM222UkVkyPSmiBSnRyIV4aFIdFLJobh7mEDA3Tif+IN7PTi
 jMDeY1KxApV9AFrWVdA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

This series adds camera device tree support for the Qualcomm Hawi
and Maili SoCs and enables the Samsung S5KJN5 rear camera sensor
on the Hawi and Maili MTP reference boards.

On Hawi MTP the sensor is wired through CCI, requiring three CCI
controller nodes to be added alongside the CAMSS and CSIPHY nodes.
On Maili MTP the sensor uses QUP I2C in its default configuration
and requires no additional rework.

Tested on Hawi MTP and Maili MTP using the S5KJN5 sensor with the
following pipeline setup:

- media-ctl --reset
- media-ctl -d /dev/media0 -V '"s5kjn5 0-0010":0[fmt:SGBRG10/4096x3072 field:none]'
- media-ctl -d /dev/media0 -V '"msm_csiphy2":0[fmt:SGBRG10/4096x3072]'
- media-ctl -d /dev/media0 -V '"msm_csid0":0[fmt:SGBRG10/4096x3072]'
- media-ctl -d /dev/media0 -V '"msm_vfe0_rdi0":0[fmt:SGBRG10/4096x3072]'
- media-ctl -d /dev/media0 -l '"msm_csiphy2":1->"msm_csid0":0[1]'
- media-ctl -d /dev/media0 -l '"msm_csid0":1->"msm_vfe0_rdi0":0[1]'
- yavta -B capture-mplane -c -I -n 5 -f SRGGB10P -s 4096x3072 -F /dev/video0

Also tested on Hawi and Maili using libcamera:
- cam -c 1 --capture=10 --file

Sanity checks:
- make -j32 W=1
- checkpatch.pl
- make DT_CHECKER_FLAGS=-m W=1 DT_SCHEMA_FILES=i2c/qcom,i2c-cci.yaml dt_binding_check
- make DT_CHECKER_FLAGS=-m W=1 DT_SCHEMA_FILES=media/i2c/samsung,s5kjn5.yaml dt_binding_check
- make DT_CHECKER_FLAGS=-m W=1 DT_SCHEMA_FILES=media/qcom,hawi-camss.yaml dt_binding_check
- make CHECK_DTBS=y W=1 qcom/maili-mtp.dtb
- make CHECK_DTBS=1 W=1 qcom/hawi-mtp.dtb
- make CHECK_DTBS=y W=1 dtbs

Currently Depends-on: I2C/PHY/CAMSS Bindings
- I2C/PHY bindings: https://lore.kernel.org/all/20261127-hawi-maili-camss-v6-0-0f4844eb63b3@oss.qualcomm.com/
  Status: Waiting for maintainer pickup
- CAMSS bindings: https://lore.kernel.org/all/20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com/
  Status: In review

---
Changes in v1:
- Rebased on next-20261214 [Resolved conflicts]
- Not an RFC anymore.
- Split the DTS and defconfig changes into this separate series after
  sorting out the multiple binding and DT dependencies. This series correspond
  to patches 7-14 from the RFC series.
- Patches 1 and 6: Rebased on the latest I2C/PHY and CAMSS bindings,
  added top-level CAMSS nodes, introduced Hawi-specific CSIPHY settings
  because the Kaanapali settings are not compatible with Hawi, and used
  Hawi as the CSIPHY fallback for Maili.
- Patch 2: Sorted CCI pinctrl entries by pin index and replaced
  `bias-pull-up` with `bias-disable` where applicable.
- Patches 3 and 7: Sorted MCLK pinctrl entries by pin index and
  increased drive strength from 2 mA to 6 mA .
- Patches 4 and 8: Dropped `clock-lanes`, as suggested by Bryan.
- Link to RFC: https://lore.kernel.org/r/20260923-hawi-maili-camss-v1-0-cbbb42e534ef@oss.qualcomm.com

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

---
Hangxiang Ma (4):
      arm64: dts: qcom: hawi: Add CAMSS and CSIPHY nodes for Hawi
      arm64: dts: qcom: hawi: Add CCI definitions for Hawi
      arm64: dts: qcom: hawi: Add camera MCLK pinctrl for Hawi
      arm64: dts: qcom: hawi-mtp: Enable camera subsystem for Hawi MTP

Nihal Kumar Gupta (4):
      arm64: dts: qcom: maili: Add CAMSS and CSIPHY nodes for Maili
      arm64: dts: qcom: maili: Add camera MCLK pinctrl for Maili
      arm64: dts: qcom: maili-mtp: Enable S5KJN5 camera for Maili MTP
      arm64: defconfig: Enable S5KJN5 camera sensor for Qualcomm boards

Taniya Das (1):
      arm64: dts: qcom: maili: Add support for cambistmclkcc and camcc

 arch/arm64/boot/dts/qcom/hawi-mtp.dts  |  73 ++++
 arch/arm64/boot/dts/qcom/hawi.dtsi     | 649 +++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/maili-mtp.dts |  74 ++++
 arch/arm64/boot/dts/qcom/maili.dtsi    | 445 +++++++++++++++++++++-
 arch/arm64/configs/defconfig           |   1 +
 5 files changed, 1241 insertions(+), 1 deletion(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261123-hawi-maili-camss-dts-3e61b43170a2

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

