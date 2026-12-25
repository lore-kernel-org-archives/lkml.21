Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211789;
	b=h9yyN6N02yIxBry1WlvUzMTC1TyEpjIkExvD6XXv9ikMiTd/7GskJol0Z6j490rMu9ho
	 t+XoVkzGox+mFWHilR0P7wlrANWWYZIuvDJl/NlPyKV7WqqNCsIIMWfj8T2PffUhUDwgc
	 Omvc0FdCCkIg9xXzdKwQeWUbctkqShvgA8EZs8Ccy/b8NDh+2NDict7eqbYfzZp2nppX2
	 fQnp97o7phNDUOlOfLjCD91w8gMLu30KaKfYPwfXp6DVCa4Q5elCHbxvAUl0Hat27wekY
	 pAdGAOLWncYFGPT8wf2XKT4x4oRVPzZ2btHIwYdvkmWmcXP3bUsclkYdr38cXv68YMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CG488t+JTkYB3bdlPLWTBT8MeXuS1EKXATZ5K1RIJLE=;
	b=N71jhhPFL/6vAMXd6hZU91UbsCB+zW9fpco+/cM4lw2N7kkAisvnii5c2NUCWO4UEjNe
	 2Pa9OujtZ61GRhKFPOtoxFxvkVpuAE/R0E3k2KOFy7VyuOfOloDI/hPLaKjLBNW3japv4
	 PKYEQoMpWL9RjCn9aetSSkTmDavWU63rBJOXoM28eoTDQsYt/ZiOSQ48PcwtZzcUUl2MZ
	 +mwEfOyp94/jZr/y2BeWEpM2ajD2ISZKDOW7ylE7meYgDi0P17fR3/N68UgItNzme8XRD
	 TR1rMcMQbDEQzFPB+IUee2f8QtpeXgbQia5aTY4fRbErW+iF+9amgoAaHjgEzbx15xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlvbWBkt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiQ4kbmo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1445A606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1445A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlvbWBkt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiQ4kbmo
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCB4Nt3139508
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:16:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=CG488t+JTkYB3bdlPLWTBT
	8MeXuS1EKXATZ5K1RIJLE=; b=UlvbWBktDespyqBbtOuFjz85GKi8odH8zZaCV0
	cjRD5ZVPQ0oChC7mVosAddKk6Oox4231qvrnftQcRC3oygeUPfL+TAKHGGdK7mwT
	D6hPZ/2VraQGiqt7FXU+2tJJ64q7l0GE+59MO3epURF/aniSrCkVSXm1iNmmoTYe
	5UUmJdekol5mC+xMUari/7b3Yhm6mNRHK/1yV2kLMr9FntHQ/h9v9AfEy6WFd8Ik
	Iv4Fnv+DAqwa3Jsx/aqd8s+wPndyRZWhdTqbcvlhNuFwrHayWKtj08dxozZkvSDV
	9zt3ZTKqypIaxhQtz/pyNBZ7uQ//vIhVPlJC3XTMcGLQ27mg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfjb6n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:16:28 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa164ef9bso4443689eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798211788; x=1798816588; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CG488t+JTkYB3bdlPLWTBT8MeXuS1EKXATZ5K1RIJLE=;
        b=kiQ4kbmoz95/GfL+lpHThrfEWWWZ+k63s/qa+qlMeVvi6qSF7aIQFAERZtXpaoV8X9
         z3+5Gyn4zL/AbATZ0YP48NyJipju00y2dwynSGBkD2Kc2hOSMvBWYcYIQX3XsSl41z3O
         IEsrfkwuvOhk6iF6VqG8/izz0GinK61FI92C8xQROVb7om3OUqL8chOxuR+w3auHdsWG
         dzFX5q4CR/Z/mfrt9CWBfcZaqgSxbRFH4Wr5SfRJYkEY67dyEx/ZVC9h6INWL7Z9SMBb
         /hsyC3TDkWiFx9vZrAs2qCYhZdbZAoblTNzk3AbralhfukpIXPBiozV1BhEwE2pA7wCP
         NPzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211788; x=1798816588;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CG488t+JTkYB3bdlPLWTBT8MeXuS1EKXATZ5K1RIJLE=;
        b=blBaWCeVOHRKcVx7pX33XKSqCWpb1pC8VAcmMT/DgsGGC/GBLuBizpoJf3K6/7N401
         /CVWM9vfqisQnoL4JNhLp7e+IP/zbdK3uzpjVvn38+IhVelz2RCgzXWvgoqHCr8gdcOX
         LNlVwmwC8uMg/yP/kSz767nby8T7D3Vk8HEHmvBG/gA/q1fr01+U96b96ULiFyCB2oaN
         tqAF/WaVQ7Yd7T1r4g/+VrEM0FpSbAk+JmpM+tYpdnpqc9RHUCLRU/nX9rUxEMw0TLo6
         CITxsj8Q9DyFsUz3ci6WhLDsVqYiOQ6zcM+CpmcIiqdTSs2p3ThmhutjM4hWMCJT7AHp
         jIUg==
X-Forwarded-Encrypted: i=1; AL+hErF6yManyE2KOwFjqqWG0A969qj5k/uAXY8Hm5Hn24i96lwqbp6M3ucEHPHkhW+nZyZJcIBNMYNQV0CAQKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWt8rXzywXiSYeDpDz4Ai0VCAZ/54ZhZbS5Lu0o6Hq8ueK1pdM
	5TGeHVIIzPIRlxKeQyHBkXnb8HWJ9BaQVkZE9hnnO3mj2DrRDj6DCHPePu3yVVqbKTdFO+oFWHD
	yMP7v14MKE//Ktc+vShYv99kOpk9XkoIMTKorBlMpPSVTx8iPmx5k6smcCRHObH9iQHs=
X-Gm-Gg: AZFdTZcvPOwYGidXiTO3etHgtlrhkF9fl/aeRyrr3LSTVj1liyzqLs1ngl6/IUKmkwW
	+sMjpd2meGn5Qh7NyEEZnhteFkghxEByAJz34WD/fWeAFpzOQuRZ59WsbIGPeAi7RcOMAmm4w4D
	4JdOyemYFXDu/YN/7VDxZ2d/wZeGORfpUwZcsIN28WyLwBV2c0EIr6oq7rzmqGKj/l7f4eJRlPN
	ZAdfuaMHxFCe1rg8BRh+jkeCCO4+S7FeMOAbT5DqXnqTrSAWGFf611gzMGMzyEj9v4wtZ3DG06o
	KraxY/o9nqWZpgyfETdScLEM6lqSC6kvgHIjae3Pn5QPnZ2EaxSIHvxiJozLZbW/diyBuTL4A71
	uNpzRLSxXIUEdrHiLy9QzLkB8JC8NHKttKB/YteRR+maQffuZ16Px32hqCkkbLbtskyortDE+XB
	WAKk2R58X0varvw4g=
X-Received: by 2002:a05:7301:1484:b0:389:e910:b742 with SMTP id 5a478bee46e88-38b27960634mr18304718eec.32.1798211787635;
        Fri, 25 Dec 2026 07:16:27 -0800 (PST)
X-Received: by 2002:a05:7301:1484:b0:389:e910:b742 with SMTP id 5a478bee46e88-38b27960634mr18304684eec.32.1798211787116;
        Fri, 25 Dec 2026 07:16:27 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm28674378eec.29.2026.12.25.07.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:16:26 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH v6 0/2] Add QCA6595 Bluetooth support
Date: Fri, 25 Dec 2026 23:16:19 +0800
Message-Id: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMOILmsC/4XPy07DMBAF0F+pvMaVZ/xIwor/QCz8mFAjWqd2E
 oGq/DtO2bBoyGakK82cq7mxQjlSYc+HG8s0xxLTpQbzdGD+ZC/vxGOomaFAA4iKX701utPcjbx
 Mw5DyyBF66wGUDsKyejhk6uPXHX19+81lch/kx1VaN06xjCl/31tnWPf+LZiBC26FpNCREL43L
 6mU43Wynz6dz8c62Noz476EVWo8AjTeWdPoDUnuS7JKqmulcgiByG9Ial9S63etpNYYFLIJG5L
 +K+mHkq4SKdNr1ToRDDyQlmX5AaOZmM71AQAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798211783; l=2958;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=FxXA28/zDiP8fXXvluPjA0lhbSqdHvh5I+IEDuYkOgA=;
 b=QU+KbqIRufDQmNeY4DEgfPeghJamK4WqEeY+mcVFyzgv9621TghKOH9cn9Hd2h+TKknvaaZWU
 NBU0tzBlTe9D4a+04Jx6qCeALwx5b/AHISYURNFE2fs6CHRCfZfZB/u
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX7kSYOYz0ALWB
 7nuIvbnAD4UzEXNtQAdoEWbnIBDOQfW5hSnJQfERp9uP/NoLwxDBH8ckkQb4VNTQWAOxZmeVRDU
 AzF7P5OdD0AfREZ+i2z1bwNlLRL5eGY=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2e88cc cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=Dei6p5SHAAAA:8
 a=pGLkceISAAAA:8 a=COk6AnOGAAAA:8 a=epbeU1afslMC50563UwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=FO4_E8m0qiDe52t0p3_H:22 a=M-Yerj1wOn-OpK7r_3ei:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: RakrNDL_X6AtbiniJzR7pc3CFAyGK_j9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX8ZDvc4vEm2AR
 wrIyOR9jh9c9jxL/PitDaY7qiJcioigX805Je6r1ScVJHvaNmaAfq/r1uJQkhKrOdzKO0HuHIO2
 9ZGxu5NxmMq8UNKA+QMEa079cfx+Vg8zrFEoAcHFeOvqQnETtQQPhNP+QJlfV5CuBaLOOMqZqKu
 nuHdzwQPj1QbMaiAaUEsB80cIr8/qJdY5otJIIUhnz0x8kLyFUkfUuugqRE1BmUIveXRM9Zg+MT
 9Pq9rWeFkoj1aXFA9UmOzQZF4UL/TdtEodCjL+JSD+DzxQeCNS/EQMUP78HCze5NoX8UxJtpRAz
 oAUj4hs8yO/zPQs+GGt2ys+0dQINAO4ZRABs3V1UWMTDS+Yyg1XI5PBh0kGpBjJneMEV9hd1g52
 zFFxaS1cs89l65cbyU66EoLAkXMgQzpR6XhCvWe0XZp0PAk/AB0m0+ebaEluqoW1ujbYSJNlcbN
 1E4mN+Adw4RXhjmBFPg==
X-Proofpoint-ORIG-GUID: RakrNDL_X6AtbiniJzR7pc3CFAyGK_j9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250060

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
Changes in v6:
- dt-binding: add description clarifying no regulator or GPIO properties are needed
- btqca: add explicit QCA6595 no-op case in qca_disable_soc_logging()
- Link to v5: https://lore.kernel.org/r/20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com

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

 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 41 ++++++++++++++++++++++
 drivers/bluetooth/btqca.c                          | 15 ++++++++
 drivers/bluetooth/btqca.h                          |  1 +
 drivers/bluetooth/hci_qca.c                        | 23 +++++++++++-
 4 files changed, 79 insertions(+), 1 deletion(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261224-qca6595-bt-support-21fac1145d0a

Best regards,
-- 
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

