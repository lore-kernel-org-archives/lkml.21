Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522769;
	b=jSZe6AzmUehI2V4fO8n/fFMHcHGLrXlSgC59N3h2MbnlNV0UhUuPLsl9KsmL3RtfBb4p
	 Ixfp1L0izv5rr2+qBmjwhlQyM3m0I1A/ORj//2v7d8ctQ7ItcmqOoZg0S3ES2C/BnxiMx
	 gFX8s2ctlTgMWOPlz7ggnIlozYkQlG2R/w5xYSDl+atOC5IF8i0As3CchSLy8aWjRjS1C
	 ofPiAydPw14wqfCC5+bdFSWlpdxT+Na4pMuIReHwabBLl0+8UAs3yuP3vZw5jbCsMWObO
	 XP9An23W6DM628iNSi9DTijmpEYTz4RFc/B2hKJyXV16QLGW2sj7AdDr/7AkRyRfW9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QG5fQeiiBYVEFBouvbCGUI6UtT+QU0vJeh5jfkeA0rA=;
	b=Kd69q7jQcXOJDHd/kazDfnUkvhtIM5Nm1Sk36vg51OiUMM4wTib9K6H61IrAa4b8p7JZ
	 oIMTWeI0MwfLI4Bc0fMyenMgwPKCruKyf3lYl0Om6CJBAJXnzyWETfBYqH+tPij1fiNsK
	 rwBPIkZP0H5bGx9FPUWZA0W/HeV0s2WYufdQURec/KmxD361P4hV9PrJ49rqBCyo2n2Qe
	 SLyMFxeOxBMi30OpqqYu346xiGS2yp9xlXQGper3pOhg43EDb9dtQx/mzImZS5iOIxQ+V
	 cOwGEl7lfA6/SiEtA0nnxbFWccN4CtkHqC5fBZWuzp4Vdz3iogaf0zqIpNu3mhGFzIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ogkm03T/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GJ/+Iabn";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A519606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A519606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ogkm03T/;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GJ/+Iabn
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcZbx680804
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:52:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=QG5fQeiiBYVEFBouvbCGUI
	6UtT+QU0vJeh5jfkeA0rA=; b=ogkm03T/IkbuIIVAyNKFvs/KL0sth01stwjsTx
	E7nsaU9Awb8N/BWGx7teSb7sSyPeshwpePy+geWvBuFCSqBS1Nbm9G819SvcFeAg
	z0wgtNcCv3dPwqV5D+FXVX2vcAPEHE+dfSbfNssx6XYNY4hTbWZsnMNwNI5xB2+A
	xHndjWtY/1GtEQyP/Lh/Wof3PqiL/nsWh7K4Tx2g4mzKlt6XafIjI0OeOPT+7UNz
	Dmt6nNkuBntp8ZjXJK+8ahPIJVenMOKIhk52o6e+Yx/0x3znyfVknFskQmoojN/J
	dYE05X7A7VMylj+iUolRoAt7O1gNPaDAJBSdpiIlN40NaPCg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s16fg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:52:48 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a1879ade33so123670241.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797522767; x=1798127567; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QG5fQeiiBYVEFBouvbCGUI6UtT+QU0vJeh5jfkeA0rA=;
        b=GJ/+IabnZl5DY302gA0i4qMpEn77HqO8zC5tXqvoxCOT9SMu2LsJBWBy7lu0ZKY7tm
         7QpS8ypSLp0BnYbLEaG8Xp8QxqaaWnpnKJY5Ble1HrmEzmhMYaTu5rl3FUJIjUosrdKT
         Xh1Lh+Q+kmTOqiW6UJ0dvmJOklpEgGbns99a8YMG2hTcKkp3O2I7lD2EI8VjET4erzHm
         q6UDPJFYUs7cAEjooKDFsUNw4Hyk5kX9pRMseQfygHpd5gDgtXSWSFR0m8U8bt5/qaS/
         WD/CuNC+PvvaFX/Mo6HYqGJowEUaC+WffFP6Law07pj8G2S1JhrEVuSKaRBSvODMI3Wz
         VaHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522767; x=1798127567;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QG5fQeiiBYVEFBouvbCGUI6UtT+QU0vJeh5jfkeA0rA=;
        b=wX43jE/XVFLa8qoNtBY+3Rh91LXh86YXeSMZsSIc17pH0PghKSTClT6YEmBxkHR7b4
         /BalPL4xF7piYXcdhLObTtTQBRCvH2EahBRLc24UzSXzYxM0lJlUk4xfO4FlPwq0VuJN
         zmPIPVUiu24XG6od5cnOJcsgApPnHHtz6Puuxo+2xXrMyThYhtHDcyT8pGKKAdLVHu6W
         GCUNFEPKTcvJpHMK+Vp0f9G6IY2BnwEWRjQHmjvo3uVXliG4NZChKbaqIIB/97cw+5HF
         PvXI5OcUrTlZEhG/E8tOOfBi4DUpQp78sz10uvtZ6OXk42yj6ZzK0QTZ/1lf5NGTWZT+
         TkjQ==
X-Forwarded-Encrypted: i=1; AL+hErFXxbjF3Is32rJTxLIgdjRXu7llma4RrM6Pyyf74EwG4CPO7XPJfmR5synO96IRzh+nYeT8m7dIUnIDWHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy6HWows+ylOgroN2gxOdoY+UrvF2SRIR+BpBUc9yZna0nUbnU
	XL2CorHIdkiJH4egYyJb85pPaN2by0TC0BSb8QwjJta5vSIloSRhSI1+DxRlK9HKsLhv9Ys4KEg
	XRwFHCzyQywhgLSeR7cGRqGqk/+PqPzpcuzY7pINnpiYDTZdp2LYTL6Jy6aiIEhGbKYTfT5RmQa
	c=
X-Gm-Gg: AZFdTZfnW2NlkxsGjerGECWSMctn1xht6XGE9u8kr8oYbJrmuTism8e9AZ1L1BmFsd9
	MzD1+r6GUByLljKXfnRU3Bb9Q6eU0qEyC/jZRYCjQo6k2UDUaR1xvpisHwYoWKaz2Ikzqcnf/F7
	JuN9pxP8Hq185vbStnpSAxzFjwyK8q1NZTIYN6q/WNH8YwLFgVcbt/AbLlrL2zCa9MjGgHjylpW
	iIVLbDd8v8oD0mw7cAt3HrH5BCjZ+AnpmG3X/hiaHPIna21tPyaE0bnDByD1xZIyWvIKX0F2a3d
	hbkF0EvTETIKFSnetqGwh3nTTb+tAk4P6QBgJWSxfEZphFtlHehCa34vLt6bKEihXtYI5nbJ7F8
	hdIHGVfcwl/n7RwBkhwFVEyrD7BV9jBWQJ3WyzxoSw76nOeyG5HNew/nFrMpetuEL0QAtZbNvMu
	Z2CEsgJnPlZPfHEtP20s6CCbAoHeSBYNykrccvmmWrowveDeMGbxRRbqR2etPB3b1KuKyhzddix
	w==
X-Received: by 2002:a05:6102:5486:b0:7d6:e716:8e05 with SMTP id ada2fe7eead31-7dd6becee31mr992191137.5.1797522767325;
        Thu, 17 Dec 2026 07:52:47 -0800 (PST)
X-Received: by 2002:a05:6102:5486:b0:7d6:e716:8e05 with SMTP id ada2fe7eead31-7dd6becee31mr992169137.5.1797522766730;
        Thu, 17 Dec 2026 07:52:46 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm16432468f8f.44.2026.12.17.07.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:52:45 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 0/5] clk: qcom: add the Main and South-East Global Clock
 controllers for Seca
Date: Thu, 17 Dec 2026 16:52:40 +0100
Message-Id: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEgFJGsC/3WMQQ7CIBREr9L8tTSAgaAr79F0QeDTktiifCWah
 rtLu3czmTfJvA0Ic0SCa7dBxhIpprWBPHXgZrtOyKJvDJJLLaRQjNBZNjnXyp4eA3KjxdnoAO3
 0yBji5xAOY+M50ivl7+EvYl//qopgnHGujJJeW7zwWyLqn297d2lZ+hYw1lp/nK/cDrMAAAA=
X-Change-ID: 20261215-seca-gcc-segcc-defe0861386f
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1914;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=pRd3gYF8PJmqBIXsu5yZ5+ZVjm8K8ztFDGj2lnmWaII=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJAVLDuAdoU81FSE3mawSJA3Lyx0pm/0mJq1hk
 3qYZ4fE1caJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayQFSwAKCRAFnS7L/zaE
 w9cDD/9QVZzSkpu4NMZaQk+fgjsGzPqCGRbvDTNiJdIUgmb2KVUW4pZezawGYxb5TXW14qE/7g0
 HC/Ynky1QR7AjjC+CzAV/Y0gwOYyC53vIg9rM0bttVeXN+mQs1/CpZhzSYp8IcnzNtmCbNq9fxF
 11Wkol80i2LKk8TNxNAapv5RxjxoK8gaCIuzLvb10cRJQIjXD9gPWrtmtSuSkAuqssbKNHamA9c
 BLSezxpHKzcGee6CskHdz5/tt4Dck9lJyl9154eow7BkqlqKLYwS5UftLJ9Jxzs0UclIcu4f8Es
 c2jKNf63B+IIxHHD6/7Yz2MxipSRlfOniyaNbZ4/uXk3u4Wjijbz8aeGPEslhq+p7EjI5bOnG+y
 d/BA5MqlvqxXQXAvvNCqOD9u85rkvob0a+nHo5rxtwC8Hkb/VJuXTwdpHEXf8Dl4Yz904HgunXm
 OxTdqewjNIE0f6GrnyB6Bj0XOT/K0HeJ0jX1vj4i6MzfR4Qy8BNSCaIaSsgf+fcy08RhfUnT88T
 xK8Fu6TorJ0CktaHdJZIdrG+JksEIN2lZ9wDDDAa6Wxu0EYvARmdrdhD8g2lGXwCnx7lxgAunLu
 LnI09xD2ZWt53zmRzEeQF4pxMkDyMgQGx3Mq8QTnUeH8GYIWnoEy7RKbB/ok9f837POfXlA3a5W
 B6DeBkpMcGaQ/Sw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: 2biN4Tm0pBmtQ-UMRMUZkXwlq5VmnEG4
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b240550 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=rCkIDCbRJlG8v-UPw7UA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 2biN4Tm0pBmtQ-UMRMUZkXwlq5VmnEG4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfX8KcYF9CqNwMd
 UtFm9sJDzS/mXvgvz/a2nyt64Y1bjXIJK7kdBIYCtBlHwHDdIEfW4kayvHJEisOFeTfgb4M0WX6
 2GHDaxPHu2s5c0MZejqdSFwNPhgpNKj12BEca7SqzmRWGV1e6Em5Pu285xZAaLe7rugsPm3IDYX
 hLZhJzXDGwuVeLHWBliA9/w4cWjozhFlQKVhNz8pDyBMvIRTDaBUrtXm+MkHkPeCO5VuNWtL8ur
 WfWvbOZ5YlzPBCuNLAlDq+tVHOhQCdpegXXLnhw2OAeHmMGb9s6HhpHqozw1AH4jN9v9FAx0zlW
 M3UK+Rn3235DdFdQRgxPXiVzcZUO5m6/UytlKAs+e/Pl9DttKFZyLR2iplFDqRNg1Ft/hZVBoO9
 1h7FbmtsaRwk2opIyMVzPIu82ZUrJoY/Eo6+CwYivalWEjFueLQXmKuJd5sCE3KPVpOuklKJ3kR
 pWVLEontguidaJDS6Jg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfX8fsIJPYPIImV
 ioldoyuV7V4Wccy3R8axMIWQumtaPbtZJyXIHlZ8UFiUaV2Ve2CaJbXCafsedzbVUGQ51oV98lL
 9tL4gnpfdBbnCDi73Ao65qyNMe+8Qy8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170063

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

Add DT bindings and drivers for two more modules of the GCC on Qualcomm
Seca. These were not needed for basic boot-to-shell functionality but
will be used by later features.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Drop the standalone GCC binding and driver and reuse most of the
  existing code form Nord
- Add a patch allowing the CX power domain for Nord GCC and requiring it
  for Seca
- Note: I'm leaving the RCGs setting CLK_SET_RATE_PARENT as is as this
  is what all other Qualcomm GCC drivers do, it's out of scope for this
- Link to v1: https://patch.msgid.link/20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com

---
Bartosz Golaszewski (5):
      dt-bindings: clock: qcom,nord-gcc: describe the CX power domain
      dt-bindings: clock: qcom,nord-gcc: document the Seca GCC
      clk: qcom: gcc-nord: add support for the Seca GCC
      dt-bindings: clock: qcom: document the Seca South-East Global Clock Controller
      clk: qcom: add the South-East Global Clock Controller driver for Seca

 .../devicetree/bindings/clock/qcom,nord-gcc.yaml   |   21 +-
 .../devicetree/bindings/clock/qcom,seca-segcc.yaml |   57 ++
 drivers/clk/qcom/Kconfig                           |    2 +-
 drivers/clk/qcom/Makefile                          |    2 +-
 drivers/clk/qcom/gcc-nord.c                        |   87 +-
 drivers/clk/qcom/segcc-seca.c                      | 1007 ++++++++++++++++++++
 include/dt-bindings/clock/qcom,seca-segcc.h        |   68 ++
 7 files changed, 1237 insertions(+), 7 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261215-seca-gcc-segcc-defe0861386f

Best regards,
--  
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

