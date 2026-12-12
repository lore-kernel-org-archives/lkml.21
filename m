Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070418;
	b=nNpQL2PYjzECRFSr3lDXd76ulU8mkT3YFYkACT5BF3imkISs/NZtgVbm6YyOjoq+Em5g
	 rjPdtamYyNpWSbmg5jQ9L5jnO+cU7sl4A4B5N2gs6IW1ipkuTouyFdm/qETrBTD31uW2h
	 v8N68/xgJyvvDqUumz0Z/rMECD6daMYVzFSYN8fxsXjzB9ecazIwAofsv2RQ+yFqMPHJ8
	 oarAiLg+w7+bqX8qEfWaQvVn/sLCafaPjOc6Jc/D2ATTe1atRYSdXjU1FUWaVgCBAEudu
	 jXmEzt3AvgiXRyiesseYVTHz//cAz6l8Fys5w46pNLxT8lSc1baacdACGp2VjdUUcLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070418;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4PGIzKRPtVAv5oZ8rPh/Z4z8oySPxd1Pm4sUouEk45g=;
	b=Y8x88/EZ8ptjy5oyBthvjYHmqj97H6bbykQa01LI32YdvvRuaOPqnAANk0D5luXyoBz1
	 LVRItZ9t40yGSOH36Hn3o6qWJGjwlHmmKrO45fwRYXvWBp5kHvRZfbB3/PWCJ5qGhUPDK
	 eb+jQejPtSpo05i9duJFmbA7IWslC//378z//Fof0dskdriiycVQzTr03I8ipk5vmB2Rd
	 2PiEABST9vqPEGRGfsqVIHdPEwq0YyxQQg44NVEv+5GuFIOfuuMQhLPr+UnguVgeMrYiD
	 Qn0XXfVePawyjup0hEZ/xyPvbhzKWOejO8rwNchXrZMfMnOHJe3FiW2NjxbLT4B+Trg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BLGbLIkh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cnEAOMK4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E541B606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E541B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BLGbLIkh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cnEAOMK4
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58WRZ2983208
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4PGIzKRPtVAv5oZ8rPh/Z4
	z8oySPxd1Pm4sUouEk45g=; b=BLGbLIkh5pdsRCYSyziGZT3fm2AwhXM+02Q7BE
	PqmeC7Y7iiXCRKfhXxklIp1ZylP4MCdK6v9OgKglWhWZV9vz9ZY3Pimy8EZztpD4
	FtDd38RNGLSIWebfAyFwCzudrnrJPEIGnVw07UXc2jHcG0hZr3IqQSu0Ucdgex+9
	BsF1v9f3zV6ytS9Yf0OvEBZr9U1goYeMj/XAFYwzEirp0D6ZreFilINVBzWC35d8
	lIWdHV4d4Gg0LNx6vW4V10acdukTMwSC1seHNBnl15rX6PugHmHrBVvwb1p3RyW0
	oEu0T1SrJUg0gAhL16c3ZPd47CdX7vVoRJ8SaKxX85WcH3Ww==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh8gfw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:36 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2273d58baso1125399b3a.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797070416; x=1797675216; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4PGIzKRPtVAv5oZ8rPh/Z4z8oySPxd1Pm4sUouEk45g=;
        b=cnEAOMK4iIdUIWw3blEiGbh6Y44UQm7eARaO5QRpiT3dKhmOAmQYIxwnG+D13MDwG2
         0xjcGopBY1ZutL8i50PmbiuJQ2QoGB/2ZS0TGAholYNDJjOXSQ9cX3qin6gz0H7ZZ66D
         jVCdQBtIUr6WNFC1jjqBuTQFs/Nwdb/Qiv7Etuml9YHS/6H5FEf0hXWK5Ll128UdWKk2
         DiNtRhCKhws4D213HQBAriwfPWa3WT9WYskSAzv/bPK6W0RMsd5+/sPq27E6rWb+TrWt
         znoLbT9EmuvPi9Bfp0c6b/4mMoFgn4vi/vYQ7cb68209BGpXhVNv4hJ7X+fIaYyMS7DM
         kYmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070416; x=1797675216;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4PGIzKRPtVAv5oZ8rPh/Z4z8oySPxd1Pm4sUouEk45g=;
        b=V8DTk84tH9lruUlbwPuarTDjqQDKIp7Y7wRv2pWbjsb5gJThOlJ+dPfeFNcv2uKc8m
         JR3dWlGdFYmily7/3c/1i/3lCERO9M032e15UsT7HvaUvRr7g/gz8DqsNr3mDUMEYCD3
         lAypM7zXH2q4WPT1PsOuq23Hy49YdjvrGmqCTmhGT0l3cbjCNgP4FIhQCfXmn2A3hgyr
         IuZ3B85DXg4Had0/uUkQCoTvUj3DnEN+sJaFnc4Jm9yTxOxJsKQwlaKlJiLbs6aGpH3R
         FKNLx8DMGqLCxxZe89NLWZ3bvjxxg6VrsWfdHe0YKgFhBqX2TD2iohVI53lYmvbYqtYv
         pnIg==
X-Forwarded-Encrypted: i=1; AL+hErHAgD82u5P0+muw+E7N58iwS+hde0+QJOIC4hd7sP7i5vVQBbc7tF2bgNLhlpg4jSf+uZT/GyZYcvcEZsI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZZlougNtScb6vhJTnkX7AwAkc+rv9/MEYVNF7P7rnE9E2RBS7
	kJji/AKuxs3bhCnCXzb94FadIZItfjHRT75HfxojwhSy0H5MwU6rOV+k7oWOyF+iH3mhXqOvaSk
	oVKMgRCgkyBxtLENzucZUcpxDxPa9MUBS3WEhIGDZ9oRVIgbL6XtsUaU972ARSTqA0gw=
X-Gm-Gg: AZFdTZe8jyTVpAgYc82Dsavg3+lF5BYVZrcmcFgnbZrl3cl2gsFpdmuCLroZyzaivVj
	lysxDBMCUHmwEHRQLcyGd6fAUtnNPYuaTnvudvjXKfuIH9Ti1JcH2kgHHZFw+Xx/xA4swqm3UW4
	VUsK3SB6AfW+2cAVapHcqx0JHyygrDmOwGM8AyYVfNOYePIMpHGKRSMweyRure2t/KpFRDBVKgj
	H/m4kGJi15GzCN7NLb6vrXwDzbuLVkKDvks7xhQ4rOD83MaGrEydC9qX/8wt5iB8wP9Xim2cjjs
	3pm+MIumqqHhMQDUAoc+zF91VjxMrYg0A5XHLk0h337eVLsYonJglqT2kh6/UtRX6jTsLkH2FJV
	bZHinzOV7zk3BaD1KVWy7fd+SP199FHF1wDi2mkdVbpGYvyBpO5r6UhL78cNBfAu6nX2L425atF
	ToDYde9e6T6FEaX8P4oM1L
X-Received: by 2002:a17:90b:1b12:b0:3b3:afdc:2e5 with SMTP id 98e67ed59e1d1-3b8e069693emr968867a91.30.1797070415792;
        Sat, 12 Dec 2026 02:13:35 -0800 (PST)
X-Received: by 2002:a17:90b:1b12:b0:3b3:afdc:2e5 with SMTP id 98e67ed59e1d1-3b8e069693emr968848a91.30.1797070415310;
        Sat, 12 Dec 2026 02:13:35 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm6415564a91.2.2026.12.12.02.13.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:13:34 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Subject: [PATCH v5 0/5] arm64: dts: qcom: shikra: Enable audio on EVK
 boards
Date: Sat, 12 Dec 2026 15:43:17 +0530
Message-Id: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAD0eHWsC/32O0Q6CMAxFf4Xs2ZEJiOiT/2EI2UaRqjBZN6Ih/
 LsDTXwzaZuc5vbeTozAIhA7RhOzMCKh6QPsNhHTrewvwLEOzBKR5NvQnFq8WVlJX6OpakdcNik
 kqYK0UJKFs4eFBp+r5bn8MHl1Be0Wn6/CwuBDlvvJWiRn7Gt9ZMyW7Z/MMVtKcN2AAlGIQ5bvT
 4YoHry8a9N1cRisnOf5DQ1Vg8DhAAAA
X-Change-ID: 20261026-shikra_audio_dts-af3e23be38ba
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797070410; l=3123;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=iWCTA0IUwUNxSer3oK1wbJWghiag8Hvr4nb7kqg/xCQ=;
 b=UJTO/7BxX1064SOa6zsy5O6BrCfcpYyxD6WiPxlZA0S6HuXu8nWN8bRlIIVy+OXMohc1+UKd+
 Fvn99/QVYlECnOl+uJBKybrXx+6mvyuZTzdKa9fuPT+9twSqdKVfyoM
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX9v2dJazCLDMp
 UEFDcvF6eHKNFKgzg0IqskcZYdUNNctS/yt2bXuzr54BS21RzJSU03p1ZE0C+QLYnocBzMFUHWg
 7HBlTFJVT77K1OyAitODpJI6dPb8/qijt/YzaOtgews2JbumExO2A2NAzs9JjpFjVXQUSmtVPJF
 AZmemgwi8PjY5OX4tw+KdF7YZjC1yFA3JuJNjXWzsdgYyL8Y3lGaeICLDnVHeJ+Bl4f+/0Whxnq
 XFXLjwr+mFK9kBPZhhR4dskSmCmTIlxipgI0vWd7ZqlVlMn/2ZFpPsDXKLXaeeQRMWVaWyWcrQv
 /vsq+8dlIT4Jji2EPH+rGJEgX/GwQzn0ctqifGrmtykT+N1aw7jVWuXyRZiPxUDepSSJkVgQMF3
 H4JeuWO2OifgNAQhvClRuQKIoIqW3ZXCQmE6X5UHpHBvJ310YI/pm6z2RJvMya1ND3/9hxxiHjF
 novKhZXckSli7huGqMw==
X-Proofpoint-GUID: Qywc2OAAyLXQ-kZ6WJQ02woh6ekGECyn
X-Proofpoint-ORIG-GUID: Qywc2OAAyLXQ-kZ6WJQ02woh6ekGECyn
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1d1e50 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=PwBYa9Ld8BehLEQJXyUA:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX1c51PAOWSfat
 XoSwrVEQgVV+XfHpNS+qBqb3pfeEjUZlCK0s7HR3BRMdzeOrBc0U8fRXXbkyYkF2W0hk3PQ8xzg
 ONYcM730rIdDequzIF3luJfIYSYjWqY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120040

This series enables the Shikra audio path on EVK targets by adding the QAIF
CPU endpoint, GPR/APM/PRM services, SoundWire and LPASS macro nodes, and
board-level sound card wiring for CQM, CQS and IQS variants.

Shikra EVK variants use different audio components and processing
architectures:
- CQM/CQS use an I2S-based path with WSA885x amplifiers and
  PM4125 + Rouleur codec components.
- CQS uses modem-DSP based audio processing.
- IQS uses a third-party MAX98091 codec with modem-DSP support.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
Changes in v5:
- Rebased on the latest upstream tip, as all dependent driver patches have been applied.
- Added QAIF defconfig changes, as the QAIF driver has been applied.
- Dropped patches 1, 2, and 7 from v4, as they have already been applied.
- Link to v4: https://patch.msgid.link/20261026-shikra_audio_dts-v4-v4-0-cfebe0809467@oss.qualcomm.com

Changes in v4:
- Rebased onto the latest tip, as the SoundWire changes and new QAIF DAI IDs have been merged.
- Added Reviewed-by tags from v2.
- Fixed need-pick issues reported by Konrad.
- Updated the commit description as suggested by Abel.
- Link to v3: https://lore.kernel.org/all/20260917-shikra_audio_dts-v3-0-9a49e1ca6370@oss.qualcomm.com/

Changes in v3:
- Rebased on top of AudioCoreCC/CSR dependency series (v5)
- Dropped v2 patch 2 and moved it to the driver series.
- Updated the defconfig patch description for better clarity.
- Link to v2: https://patch.msgid.link/20260910231642.1794948-1-mohammad.rafi.shaik@oss.qualcomm.com

Changes in v2:
- Added GPR node for audio IPC
- Added QAIF CPU node
- Link to v1: https://patch.msgid.link/20260910231642.1794948-1-mohammad.rafi.shaik@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Mohammad Rafi Shaik (5):
      arm64: dts: qcom: shikra: Add soundwire and macro nodes
      arm64: dts: qcom: shikra-cqm-evk: Enable sound card support
      arm64: dts: qcom: shikra-cqs-evk: Enable sound card support
      arm64: dts: qcom: shikra-iqs-evk: Enable sound card support
      arm64: defconfig: Enable Qualcomm QAIF driver

 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts  | 196 +++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi |   5 +
 arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts  | 224 +++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/shikra-iqs-evk.dts  | 163 +++++++++++++++++++
 arch/arm64/boot/dts/qcom/shikra.dtsi         | 172 ++++++++++++++++++++
 arch/arm64/configs/defconfig                 |   1 +
 6 files changed, 761 insertions(+)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261026-shikra_audio_dts-af3e23be38ba

Best regards,
--  
Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

