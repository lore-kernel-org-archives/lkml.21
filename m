Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329229;
	b=llUonb37FqGXLUVSUm+ILcj0u5zr3mwlioX6raNkyRgyM+22vh/6p4hP/1iPkzldFk+P
	 lzwRqU+kfMKOYnFOSlQhTYrogT/DuYwt851L0E0r8Djp8t6/QtYndDY3ZKfGO+jCLtMkA
	 VJKNRdHAHEwXsZWBeFoQRoPZqJhxs9V71QnfOv854AAIJivtJNxkqJL6CfqtijtzNBQ1I
	 mtoYRjtTVTj4DLGOtEgxm7sDuVL3eZir/IIFNY5OS51nuVjbW0fxKQg+VaKboJXFxgz4P
	 cDOnmTpwKIlcDblARP4VrSf8hVBRstqCbpr0LmFwIFbRMcWCZ5lJrR/1suCQDNxs0vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329229;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oG8s4MjOoIG5OdcmCkGdxBb6XE9Z3F0u46ahKvAco/c=;
	b=RKdRK5UK0cFZ8V0n9kFQgJICIUh6j0EvrpIOmOz9uwzJA1+q9OayzxdBWJ6w6+pFiEMX
	 D2QhIaxpLgidyiLHTSC38AGkjO2ZsStwhTsTb6k1K8SXJ9vjulO+ussVXlInx6Q/80VMl
	 eL+WhRIQg8uMqisUBi1+s/9c8QzsAs1PMlHEBEd74ax7Pqm6rPDyclaQjuiiDs/Zoq0iW
	 Q3udW+uSjxGgWDUD7fRoGi+pH0baltXH5qZZx/VRXZTvXjv67AoIUaEr6nrdnL4krXcZP
	 19s14SceHQ56h+2CAqgqWKp0hNnObKgXMfTHNHVIYAlBQhtVOXOYXIixYnKdJf0AB+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nph86viE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SZd8yiZ/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170F3606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 170F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nph86viE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZd8yiZ/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8tUum3215759
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:07:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=oG8s4MjOoIG5OdcmCkGdxB
	b6XE9Z3F0u46ahKvAco/c=; b=Nph86viEShWLUY7XQjF1VlY+2hooWXdrAg2sb6
	kbIea/BQhnjViWlGeffDefB+Aonh5cXWffvkYR9M9b7yBLxUyDT6s5tFAtzac+Hv
	oB6ygLRHVC5Hokakc1Ssj24BtOcVZHYjDSxGrR5V1ubu3T3IGXx6SOQ+Ei76x+lO
	FrlhmDP0h+nz0YYNtFZvyDWODT3A6TQDJyB9Gh3jaiBK2BeEcFcojqON/dWTlsBB
	vXEHWU8qwl6YjWyTaVBtdE2N/AsPl8TU8g5O+FhxqDmlnE+PGOsexsX5aEk7K2oY
	x7Ti4ym93y7OrGalDEkf4atbAYbXtxySb89njY3AOvYP4lAA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtnrs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:07:07 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f33438950so131485985a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329226; x=1797934026; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oG8s4MjOoIG5OdcmCkGdxBb6XE9Z3F0u46ahKvAco/c=;
        b=SZd8yiZ/2yk1JBZ/yblUP1xJFJzjsTNmJXQDZ4smDBC9Z6teJkBNCvpctx+2GiYvBY
         hvPlSYP8YIDR6HPYefcZ6RgDO4qWeiMWVzLm0/imNXAVZ6cW0noxhM/JncHO9kmjItXF
         u3MS8T1Cp5k+PszTXP6H/1jjL7UMu9vF1ULepFp1WkEeCVyLQt8S+ySas9meUOwiFVAr
         KGao2+AEZypfmpU8Pz/U4Iu7rzLGDDs1h9FBKIO8MTzxOtj8GRl/Clec6B/fTXj5FDzy
         cTei4bsXIPNS2nyCQhVecqR0Nb6DLJBo9rXAoZE1xI6MKE4T4kzVhLUz6G/oYaGTQvDy
         DxRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329226; x=1797934026;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oG8s4MjOoIG5OdcmCkGdxBb6XE9Z3F0u46ahKvAco/c=;
        b=kxdtwCQ+01rZuiUesOWEcDtZsMZXoLaG5HwD9UcJn0LIwJhx1rvKfhiNywZCFjUN1b
         0aQmsajEZ4vJdNDW6NJv4k4qiKM2qjtY/Kno149akzkQxF2rov49JztYeSAqMFywOGmy
         Uj60awSFVswWlvO8tNDzY9VpiC+9JeHPguhbHFZeRbo4ndstt1jTYduw+rkwbRmibrIm
         N66LYt0QxzeqU7weM45hFTL7uSTXGMDZ7H1klK4yk/5Fio31Ex8EziBZkCUcNYrPHpMM
         C/t6odcKDyZm8fwKcVne0Pdlx1tx3nRbFL84seFjFblfhRF61X3XYpBD20Oppjjz7HLk
         dEVw==
X-Forwarded-Encrypted: i=1; AL+hErFOU+jHySVk3SxoziuqNrx+xiYES+JI1TUMGExuh3yDlufg3L7AVbZ5PpLJsfYs2TnFm9rFw5+nuWgp/98=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rxDCsCyVRjUkhR7aB8/j3YBGi/Uqv52Qvzz2wK2Ic8fVdSNri
	wZwvvic93uzgnudDffSsK56GCdyoQAWqfkcRHm7Vri/Ws8CCnhyGW2e5hfigI3oV8CXvgjhGmCo
	/C8ANcyXEc7oNUS6yEv0bR0QPTCf+HKIONjLN8UjhRS9YISd3V+EuEwexZwKn3GUmAsY=
X-Gm-Gg: AZFdTZfHIKctbOkcWrF6P2dkjHFGoEr19Yz5PTAnBoEkYKjCe6/pRgUyOnFjwRIpusI
	7aG0hnL3HMkrBNaVW56AASg93uig89B2gbUMsNhpb5B69tRsyIIyOdbnFNitEahx/sR8ViX0+/K
	EvlQXUiSK0JiLHXcZyxnpDtJBt5khuM8zZ5lqSAEuD6x6FzfPM64YIWFa8FnKtKyRJhrNuOyEHD
	5GF1M0LWocRlU0wkHn9gOuVsuZa9mcgnCx0/6Eq0BWjhkKIWaRdr7/TiFt2oSBzwxFRWbP+GWvO
	D3rFIfUvLmawBYNt3do/PBWzqkV7YpkGdy5NWvQO5ztjINPahwDdZ9Km0wxcHCyPFp412FtVniX
	GuWcivwRWdSExt1z9uBr364f3bpBd3I8wtB+XLS+C4oWi02K7YcnFckuVy3ywdOG+tfR7eorBel
	YBLbptXgnea78oKTN8EO9hSul8kh98CxeW/Z/QlPi/UaASsdR4blePIwA=
X-Received: by 2002:a05:620a:40c1:b0:947:7f5e:2b63 with SMTP id af79cd13be357-94b003529c3mr1808470085a.34.1797329226126;
        Tue, 15 Dec 2026 02:07:06 -0800 (PST)
X-Received: by 2002:a05:620a:40c1:b0:947:7f5e:2b63 with SMTP id af79cd13be357-94b003529c3mr1808465985a.34.1797329225577;
        Tue, 15 Dec 2026 02:07:05 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924269d6111sm7282006d6.7.2026.12.15.02.07.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:07:05 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH v2 0/5] media: qcom: camss: Add support for Nord CAMSS
Date: Tue, 15 Dec 2026 18:06:48 +0800
Message-Id: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADgRIWsC/zXMQQrCMBCF4auUWZuSCca2rryHdJE2iR2wiWY0K
 KV3N1bcDPzD41uAXSLHcKwWSC4TUwwl1K6CcTLh4gTZ0qCkOsgOUYSYrGg7M+gWjbeNhjK9Jef
 ptTHnvvRE/IjpvakZv98/oH9ARiGFknbYo2k8en+KzPX9aa5jnOe6HOjXdf0AIKrfdJ8AAAA=
X-Change-ID: 20260911-nord-89ab581afd75
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329219; l=2764;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=eq1Q2N+Q9g/loUMoRSWm68kRfwELPnQYlC7nhc3TRD0=;
 b=TJwyrFkbmNvu4aS4rbM4Uv0zfIRW9b5rMBqw4lOc7t5RG+l+wJjKBzDeg3RYIRahey2nTgffh
 AkutuT4Wq3ZDMWFjOvUxazUWliloDgCOt27kL/j29NMrOm1+YYrA1t8
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX9VlG07FAjrkj
 ZqdyJfjeqmfV21/La5p1uL9IIhwt1rdmmyCEyMskeYftSWPSa4QR1mYrScnZAOoZDGjhVrh30Sa
 xGn9gb162+TtCtQeMWD5VghhyH3AK74=
X-Proofpoint-ORIG-GUID: E4FMwo0s6TiFU8t5FFTLTEeWdQHUEcDJ
X-Proofpoint-GUID: E4FMwo0s6TiFU8t5FFTLTEeWdQHUEcDJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX62Lx9lVrjjlT
 hRfOjb0uVhnwr7EK+cKn6uAu6ihvH0/xXMb8Jf7OPTM9e1QZr6N6XoJl0lRvBBYCRtAj72d2zM7
 W88KkNGUmFM+XtI+y3XsYfLGnw+xC78FHhtJ29LB50VY+mVmbdeJDseEzrOoeBBxDa/QHZ0qdip
 LK3Rjus+h9ioUTF5B/W7gg36b46CEGQUKuH9MWoaunvd/O6IO3IHiL9LUuBVGSfGeiXDkKnNy5f
 W6sI70QqOYiJaiRGBzaKGRAseOczn+YrWAtKTJGeB8JvRBFV+YWUNMDT5SY3otmqUvMil6rA4aZ
 dYjtC4Gj0NCdIKHJAAYw6C5bdIW8GUDMuGkHhPlK1exAQiW+MxeHK/wFkwOSU793FvnKjp8u0YV
 j6lyMWxDmfiqZ46jn2yCh4AMWv0riW/2cLot59VSt0CHFebNXl2EkpFmhA6n5QJgItjFB5OXjAI
 /0EnUzV3G+p3b0aLNoQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b21114b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=oWG7lWK_nZrhxgFQcboA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040

Add camera subsystem support for the Qualcomm Nord platform:

- 5 x CSIPHY (v2.5.0)
- 3 x TPG (v2.5.0)
- 3 x CSID + 10 x CSID Lite (CSID 900)
- 3 x VFE + 10 x VFE Lite (VFE 900)

CSID 900 and VFE 900 are added as separate files. They are close to
CSID/VFE 1080, and only RDI0-2 of the full VFE and RDI0-3 of the lite
VFE are exposed, although the full and lite CSIDs have 12 and 8 RDIs.
Consolidating the implementations and using more RDIs are deferred
until the IFE/PIX and multi-stream work has landed, as discussed with
Bryan.

The CSIPHYs are not part of this series. The CSIPHY node was exercised
on nord-rrd with a C-PHY GMSL camera using an out-of-tree PHY driver.
As there is no upstream support for camss cphy yet, this series was tested
with the TPG.

---
Changes in v2:
- Add the DT patch with the CAMSS node, make the CAMSS ports
  required (Krzysztof)
- Drop the gen4 VFE variant, add VFE 900 as a separate file on top of
  the upstream VFE 1080 / addr_update support
- Merge the TPG v2.5.0 support into the Nord patch, the v2.4.0 code
  handles it
- CSID 900: program DT_ID per RDI, drop the unused lane_cnt and the
  anonymous union (Shawn)
- VFE 900: program both CGC override registers, use byte addresses for
  FRAME_INCR (Shawn)
- Set .csid.id for all CSIDs after the upstream index/id split
- Fix the CSID and VFE register sizes
- Binding subject and commit message fixes (Krzysztof)
- Link to v1: https://lore.kernel.org/r/20260915-nord-v1-0-20db41a7f1ff@oss.qualcomm.com

---
Wenmeng Liu (5):
      dt-bindings: media: qcom,nord-camss: Add Nord CAMSS
      media: qcom: camss: csid: Add support for CSID 900
      media: qcom: camss: vfe: Add support for VFE 900
      media: qcom: camss: Add support for Nord
      arm64: dts: qcom: nord: Add CAMSS node

 .../devicetree/bindings/media/qcom,nord-camss.yaml | 394 ++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi        |  63 +++
 arch/arm64/boot/dts/qcom/nord.dtsi                 | 146 ++++++
 drivers/media/platform/qcom/camss/Makefile         |   2 +
 drivers/media/platform/qcom/camss/camss-csid-900.c | 428 +++++++++++++++++
 drivers/media/platform/qcom/camss/camss-csid.h     |   1 +
 drivers/media/platform/qcom/camss/camss-vfe-900.c  | 210 +++++++++
 drivers/media/platform/qcom/camss/camss-vfe.c      |   1 +
 drivers/media/platform/qcom/camss/camss-vfe.h      |   1 +
 drivers/media/platform/qcom/camss/camss.c          | 514 +++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss.h          |   1 +
 11 files changed, 1761 insertions(+)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20260911-nord-89ab581afd75

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

