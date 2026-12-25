Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164589;
	b=UB9ahHIQ0P9uqabxhcYJSVBbnLvVNO7FGHBL7QHQBMQhBTL/UNOTWKCN3C67WyuU+R78
	 KwgBwK4U0wP+RORgvqAimW9iNkoW9/mYopRkWqh8+u4KSh7O7LTbCMhE2FQ1Atz+9KqA1
	 WPPLhAPDvQQLpkPO6H0apGOMe9UoOewuAcpyjma19oUqeKnxwkwtkcBTgc+KAtgsQK0X2
	 uiQ1Bxng1fXKVuicJZdDhDD8Vq1ANy4CSfOhGaIeYDa1YUkWQjOESrx4lCggYkae1P6c7
	 g3EqB7TydarMpjaO6qlDbKr7rtdPbqoBnq20QKv+I0tSca3ypO1dC497RLdYa/gynHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Zt2hWSSoj8aTbPKwBao9IcEzc0o6r/2RwALNUaQDSlg=;
	b=QEmLGBQg9uY6Lk6ZFedBYorXWdVYdxfK9yG43BXpfC7IIXHE0mrQAYuhL9G9J8NF9Xjb
	 ggtQc7JS0mAWBnjwTjBHDnWUShCiVN/gEV6gUj8F+iAmxxh8uvK1IYsoEusXPGCJ95yew
	 YfefIgjki/tVMTqyQfkFtd2dwnVvnbq/UMWkrd/pCj9Z1lR/hzEMOK/Hzb6g80sKzPuTn
	 cM4V8XxuZ/r2KrdgrAIlWVpCa651PHE+Kw9VStJcTRgFrBMBjEQ/MJI1mYkdJzXG17R3C
	 tz1e93Ge4vUSHXZOJmMHP2CcB96qzPXbIu92OqJ9sFi0SSt1cEV163jFD5Wn0Vg4OeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nUUAX4rj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SPGuDB87;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3612D606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3612D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nUUAX4rj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SPGuDB87
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0R6Sa1037008
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:09:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Zt2hWSSoj8aTbPKwBao9Ic
	Ezc0o6r/2RwALNUaQDSlg=; b=nUUAX4rjWcw5scqvhLQVY/oT5hQHuIZzDM0ZDy
	kmDV/4ljGnJ94mt3pdB7IfUIrMrFdbh7/cSFFQuGjXAbn4n8ry+vl+BQzgSUSxJH
	cIykOzsI1UJjZy1W725isAwuSOBohQn6Yh8X8vouY1z+qF7ZU6+q5gp+TQwMBWLt
	bll9nCQniANsItcLdGcztR6cYE3IJXACMWiyHXbYQrObf/kzjJC3QqbflFOAGazb
	xRvTINNb7L5ASayz9SHpXXMfIBNv2zcj5I/Hh2pxQ1lOh/ZU/ndpE5k8Wt7OoQXS
	L/9/rnoAygm3o4X09kErBvkfooCuY3yrwesM5k/+pABrknwQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js992rpsg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:09:47 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so763276eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798164587; x=1798769387; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zt2hWSSoj8aTbPKwBao9IcEzc0o6r/2RwALNUaQDSlg=;
        b=SPGuDB87ryAVt9OoHAZ3B0oQPAK0k2TF25wZ3SQIKqDvYRDuxcXOrK4F+gJLhilm5L
         DmQIrtBkTMR9UYopAQsQ3cskZeS1A8DyREO63AMZHqaw9HTXUBzAJPYidNaEQC11yTOD
         vNiKhFvO59ZhdNKp62qjQ78emFKxIw9LFf3vwQ4LpBHpNUNHs/kKkw2YGwaIK44V+iL7
         saNvAU5zpE00cNtVrtxi/nI9kKEhe0nos3yMnKwPqEFpfU211Rof0MaRFENinLh4BujU
         Io3uwe9pMvSXOAYju9wjr+J/U5iF/aSSsLqcP4sr6k2VymhOtRSlIb3M8FSOKOrY1Ydc
         OI0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798164587; x=1798769387;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zt2hWSSoj8aTbPKwBao9IcEzc0o6r/2RwALNUaQDSlg=;
        b=aoMAs8st2m8Fd7bsEOf1dbYV72DC+Sdc0B0bVAH6BCuL5B9Vbd2CiXoBlGUiD3ZQtY
         yeRY2V0yl4wBqFTnOHU+9mdmg6oNoEYAa+o+FWqirmx4bM8dt6w2i5xsnQTae4VZlAGn
         FJp7EEyfbQvmhkOfhXnaYoB6XtB3/nVCIkXHJJlvPseDkvDZtWYIgKS35W7VS/9SQYbL
         J9zJL3hEy1azgAQ6aRsuZQW71nvN7LfId0TEem9hBvlGqkzfZroFwqtj+ox/O8XkGgKe
         xDcCe5FobN7k4GW7xQuy01MzMFxcLDLQDIqpXu6lrxagN0nFu4qpU/tvV7Itoo5J4tGn
         k+3Q==
X-Forwarded-Encrypted: i=1; AL+hErH9Qg96ASMhRJxh3q8XVOvpUV3ICPgNBzc2IOVu0BiC2bl84X3yGRwXDoJlqZBI9N0uP1MR/x94/dIKIbY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYeF0Y68hSngZYtIjnp4U+tAZGGHXqPhhe4sWW+NfpIEHXLY8C
	ocwuHswwBWTE52kIvzzuiQPgmDwf25jUOCIjD3aRZn73ghraHRZ93ijxynpJnjSmTS50oMY0hni
	lGOHEiWUHwos4gaCqZ2t9YUJQK+036bhhYL8t3SUvSxowzfVaxaxoWNxrM2d69L2uoVs=
X-Gm-Gg: AZFdTZdKfOk9ikDISToNITEQjAuT7LPUSNd1Yp0qizA6lDwkheZWIG+CLeCuf0zSLyk
	x+tU5XaTWGkC6qonVSmOY/zBch5Pb4rU4xcIg8KxqxTRZ6+G05nzHn2oEApbAVXyOhV+BW4RakD
	GKl2BJSHlbmOZneQLPpEfIbE4OsqaOdH5OD3r0ylSTX7cTDhFQQ1SFsohRFL/cs9e+aWGYDXmgH
	/bM5XXEZgo/OuXPwMKntTII/y/hMwOMHiVEZEubGzdbSOQk3Z6ohelpyfXJY2HJPxGADGBpz0tm
	B1L9wy+cN4Gjb3e5WSWJYkSpbEbAwsB96IIGSCzi7b4lTWBbir+WIM4juI69hJd4QyKEKOJljiE
	MfnTbUT8FDMTafxWENafPC9gXCSW9SrhB7Ef43FDytOvnaJOVvvOvttPQSkrrAe+0SHqFweCv4a
	TcnH1p3GtbAsNQUG8=
X-Received: by 2002:a05:693c:8844:b0:38a:b414:e22c with SMTP id 5a478bee46e88-38b18357f2dmr10559599eec.14.1798164586561;
        Thu, 24 Dec 2026 18:09:46 -0800 (PST)
X-Received: by 2002:a05:693c:8844:b0:38a:b414:e22c with SMTP id 5a478bee46e88-38b18357f2dmr10559572eec.14.1798164586018;
        Thu, 24 Dec 2026 18:09:46 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm32218520eec.15.2026.12.24.18.09.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:09:45 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH v5 0/2] Add QCA6595 Bluetooth support
Date: Fri, 25 Dec 2026 10:09:38 +0800
Message-Id: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGLQLWsC/4XPTW7CMBAF4Ksgr2vkGf8k6ar3qLpw7AkYFRzsJ
 GqFcnds2JZmM9KTZr6nubFMKVBm77sbS7SEHOKlBP22Y+5oLwfiwZfMUKABRMWvzhrdad5PPM/
 jGNPEEQbrAJT2wrJyOCYaws8D/fx65jz3J3JTlerGMeQppt9H6wJ179+CBbjgVkjyHQnhBvMRc
 95fZ/vt4vm8L4PVngW3JSxS4xCgcb01jX4hyW1JFkl1rVQ9gidyLyS1Lan6XSupNQaFbPwf0rq
 ud3HNLUarAQAA
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798164582; l=2680;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=uzQrrxymc+pglktZ5jg2eDuj/vSg0W+k+qry/vaJCo8=;
 b=jZaSpJw0c3tVCOX1ysIbx4Po5rHfQz7B2XIOKX+BPHaTkRydsxapwEd35GIOMfIMyfXXupJbU
 4q0LYvX/B2BDHjSF8xSbUcTlrtG9w76MVBqOMGAu7ToxMt496KmBz2+
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-ORIG-GUID: mN0vWnFk9n45v_ApQOXuxgtxggbJYri2
X-Authority-Analysis: v=2.4 cv=cdtHPXDM c=1 sm=1 tr=0 ts=6b2dd06b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=Dei6p5SHAAAA:8
 a=pGLkceISAAAA:8 a=COk6AnOGAAAA:8 a=epbeU1afslMC50563UwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=FO4_E8m0qiDe52t0p3_H:22 a=M-Yerj1wOn-OpK7r_3ei:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwOCBTYWx0ZWRfXwDlvuWUirxPn
 NcQEOPbEb0WOBNyL+jMZEuhdKI8G/FF2FZjuAw3c+Z3UqBI1fCRn//Arzi9On5KDt5ryaykhAHE
 QEFuY0qmpIl1NJ3A/draGPXnowddIUc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwOCBTYWx0ZWRfX0Oq9PklYFRVR
 wCmqNh3/qbctzdQbHZcC6V60FnIz5P2BLTlaFswi5BS0CZx1fqQndjs56q09un4a1DNB2Zo1lZX
 WJNWIaz/b+g54H9EOSTN+fwg2TXCig4+hnmG5i+r6TRLcF42WVoL7hS80id8OtT6EqBamexAzsa
 80FK4J4d9aphVMa9L3/n5AZL2+MnQpuFEas/TontzKDnLu/nKz8G6gjbcPLvse5y6P2ZLSJZxtt
 o2GiQaJoo9/rTuEqMK7DzxRMLQBkg9q7PnsGqATTxyD7clUsrCufRhJVj6804txnNE7ZAh5m7MC
 6GeR3SkqdrqHq5wB56DuZinLxdeniB4NR6G9f0b9s2SFY91/RfzXuKFvZ8nqg81moYx1VVvBhfz
 /P7xuHzRNo8MICSimsSNC/m1CoiBiw2u2pwxqWx6xOgelhYex7u2zRT0QxnYT8zn9xtM+GBcHWC
 Mo/Lx3uCLQdSbD1XDMQ==
X-Proofpoint-GUID: mN0vWnFk9n45v_ApQOXuxgtxggbJYri2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250008

Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller,
a UART-based Bluetooth controller in M.2 Key-E form factor. When
the PCIe device (0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2
driver automatically creates a serdev child node; no manual Device
Tree configuration is required.

Patch 1 adds the DT binding schema for the auto-generated serdev node.
Patch 2 adds driver support in hci_qca and btqca, including firmware
loading with the "gn" prefix and wideband speech / valid LE states
capabilities.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
Changes in v5:
- dt-binding: fix subject prefix to include "Bluetooth:"
- Link to v4: https://lore.kernel.org/r/20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com

Changes in v4:
- dt-binding: remove firmware-name from example (driver auto-selects NVM by board ID)
- btqca: read board ID for QCA6595 only when needed for NVM name selection
- Link to v3: https://lore.kernel.org/r/20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com

Changes in v3:
- Fix hci_qca: add QCA_QCA6595 to baudrate change event drop/wait switches in qca_set_speed()
- Link to v2: https://patch.msgid.link/20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com

Changes in v2:
- Fix dt-binding: remove Linux driver references from description
- Fix dt-binding: correct firmware-name (NVM only, no qca/ prefix, max-speed 3000000)
- Link to v1: https://patch.msgid.link/20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com

To: Bartosz Golaszewski <brgl@kernel.org>
To: Marcel Holtmann <marcel@holtmann.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
To: Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Junlin Zhang (2):
      Bluetooth: dt-bindings: add qcom,qca6595-bt
      Bluetooth: qca: add QCA6595 support

 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 40 ++++++++++++++++++++++
 drivers/bluetooth/btqca.c                          | 12 +++++++
 drivers/bluetooth/btqca.h                          |  1 +
 drivers/bluetooth/hci_qca.c                        | 23 ++++++++++++-
 4 files changed, 75 insertions(+), 1 deletion(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261224-qca6595-bt-support-21fac1145d0a

Best regards,
-- 
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

