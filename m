Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833711;
	b=NAcpLNwXmqD93ql7DtCRBJpbdE3o646STTv7SkPPTN1Ik1CutAmo4KKTGtd4yvBSAkGX
	 vpwNG/0dyPO9XrxHHGFG3pEaSpJyTKxXVV34lFJccau2zKEKL2gr/kTFycVTVyy7C1FUi
	 ksvFoaGGSrFzylDsCfB6tOkJzPJpWokUhGhzHxeyn7j+tiMSfaVnlQMi/vh3YbdcCmU+S
	 yY8M+poGQdZL2tzDou4MSGNEsjyLGcZLvX8kCUq4j/kzsDwANUp672XfkP0qM/wLMPaZT
	 vk457Jp7k+rX+qHkerqjFxHvytDKbpd8qUQ45j5mpaIxIgAJZcQCSy/D3bhvpfEw9Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UIQ56ppQbmujSjsVet1JFMT6BtlhbN1pztc7PVxbfSE=;
	b=Nuz3uRpPnXnCwg39smXsZrzSQCfZ2LSHcY/qbURHrdRvTYaBr9iFFld78v97kqHsVm4s
	 1CDclPTZXKLSwZiSHP8sRYtIB01gw+GdTcKVozaLYSJRtZPDfyl0quCKqRbOwYiJj+cEa
	 NIRbP9f/1RLDVJgQLD9xPwqtOYKEpB9v883U8tp8vMC4yjumqDsVokMmb8c0eUEtpOmHI
	 QXzu9Tjs6h0kTQaMAi+tOPPOgP5q+d6JL6NZRDFZKuKFJwsiroUdL0EIqZmHk+brmUuBf
	 AAnH1vbWC+1wD2XBibirUqv+jSFkmnzBb7pjeTMfVrzs8I7BvIPWVPYOe4CvAyzWgSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VD0z+FYn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5oyU2C4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BA6606A680
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68BA6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VD0z+FYn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5oyU2C4
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aidM3351464
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:15:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=UIQ56ppQbmujSjsVet1JFM
	T6BtlhbN1pztc7PVxbfSE=; b=VD0z+FYn/6P4n0TI1TgEz70tJTdVP0jTyBbFPv
	5T/DsMkSqT41PwOEiqBcSYwBPWD3cWPJ/293HjRPNyT3VnshCAFBxsQ5ItZivhKE
	p7ueFuf5Ocga1SHFmujL8t8fM9VKOhGZSmwPnOf5g8wc9v1vBbebCHCswjUE6LIP
	Ne6Zi+hzoE0wiIU4R8VogSjLl9I2yJQRFIJfPnVdUx2+XmxkvlODeq+THCrHAJGV
	CDCnjUTA/TlfdwxORXnBdGjITW94c4P8X6OvJql3YpFb/lS4+eHKah0BiC731yNL
	3eXZZxETtTaiwJlecbzixaaLluMz3cm8Z+lb/6NAIlspFwyg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0umwct-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:15:10 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f533b196e9so49388735ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833709; x=1798438509; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UIQ56ppQbmujSjsVet1JFMT6BtlhbN1pztc7PVxbfSE=;
        b=P5oyU2C4nDpU8LcVRA5Ztqq8aOqAkvmdN2M45KEm23HlTNDJJzIEKENcq9Qa78ehTJ
         f42OvxMmFn0LKFBj70p09IV3CFNcI9PmtssoS0siydieWDH6dnkf8zlAcn7TiklOV8pn
         NETnpg+0ucKrMf+P7GS6y3/LyetY9NYQcoNg1wJAXdVTA1MXQXyIBtGSO1GDA7inNmbb
         /dQWOoq3WhshAfD6w8hNZzJy+UCsoxVIbLgKA2F/kalkt3hbZJLlNHNDNeFd1zibMeqk
         B16W07SlkTO7pK38LBmAstom10aXwhrefcrZo9OLxMvBxKy+iYHS/qlFrH7m4sitFvCe
         65dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833709; x=1798438509;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UIQ56ppQbmujSjsVet1JFMT6BtlhbN1pztc7PVxbfSE=;
        b=d4SXQqkIkO4ZnABSNxvgr23m4Om0vdpT+QGkr++nOggSc+XrdDI51WoACxxm2lu7RI
         bzv2IVkPxmNAWJeSI2/NpoSLuLvZXboK1jfvXX8k+4oh2nXeQLMj0S5lXw7/mDKwaSX4
         CctCBsG+2ZcMaFaoMyFS7o6mFhwDZ3X/jzA69QjlXUWNqxDkbq/0fSBQnj1/WcF+vqQh
         oBqwOH0ws4+5he+Vta6z3Fp/4cenCSZu8nSUM/cO7UFfVbw15K7NVe6vLsAHGGrQyzsa
         UcrQzinzYyKM0Z1tuV9c80A0zcevp0xhGzCRqtNvX82UBqIKoEdp8dljjNPSo9SS1Am9
         Kq/g==
X-Forwarded-Encrypted: i=1; AL+hErFKaub+Bl5zOx8JkMJNvA5xDc5Ox9A9yRgjmrmbtSLkawR2/6I9JT3pN5wYae6zMNmAZ4uYfQvdPfSHB4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjiJvUNOC8LDuWkPQR33F0mGUqMC2RW3d+CjDTMQTNRHzjaW2H
	JfmC2gsezLySsueAWS+C5+s1mz7NsR6c3dHtJqEaCevz/Y6czvm4X2kDY/yygUb+EDbMns1cGc9
	2eYeGNITWL8mWs0CWDOumvhpCadnnmJHNlkW+Vn3dVr2SlIopisoPeDJu7fDn4iF56X8=
X-Gm-Gg: AZFdTZfabQ0E00qMaR1rKp+jms38u3+SklrpI6JK1mwtJhtjRDuBtmNM/c7ZDUJ6StX
	Hp+ca7+lYOp8GSlBBnPK3zF8EUMPLLqZvMHm2wmFBwJkmMWsln4lYvTG6pQdBeA1ZOcmPY9be+r
	AHb9h7f2Pvaf1ecvJ5pEclGE/OHTkb/ykv5+mgYEDm1jCgF+Vk6kXMTk6MN2CUD6UcRbRPQeCrP
	9CwCYt1ysSnAD1Uqv3aDFcDaxkPuZAfQ8Kmbb9Y9HDpLAg/cKm9Ny6hLcU+pILgkLhNNJ8EiqMA
	tNWmaws8hlQaHcskIqz5R0G5kSFRch+oGCdTTPRQolLbOACBCVVQt3+zkSTmRB1hfQmBbNK74g+
	KaCy4tYXtbAXGHtSPMRckF4j4XsZknXcCdGtObjMbpLyX1pG0RdFe5X8GGnyrjl6t9ZZycsOXop
	UrkeP/xDQm
X-Received: by 2002:a17:902:ce0b:b0:2f0:4f8d:376d with SMTP id d9443c01a7336-2f58cffb89dmr46529855ad.37.1797833708908;
        Sun, 20 Dec 2026 22:15:08 -0800 (PST)
X-Received: by 2002:a17:902:ce0b:b0:2f0:4f8d:376d with SMTP id d9443c01a7336-2f58cffb89dmr46529545ad.37.1797833708418;
        Sun, 20 Dec 2026 22:15:08 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:07 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Subject: [PATCH v4 00/14] clk: qcom: Add PDM GP_MN fractional clock divider
 driver and DT support
Date: Mon, 21 Dec 2026 11:44:58 +0530
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOLDKGsC/3XN3wqDIBQG8FcZXs8wLbNd7T3GCPNPyTKbbrIRv
 fssBrtpcDjwfXB+ZwZBeaMCOB1m4FU0wbgxheJ4AKLnY6egkSkDjDDNUU5gW8BJ2kYMt6abGjv
 KJmJY14TUVAsquADpdPJKm9fGXq4p9yY8nH9vXyJe2y+I6T6YBkGtmSpawWRJq7MLIbs/+SCct
 VlaYHUj+Vk5Lv5YJFk1ky2mnFUlQjvWsiwfK8mXuQsBAAA=
X-Change-ID: 20261013-b4-pdm_clk_gp_mnd_v2-993396fc6cac
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXwkoiPaaoxj7O
 jRiuaLDZKQjGHA5qoA3a1MZnlKyjMLhqXa28XkcXRp5PDM7xsTAp6/c6NTp7WTvh8fItMOtdX0H
 PlKjxp77ut7w12YEcx6kuvBMbcws1PZn+o5jP7Ft9QthpOPb7BIM28isw/NmD+35hTy2DzR3oL+
 FNRb3Da6jfJkp7/9lZWYOcyHogpcacBvZc7bwM9pQMxtQBIRB4ik+LHLEyHuhZWEIwm7t84pr/s
 U4/hYilsBVeukCvv8OireJtK57JjVY3a8tUdIpnddgTLYtdEMDPp6nGmaRGU1VOE+n49i7hly0E
 KO/yDdYfZpxfDqPyeMUwMwgZlAg+BWzLC1vEtoxD4AMWdeN6h4lvH3CIC4hAukeE5Qs2SIHwW/K
 gaX+sC3I24zMqn3NH5IOvjRfcG0bxbh9VZl0pUT0LmdxZ9U50weQANwH9mxRjfoBvmQVaTaM8nt
 vQYpAAGn2xNe2ZrDVEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX1kROF9DDs98d
 jUpA/aVLO58plx+dnraA7DL9wHgbZtSxYqkHdWwoeiIYnUlWoBdxPXurOSQiQpGjjqhfOAU3Sa6
 DcS7bsPVO7ZzA0Rpz8OSFl3wimifgC8=
X-Proofpoint-ORIG-GUID: h5X_h03ous8B8x-_z6jRuFFxof10dZh5
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b28c3ee cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=kmYumeYFIKbBFPdrpAMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: h5X_h03ous8B8x-_z6jRuFFxof10dZh5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210017

The Peripheral Web PDM block on several Qualcomm SoCs contains a GP_MN
fractional divider that generates a clock output from the PDM XO4 clock.
The output can be routed to a dedicated GPIO pin for use as an external
reference clock.

This series adds the binding, a runtime PM-aware GP_MN divider driver,
and GCC and DT support for QCS615, QCS8300, SA8775P, SC7280, SM8750,
Shikra, Hawi, Kaanapali, Glymur, and Hamoa (X1E80100). DT assigns a
4.8 MHz PDM XO4 input through CCF. The GP_MN driver programs only the
fractional output ratio and duty cycle; it does not retune the input.
GP_MN controller nodes remain disabled until boards opt in to the output.

The required gp_mn TLMM pinmux support is already present in the
next-20261218 base, so the separate pinctrl series is no longer an
external dependency for this revision:

  https://lore.kernel.org/all/20261118-gp_mn_tlmm_support-v1-0-703f7badd194@oss.qualcomm.com/

Changes in v4:
- Remove the probe-time 19.2 MHz parent-rate override. Keep the DT
  assignment at 4.8 MHz and let GP_MN use that rate without setting
  CLK_SET_RATE_PARENT on the GP_MN clock. [#Abel Vesa, #Konrad Dybcio]
- Replace the runtime PM wrappers with PM_RUNTIME_ACQUIRE_IF_ENABLED(),
  use FIELD_PREP()/FIELD_GET(), and use the device name for the clock.
  Retain CLK_GET_RATE_NOCACHE so a later rate query retries register
  readback after a transient resume or read failure. [#Konrad Dybcio]
- Use two-bit PDM XO4 divider fields on Shikra and Talos (QCS615).
  [#Konrad Dybcio]
- Add bindings, GCC divider clocks and IDs, and GP_MN DT nodes for
  Hawi, Kaanapali, Glymur, and Hamoa (X1E80100).
- Rebase onto next-20261218, which already includes the pinmux support.
- Link to v3: https://lore.kernel.org/r/20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com

Changes in v3:
- Add configurable PDM XO4 divider clock, its public clock ID, and a
  GP_MN controller DT node for SM8750 and Shikra.
- Set the GP_MN assigned-clock-rate to 4.8 MHz (TCXO4 divided by 4) on
  all targets.
- Drop the per-SoC gp_mn pinmux patches; the gp_mn pin control function
  is now added by the separate pin control series linked above, which
  this series depends on.
- Rename the binding to qcom,sc7280-gp-mnd.yaml and its $id to match the
  fallback compatible. [#Krzysztof Kozlowski]
- Drop the redundant _clk suffix from clock-names (pdm/ahb).
  [#Krzysztof Kozlowski]
- Drop assigned-clocks/assigned-clock-rates from the binding; they
  describe the parent clock and are out of scope. Document the supported
  XO4 input rates (19.2 MHz down to 1.2 MHz) on the clocks description
  instead. [#Krzysztof Kozlowski, #Konrad Dybcio]
- Sort the fallback-compatible enum and drop the unused label from the
  binding example. [#sashiko-bot]
- Treat an unconfigured (power-on M = 0) divider as rate 0 in
  recalc_rate() so a bogus N is no longer decoded and the default 50%
  duty cycle stays valid. [#sashiko-bot]
- Use 64-bit division in set_duty_cycle() to fix the 32-bit build.
  [#kernel test robot]
- Order pinctrl-0 before pinctrl-names in the GP_MN DT nodes. [#Abel Vesa]
- Link to v2: https://lore.kernel.org/r/20261026-b4-pdm_clk_gp_mnd_v2-v2-0-ff8e4bc8d567@oss.qualcomm.com

Changes in v2:
- Add SoC-specific compatible strings with a qcom,sc7280-gp-mnd
  fallback, map the 0x1000-byte register region, and document the PDM
  source rates. [#Konrad Dybcio]
- Use runtime PM and pm_clk for AHB register-access clock management,
  rely on the pinctrl core's default-state selection, and generate the
  output-clock name. [#Dmitry Baryshkov]
- Enforce valid GP_MN duty-cycle constraints and report high-phase duty
  cycles through the common clock framework.
- Add and register configurable PDM XO4 divider clocks and their public
  IDs for all supported SoCs, allowing the source rate to be configured.
- Split the pinctrl changes by SoC, retain Reviewed-by tags, and combine
  each SoC's pin state and controller node into one DTS patch.
  [#Konrad Dybcio]
- Correct the SC7280 output to gpio60 and disable every GP_MN controller
  node by default. Add QCS615 support as well. [#Luca Weiss]
- Link[v1]: https://lore.kernel.org/lkml/20260602-pdm_clk_gp_mnd_v1-v1-0-1522662b6c53@oss.qualcomm.com/

The series is organized as follows:

  1. DT binding for the PDM GP_MN divider
  2. GCC PDM XO4 divider clock IDs
  3. PDM GP_MN divider driver
  4. GCC PDM XO4 divider clocks
  5-14. GP_MN DT support for QCS8300, SA8775P, SC7280, QCS615, SM8750,
        Shikra, Hawi, Kaanapali, Glymur, and Hamoa

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
Taniya Das (14):
      dt-bindings: clock: qcom: Add PDM GP_MN clock divider
      dt-bindings: clock: qcom: Add PDM XO4 divider clock IDs
      clk: qcom: Add a driver for PDM GP_MN fractional clock divider
      clk: qcom: gcc: Add configurable PDM XO4 div clocks across targets
      arm64: dts: qcom: qcs8300: Add GP M/N clock controller
      arm64: dts: qcom: sa8775p: Add GP M/N clock controller
      arm64: dts: qcom: sc7280: Add GP M/N clock controller
      arm64: dts: qcom: qcs615: Add GP M/N clock controller
      arm64: dts: qcom: sm8750: Add GP M/N clock controller
      arm64: dts: qcom: shikra: Add GP M/N clock controller
      arm64: dts: qcom: hawi: Add GP M/N clock controller
      arm64: dts: qcom: kaanapali: Add GP M/N clock controller
      arm64: dts: qcom: glymur: Add GP M/N clock controller
      arm64: dts: qcom: hamoa: Add GP M/N clock controller

 .../bindings/clock/qcom,sc7280-gp-mnd.yaml         |  96 +++++++
 arch/arm64/boot/dts/qcom/glymur.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/hamoa.dtsi                |  21 ++
 arch/arm64/boot/dts/qcom/hawi.dtsi                 |  21 ++
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            |  21 ++
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi      |  21 ++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/shikra.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/sm8750.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/talos.dtsi                |  21 ++
 drivers/clk/qcom/Kconfig                           |  16 ++
 drivers/clk/qcom/Makefile                          |   1 +
 drivers/clk/qcom/clk-gp-mnd.c                      | 312 +++++++++++++++++++++
 drivers/clk/qcom/gcc-glymur.c                      |  20 ++
 drivers/clk/qcom/gcc-hawi.c                        |  20 ++
 drivers/clk/qcom/gcc-kaanapali.c                   |  20 ++
 drivers/clk/qcom/gcc-qcs615.c                      |  20 ++
 drivers/clk/qcom/gcc-qcs8300.c                     |  20 ++
 drivers/clk/qcom/gcc-sa8775p.c                     |  20 ++
 drivers/clk/qcom/gcc-sc7280.c                      |  20 ++
 drivers/clk/qcom/gcc-shikra.c                      |  20 ++
 drivers/clk/qcom/gcc-sm8750.c                      |  20 ++
 drivers/clk/qcom/gcc-x1e80100.c                    |  20 ++
 include/dt-bindings/clock/qcom,gcc-sc7280.h        |   1 +
 include/dt-bindings/clock/qcom,glymur-gcc.h        |   1 +
 include/dt-bindings/clock/qcom,hawi-gcc.h          |   1 +
 include/dt-bindings/clock/qcom,kaanapali-gcc.h     |   1 +
 include/dt-bindings/clock/qcom,qcs615-gcc.h        |   2 +
 include/dt-bindings/clock/qcom,qcs8300-gcc.h       |   1 +
 include/dt-bindings/clock/qcom,sa8775p-gcc.h       |   1 +
 include/dt-bindings/clock/qcom,shikra-gcc.h        |   1 +
 include/dt-bindings/clock/qcom,sm8750-gcc.h        |   1 +
 include/dt-bindings/clock/qcom,x1e80100-gcc.h      |   1 +
 34 files changed, 846 insertions(+)
---
base-commit: 85a2a01031e0f24a4e3254e34b22c30213a5fea5
change-id: 20261013-b4-pdm_clk_gp_mnd_v2-993396fc6cac

Best regards,
-- 
Taniya Das <taniya.das@oss.qualcomm.com>

