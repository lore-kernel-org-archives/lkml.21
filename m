Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808562;
	b=0fwOQJArxBh8adUc0vHXTOBo70toLWZGlsJYQCwX63wNudpcQVujzpjVI98PNgpUO57D
	 pJqIDCQlKzpWNFs+97L87ZajQ0G0CEIu7wVlMxoUJvRhGBSX+iOcac4e5mhWMXmQuKIg2
	 BWY0i+Yl+pcLi1g46QxRnfascYdTW/n7P/1QskwI+rfuiw9q4rSQY/Xldhb7KFNjUDfw6
	 IpfzZ9wqT0SyvTpqG77Nwk7BfdeAbT/htK5yrM6uo3kS0ixfXVe6Hc0cemsbwCzWXTKTh
	 eZdoltgfcJB4ufFRBnQ7xV6Pa5+BmqkoSZBzzp8V5rIPL1nEf+5EM1neHwj6uMzI1TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2L6bBB6HSC/ZAX7Nkgl8KFh9MgpTPjf4eVFf8Yixws0=;
	b=UXtgkwiKmx1CF+60rrm5/tGH+XFcCcCcHeOUBzlPXibh4K+Ys4mG0M41aQWeRK7zbJ63
	 KUBjrR3IRWyT/UEZO/WTvVWce6pgAuTV5zelx1x2QSbmZE8smawH1b/AidAcessdZO20P
	 A8iffo9T2dkyImxg2XyULMU8rRVFRMFmstsPIsfCo+u1E1PhSqmBYK7PxwXPRKgnaLjC9
	 OvnLWSISmBeNUr5S56OP/qQfhqbdm2Svqjy4RCS+NeCehsd2HhHWuaCM5VmOxPDF/f5uW
	 6v9dS7xudsKiK/B1QpyCOYiFLDJn22Cy7d2msWMK3+eIDpR5kKNTaay93uryCHU55ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ESLjF+C9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hl8pSkcv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B004F606A680
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B004F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ESLjF+C9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hl8pSkcv
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aHbF1011826
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:29:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=2L6bBB6HSC/ZAX7Nkgl8KF
	h9MgpTPjf4eVFf8Yixws0=; b=ESLjF+C95ANcv7/KXX78wD6YxkOs5tQW/B117b
	r+ozAEVdRDjo0XtNMlvo5e+M7i2gD4F8M6r8lsVkRrYjmaj6j3HOljM7podlWtJc
	GZXW+UAqX6eTnhz7vcROjEKGm4S64ZhGTkjeu5GA4cqlzYUQTkv85lpl3m+JuInk
	GrNrg7/fj3tjN5kQe26mg3P62SLEidukKbAkUI09doMUWRr0FrE4AORBpNaA7gb/
	bVz7jniMYKHSAg2xgsNoXKrpDOn77+kn8d2DfXQUbM5vBYCr7y99atPJVotFexDn
	jLMiRWb+O6w7B0m0DY75PthKfxo/piH6cZXLXeBTQWCS2G4w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresanv2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:29:20 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f400b34631so10827255ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808560; x=1797413360; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2L6bBB6HSC/ZAX7Nkgl8KFh9MgpTPjf4eVFf8Yixws0=;
        b=hl8pSkcvuWEA9KYSl7XfubkuZzyyPSAlKVWgCv3dFy1YacBuXX71XpKslsl7ryDHvw
         /5fIZzH7EfUj1aHfjKTx0tuqaB06r7kou0EnY6J/RfAmBILfg9xXAnfyCHb51XRB6Q4A
         Uj4Tki7v1O4TffCfIv3oo6m8IARasXwR1YFMNAxmfPI6pBiAESv0ZcuXwYcmzsTFxWJA
         WPPw1NJbzB9wT01CwbNJtwHfyURa8pe+aKQ52kj1tWzXUWiHSEXhtuckcj01b4os5lqq
         k7w2CSOsRloVN5zU1lL41Qd+CyNDWlIp2cH64eTT74m+h1rp1VsmjF0/UkoyDyuKJ+y7
         1i1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808560; x=1797413360;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2L6bBB6HSC/ZAX7Nkgl8KFh9MgpTPjf4eVFf8Yixws0=;
        b=tNU75PS4y7o8FOAQ90GB/ahXXExQV0KOcsctXDH+XXU9LNJ2b4tbE3kw1VABO3xRU4
         bVnM4pG3WN73YjQCYban7ilLspiIrBEz5wL4U9fg9Njt+mZXJP/u8yrzG3GyNQnIvmd7
         o3hZasU/Ow1tCJXU+QM+Wjuv3mzMDPW4Is2anHkaF40pp3iF0THvlhVbZgmO+QhdKRGT
         6xsZt0Kxsk8xJ3NJ77KbNqe4GHbuobpS//X/STZNkeFZwJdZSq6F5xembElDQp97plwv
         Ln0DHLHr+PqdczQFHljjKAXXG96kAMyoXOVqMAH5A7o1Xibux8QPJUa3CpklgL2n0esi
         HR8g==
X-Forwarded-Encrypted: i=1; AL+hErEzY0xupfEbQdFWAc3xIMQqNTJt8DOxBvdRffUIhYwWmlwToYhPjmr2GcDf41gl0gyxM0RgtBxnJ4STAJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3OkU8yRR3AYSrfOhpENCTuo0pe+J4M34CMV74kHH+xvUyMmgo
	sMZX2b1Fvxbeh1DkOmOUu3KFLiFv0Xtz6p8c0H47B4D1NDAkk5sdESI8+kfQ5E4aCA5Kx7Kpdmf
	F3sETCxOgDfyHt85xr5VfHnidcrUKiVAj4HuwLOP8b1ndFf4Ud0F7hViNB5rZ9mADxnQ=
X-Gm-Gg: AZFdTZdLx+2WEpaB1oQQDtZ6nr5vuDA4DLKb2zeyzDd+o2FPvZ4Ou8TpJbO3L6gHxur
	k7O93vZLL0xOtUpo9++LjoMg4ChUtyvWbnOwHcJsHE0Z7zmbQpYJbRAq6BQuildHlnYhZ7tzQGi
	X7ytUoHVsQL2GEnKFyvmsRO4EQRTdpdYRZJNyUzZwCUOZ5f4eAPaiNavmF+6ndbq+/Y1e6yhYgy
	Ary8PkieQiDS4KCwVt4qY6CENr5+qScIVLMAdT6U8lVztg2pUvNZsDH6ypXt2yC8wy2ftU/LAp0
	gMW2WfJT96tSnjqranHGQVxArZHmTadGQ2sXCB8ONkpTiZvHwblhBpW3aTMf+LYeVAVXR2j/Utu
	4dJFx3GEFBnVF0iI/xZacv89xf5xasLn48MLXmO46tvyn1L9XoCqXSaQqYUjfZuzkQBLiFRCdhL
	YFv6Q=
X-Received: by 2002:a17:903:468d:b0:2ed:130f:869d with SMTP id d9443c01a7336-2f42c438bffmr23479465ad.43.1796808559899;
        Wed, 09 Dec 2026 01:29:19 -0800 (PST)
X-Received: by 2002:a17:903:468d:b0:2ed:130f:869d with SMTP id d9443c01a7336-2f42c438bffmr23479085ad.43.1796808559381;
        Wed, 09 Dec 2026 01:29:19 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6d84sm12161715ad.58.2026.12.09.01.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:29:18 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Subject: [PATCH v4 0/6] thermal: Add hardware-binned trip point support
Date: Wed, 09 Dec 2026 14:57:29 +0530
Message-Id: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAIfGWsC/3XM3wqCMBTH8VeRXTfZn3Szq94jIuZ2lgN1tZkU4
 rs3vSmhbg58D/w+E4oQHER0yCYUYHTR+T7Ffpch3aj+CtiZ1IgRVpKKCjw0EDrVXmrXYwuiBm0
 sASpQWtwCWPdctdM5dePi4MNrxUe6fFeHEsI2zkgxwYViVQ0CJOji6GPM7w/Vat91eTpo4Ub2R
 XC6JVgijCitIYIrqOQfgn8ISvmW4ImQQhpbAlhZ6x/EPM9vLlLu+zMBAAA=
X-Change-ID: 20260917-thermal_bin-fe7becdf0e17
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796808552; l=5727;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=vMgZ1OMm8qE/oxPUxMTneMqpafJiMcqU7NZh52VVgVg=;
 b=A6/+GRsVEEfaPkgtA4BIi/eEJZiCzfm6rRTznqQ1gC6WQZZrgWx5qvXSp5KZmtXxjyiJsTwqo
 U+0pEvm+HvTC9j+JI/AvKoQd8QbG5I5JrwBfTqn+F06UwZtKFLqvZ1Q
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX1jCpHspnS9b7
 Tfbrcmc4Q2tu0CFcEWTFTvAUFDM5mGtaE3gnd3N3ErERPRH8FYzlNmJ+SxyVjBHlKVjCmL/B1TH
 9EUUj611785TmaeY8883V5sClNKSe14=
X-Proofpoint-ORIG-GUID: pAyOCMjPyzXKhUb2Piw-71jtA3DywKXy
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b191f70 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=OGjWj8McAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pSY2RR6nMrxUicIE-LoA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX283jUGUtda/9
 GTpgUd8SOBznKAgkztvWNGo6DakBWv9eVK82iJcls0wjdxlJLMjutMzamalV0Xw4cTbkcQLy1Ut
 dH4Sufp49Gmx6MvqbWz3GGQnNF6lAHBCMYVAT/HX99QKwSFPccfZM+LnRa/UOyjYOlAvh3TwUrN
 VfWOL77bm0hV5XXzHJhwgmHkNAoVIs3OuJ7s3dRbN2TsZn/jJD0uCw+KY5o7iI/c/IUhL+yUzR5
 gkb46rYGS3piaU4aC2gIE9FAAcsyUtTbQJNiidRthGld/2QDR6G1ODYtccQkq618pcMh14d3MSl
 cceyIcLhgFEEc/Q75rCyj8IKs3bMJ4QDQT9P+63/DsJc5MC+QHLqNr8fyuRRFyaQA6InY7X6B59
 EmkHoQKNPyEc1MNi7aJ2W1Aw8DkX9eDAHKYdGMXZ079RQSWq8AdbmlIcwz2EaSkm54gFrOUO9uX
 9WZmnr15sQkt1cQttmg==
X-Proofpoint-GUID: pAyOCMjPyzXKhUb2Piw-71jtA3DywKXy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034

Some SoCs are available in multiple thermal/package bins. The silicon is
otherwise the same, but the package/bin determines which junction
temperature limits are valid for a given part. This information is
programmed in manufacturing fuses and needs to be reflected in the trip
points used by the kernel.

At the moment this is difficult to describe cleanly. Board-specific trip
overrides can handle individual cases, but they do not describe the real
hardware property: the limit is selected by SoC fuse state, not by board
identity. Duplicating thermal zones or adding vendor-specific trip
properties would also make the binding harder to share across platforms.

This series adds generic hardware-binned trip point support to the
thermal OF parser, following the same general model as the OPP
framework's opp-supported-hw property. A thermal sensor driver provides
the decoded hardware bin when registering a thermal zone, and the OF
parser uses that information to select the applicable trip data.

Two generic trip-point properties are added:

  - thermal-hw-bin:
      one or more hardware-bin mask groups for which the trip is valid

  - temperature-bin-millicelsius:
      per-bin trip temperatures, selected by the matching
      thermal-hw-bin group

This topic was discussed at the Linux Plumbers Conference Power and
Thermal Management microconference as "Thermal binning support". The
discussion covered how to represent SoCs whose valid junction temperature
limits depend on package/bin characteristics. The approach taken here is
to keep the DT description generic and let the platform thermal driver
provide the hardware-specific fuse decoding.

LPC discussion:
  https://lpc.events/event/19/contributions/2245/

Slides:
  https://lpc.events/event/19/contributions/2245/attachments/1885/4034/LPC2025-Thermal-Microconf-Amit-Tj-Thermal-binning.pdf

Qualcomm TSENS is added as the first user of the generic support. On
SC7280/QCM6490-class platforms, TSENS reads the jtag-id and feat-id
QFPROM cells and maps them to the thermal hardware bin. On
X1E80100-class platforms, TSENS reads the i-temp QFPROM bit. The decoded
bin is passed to the thermal OF registration path before trip points are
parsed.

The DTS patches use the new properties for the affected Kodiak and Hamoa
thermal zones. For the standard bin the passive trip remains at 95C; for
the elevated bin it is selected as 105C.

Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
Changes in v4:
- Rename temperature-bin to temperature-bin-millicelsius. (Rob, Daniel)
- Add min/max item constraints for binned trip properties. (Rob)
- Fix thermal OF bin parsing and error handling. (Sashiko)
- Fix Kodiak QFPROM cell unit addresses. (Sashiko)
- Drop Hamoa GPU trip overrides and using thermal-bin approach. (Sashiko)
- Link to v3: https://lore.kernel.org/r/20261113-thermal_bin-v3-0-878df6eef8bc@oss.qualcomm.com

Changes in v3:
- Add minItems/maxItems constraints for thermal-hw-bin. (Krzysztof)
- Return -EINVAL for invalid trip types so -ENODEV remains reserved for
  skipped hw-bin trips. (Sashiko)
- Add Reviewed-by from Krzysztof for the qcom-tsens binding patch.
- Link to v2: https://lore.kernel.org/r/20261031-thermal_bin-v2-0-d76fd073ae98@oss.qualcomm.com

Changes in v2:
- Format temperature-bin as separate DT cells. (Konrad)
- Add min/max constraints for temperature-bin entries. (Sashiko)
- Drop the post-registration hardware-bin API. (Sashiko)
- Remove CONFIG_THERMAL_BIN and make hardware-bin trip parsing part of
  the thermal OF registration path. (Sashiko)
- Keep hardware-bin selection registration-time only through
  devm_thermal_of_zone_register_with_bin(), because OF trips are parsed
  synchronously during zone registration. (Sashiko)
- Propagate -EPROBE_DEFER when TSENS cannot read the hardware-bin nvmem
  cells yet. (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261002-thermal_bin-v1-0-5a29be7e8ec5@oss.qualcomm.com

---
Amit Kucheria (6):
      dt-bindings: thermal: thermal-zones: add hardware-binning trip properties
      thermal: add hardware-binning trip-point filtering support
      dt-bindings: thermal: qcom-tsens: document qcm6490 tsens
      thermal: qcom: tsens: add hardware-bin trip-point filtering
      arm64: dts: qcom: kodiak: use thermal hw-bin trips
      arm64: dts: qcom: hamoa: add thermal hw-bin support

 .../devicetree/bindings/thermal/qcom-tsens.yaml    |   8 +
 .../devicetree/bindings/thermal/thermal-zones.yaml |  62 +++++-
 .../driver-api/thermal/hardware-binning.rst        | 116 ++++++++++
 Documentation/driver-api/thermal/index.rst         |   1 +
 MAINTAINERS                                        |   1 +
 .../boot/dts/qcom/hamoa-advantech-som-db5830.dts   |  66 ------
 arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts         |  66 ------
 arch/arm64/boot/dts/qcom/hamoa-som-db5830.dts      |  66 ------
 arch/arm64/boot/dts/qcom/hamoa.dtsi                |  42 +++-
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |  58 +++--
 arch/arm64/boot/dts/qcom/purwa-iot-evk.dts         |  32 ---
 drivers/thermal/qcom/tsens-v2.c                    |  16 ++
 drivers/thermal/qcom/tsens.c                       | 193 ++++++++++++++++-
 drivers/thermal/qcom/tsens.h                       |  29 +++
 drivers/thermal/thermal_of.c                       | 240 ++++++++++++++++++---
 include/linux/thermal.h                            |  32 +++
 16 files changed, 746 insertions(+), 282 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260917-thermal_bin-fe7becdf0e17

Best regards,
-- 
Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>

