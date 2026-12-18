Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568019;
	b=PazreHCcSHduxraR8temxNLjhNNPIZhFwUJLNvSZm+FOSiQbYm3NMOhRykOwbKtjyyrN
	 tbqiTWrnAQdWnmlbldXLBTAINL1wSiS18s+OQICLG63c830+VMSx+FXJ4pI6HHj3imyxh
	 A+C8ka0Kb3r8iha0JdW9kvaGUldEiZWUF+hRk3+DweimnlLJGckt7k4B4qcJO0/QjqDq1
	 2BmXba7wVX+F+BdpzWzqkYB8yGDX/9pB8ZVT8j3JVTtZVn1QwSKf5Hcq4UGiotrTvBa+p
	 EnpLHKuVWzo3x1J80lcbIS9Nd2ZQo9PMSyD9UGangg5V2avBVG19JBeqkCYWxEP+Dkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
	b=Xra/lUfnkzmW+s+pCqtFhhG7V/70i50yY0c1hFse4WuC/8pEfYv0y3+YyN3py2C+A5dq
	 2n4LTqQmYZCcm52jI/cogSdpymShx0EK7aYDTYnmfQ9rRsy6u6ve6zM+u7He6OmFjtOFu
	 WOK9zyYXH7G+Uv3uIU02m3PJwQMsZmd7U9/OhSYepFMdtmn5YT3S7VAH5+LPOVRKNOKfA
	 3fSxjuAuiHIaSAaYDE4NePmtnlFs5g+rRDxNrSUi2f5rYMY2YRMbUnVVmO2kV1iYt/SZ8
	 +NYk0SWB9su9RRanLxusBLT/ETBediYeSeO82TXZe7l4Fvu8IvRMuL34uJztG38zKyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VTeG7+RI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=af0BZvFQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC507606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC507606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VTeG7+RI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=af0BZvFQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bXxm3234046
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=; b=VTeG7+RIbcTK2NjI
	6G+arwwTp/3RcdAgme/V1MObRYocdlb0cQqLEIM7RRXwFScSYag6J+qVPMufnZHb
	YzVMSl9jbDgHbnAMnuabkYsWsLUPfq8VFY6/8jFH8ajt36gHrhwXyxLTXY2w7NGy
	GRIQOMv01WrP8if4Q/+PCIqQ/NoJibHRzniBzHgY1YRhEpbtQTwJ1SoQAkno0beR
	33h+8sz+Zl52tK1cO5pnYhfbgzKYpCMI7Qjbapwkf5KV05tIoJugl3u500HwE6x3
	rg7f4JKHljGkJr1VUGNnAn42IrBvybdJHZejGkgHd/RcqoEZTgPakD9G0v6gL8vl
	eGadnA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90tv0r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:58 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb86c39250so1101842a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797568017; x=1798172817; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
        b=af0BZvFQ4sGYdP/gjwCIHOLS8CMQY03ITNCuDvH1jaLPP1QN1JECLFsIKLHEwOXhU8
         19/mPxNXvMYpco9NpM9hXTBNE6eLKR8thU1UCfD2hVoCqGopYUmyjRqQGNte5mNyjG4Q
         fFd2EnTuqk6hYqCOaKO8eEvV3G1yTvFj5T3bRYtHwan8OBKq4W4xPAEzBnXJhw57/MNN
         mU2KM1bZN6Tkf7wLwGj4k8r9GROXBmLcud9UHrUINzmblhlYTbI3BmHIIUCiKan3FFA0
         9ujpyI4s9AonShB3vzqsTU0trGSgqOBvTQBg/eR85BDP2dDl0r/5YANEJCd4kHvH1LZQ
         yInw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568017; x=1798172817;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
        b=SV+T/WQN2rxd4dMdsDIZT10e+zbrrka8rezB7ZfyVy7edW1aSzd3szHBt7ivzdBDwF
         hLzTQoQLS7s+0m6kQ8/zsUnjbj10mWYWe3t+vSAh5Xr/xNFBVhx9YylzVtDUtJ/wU8sf
         HYtRauHpWq2vkCRfuAL75hLh1B6uYGY9sP0hyZLDfPNC5nGsFg0IQph01DZbQVB9A0is
         s/ODN3Ixe2djFRtvx3itwvirw7jodVNsl+kmTmMRs6th9LE3PaJPEy6AA3NKICkCMEMJ
         Cf9W8DOi5edPfj/nt0Su0b1mBJWo6Gwf68tQNgHfQV4q1HSSSO7t+otr2gUmIIFPmH6O
         oViA==
X-Forwarded-Encrypted: i=1; AL+hErFiV5ocG0x3gYA2qV5xiy/KHACkNpRfADf2gawatDC8+6VqESsyGhK6TvLbxNpSuL4RSwj07DgdIc6OAFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnR2TtaUjxifrONxWbYto+liBefgxCYZHfnvsnWAc+daWPnFNU
	vUDTr0p4Bl4AQAyEZmHIZKX9Hu7EKTUVRd9mJ/E/IepOQ9EHYJU9onrtFJQU2OVcpO33aAo4z1x
	9RwfJYJQUBGGAkBsRae+QIKP6IQ5fDdhK9DsC2YvM0XGjkrwDIgD0cgXJnPr2QZx27XE=
X-Gm-Gg: AZFdTZcM6V2aTP/+j8f02ohMKg2tIqqmG0BhEkzcouCY+FRRB+IUXFmZmddg6j6VNw6
	V8iRF5TUnF3NtSArM3E1iqpJfHZCgW5oGfNz4xVIS/1UQmt2R4nU9ga9sZ9ge/xioDiQjFRRsoT
	swf+SACZBw+iLhhOJDBtzoCX2ARgBJtuALNudvQEyT1kR370C80hc++fJ0vfyI73X+BVHEjoo9X
	+yf6Gz9FuDo1EiGnbajDDtUUIR3H4/15E/WlYZJhDi9b+gbpBEeInrqEX9uuqXRzovMm+/BEwd7
	p2h1YRL4GaLwkEM12FpWlUC+XP5d2i89GHhiDfxhEf2gAkfIJxuB+wNh2TerAplc0PHIl3X093D
	xEIYBVTZ39Dlb5yU2Yl2mWOE9aTaQg8wMCN+70XH3wg8QldpX5loidhmmcKfVLbXemoADqCwrjR
	XsiCTopqEZzXSUE4z+
X-Received: by 2002:a05:6a20:3d21:b0:425:63cc:4073 with SMTP id adf61e73a8af0-429e97acc3dmr3694217637.16.1797568017367;
        Thu, 17 Dec 2026 20:26:57 -0800 (PST)
X-Received: by 2002:a05:6a20:3d21:b0:425:63cc:4073 with SMTP id adf61e73a8af0-429e97acc3dmr3694200637.16.1797568016916;
        Thu, 17 Dec 2026 20:26:56 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6489csm7249657a12.10.2026.12.17.20.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:26:56 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:26:41 +0800
Subject: [PATCH v9 3/3] MAINTAINERS: add entry for Qualcomm EUI-48 MAC
 address nvmem layout driver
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
Message-Id: <20261218-nvmem-byte-mask-for-split-macaddr-v9-3-9529640df916@oss.qualcomm.com>
References: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
In-Reply-To: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797568002; l=928;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=/+JvHM6Wl8EeXm8roM3gQ/YnlkfwDbKHSPCteerji04=;
 b=FXVA1905uoeBYhcJK9dvhlSKxz8dXDVB34jN1/Ls3LcwaY+CR6e5DWV5alfeXZaE32F3xVj71
 g/V+uB20cvKDQPVpjmT0QziDavwcBwXllxGbSJdHVlJUI8VadduoaAu
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-ORIG-GUID: rI2qLQ5jYWJzkm-EfQArBoWU7_18TgQ1
X-Proofpoint-GUID: rI2qLQ5jYWJzkm-EfQArBoWU7_18TgQ1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX/s9Uc03xhe5T
 yFJE4lTmgSAeRgcQIaUjyorHZMu9TlJQP1QsnlDmZpb1j/dGzyMPQkGzWKWKSxWfVvb+2L9Etge
 9JOsR359ErI/Zg4L+cQ2vhKQcKufSREzNA80xwOHNWEWYL/JdgyOjsMLq6SWGw+N20X28FRcNHZ
 WI598mmcKOLOTVAXDB4y7FVXlN/tnhfClx3UGTzBFhXmc3uLf/vqj9uizE65bruyz2ou/VTUP7P
 cuvY4ruZMW21IzBzGurOh2NPO25cw3Wc+1qXU60dHrrLuyjKCEBRGBfAN9Z+/l/5eM1fywNoieu
 UIZldmZPMtlVD+tEFhzYyC3hPP+yU5re/Cc9kQgaiZbaEQzNWJuPM4K1Scax0K+BuXJbmqNdokP
 gIgGkpzmnrCjEgwyouyLQW/qEps4OzKcIwISLjYmEYPg20IvB7lLdbVkZogQRYmj2kmkDkzXi1C
 pYG62lTUykh33/xU1bA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX2DcM1b8kRX/R
 cuzZjJ3PWZMPW83VPy8LCUrOQsPJoZuSGMwpIKohQHB+H1EIjFRudvhw4UVDvlea90E1fUi8ubz
 6+ygd6qkjiT+87i6tTa2181oiPAQ7hs=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24b612 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=qCPC6I2CVHPiZw1uUvgA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180017

Add a MAINTAINERS entry for the new Qualcomm EUI-48 address nvmem layout
driver and its DT binding.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index fe23913b1e43..f71b21a50762 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23041,6 +23041,12 @@ F:	Documentation/devicetree/bindings/net/qcom,ethqos.yaml
 F:	Documentation/devicetree/bindings/net/qcom,sa8255p-ethqos.yaml
 F:	drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
 
+QUALCOMM EUI-48 ADDRESS NVMEM LAYOUT DRIVER
+M:	Hongmei Xu <hongmei.xu@oss.qualcomm.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.yaml
+F:	drivers/nvmem/layouts/qcom-eui48-addr.c
+
 QUALCOMM FASTRPC DRIVER
 M:	Srinivas Kandagatla <srini@kernel.org>
 R:	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

-- 
2.34.1

