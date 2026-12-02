Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210891;
	b=mwg5p4/SyeBA7GqBd8wYsjRI6ijeD+SDBefF9tq+R4eQ6mwPa0G6qOQvt5WpbOldW07N
	 PAOwJFKjxjtY4UzUbUsU5S2ZIcSNscDmuUM2Z+UzTV0JlYBZNYOL3aXqkVprmu1y8J+kp
	 qOd34s5t3oh3B1NZBMw6W/lYWs/YPtGXzKYjAuBphYR/+uKKExLWEQouIzrDagpOJbVjm
	 wJ2gfOQfUo5U7H7qKAODkbj0sJCQlQAuXferF4DYdZT18uZawDxeqySbg4DOXXhI1mPvj
	 MBEhCu+Velv9JHiotTuc4xuOyNTH8gDiyL0sknUi560ia8pSl7t/EIrl1EpklS8n3sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210891;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h8Ys7Vz1Nl9jv9heyN3T1C6swSM3cOQ9P4HTEPlLWMk=;
	b=ekvkNK1LLxArZt6KHSdMmB71c06ywXktD2fOjJlKGNA08Y1ZkNHALTTzUEdD00s4drQd
	 hfh2E9hSo17MQ4K2im++sryesV7Ags8vaizcUeeprc4S1MbF4Pn4IBsXfAxYzM+kSwMdD
	 bHBSNDkQhDrlU+ac1aAM0zbztzREzm9NMqBqJR5Hnq0MTX7gCkrdAAYMQrmFHzjxle43v
	 FkA3VbhFGL2L3VXY/bw0AmXmNO7Oec//jVyEKziazCr+1m5k54uuB/eEW4A6RfhCvAzMY
	 MQH/J93J7C5wo+Y7i/5QEgXhHtpG7q+LyeBgqZAymk6Ok6EcOAnKyK+4+rfOr+l/QHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=heuXN8L2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=adqyAx63;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9335606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9335606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=heuXN8L2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=adqyAx63
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ABGlM3654415
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 11:28:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=h8Ys7Vz1Nl9jv9heyN3T1C
	6swSM3cOQ9P4HTEPlLWMk=; b=heuXN8L250uwYkFrh0hPgkL9arT+Q3Ak1oGLwT
	xZwsksDV06nltO8c71KwRJh6LUSeLFQQoYxN5GxcLsa2rbANnk00mkRJRTrbnMB0
	daz3P3XM6Qov6LRvEKv+KQd87YrHAsY303Rq/REmSs8DRTz3KbfxYoWIOQ+a/jtN
	tU/rvY+/NQx6hNUsPxCci8+CfgZzKfLWykcm0kMBSH8/glvz8trUOAcs8I2j2Taj
	pJqnpaIGlEwqMY1Vrnig/A01ff/+nQIzA4bybwvJVk+hPdj6Z1ThsGBZB/nUvwlj
	3fksyDH+8ebS6xZ5Q469P1JXauWA+N5GfsCE+/DYQxmcEHRw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx09pm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:28:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94961511b61so2051732985a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796210889; x=1796815689; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=h8Ys7Vz1Nl9jv9heyN3T1C6swSM3cOQ9P4HTEPlLWMk=;
        b=adqyAx63GBJSazr0AATymzcwt+Fq1loDSEZBUXSJYN+6FTqjbrWFPB4+aIv5+jJLWK
         HjrvPe7yQh72rPieg+/Q46WrDGUXl+INo9rE0963yyemU57BuGjaNaM/teNafV6yA6yH
         uK8WkQ0fJ1ZuIgBDaLfkkQbn2XU7lVxBSV3fTSPMsLyqxfZgoyQ9IuubQ45wOofCNwNe
         t0Btml+uAF18fE/yFXw4jNqLOwUkSpBJiFUSf4jY/71Mw2ZDO5TGioMEB1Yb817DUslB
         C0jRgROL4xl3hZj8BMWN815r39kwWKCdkyHvM/ljXoscFN1oYMg5WfOVxLEWMN+i2UKU
         tPbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210889; x=1796815689;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h8Ys7Vz1Nl9jv9heyN3T1C6swSM3cOQ9P4HTEPlLWMk=;
        b=R2h+d8mhQ5w6Zfsyu/LneW1us4YqHlxk+oKC6N6OriqhlerMkBoEZdNXjWxuWOvsF8
         osFj1OxdzYCFka2UgJeZSZpeDrVeIx7qJD3PyIuxZxM8OEnjE5fNt86kO3lO/KiBq4ax
         H8pxHsfnIKeJltpq5j5rrd9dMS12fpfi9fpqqWhi28LS3v41B4kET0DOAZ8Kh/dMnviT
         oDbdrj8QqzxYT53MzcVShA8NacyjnOFyY3ZXiGf0QOTPeeXlM4kCrOtnEgaOUme+KPtT
         +mpTDFpRangddkCw13UFHlrS4mVI9TgfBvS9gcP/MYbqUVye+TbmOKzrgj8aj26Z2zF3
         pOBQ==
X-Forwarded-Encrypted: i=1; AL+hErH8+vJJJuU3elaf07WnkI223jOIyAfP8ORF0U73GYLEBmrVgKbVT8/t+JLV1go1Q3cQV2GhrHlR4zhssaA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Q/7Nl/f/5fhYfuJUf+Fj6vTy/oEnJ7xhc7bamWSPj+v2WX6Z3
	6ywiTH7UmHutbICPBlmKUH/BQE/MIoWVN9S8z7qqPcjQdVFx7vPx3MDtPYyBIX7unbm960ILdOB
	2Pyit4Ai+EHPp3EACdiMv5OlgbST8WWP+sSPnDJ6J7l4BPhYUlGdPPVqT74LXOyWA9Vg=
X-Gm-Gg: AZFdTZdm5N4Ex+U1Seoe2Q2ajuRuMG+cyxzP77smFO4BzruH+vuKXP1nVDKp475U+4K
	U1+jf6MPDPzENcg4IFr5dy51MANUnZxlCsa1Zp8m+KAN4WwuOzJr0xUhZZ1ejJmnpbBfaSAoJMq
	KRSJM0ncf6sxPo9l7nuw4mSKCx2GGYwDj/MHPP5spZho0y8BQQso7KIwh7iOTJUyBkyOrXXJ6Ym
	qe0rceWS7z+0tocjP+vYd/dsw5PD2F9WUrItFg1lmWwPSC2yw3ZOJpdNjtN9HRe2MRRmEF9m+y0
	f5WZ08XpLoA62jJZgVcw6C3GpFFojbEsaLfD/qzRKPfATMP8EiJcuBWBlqqgT/BkBf3vwtHAxPm
	irQ2pf5SghoyFrOANSvWH9kmVLfyRNLxQmSSoFLjrhiVfEzMEFMC2RsBRc1RxJIAMIbKsRieK57
	7UwxErRGAAqEyz7iOPvKymdBR/+LwezAciwqZ6ft2+F6Pi6ciN4TGE4dOi7xAWGBY=
X-Received: by 2002:a05:620a:6603:b0:949:8d0d:6f66 with SMTP id af79cd13be357-949baa15529mr6598578585a.68.1796210888978;
        Wed, 02 Dec 2026 03:28:08 -0800 (PST)
X-Received: by 2002:a05:620a:6603:b0:949:8d0d:6f66 with SMTP id af79cd13be357-949baa15529mr6598575185a.68.1796210888521;
        Wed, 02 Dec 2026 03:28:08 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1110719355e9.8.2026.12.02.03.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:28:07 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 0/6] clk: qcom: add clock drivers for Qualcomm Seca
Date: Wed, 02 Dec 2026 12:28:02 +0100
Message-Id: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMIAEGsC/1XMwQ6CMAzG8VchPTtC64DpyfcwHHBUWQSmqxIN2
 bs7STx4afJv8v0WEA6OBfbZAoFnJ85PKWiTge3b6cLKdamBCqoQqVLCtlV28PYqigxr3elySxo
 hLW6Bz+61ascmde/k4cN7xWf8fn9O/efMqAqFtUHaGa5Kczp4kfz+bAfrxzFPB5oY4wc0QoRgr
 QAAAA==
X-Change-ID: 20261126-seca-clocks-28e44d453241
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2234;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=euqIPOQ+zJ3BSmFQilOZBZ1XDB3PbnK9CcxPD0Gxcq8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEADFmcxok1LQCTzkYvDMC19RPafUX8HnMECPg
 ZfgKJvovIuJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxAAxQAKCRAFnS7L/zaE
 w1eeD/9eu/eHgldFNp9ZJ7sykfPCHw46/lB1shfWlB9Tf9oZlx8Xy43S9maANvQL1xrKJORqT5o
 52KWi/wIKnt2n4R1LsHog6rg5yGu9iNPijJeuSnQRYvZPhCLSGPZG5oHXRAyA2MUlBoeiyG2nwv
 72ra+gJrKRmkUsbyz05JNhwbSnZ27W222MG4gScHdsecUWUjj0WFAH9AT4zXHE1dOGT9iagJmaJ
 1Imy2TUsZXBPHCUZl6jc2is3mmkO8wwuPqPocMvGMxe1lyZ9cSEAfJohryIrtHRPePfcyKIs8OF
 J9fZpQ6K7PjNLRMualFBzITNoAroEizFiPGZzdk3C5CKzdytCczIdV8xgLsCk87vL/KSSSr3Ga0
 WR1jE5eVNqwC8auHUwOiMiAX5Wd3doRZh6CnfBjUK1cLe0EwDr+IQPGlB7aX+jbTLFugoO0x/pW
 CXfwSBoU6cOPQfAIC0LmGp76kUURZUKZV+AWoDxKVq5xiT+qvOCDa8bKNTcsFRV8SzEZTabA/yE
 H8OHqaQu0qvC80d26K0i5nGDtD6/TPm4bFT7LG+53d/gzAy/EdD/Wtgqx8wAEpyk+6FKqM/eUNV
 FpBCsS/5YJGJwR738oqZzD73bH+lI/SWhwnkXo2RjiYTnGOqfNF++9sjXFN6kzT+72OpY0XZNcX
 iWLCzN1kvgjrPug==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b1000c9 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=-XzS19HzVOzAFnU0YNAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: LxjlBGbevaxKvQ-CfZv9jNwxwDUvHQtr
X-Proofpoint-ORIG-GUID: LxjlBGbevaxKvQ-CfZv9jNwxwDUvHQtr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX9ZLY4U5VRCXC
 /R2g5E1WHlc/7za9Sbchwg6tkodZbxIW0KcWQfviwbgayx0Gx1gjK/fgxUolFbCjVoNoHwTPKll
 jtd2CnVL8LRJMqEqqn611VPzdR5vw1g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX/2EdC7l/AIIt
 3I7J+xljhnPMZdKLV86tgbcKX4ml5Q54bIhi4hIi5HjZCjR406Z8k/PYV73+Zzcsp4VpSzbH8lo
 QYa+2KUklapSTS5woEcN57ufJeaP4n7ceSDWK+Dl5eqnow5MFroffCVqE6TxzYSUsDzazU5BYMS
 lr8jCeaJXfu1SCSfcsqEsFAjpk3qpKcYf+VWkWrJ5+mtj5097EJAiqNVm6VWRaB0IEbXOyKRurN
 KFLF/BXMrPtXPVrpT0BK/9sriYzz8AOBnMo+otUHKGYbzaGP125M7U/WChuZYO/AJPjn1zgzNIN
 wvx4UbshoRS++qAfIWzYmPLWcv+8SuR9z08x5EaKsGvu6l5bb87poaGzVpoVftyquvVeb25Xs+3
 gSE6ib6iuemnYWPGHWTuovIbs0Sd+XktTzXSjkfj5KtvSDuUYU97eJMraoCTaeOwaKFFhkgiaYp
 6PHdkdZzqNCKtGYzQxw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020045

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

Add the negcc, tcsrcc and nwgcc clock drivers along with bindings
documenting the hardware and update the RPMh clock driver with Seca
clocks.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Reuse the existing Nord RPMh clocks setup for Seca as they're
  compatible, keep the new devicetree compatible though
- Cosmetic changes in TCSR bindings: don't mention resets and
  power-domains as there are none and move reg right after compatible
- Collect tags
- Link to v1: https://patch.msgid.link/20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com

---
Bartosz Golaszewski (6):
      dt-bindings: clock: qcom: document the Seca Global Clock Controller
      clk: qcom: add the Global Clock Controller driver for Seca
      dt-bindings: clock: qcom: document the Seca TCSR Clock Controller
      clk: qcom: add the TCSR Clock Controller for Seca
      dt-bindings: clock: qcom,rpmhcc: document the RPMh clock controller on Seca
      clk: qcom: rpmh: add RPMh clocks for Seca

 .../devicetree/bindings/clock/qcom,rpmhcc.yaml     |    1 +
 .../devicetree/bindings/clock/qcom,seca-negcc.yaml |   61 +
 .../devicetree/bindings/clock/qcom,seca-nwgcc.yaml |   69 +
 .../devicetree/bindings/clock/qcom,seca-tcsr.yaml  |   64 +
 drivers/clk/qcom/Kconfig                           |   21 +
 drivers/clk/qcom/Makefile                          |    2 +
 drivers/clk/qcom/clk-rpmh.c                        |    1 +
 drivers/clk/qcom/negcc-seca.c                      | 1458 +++++++++++++
 drivers/clk/qcom/nwgcc-seca.c                      | 2138 ++++++++++++++++++++
 drivers/clk/qcom/tcsrcc-seca.c                     |  147 ++
 include/dt-bindings/clock/qcom,seca-negcc.h        |   98 +
 include/dt-bindings/clock/qcom,seca-nwgcc.h        |  144 ++
 include/dt-bindings/clock/qcom,seca-tcsrcc.h       |   25 +
 13 files changed, 4229 insertions(+)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261126-seca-clocks-28e44d453241

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

