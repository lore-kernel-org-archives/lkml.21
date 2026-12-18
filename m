Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594255;
	b=n5ZOI0tMbRtgTUT45KqMlv8XOWVx8F7cjhd0zt0jFmeiV6ncKFOI/Wu2UdZik65YlJQA
	 dt9L5O57g4G4agxfnD5ZjPR5im6NJY/X3aZOzzpue3cwyICxMyPRN5zbi9P4i6qvXh7VI
	 MSZqfOApx04gomHzBnxH6pacfBTrdLXf2/Q8QTrgjCW19aMhTIn+7xY3bosPj3wlQgMeE
	 OF8IYBdEw0asXizmSZ7iYqit9U7mozuZcuw1u9fJZ73KJBalkCAXy0Y392d2NQSMNgYYJ
	 6HGW/u60kuc0aY8U2//df5V6sqqTY8dbSWHPgqy3++cDvA0oAs1XB9PuCNT6pQ+ScKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594255;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MsA0A4NLCHp9gvrEg9n6pDkPd1tO+Ge2XQO0HIm2Ur8=;
	b=ELUSDJcaem7+ue5WlsJxLfreMInYlAmmii5FNli25Jql22eiMaau5Ip3aCh5kh3zW8f/
	 iFS/8NDPkcSFf5Q07bsYIQW+4MZbQ/q8WM0Dq1i9nT0UCLOqHPKJNxSH2q72D6bqLzRoK
	 pdQ5fWIyoqNyuBsIk/g76hfVZzC0g1q2XMOMfOF2aRuiv0Ko57ib5BdkpOyixMchH9XFp
	 VSzgVH48RByvkXMfd/uKm1Yakk65DYXXAk1D0jiCKQX1Ox/kk/s/CpUgQ/gWiXa+XIkwX
	 vXiJSjLrop+er3KwmiR4E0lFp7dTd5I3hxoWC4xQeOk7ycxYNEiyjnBpdCn8xAmQtnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PYZa3jsL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UQ9+MRiy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D150606A688
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D150606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PYZa3jsL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UQ9+MRiy
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfvEc1523942
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MsA0A4NLCHp9gvrEg9n6pD
	kPd1tO+Ge2XQO0HIm2Ur8=; b=PYZa3jsLpx4aORsL/G2aAijZ9sPmvlBtfKpfSl
	fGyNtijy4ooQTRTwJJxN9JvjfGFKs6RSJuR4ujxiZP93MMRc6PhmyIRGcUSc8ust
	I3YUEL7hgkwOCF63I4SE2iHYHVlhhMuzLkWLnNKT//KEMS5lPdeSGAMq9On5W0aH
	SD8kCHEB4y5fjCoJr3rmIKsO0NvDwQUz8RanpKGLh7jF3YnynWMWnPmE/b8vRbxf
	bp2IeqEHeVGjLLp83mdakjX0WCqR+WdYtW3N1/u3Lg3Cir4FI9Bix/Ua2oy9K6+U
	Xh2LBhPBbpFAFuyXgJp+hWyKFSa9WUyklafm34IjjeIi6BkQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hue9a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:14 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b574438300so2413000a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:44:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594253; x=1798199053; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MsA0A4NLCHp9gvrEg9n6pDkPd1tO+Ge2XQO0HIm2Ur8=;
        b=UQ9+MRiyDpQmexKe5bc7s6SPhjNpRqU2flR81Oowm5vym6vLswaGKnsAH5eknVxKRh
         gVpbZQ/SwMykgYkjatN8jkaSRjOVaD6JcQcTRm8x4Y78pb8+AtRT9YEMTgOXxV1oTHLs
         E3MjxYd+HNiN7vyLjIDIG/n8Mn3LnQhAcD3cOjVJzmP0iguv6AEyhqM5HxjDqgVyNJiD
         SeQGptc307zbHGIo0Fw/nXUxtVlXGGgFFtAOvJP+uYm1PBKi5xeJAi+k0gbS3QIBIdB4
         02hlgrLlEXnbLi5aVX3lyzn1yGNSqZ+kEFGYU++jj3QPRoX+uxloSQx2t/bqfahTjXq3
         wA0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594253; x=1798199053;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MsA0A4NLCHp9gvrEg9n6pDkPd1tO+Ge2XQO0HIm2Ur8=;
        b=W4Lh7VsV5nJoPK03oK299C3pn124NQ8+I8bYKNzm7VkDWHMDh5/lm80Fu70HV2yWFS
         a6xN+cByGjOfGwcsO3X5kHsiFfnRWBMIOFoqlkNsLmkLoFQmI6ry07nT47KUDnyPb+um
         UPuZdyIayPTs3TDAdzVnJ2nltu95pXAhspCtUlPUCKI4rEsrKOzr7RuxJXSxwW8fxcA+
         HAJf33MXeUb3677IPUKWo/srf/a/S7FBq0qCnZMdj4lN6tuKCBMQoVom1V3crZktL8HT
         KNjsqScOmBIAcBXS8Pg4aKZp0+oFMHy/WaKz0Zbpgy0nYE9uOdAoXK8mbtcs4Wt5cG53
         mcsw==
X-Forwarded-Encrypted: i=1; AL+hErF4YGD0M/ry/phIPAYmsu1WpREtS6QCw8aG7uX0mrruZ97Q7b3iAlvArtPthkrNjDMdzvec9zxyYPIzOZc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa4S/sFPMFa16Q/LrT5r4yzgsK6+A+PKu1+kpaE8RJ8qu8+a6C
	OJA5sokhFNAmwaAxPdp7RbHy4uMVdnDZ5CjfiVE67spEqJ4BpaBX3MlbGjk/lpRv7uGGBwoTWn6
	j4GYJWOcbum9dQjj52cvdaN6RpxP2cxSdpVmHw6ssfYjHVj8TymAuckEhMBfgzB7YSZA=
X-Gm-Gg: AZFdTZedb+0Gep7vWXE81wCD4amgjjuHWTgTV4Kg39rcv2b6ZmmVU/CooaaUpayB5r0
	zHgWaktym3OGV7cI5Qe2MERHyd+Y4MxcfijbtQVDUBoUb+JCFDRYGWHLibeqij9wbr0JUIuMffi
	63tTQ2MMPMrKFsDq+4pCH6KVuy9yvb6ojat8ytSszs7CK8tJHQlxpd2Xrky3oLVCnbtdbfCnmGg
	v1PbuVWIFoYeKdRW9ysIVimlbjqai/89Ikeu2L0GmBkLHGHkFXkZhRA8PWZxEQqyBI/uKEZD4ua
	kVwyJutHvOCxrR57R32ckF9Pb/mei4IicDVSHJDQsdXmDO1w21PvN8s16ZmQXFdCnafjfSlgWAc
	+ky4yiGETAFZuGedQgTGA6xO4VD6vcC7Ohj8dfWwWE+qGMXBD1R/jc9fi6xqLdV1epEbglnq8IQ
	+oJ5nB0q1apG28wQ==
X-Received: by 2002:a17:90b:3807:b0:3b0:9e42:b67c with SMTP id 98e67ed59e1d1-3b98f6cd5femr1285881a91.61.1797594253438;
        Fri, 18 Dec 2026 03:44:13 -0800 (PST)
X-Received: by 2002:a17:90b:3807:b0:3b0:9e42:b67c with SMTP id 98e67ed59e1d1-3b98f6cd5femr1285841a91.61.1797594252848;
        Fri, 18 Dec 2026 03:44:12 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:12 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Subject: [PATCH v9 0/7] mfd: qcom-pm8008: Add support for PM8010 over I2C
Date: Fri, 18 Dec 2026 17:13:59 +0530
Message-Id: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAH8cJWsC/4XS204DIRAG4FdpuHYbhjNe+R7GNBxmLcbtrku70
 TR9d6FG2ws2ckEyyfD9ZOBMMs4JM3ncnMmMS8ppPJTCPmxI2LvDK3YplpowyhS1ILtpMBToLrG
 wy6dpGudjx6liggHXLHBSDk4z9unzij6//NT55N8wHKtUO/YpH8f565q6QO37DTCtgAU62kXkP
 GrTu2jj05jz9uPk3sM4DNuykZqzsD8JKIimxIrkuZWRed4rZVYkfidx2pR4kayVGAGDdpqtSOI
 mldWURJGEFDY4D8GgWJHkvaSakiySVEx5BzrQ3q9I6iYx2p6TqpIMAoRC8HHtTvpOan+ORdc5M
 ePQRa8B9Ypk/pdMfbsQQEaBMmjZkC6Xyzf+QGC80wIAAA==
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
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=8744;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=jj5nVOt7+Q9Ip9ojNwh82QxMrMCXMkC2gMwfg3cWXvY=;
 b=1amV/t8dXIKqHTIf2t7w0C6MJeg9WiZ978X3o8uEqcRd09SePQLLvVw03HBgHBXCSqS8Q9iG5
 k/vo/Sq/yITB6kxECbwyvuHL7W+SCTL84mCK1PSQ9gWD+UqXQE835NH
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251c8e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=lPtpadDXtWuwXus5bjAA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: AfnFzgLAqo-DAMkxdEXM7xmdmahYVaTm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX5tAcncvlfYdx
 yp/0UHdjHPLj6UDduQVQt8V56NTFnbyLzWGQ5Xu62Nsc0IRIOzgpPY6KFTRGXtZswB3bDfSoQ5x
 OG6gqefLcRyM1pO1xSMdTgE+smno/FxNGVib054JzzlJm/QeAkcMc9lSs0n5ns6loiLto4v5tSu
 ygffJUbnxSQ4XCloHQ33TQtCloe3kAf9iZrhdu+aOaLBVSuvxrTlaVjJs2oWjwEuDVR6x1XnBUH
 IFJPNlqv0aYx3tFdT05GTHlHY8FM8Y9mkvXTV1lz9SitKYYeWvs59ZAY7OBpIYxQdiEPH/ka1td
 y3glWw0elVlD9akCTBjAQbo2HJ/YFB28/J1CP/8NM487HZ4Q7wDA5x/SxmPdxwPOBFAaipQiE5k
 XktKBnnkpqvLFfboIOlToAeLJ1UHOpj++EnB2adZ0s4qxNefftHMe9hnvTBpKEHmFJ7ztVj1s1d
 J3cnMZwaCr7PubrW2EQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX6vV9R0ptLNYJ
 r5H0hkh2t3igxCguSDmhYsrJ95CqurSKRhCzhxd+I6qf+vRwj7wsSQKrkZ5A7KOm9Dtyf+9Ejgv
 bREYjdoVokplVvSmnmmZ8Og/sWOpizA=
X-Proofpoint-GUID: AfnFzgLAqo-DAMkxdEXM7xmdmahYVaTm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046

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

Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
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

Konrad Dybcio (5):
      dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c compatible
      regulator: pm8008: Add PM8010 support
      mfd: qcom-pm8008: Add PM8010 support
      dt-bindings: mfd: pm8008: Make interrupts optional
      mfd: qcom-pm8008: Tolerate missing interrupt

 .../devicetree/bindings/mfd/qcom,pm8008.yaml       |  58 +++++-
 drivers/mfd/qcom-pm8008.c                          | 156 +++++++++++++---
 drivers/regulator/qcom-pm8008-regulator.c          | 206 ++++++++++++++++++---
 .../dt-bindings/regulator/qcom,pm8008-regulator.h  |  22 +++
 4 files changed, 388 insertions(+), 54 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20260915-pm8010_i2c_support-3062421372c3

Best regards,
--  
Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>

