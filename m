Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104483;
	b=DDPhGnAnPAGSzi2NBP04cB5bICmmOug4GlUrAJo91p/Pftdj8hhUVdZwIAZhsNSU9tuM
	 QaWFGpF6tEu8f4vjDzIA+OI+m/66sDTHnKWYC+BPFzmAcBAFUhyQQmX+8SOAXv5cbpiUh
	 6SvmgjK5TyeJw98/m0xiKyadb+mxsBh0FDV0/H+jfsjH5+iLM89Q4D2woeGur+8iiQvCn
	 XUT5jhVFfOpdinHcBYWU5KGgy61JPL/9rDM/iRxhgcvlthdSyuCoOzrAgA8SUn5I41ltJ
	 ul+tLqFcuMTKiHnrfzJRSfFP3mFUvfXCl07iDVSgWn6Sd04OC9xSct77qCeTLokfCSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QZVLb/NO0JzLT6wza8ZOKNmtCUMK6qXIgM6ELP556gY=;
	b=Pvi2ocuFQeIM2eGYTMsLAGQhM67aldlJdULet+Z8iLHn6N4VSiFG/fQikgp+TbUnhewR
	 Cm4uQWiM6L6YKqgn5qrlZoPWI/ZztAo9nJO8wZFHqx5JrlDt19qiU2Di2/5cxCiXJEjA5
	 66CA3IHueW0Y39EjSXf2yzyW3p/HdDSlwF+jdiDF4yP1/EvPX8qLJrubNwmvUgW6dyBm9
	 w0a9HphuhoKzVa7Qo4uM/9TwyeZKUo9XcjwkZIou4WCwtNLg8XjpXHmgQ2DGks5W/RN9Y
	 kI839Ki0LNN9Ak0ougJJekwKM7y58lfBmqHVrmzB1ADHu5SITQE5nMT3apdX43q13Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rel8bY62;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImKLiGc6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD5B606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD5B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rel8bY62;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImKLiGc6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93rke2177287
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:28:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=QZVLb/NO0JzLT6wza8ZOKN
	mtCUMK6qXIgM6ELP556gY=; b=Rel8bY6264w4XtzwcIInLOCKni8OYd6ToYseNN
	PrZglct5M5+fJqgb4c/MKkOkz5eIr0H0ryGdKIHY5mtW+Zcv74Dm57FInYmYS49/
	d3qIFxeJuZzWua66Aq1Ncq7gC34rMQ6mPh28YovUothYns9HeH9hEFa2NxigNxyB
	S8Zb6Kdl2Q5AJb72WS0OeCotIbH5dgKurKXXfa5Qzkw1SScL1yQEYtxiM+I2KHy9
	35ZIAv8Z5g3Q2a0+pf1hkDHPp5t0FCXR1uj6abQh69W2ze2UzxB5oMQE9Ld0tWaH
	305n7o809de4fKJ1l6u/2TMtPMu898EOpcOew1zmoCVeMpZw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yv4y1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:28:01 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3557812eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798104481; x=1798709281; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QZVLb/NO0JzLT6wza8ZOKNmtCUMK6qXIgM6ELP556gY=;
        b=ImKLiGc6P7A5hiZ2tOYV/Uka6hwr6YEYMaOEDZ1KHs12cM1uET7G2HjJcH0hVymrzr
         Z1nvLcMybOzvyD8Fo4hZXZRh95bB3jbnjcPhjlRBXHNVk7/IEtKRHv+r6tDyACvbYF2p
         juvu+owt/OnzIGCQZIGRZ3raHf1Wf6S2sti+7NvmRvv8yxc74Hctp9iBRn/pT3/BNptl
         CrwsUFdTCoIkNsdD9QZOPjbxVO1ujnJyzbUzpo1QO6gOxmKJQCQ4kb5IQQqwPuSATnmT
         ekPTwele6HZyXlBFJlcsbMGi064RZToNLPBcT0xxFElFCJdX/ilIn1ySjxUP6xmiR+A+
         tEog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104481; x=1798709281;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QZVLb/NO0JzLT6wza8ZOKNmtCUMK6qXIgM6ELP556gY=;
        b=jIXHHGuQv53v0m72W23cp/ZWq+f7R28Uwp+/QE2kGIXs6Fwv0ggMCHHqRmbKMNkrbq
         WWmB/Ryy3JtVrZAYAu/heumoH4d+VhOBWNO4AGElxCJv3nq8l35Bi/8mJq2DtNPmay2p
         5ltGwWqdO+hBp1zS105kh3gQ7bbi1hweEPnmcMyqi5oENjKfrxL2Z1zDI7cuZTfwiTA0
         F2NvK4MaMQXF+OFO0mBxrJA5+4KqBtU+knEV0JkiGLXvGSsyIh8XNmZq6SddTvvL8qM8
         TprFdUX1jYiM9bFq+9jeYYU7HxfE1vBgwGrOsSxmzZ+ytWz5PRvluar+MOyXXlSHe4bf
         QixA==
X-Forwarded-Encrypted: i=1; AL+hErGo1kcgTE+S3IluD8w2N4JZf3HSXs5B23qxRFWteWa/P/cJRgRqb4o1q01D9/tdJAMBrptLJC/0rjzqD/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQJWjto2Wyox6C+rlRecSXFNqXnSvRc+TiO+Qz7pXSmMp5qGm1
	gqtGFd4RvpT7lmdOEnUQ/NwCs4e7QK4YQevle9Krtho8x43TcfE0KgpwVN/tNARuDVKLgqcGEfA
	6W8Rup8B/5htW3wLtYkm5n8wxEnyIn3KQxMVJs+DI12B0NP1GWv9+kW+BCvfPixBv8R4=
X-Gm-Gg: AZFdTZeZ+G6OzgXn8+ky5us5Ru3wxW/e/SMBOvCqW7c5I/kZnz4TNMMJI5rBUiLbjW8
	JiOL0We9hztYjuL1fISTqzcgzkPj4SUPvLxgW33FgHHGA+RggYzrxMdDAeBYyVoWRx/7jgbf5XV
	071JTMGFVgSKsn3mv9Fx1QKzUui/qKQ4krcjCdkDpbs4bi3iauPKZ9H2QxLhIUpxnVSjQMyQMYm
	5Pj/O2Q2E5aERsqHbqk4hV4NZWDp9ZjpgZ+B6l+Fv7DsIA18HVc0Wj97dRyMUk1yHtKu8sTRo6C
	OPS3cdApLWbabgOGKEsXByDPIH9td92BXGz5c/kYo0W98tZREUkZUCB7Tjv2OJ4+ufth3S6HCZZ
	GKp+LGmeN7a32eTUm9U97IioUYgjvQtBRfedP+4Meay0a3GaUHbiSYiC8DilUUEz2t/EXB30ICJ
	MzYW4S377iLw6KqaY=
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr11264931eec.0.1798104480796;
        Thu, 24 Dec 2026 01:28:00 -0800 (PST)
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr11264894eec.0.1798104480175;
        Thu, 24 Dec 2026 01:28:00 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm48560109eec.21.2026.12.24.01.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:27:59 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH v4 0/2] Add QCA6595 Bluetooth support
Date: Thu, 24 Dec 2026 17:27:53 +0800
Message-Id: <20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJnlLGsC/4XNTQ6CMBAF4KuYri3pDAXElfcwLsowaI1SbIFoD
 He34NafzSQvefO9pwjsLQexXT2F59EG69oY9Hol6GTaI0tbxyxQYQ6IWt7I5FmZyaqXYeg653u
 J0BgC0FmtjIiPnefG3hd0f3jnMFRnpn6W5sbJht75x7I6wtz7OTCCVNKolOuSlaIm37kQkttgL
 uSu1yQeMe+M+F/CKBWEAAVVJi+yL1L6X0qjpMtNqiuEmpk+SNM0vQDtjqdbYQEAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104476; l=2500;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=NXSM9bF48BA91wAB7Vf0gfbwURX6XIiYKVlS5Lcbc2w=;
 b=PNan2Pa1GknRsZs0djqVWTJMtffkCaDu0Y6By02mpqiBBKaOH/umxZgs3NIs0GAQcvqvYwxIE
 Lx2N8EdMoX9CfjcsfyO42sSgLpamtNvgFZd9X52RW5esfyBMbZu1IK/
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-GUID: -XYvSDG16I2T9koB2ZTTtzUnmiwLi9QH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNyBTYWx0ZWRfXxnAp1cliSX/r
 f9k+r3wjyN8hGZw5NM8Mp1CqrqVuTbCAxTSLiRY9+IeQbR88/omFP4KCvqmBL/97jpiWh2qSXrZ
 n1Q6LCTCnqoezP9d+1zHDrW6ixIZeyVaTqefe+FwwLoQZxDSFu2bMxvPtq6bHappoGAGvfapvF3
 VeC47uuirvRyIRdfOdpofIUt7njFemdBFTJMOVSEc3E3qCTYX11a5WjBjyk2hKA3nGkZ0BLXq1W
 gjshqBgX/d/eM11/cKU+rXAVwfb0+McsSqYLTrzgY1dwMQoc1PhURcKE4XI8DkCn0lBAhS1EVCw
 MvS0g9Xl3bhZT11UFSEQOdt3NDUiZEV5H4X7HpCJhtIEhvtSbRNPPnCOtOWkHqcIld18g1cXlPD
 ennuX0FNoQ6EUb2wdV7TtKHd/F/Xn7vMojL6Y2wCKh8JQyfpJDlXJ+JkMB1aRtwyhaELY9bD5su
 z0C6rwg7bvd8Dd2Mm5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNyBTYWx0ZWRfXxDPtvnpZL3g6
 GhYG/ae2esMixrmZGUZ8Wcbt4bspsNVGZp4hBtZGRJzUJD36NHf5J4qQ2GZM2NuMVhkh6I0FHYc
 tXNOsozKuL0p9faQGbjJSyP9mautR/s=
X-Proofpoint-ORIG-GUID: -XYvSDG16I2T9koB2ZTTtzUnmiwLi9QH
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2ce5a1 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=Dei6p5SHAAAA:8
 a=pGLkceISAAAA:8 a=COk6AnOGAAAA:8 a=epbeU1afslMC50563UwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=FO4_E8m0qiDe52t0p3_H:22 a=M-Yerj1wOn-OpK7r_3ei:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240037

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
      dt-bindings: bluetooth: add qcom,qca6595-bt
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

