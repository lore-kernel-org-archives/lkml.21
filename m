Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835544;
	b=M0C/lN8Pe7G+K5EKN44Bvt/igVGyTQQGEEQNZA153+HeTdf1M7+pDsOUXLNnLuuusefP
	 K76R7/tFyoOThJ7p8llP7qx/0Xtq85ObiQJnjGrtLNO/9/5MV0ZsM4+ufWxxUO6SxrORD
	 tH1IF1x2NFvGz2rzHBQutKzULi1CjGrAewfGJMMh1IZdC6gfzw0Mn/UO5OnNRuWy5+sLl
	 0/5JT4JiOZzzxGRl2b9GYiq51TCDN5caiknnLiTLDiI5wE8LzXzDWVMek3y3JR6H5xGom
	 1FcXBdjnMANaLS/9Nm/1GnZq5iti240d2QR2Ev285RsyPEyeSRHfqXydIwSoGr8X8Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835544;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NU7FwGqzNOuJBCz05dj2AzVsSV7cGQBusW2vdF0svwU=;
	b=YBshZLr6TnLKX510FNfcdzr0y4i2Py6WbtJN7n7aoWPuxDrB2k1Xd7lP9YLqtjGXr8Ro
	 lTDFK4I6n7nK5Fdzp8CYrMBgxJtGP1yeQPeLywfFvPDelk3XDL1s5XSC3qzb5NEWRUXBY
	 mealO4BiOv95RNcSeHMBoP+RmoUpTJIrWhD5uYmUO5ZVIdh+gV06kzMux71ihe2EnrTzW
	 XVd9cgklzo1twMHegCFi8gEu514Cq3bSU8GvI5JjCqVcF9wxDU+KwUhhdxGLsIM5WiA2G
	 TuWXzT4F6BCnWoPUZh/djFEFE/OB/DM1nxdwqq3Rm/BgQdRdnq8mC8zcwL/uB1bS+VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJcwpvnW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R0pRXxcV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E62606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E62606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJcwpvnW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R0pRXxcV
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6dB8A1685314
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:45:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=NU7FwGqzNOuJBCz05dj2Az
	VsSV7cGQBusW2vdF0svwU=; b=WJcwpvnW67e25F5yjeAPn6L/7wpGwz7uK+atHF
	XVMXQXf0ZsOBBLA4FGZO44Ed/bocT2OWDTUOENZfp1djv1kwCwpeUs8NwV1AstEA
	4MervK/IrjdFt+AAtqAJbqMiC8eAFtDqLMDuwLvQZ4NFfXrOqlUgXuHLZ9KJ2i98
	2EnesFol9JcEG8E4RGT16ByLUYgUPJ0tIYUzb0qQ5zbd8YTbMgs+BZUZShIgqBVO
	w8tZSfj9FKXgkO3moAMIogiDxb9T/0ycJGpRxcel1Bd3JDxdNCaLn2vo9oxjq9SA
	m0+WXvzy5p+SUiMn1CfbDe+jYn3ReqzTO7Nin8Mlw7BDKw8g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j80ja-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:45:42 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38abcd4209eso1475460eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835542; x=1798440342; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NU7FwGqzNOuJBCz05dj2AzVsSV7cGQBusW2vdF0svwU=;
        b=R0pRXxcVZZ5y6RE2kKsWi4UdifD2NcHV5/b/AEDq/V0xVLbs54EZJdeqOMhtOfCLUr
         5OXtABoKftFZSUxOiryGlysZs8FZCr3xibalfj6tpq03wJF7BuvAwIQprrARiNT723z7
         2BlnP7LGJLGYTHpGRULLSJ6UNcJF1Ma50bnHGvAYarKEnQvTSQXiToUmnJxMGR0FPwX+
         eDCDeYB0rWGEJTD/KVONATsvohVY+GNefEhm+KdsjrChl5CzXmmJ2U0QNdQAYwg541+6
         fmtdCr/o8tiJQjyRwYIn9usZA5dyoKcBawFXX68I4gT5/HAfVy+Ay6XvMk4u6Gx+Hn5C
         iaLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835542; x=1798440342;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NU7FwGqzNOuJBCz05dj2AzVsSV7cGQBusW2vdF0svwU=;
        b=xEQ0ns3gPoTYjM6vw5UX7VKFAzoEHxxpRKF8sfxXVI7zkhwHhw7CmxS9tqlwqz0qrf
         tzPA0WjFOXs5xZ8ufcyrriZRcWz3EfOnqDQA4TkqyMcvQuu6lHKv5jjVLTkGAqf+2Pf9
         qC+rZUHqqdb2hGOuGmk+G2n3ChBacVq7mZFdMjMFsBwhCPv/vD2pmY/b+LMMEhXl2pH+
         Lr9jr6c+pjRrdinqiREhdAZUBzUpXwkGzpIPcZiGuIw1oIsDzNkPGYxQXGcUFjygmIeS
         H4fh7f5BPhMInjwWyNRLs6km2ubMFkWk4zL0z+XJ7p+4ogVvQPu36lT1AvqSYiDBFRMK
         vHlw==
X-Gm-Message-State: AB4q+uEifA4ThL1E964OrOK+Mtn2neVy1+xCTvFrh6w+RSKgjNb93cSm
	5TQOExbEyqTtlY/dF8ReBpzRoQnCpY1PDoFoI3Ia5jN2CAxw6v33M6G47YuCh2OeUB0a8SPJrXV
	9pnTW9G/SJK4UGYAOrCjxY5hgvXiH5ZvWQf9CwXQ9BtJbC2bhOgPWBSvQWPSe4b0FSoL2g2xU4U
	U=
X-Gm-Gg: AZFdTZdR9UhueQ7vj6sEmPMONDCcQe3fIwkbzNjpu7Tvg8laxq5aTnIwQ8AawXtZ2VI
	x1Q16mijAiyiWmY7diqT1ccBKB8baJpHXyWdj0Ii5eTVC0BeGFz9wnYqeckBS/1bJPFtBTTRCPY
	+XLJZDoXvYmpvPeJVnIZ/Y5TRN1W8FEyKD8RDW0SuHtE8K2DjWoha658dBmGWYjpmgTACslNOoD
	QnArf+sTCaBIK7tQbtcC0NsZGnOuOD04vV4AOBupdnPlk0KKHmNzgc76ajB69f4Ir7qAc189trR
	KsZidhnKVL8VWAuSCeNcqlvSuCsRFx+B5QUUZPOc0erclgPldZxgVdQuyQcsH43IajOex//XddN
	+yrdV2B/5d7O4EmnI7V9IU6Z6zoilEw/7QOwZMlE4qRm10iv35Ar83J9I+FAW/oQYRFn6gphnpq
	pNpoA884dGmRunwY/mxH9q6J0Lpt3PfqprompSYdaMuHcf+zmufR42zv6wWjcuIl3xCfRWkin1J
	XxQV7CwZQlKF8Fbfw==
X-Received: by 2002:a05:7300:4311:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38aae80a643mr4776782eec.12.1797835542166;
        Sun, 20 Dec 2026 22:45:42 -0800 (PST)
X-Received: by 2002:a05:7300:4311:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38aae80a643mr4776746eec.12.1797835541652;
        Sun, 20 Dec 2026 22:45:41 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:41 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Subject: [PATCH v4 0/3] Enable icc-clk support for Qualcomm ipq5210
Date: Mon, 21 Dec 2026 12:15:28 +0530
Message-Id: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAjLKGsC/3WQQY7CMAxFr1JlPUFxmmRaVtwDsWhSd7A0tDQpE
 Qhxd9wWwWZmE+lH/z3ZvouEkTCJbXEXETMlGnoO5qsQ4dj0Pyip5Sy00g4UlJJCkMZC3fnKOVe
 1gpvniB1dF8v+wPlIaRribZFmmH8XXlkwC0/n0WpQMoNU0lv1rdrOo3FqN6S0GS/NbxhOpw0/Y
 tZl/Va8R8iaUaid11CjtgH+QcsPys0VLRk1GEzVNc7a2v+BPtatIo4XPsm0riZ8k1DOJZq2RY/
 XSb7EFROPJ4wNuZVMAQAA
X-Change-ID: 20261013-icc-4519fb86668d
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX5HW4fzy28xJn
 7GMASGqqjzbjvWCqa4Eqpr/cA29FyGo9TDYlq1vsR1j3pe9mxNiPQ8xX8y21TzpqOy83Qg4KDey
 OFafO93X8OsH29/Hh/lTr6CU8UmF014=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX+FoZPSABPOHp
 u9imWqAo7O+MGc9qmu1M20aC2/lygV/YzsNCjxpVmMUZRQMqKiBhTgcuRT/I40aHFlquJH8hee8
 te7b2iNmCv3m1R/T6/xuZoY0lJnxxJH272p5FPyAgPZ6sbKL0s6WgLDYy++PfkVlCFmUCddwLTx
 /72PHtbped2iXyUx4ocMt6XbR1+qCilVtbbaET7bgH9Xgj9qmbjyvShUzczRSBNgGeefuo+cPGy
 uws4oY4Dlw9tHTG8urrhSL3lmnjE6M1CL7xDtFgMU6Gf5mHWizDBeqv4BrurhkZK58t66zyfyfG
 lTjJqI4/D6dnY7saiZ0ZS+/WlajDlLXqf14iyuDH0u3hJWz9ldgCJga2gtiLQEG8U5uBJppXDFu
 ZQpKSAzf/1UZyP1ekqwxydjRQV3eC3IWkioAuXyZ+U/BOnItyhjEnCZ6UwGNgyWVsyiJAcxGW5a
 kzykmufrF3EsEXAGjDA==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28cb16 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wl81dVeC2YmWyYG1D1AA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: VKKUhnSbkhIe-5bKMvTyakXx5NEKBKja
X-Proofpoint-GUID: VKKUhnSbkhIe-5bKMvTyakXx5NEKBKja
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Add relevant master/slave ids and update the gcc-ipq5210 driver to enable
icc-clk support.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
Changes in v4:
- No code changes
- Missed pick tags in the previous version, added them
- Link to v3: https://lore.kernel.org/r/20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com

Changes in v3:
- No code changes
- Rebased to top of tree to resolve conflict with 04ec4c08f276b (dt-bindings: clock: qcom: Add NSS clock controller for IPQ5210 SoC)
- Link to v2: https://lore.kernel.org/r/20261013-icc-v2-0-196b219e25c1@oss.qualcomm.com

Changes in v2:
- No code changes
- Rebased to top of tree
- Pick Reviewed-by & Acked-by
- Link to v1: https://lore.kernel.org/r/20260514-icc-ipq5210-v1-0-b5070dfbe460@oss.qualcomm.com

---
Varadarajan Narayanan (3):
      dt-bindings: interconnect: Add Qualcomm ipq5210 support
      clk: qcom: ipq5210: Use icc-clk for enabling NoC related clocks
      arm64: dts: qcom: ipq5210: Enable interconnect capability to clock controller

 arch/arm64/boot/dts/qcom/ipq5210.dtsi           |  1 +
 drivers/clk/qcom/gcc-ipq5210.c                  | 16 ++++++++++++++++
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 3 files changed, 28 insertions(+)
---
base-commit: a4dd24199129da616e98d6840b96b652bd7c2e9d
change-id: 20261013-icc-4519fb86668d

Best regards,
-- 
Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

