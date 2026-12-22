Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960039;
	b=UrHKj45RzEuFCqAj+HTEe0nmRgZe/CS57oF1x+e68X3TNSPjXIEP8Xw5GFhqcoQgeqDy
	 Zk4tSVEJHhYgpeTlvNkwZSuSUTDdv6O6II61A6K4U85ZHZy5ZFYFM7hS7Og31DLGbgM8H
	 ddLCQLlbxA2OwzGiYd97TpLMHGvGXjzUsCiWHc2dUCNYCzBlW0+ih7IgMkTKS2h4gumZY
	 KCP8ODmJ5Ooce+EhyfTUqBB5It3GOuRrTHLlTrhRSOJLPtAbhV6l4cClPhukugD/8vMRz
	 nYzZaeYpedjLEJXgOcHQaYQLTLlmpwakrG/fr17jVC3LeT9s7qnPGKrm4apv+YKDepg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960039;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SJW5obJaH0pU1ZZxspDg8M2XkL+dANRDF1KHX9rK32Y=;
	b=br6m1+XeiledpripYRyPfLAR4cPUdDkoceElMgz1xs0bpTwrw7VS1R8vdJwG6VOgJ/WZ
	 t3IBjoAhgvcg8KD1+4PIsNUeVL4dpRRhh65hlIys4D/1xI42xxDjCbhMwZR9epZeln079
	 9b6LVcrapsBGaRmi54AwQ/hiTx4XtzLWPB2j0rp4iBz9yGCjlYkBUtgs9DUQKWIzuNLMd
	 HPdYxXvxpo5NHa6GvRzijt6u5vb20tPOa62stECOfoxMggfe0mfZitpH2tKfyobg0wJxM
	 A6cx4e+Tp+BtDvy5HjP+A0H9hw7J+r+QCwzjBYWt+X8CKGrktk/o2GRvlfJwo9oXs5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b/33/t6T";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VwYZ85px;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B07B606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B07B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b/33/t6T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VwYZ85px
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4NTp3091649
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:20:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=SJW5obJaH0pU1ZZxspDg8M
	2XkL+dANRDF1KHX9rK32Y=; b=b/33/t6TE+pfaslP6bVxSaYwq04sKf1Db1s70K
	uMhghCkcPP62PnGNPm2EvKEAE30RAOGVzRZRBrr9lxAYus/my/IqZ4Q1hGd76GFJ
	Dmj9dEa8hEQcKnEBnxZ1dRkojxwQfk02bpAD8aoR85+9RXh8cQzKzP/Att5vA9Q/
	zGOJtfDC3t7/lk659WWyJnXW4JWPf/oFYwW53nbs76A72UgX5LcVZjzTyKiDXA0f
	tr35WMVTJr929VnADetAVHZ4lwjHh1RXLv7ks+AoOHkUuHC4+zqnlvCQvnsYbuKv
	hb+tUqJHpfxk4IxxrgW1KAdFKVmJsKk3znR9puOP/n+LCV5A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj0gf2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:20:38 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1213468a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960037; x=1798564837; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SJW5obJaH0pU1ZZxspDg8M2XkL+dANRDF1KHX9rK32Y=;
        b=VwYZ85pxrwD4qykp2tGzGOClC9EZe1huNmRPgBFPPdi0ZbguWOnrCIZlLY4pqmJ5CF
         u5zCScxyHEVBQjgXtUSwGwLIoX0nGEKPxgBb/666B8Jc2cA/uS+BTzFVxvyDU6ETOerh
         D/NlNh3YNYl1A7AlOB6MfPthm8BQ7ujx6x9MmlSkBrAa/OjqxSat8k2woSBx+sdDsEUm
         Wx9saHhHq7ThrQPk5M2kV2xZOVAe9PRbtaUzHg91ek0fUZgKGWKOM/KLUhtEhFpcSLHI
         qzw0Uf1aotTHIhFwlDiE1YqcCVJhECHsntrWQqhcnB/kYWPu1m0beWEhByVsuw91uGA2
         KWuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960037; x=1798564837;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SJW5obJaH0pU1ZZxspDg8M2XkL+dANRDF1KHX9rK32Y=;
        b=V6pQCvbsIyaaEPm0LNaDY2AuRGdTYt7ASzKdNbEobDKVy25Tg69rVcSkqpwWz22DMk
         YwHBY+I/OlglSg+jfvZsFZA1K/4WVcAO8B41CHubRoI3tZIUiW9aeThjvaNmhOWa/Y3Z
         yevbfYiTrNsc4S0eSwzjufTlBBfEIMQ/9SigVcrI9cEgX4oklzS5BJ9S6hk1QSZ6yrIJ
         evQE36QifAS2jDywGbljl+vRstPkzQ40YU8gdqLCqbVOSof04MQvcRxOUi48aO9Caotf
         /FJCQ+WTIdCS7m8vPRjeA32OD3ptI/Fr5sJy1WDUWHOR34DtmLAcYrXD4KWxmOPFp3Gz
         y3mg==
X-Forwarded-Encrypted: i=1; AL+hErH5hRbnJt/k6Iy1U/auf49VNWnq1PRJQpXB5jkYHDyiL2MbSVUUpSU8rqNCbSbjYUBDgttAtMfXpJlhoF0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsLc7IDiEcPUja0jXvTQE8ae9LJfpMMqrJIQXk9s/or+OZ1LNd
	5BBJACJCHC5aaH4RyOSnFY/7dn/B4AB6U1tdq1t8uhohUWmiDEMzP5xTJE7yprDvw6XWJCiURJC
	fC+1hlbJNNP6easoPyoiGao0NF1J0K2ML3O1YReGZktpVskPqwdc9qTBw4edukC1YiME=
X-Gm-Gg: AZFdTZczbazIMHnwtEyLQoIhcCg9qWdMsKw7vmo1ycvDxUcXD/SPMy7kWX/nZBn0bn3
	VzM5GLVISdg2ePDJgxGR4m4PnLb/FErn+nqXyBWd0nNx1iHQUObcwN30hyNghH08X6pPz5Bz6G7
	YibRhAo3qnmICkriSMvhKoTy2f20BKlvdnl3mVBBT+oCh8NKd90hKnDu+aq36u3rHauucuTzvLG
	s8Fo3CVZol9IAZToVpOV2zgPEgGE0onRVWuVbaJqpfyjs5DbL/SqGALyNyy9om10sX2txJHQhyg
	BzlKL05VeB0L0y5+6iV32UQpQhEFEcgy8oeZejqtnhVdLupiZS2inXZy+0MGU9qFSgpUK0xrwyH
	ES2H1H/PYIzaDta1mmyG1WoNpC2WTmixAo9IqyYj/Pf+rR22PJ0masE/J2qse05j5B/kft5JNe9
	xF6WwW+1oPQnmHVA==
X-Received: by 2002:a17:90b:2547:b0:3bb:8582:d37 with SMTP id 98e67ed59e1d1-3bbbb44de22mr2409810a91.19.1797960036816;
        Tue, 22 Dec 2026 09:20:36 -0800 (PST)
X-Received: by 2002:a17:90b:2547:b0:3bb:8582:d37 with SMTP id 98e67ed59e1d1-3bbbb44de22mr2409755a91.19.1797960036223;
        Tue, 22 Dec 2026 09:20:36 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:20:35 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH RFC net-next v2 00/11] net: introduce Qualcomm XPCS support
 and add Nord Ethernet plumbing
Date: Tue, 22 Dec 2026 22:49:46 +0530
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIADSxKmsC/32PUWvDIBSF/0rweQY1RtNQRmGwH7DXUYKaa2tZt
 NEkZJT+95lsz3u5cLjnnu+eB0oQHSTUFg8UYXHJBZ8FeymQuSp/Aez6rBEjTJADq/BowtCtd5M
 6H2LfwaAM1pYdBGjeANcoX94jWLfuqZ/o4/2t8DBhD+uEznl7dWkK8XtHLnT3/Ju+UEww19SIh
 ikriT2FlMpxVl/ZPJR5oPPzlxphnHOF6Q89QEpqr9AWx41BGW0IrQUhJRWsrmtM8S3bfR9VucD
 FRXWbTzoG1efYLfp166NVArzB3NQWspJMgNS2ASGtJUZS4KTiilU9FcpqwSmrCM9PPX8AqaIrT
 V8BAAA=
X-Change-ID: 20260923-qcom_xpcs_nord_emac-bf296eb48e4b
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=6289;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=9g/6XjKdbzShIfd169rG8hIAkB6pR9t/fL8PIezkavw=;
 b=NEhvgdbDGnqXnBXlMvbJ8qRy1Mis6RGgfHvz0f4bYZyIyXJTg5OfW7fdq2BGiaOckRP/32q8+
 iRyTIT0wtcDB7VhuyxF7calANnP6cxkwOOYw9r7dEnJPhBnm+7++yqz
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2ab166 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=Q-fNiiVtAAAA:8 a=EUspDBNiAAAA:8 a=P6K-_5nEphcMbZcesxkA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: V0eb18atR8WAjrCx1Pu3qE4oGUUI7iuB
X-Proofpoint-ORIG-GUID: V0eb18atR8WAjrCx1Pu3qE4oGUUI7iuB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MSBTYWx0ZWRfX3Bzch6KbIlK8
 ZMerTUEedfCpJfU6xQ33qc+quBRPNkggS0N4Qn9DwBQcKbn4SVeAeU6VKASDQqL5bgU1GN4V7gb
 Gm4U3mPZjS0LmMFi4xnfaqJ4rncq+1o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MSBTYWx0ZWRfX2y/Wid7v+MNf
 FNTgVXt7PCduwPnydUV2Len+lPndSJYIhh4dkyX8n6UMK1n0iCiwTNrw8A81MzBxTVqLeykjYHB
 tbyTt8tTV88mslbegoCNXWSt5Riv6h/CXX+1W48TTElRgf/lyq3mXNl0o3fvQ3ljoFY42xh0JQI
 7upgOrCIf64f19KWYavoFjoir2/6bbq7Hzb2CUvExukDr1iwOtWf6NkAU8qfYZU4oNshG47a5Mq
 pfFCvu/neexc08F77Vd+sV5LLp9MddCj/Xby5Yfue8gbVX6yGU/VeuWDM8UNV5T3SGZxz12UTR2
 rEDiPNlXojZFaGXYbc744XtoHLF4WMMZGG86BgjKx+vwDSYifskKeCZnOorHYsOJBV9EZG2pU+c
 LeocUuDkHUJtyBjwDvg+xnVgCb4O0/OOCrAOsnO0F2jOWoPUEiSWsd4//TKG8yVptIixnuPvvxw
 23Y63mDsEEnqz3uSU+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220051

Hi,

(This series still is in RFC stage as I faced a couple of interesting
choices while preparing the Qualcomm XPCS driver: 1. should the XPCS
always report media compatiblity?, 2. how to select an alternative
USXGMII AN mechanism since the XPCS driver just does a interface mode
check? Lastly, I am thinking of splitting the Qualcomm XPCS support into
its own series going forward, since this series has become larger than
I'd like.)

This series which adds the XPCS and ETHQOS plumbing required to enable
10 Gigabit Ethernet on the Qualcomm Nord SoC. This is the first time
USXGMII together with an external PCS is being supported by the
dwmac-qcom-ethqos driver.

This platform was somewhat tricky to work on, with several new pieces
having to come together across the MAC, XPCS and SerDes layers. Any
feedback would be appreciated, particularly around the XPCS modelling
and the generic stmmac register-layout changes.

The overall hardware path looks like this:

  +------------------+      +------------------+      +------------------+      +------------------+
  |    DW25GMAC      | ---> |  Synopsys XPCS   | ---> | QCOM SGMII PHY   | ===> | Ext PHY / Switch |
  | + QCOM ETHQOS    |      | + QCOM wrapper   |      |    (SerDes)      |      | USX/10GBASE-R    |
  +------------------+      +------------------+      +------------------+      +------------------+

The series can be broadly divided into two areas:

1. Qualcomm XPCS support

Nord integrates a Synopsys DesignWare XPCS, but exposes the PCS,
PMA/PMD and MII MMD register regions through separate direct-MMIO
windows instead of the standard contiguous or indirect XPCS mappings.

The XPCS also uses Clause 37 control and status for USXGMII, while the
generic XPCS support currently handles USXGMII using Clause 73.

2. DW25GMAC and Qualcomm ETHQOS support

Patches 6 through 11 add the Nord ETHQOS binding and driver support.The
Nord integration has sparse, platform-specific MTL queue and DMA channel
addresses, as well as a relocated timestamp register bank. The series
therefore adds optional XGMAC register-layout data while preserving the
standard layout for existing platforms.

The ETHQOS driver then selects the XPCS provided through pcs-handle and
adds the Nord wrapper programming required for USXGMII, including the
the platform-specific IOMACRO and loopback control.

This series has a functional dependency on Jitendra Vegiraju's DW25GMAC
work:

https://lore.kernel.org/netdev/20261218015600.162555-1-jitendra.vegiraju@broadcom.com/

Testing:
Initial testing was done on the Nord Ride SX platform, where both
Ethernet ports connect to the on-board MV-Q6223 switch using fixed-link
USXGMII at 10 Gbps. The testing tree included the DW25GMAC dependency
and some additional fixes on top.

I also got a Nord RRD board recently and was able to run basic smoke
tests on it with this series.

Changes in RFC v2:
(There are a lot of changes throughout, but here's a short summary.)
- Rebased on top of Jitendra's DW25GMAC v10 series.
- Added a Qualcomm XPCS platform driver for Nord’s MMD-to-MMIO register
  layout.
- Separated XPCS platform data from device identity and made media
  capability tables optional.
- Split relocated timestamp register support from custom XGMAC MTL/DMA
  layouts.
- Made the CL37 USXGMII support generic to the XPCS driver.
- Split the SGMII loopback callback conversion into a preparation patch.
- Link to RFC: https://lore.kernel.org/netdev/20260923-qcom_xpcs_nord_emac-v1-0-4b1c682af70f@oss.qualcomm.com/

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Mohd Ayaan Anwar (11):
      dt-bindings: net: pcs: describe Qualcomm XPCS
      net: pcs: xpcs: make media capability tables optional
      net: pcs: xpcs: separate platform data from device identity
      net: pcs: xpcs: Support Clause 37 USXGMII instances
      net: pcs: Add Qualcomm XPCS platform driver
      net: stmmac: Support relocated XGMAC timestamp registers
      net: stmmac: Support custom XGMAC MTL and DMA layouts
      dt-bindings: net: qcom,ethqos: Add Qualcomm Nord ETHQOS
      net: stmmac: qcom-ethqos: Support external XPCS
      net: stmmac: qcom-ethqos: Select SGMII loopback through match data
      net: stmmac: qcom-ethqos: Add Qualcomm Nord support

 .../bindings/net/pcs/qcom,nord-dw-xpcs.yaml        |  65 ++++
 .../devicetree/bindings/net/qcom,ethqos.yaml       |  28 +-
 .../devicetree/bindings/net/snps,dwmac.yaml        |   2 +
 drivers/net/ethernet/stmicro/stmmac/common.h       |   1 +
 drivers/net/ethernet/stmicro/stmmac/dw25gmac.c     |  18 +-
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 249 +++++++++++++-
 .../net/ethernet/stmicro/stmmac/dwmac-socfpga.c    |   2 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac5.h       |  11 +-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  96 ++++--
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |  35 +-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c | 127 ++++---
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |  37 +++
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |   9 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_ptp.c   |   2 +-
 drivers/net/pcs/Kconfig                            |  11 +
 drivers/net/pcs/Makefile                           |   1 +
 drivers/net/pcs/pcs-xpcs-qcom.c                    | 367 +++++++++++++++++++++
 drivers/net/pcs/pcs-xpcs.c                         | 163 ++++++++-
 drivers/net/pcs/pcs-xpcs.h                         |  28 +-
 include/linux/pcs/pcs-xpcs.h                       |   1 +
 include/linux/stmmac.h                             |  10 +
 21 files changed, 1123 insertions(+), 140 deletions(-)
---
base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
change-id: 20260923-qcom_xpcs_nord_emac-bf296eb48e4b
prerequisite-message-id: <20261218015600.162555-1-jitendra.vegiraju@broadcom.com>
prerequisite-patch-id: dc342c4dc77483bb0c5866d26f2734942fbfe098
prerequisite-patch-id: 7ef395d72889c6ef013de22d97be111466d5f87a
prerequisite-patch-id: 81a56f371200c424e1cf8f7edbe35328fd8a22f1
prerequisite-patch-id: 73349fcfac343ac760bae21baeb5f5750f3e8fe3

Best regards,
--  
Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

