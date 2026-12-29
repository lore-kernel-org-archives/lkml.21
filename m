Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548100;
	b=oH1VgkpA1rETiD23REJxJvk3J47sKmpgXKoX4SJ7Ens7fGq6fpBq6IAdCrWRf4eI50YP
	 jbtChX3oE98Im86hnhFO4WfCYXguSLGzmdPrNp+EzLeIK6l6IDoRvAQqqr+SmDl1Bocas
	 L64sCHBeavhT0a4nzRlruc/keEYE1ILdrK4Ha1ZBZRvZeuKjZpap3myQ/UAimcYaN0SP+
	 JYnhzipqaqe+m4PTm0xg69J7KJQvMjheTJ7WtPd4CxhOv43zASAxvq7so+ZpYIxAwN06e
	 3Wy4dFR8GjyM4WmEFT+Pnad6cEjAV6uV1QTFj/uQ4pFjqz+2PiFDoluZUSOFaCTmlCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7bV5tvf8vyLcGI1F2Qy8Vc61/Kh3j4SYmGIZjqm7K8k=;
	b=hpxrx6ueiBYJBPeduLD2Csy3xdv48wdc/DiOGaXd4b7wEZM93RD7I8XGow+8u4QGWsId
	 ltTUIZA7Gd5ZW4+fMNXPOBsHKxk5iH2NkJA3Go93fmMrogf1hXye19y4rKxkiL77WCIPh
	 Az0ve1fGCpZGtKSfVJRybDAJKHLBj6TlQEd5EGfkSfMgkzA0+7xFgPz03z65O14h0zgER
	 hgiuRMPjpaGUrVLsIodsizCdM7b347G1b2wOjTEr9paZqC8qcY2uQroD3SQ53qce4sjUO
	 +xw1ZvhorNGBRp19KuBoco/H8pmurd0y8Pif74sdFpa6v0RCMiuw3+VA/FMNGo7xnKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p3MImO5q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AZN+L8AL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889A7606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 889A7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p3MImO5q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AZN+L8AL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBl6l6076262
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:41:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=7bV5tvf8vyLcGI1F2Qy8Vc
	61/Kh3j4SYmGIZjqm7K8k=; b=p3MImO5qDTgL5XEN7vUbak5lumyVlgTrlDFM7C
	H31ivo4eNrWHombXEK6cYu6fCyrMGd1SPurX2SOZePcwxScGfLFX9ljtKSDMOBOM
	BQZfYXs6sp0/Wba22HNodhygC+ZmDTJ652bWRioSX2N0v8DNht5MXPAyJK8Zbkyj
	RO44SF+Lfj0j8y5hPNRBv2MdgL6W30mGqvAglzjYACamk+bSTvNjhXDKtBIySrsK
	dvF2FqgIAzaZv8if1HKctfEzcPgKWu+ZABJbwUvapl+pKBTNVKt1x+kgGBGO841F
	w1vShuhYXZrqitbsPQIge5gMNkqcnaQ4YLmz4BkEXHFMBm3g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jupgn3wpv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:41:38 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbfd324fd9so4281739a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548097; x=1799152897; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7bV5tvf8vyLcGI1F2Qy8Vc61/Kh3j4SYmGIZjqm7K8k=;
        b=AZN+L8ALlMwf3RyEJw4YZ66mb8/ZjUy7tlamQp3QA4KmeGgi53KUtanGnTY6kjpsSn
         ynp9/QCKAKgUwjBeV4OJny3HAtYpsbLFDeIh11CyBcKw5tLKQMDaFdUer14Dxp4bYEYW
         /UrnUjoLkvClqIftJmhtDeCd9qB7z3zV+bi+ipW9PYeQ9QNSkgbwpBE4qLHWzeQENnvF
         gsLXw/FQ+YX2zxp7jlzP8icoj1hUe+18yEVBd+EjFd1uaIrL+CG0J4QWgvX2DRk0m+hN
         FhLneBmddQhbHw+Jqdg3VDI0pLJgHl4nksEQ7ECRiW4u5sxvdbarucMptQ9mSSg4JrWj
         H9Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548097; x=1799152897;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7bV5tvf8vyLcGI1F2Qy8Vc61/Kh3j4SYmGIZjqm7K8k=;
        b=S1UVL+WCavN8Q3nVApGLTMYBM45+nDhCB69BX+UD4Yt16TgAiZcDuGyBk1JaGQsdCA
         AW+8xzulza4wfGYUYHpADd1IYW8YFWVzawYZ9TsKqLJgc4Te5iI9odlFn3JUiqmQ3KwP
         LDtQ6rR7qn/R7k7m3f91WBu2iCGUjzpctTLocITAoSrspzon969J4kxgJfHw8t+28G5O
         JgcxRxMX+zSCz+me6r4xOyOfztTIbgbZarxpgsI9WIkXuqPT7XaCkg2mpwWTrvUkwjw3
         RXd4XIUYzELOBSpBoWHlbYDERTJiB/3ZSYeXLRZSk+zipUgztbufOwAllxOVKjyqDAoS
         m19w==
X-Forwarded-Encrypted: i=1; AL+hErGWKR2MhvrPQrq1fwd4wcNbHWgDnX7AAB4mcg/UWbQAK+wBZchoHUbmh8A01pMOc396r/yyf/Jwl11dpS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl6sN69/fiwErGf8YdgeVnqp/SVuLxiPxUowQ62N+LvOzp8PMD
	T+xe/IbtxgjGZQV8K61rzVfVrq/FS2NYU36Pvu7MxIQc8hJWDNd5jTLr8y9VXjeLe3f/T/xsuzX
	M/NX5Ohuii8YdlxqFBObI0aEb2v+Ar4pDtFcDiVVrgwN0ATZDAg/0V1i3WfUdzJERBsA=
X-Gm-Gg: AZFdTZdsxC0FRT3JDQ0rA79FjGByjzsmNhZqnE/t/jzckdVWdXJmKdr6t4hzTD4A7u3
	VpeuQLirWk27S5EWEv1GoPp0NZ8mnei6TSBfZYmLhSvdghMQqCuNv1LHe7V4ewMDwUV4Yq1QREC
	842rDSOVwZA9sTsk3ku5hAOhvBWmNWgmhhXJ99tpBDwdM55rFBzFL3BHFFO5du1ZbKPsJEbjCTL
	35CDc5glOOIyHFSdk65WEzhMorkdohl+Gw2kxJ5yh5RimC7jYcMu9wLAg7WSCh2Q1Z60b8JYHYS
	npmGqJ5XhcNZ0IbhkeaOU2NpKnToAMxfORqC6vSmWk0JMUmdA4441SOMGMjh3ZZaNpccgU5vEsE
	l+WARCp+6n5IuaX5cXrJLkAhAjk4CVm1GJP5RsyJP1iwYxK7n6p6c/tKQkwrNCrizIiF4kq/98l
	vEMpE8c5HUPMIX0A==
X-Received: by 2002:a17:90b:1347:b0:3bc:522c:f7e0 with SMTP id 98e67ed59e1d1-3bc522cfaa2mr7705453a91.7.1798548097130;
        Tue, 29 Dec 2026 04:41:37 -0800 (PST)
X-Received: by 2002:a17:90b:1347:b0:3bc:522c:f7e0 with SMTP id 98e67ed59e1d1-3bc522cfaa2mr7705437a91.7.1798548096557;
        Tue, 29 Dec 2026 04:41:36 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:41:36 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Subject: [PATCH v10 0/8] mfd: qcom-pm8008: Add support for PM8010 over I2C
Date: Tue, 29 Dec 2026 18:11:24 +0530
Message-Id: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHSqM2sC/4XSzU7DMAwA4FeZeqZT7Pxz4j0QmvLjsiK2lmarQ
 NPenWQI1kMqcojkyPkcOb40iaaeUvO4uTQTzX3qh2MOgD1smrB3x1dq+5gPGmSomAXZjgfDgO1
 6DLt0HsdhOrWcKRQIXGPgTb44TtT1nzf1+eUnTmf/RuFUpJKx79NpmL5uZWcoeb8FTK3ADC1rI
 3EetelctPFpSGn7cXbvYTgctnlrSp0Z/yRgIKoSZslzKyN63illViS+kDirSjxL1kqKQEE7jSu
 SuEt5VSWRJSGFDc5DMCRWJLmUVFWSWZIKlXegA+v8iqTuErJ6n1SRZBAgFIGPa2/SC6k+HLMuf
 ULjyEWvgfSKZP6XTPm7EEBGQTJouSLZpVSfJ1vmCaW0zAChqknX6/UbCX7GWB4DAAA=
X-Change-ID: 20260915-pm8010_i2c_support-3062421372c3
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Adine Vikash <hello@adinetech.com>,
        =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=9517;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=iOalYHadnW47iYh7uw+NyiGjDJt947G7NxSr5WFbHlI=;
 b=VS1VAjcj2XRvbrOznHTGjOQuDS7gK0P7OjYquZ7m1+AJ12EW6abVTv8lzeiYh+kHDIHnkWD2a
 Jk1vc/bzsyIB3U1tm8v3impmol8reG2FmjcwqatizyKaMNv4N+M5tpJ
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX1ldI/wXZi0CF
 ybswIIth8zdHa+0g0FkBltJJoiexrj6TCqk0qJqQ3dc10VYpZd1qWTWCpHW9JG6eRkLc/UUisox
 gVEcp6COQLxzA1Lwfq75cxCvb+NZFL8TERiOcAiU2e1/I5cFG6sgy/3CgSTESd0YZ2+QHg0rQuc
 5TSuD9SOnor/qP2aj4Nzk83vuBOxWuS3oryUrOZd3MZ3Jxn0AijBD1Nvo/N+MlyyfWqJhKChpWr
 wql9gYlZjneBEqxN3xyG+RcMuSgroRj/otOGb0UHbqysua0R3IfFaPn/J4Nu3qJS39J7+qiNDQi
 uILXVlCFwZEPvh/I5Fnm5154X6Yt0NxolyAgVxfuJBIKutdspPl+T2Zzu1cUHyoJsWegyzO6lNQ
 rP0vLbzxf0/mfZR+QrIFhGAeU9WVwZwOQeNPw5AGyuRxU0C9HWrYCChywbxHsLuCFqspX3GEhUh
 jXu8znYj0haugihTZSg==
X-Proofpoint-GUID: sFyp8HAeQHl9Q53H8kZomeSQuqJoPwrZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX8AChR5nmCyE7
 meSoEr6WbY70FTimPd7tD9TrMFTl/9jaSn0D7Veun7nEhXNjwpTQ0m950dB549mqCkQYCJRkLW4
 yeUKEO0KHk65fGP5QkWpEGSzF9uMMp0=
X-Proofpoint-ORIG-GUID: sFyp8HAeQHl9Q53H8kZomeSQuqJoPwrZ
X-Authority-Analysis: v=2.4 cv=W96txhWk c=1 sm=1 tr=0 ts=6b33aa82 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=OC-6_UJecf2igzqHyBYA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 suspectscore=0
 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

Jishnu Prakash, the original author of this series, is no longer able to
continue it upstream. I'm taking over as the submitter for v7 to carry it
forward; thanks to Jishnu for all the work on the previous versions.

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

Patch 5 adds PM8010 support in the MFD driver

Patch 6 updates documentation to make interrupt configuration optional

Patch 7 updates the MFD driver to tolerate a missing interrupt

Patch 8 updates documentation to make vdd-l1-l2-supply conditional on
LDO1/LDO2 use, needed for boards where those LDOs are unused

Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
Changes in v10:
- dt-bindings: Make vdd-l1-l2-supply conditional on LDO1/LDO2 use (new
  patch 8): some boards don't use LDO1/LDO2 and ground VIN_1_2 instead
  of wiring it to a real rail, so there's nothing to put in
  vdd-l1-l2-supply. Mirrors the existing interrupts/interrupt-controller
  allOf: if/then already in this file: only require vdd-l1-l2-supply
  when the regulators node actually declares ldo1 or ldo2.
- Link to v9: https://patch.msgid.link/20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com

Changes in v9:
- dt-bindings: Add mode constants for PM8010 regulators (patch 3):
  collected Krzysztof's Reviewed-by.
- dt-bindings: Make interrupts optional (patch 6): simplified the
  allOf: if/then/else added in v8, as pointed out by Krzysztof:
  - Dropped the explicit "required: - #interrupt-cells" in the then
    branch; the common interrupt-controller.yaml meta-schema already
    requires #interrupt-cells whenever interrupt-controller is
    present, so restating it here was redundant.
  - Dropped the oneOf of interrupts/interrupts-extended in the then
    branch in favour of a plain "required: - interrupts"; dtschema's
    interrupts fixup already treats a required interrupts as satisfied
    by interrupts-extended too (verified this still passes dtbs_check
    on all 7 in-tree qcom,pm8008 users, which all use
    interrupts-extended), so the explicit oneOf wasn't needed.
  - Reworded the commit message to explain the rationale for the
    if/then/else (interrupts and interrupt-controller only make sense
    together on this PMIC) instead of restating the diff.
- Link to v8: https://patch.msgid.link/20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com

Changes in v8:
- dt-bindings: Make interrupts optional (patch 6): also disallow
  "#interrupt-cells" in the else branch of the new allOf: if/then/else,
  alongside interrupts, as pointed out by Sashiko. Without this, a node
  that omits interrupt-controller could still declare #interrupt-cells
  and incorrectly pass dtbs_check.
- Link to v7: https://patch.msgid.link/20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com

Changes in v7:
- Jishnu is no longer continuing this series; I've taken over as the
  submitter.
- Dropped the "mfd: qcom-pm8008: Drop GPIO support" patch (v6 patch 5):
  it was already merged independently as commit 4a1d9b4fa4d9 ("mfd:
  qcom-pm8008: Drop GPIO support"), so the series shrinks from 8 patches
  to 7.
- dt-bindings: Add mode constants for PM8010 regulators (now patch 3):
  documented the meaning of the regulator-allowed-modes/regulator-initial-
  mode enum values (0/1) and moved the new allOf: block to after
  required:, as suggested by Krzysztof. Reworded the new header's comment
  to clarify the constants apply only to the I2C-connected PM8010
  (qcom,pm8010-i2c), as suggested by Sashiko.
- regulator: Add mode voting support for PM8010 (now patch 4): corrected
  the commit message, which incorrectly referred to a "status register" -
  the driver only uses the mode control register (LDO_MODE_CTL1_REG), as
  pointed out by Sashiko.
- dt-bindings: Make interrupts optional (now patch 6): replaced the
  dependencies: construct with an allOf: if/then/else, since dtschema's
  implicit interrupts/interrupts-extended equivalence doesn't apply inside
  dependencies:. Without this fix, dtbs_check would regress on every
  in-tree qcom,pm8008 user, all of which use interrupts-extended, as
  flagged by Sashiko. Dropped Rob's Acked-by from v6 since this changes
  the schema's technical approach; would appreciate a re-review of this
  patch.
- mfd: Tolerate missing interrupt (now patch 7): updated the commit
  message to mention that pm8008_no_irq_cells/pm8010_no_irq_cells also
  skip the qpnp-temp-alarm cell when there is no parent IRQ, as pointed
  out by Sashiko.
- Link to v6: https://patch.msgid.link/20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com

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

To: Lee Jones <lee@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Guru Das Srinagesh <linux@gurudas.dev>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: mfd@lists.linux.dev
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Dhruvin Rajpura (1):
      regulator: pm8008: Add mode voting support for PM8010

Jishnu Prakash (1):
      dt-bindings: mfd: pm8008: Add mode constants for PM8010 regulators

Kamal Wadhwa (1):
      dt-bindings: mfd: pm8008: Make vdd-l1-l2-supply conditional on LDO1/LDO2 use

Konrad Dybcio (5):
      dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c compatible
      regulator: pm8008: Add PM8010 support
      mfd: qcom-pm8008: Add PM8010 support
      dt-bindings: mfd: pm8008: Make interrupts optional
      mfd: qcom-pm8008: Tolerate missing interrupt

 .../devicetree/bindings/mfd/qcom,pm8008.yaml       |  73 +++++++-
 drivers/mfd/qcom-pm8008.c                          | 156 +++++++++++++---
 drivers/regulator/qcom-pm8008-regulator.c          | 206 ++++++++++++++++++---
 .../dt-bindings/regulator/qcom,pm8008-regulator.h  |  22 +++
 4 files changed, 402 insertions(+), 55 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20260915-pm8010_i2c_support-3062421372c3

Best regards,
--  
Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>

