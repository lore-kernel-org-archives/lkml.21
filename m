Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100193;
	b=CuSUDy3quHsNBMZVE+nQn5+8b6ZY1qJkSyj/p4KLmFW8zrrpOOIyfzfGEcX0j9+O1N6k
	 2WmK8FSNiOD/apbS3U46U0d03eiXLmqDtnoXeAvBBeNlWE3La7s9RLNg9YP3xLbUHZNQh
	 ZSsXdX3tRt5+qtBRfLhkqEiKe8fwChtCQtKeWF2EmKmgX3X7j2vz6cecPhHgNsEyiGexZ
	 GDh5LQdbXV4pWPZE1CTSPqcFK7tDsj8XyNv+RsJaINwIi/X0jZkSIT8gTiexir9EcXN9R
	 +uWl8FeHV/F5rz3pqinqNp3/WL4MvH0mPDBxbrAfY/fGf6cK8ra9pFIWcf8RRxqrUwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100193;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yldGDzeuAvtbWeGFoHnw60NN3jT05tFNcWmDhAIHNDU=;
	b=v2YopnBvBQCRyRSW/Daeap4QqScLvZhhq07vM1SfL7BmBQyR+EjUcqItSvWnTcmwQTgv
	 yMtju7yPt0CX+0+0aO0jARPATFR5C0fry8ikiYYe3kZTuJ/4iKfTJORXU6GSW5FDuN8at
	 J3c0ypU20liJNQv3o1BbyJ+wOEP0vkumr9kV/oGiFY3ecnYVTlHVZ3azLzvFpqLPhsf38
	 uU/YB9lpQpKIytiOfnZDwDXZrk0FPqYMGLZlx5kIV3sAOR4jPytT2EoQqINPjCCF80NE8
	 mBdjA6DSnj4Nmg8iQQH6hY56R8TIKf7/oPT+uA4GrLEYLwGUrmHpwxdNLIzGtHuNsOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N8yp0ldQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=COD7mUhP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFF1606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFF1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N8yp0ldQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=COD7mUhP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SQTq2278661
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:16:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=yldGDzeuAvtbWeGFoHnw60
	NN3jT05tFNcWmDhAIHNDU=; b=N8yp0ldQne8I6dc1swYM0x7Y1m+0S3A+eIKila
	LCe9VD3RWq59cYUxCIiwuOqeUPBJzeXMMZouGHpcpNNlYuw1BCuxM/VTikjW+HAo
	6Z2PZyP4wQBLsylY1oXGOfUZL/2iV/UEqLEViwyCZQ2CLPd/zIYWlpkhZp3QjpWD
	y8FGFxuFuFTNuBCCAnJi995UrQmLS4YrB/mtMbtjyENVBiWikfAP6Mdl2hr0dmCT
	ZJV96rpEWs/p83cFPjg38c6UdHj1eMt2I+tPh9jEykq2Du1xKZz8+rPAMLsLaKEV
	d9IR9rCC6s1WIDfF0q886uslgfCcei7FwYMB8qEynHlCSTgw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw71n61-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:16:32 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38d06971444so2088416eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798100190; x=1798704990; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yldGDzeuAvtbWeGFoHnw60NN3jT05tFNcWmDhAIHNDU=;
        b=COD7mUhPloSKBQNc3srOo8gKjCyaee1Zfd2J1b4KjDXH26pQ+PKFD1Z11yjwwTiUc9
         PKScKfyAQekTWDl7BTX4NemIgyICp9KjfvNiqZClIN0Z/l8yEAtNlhLmwB3EC0RWAmoL
         an/co4mE9aQ1+VGdCGxv66G8SwggT5W752srC0O/RU5y9ZrL84eon2kTOO5GXXw0FEW5
         mk/nyDd99eDsTE0jIBzrrtpDZTofd3PFY4LoSFuuyMgfIYUrI0bLPPX3LlKcMX45heWr
         xqQA5u0jfBzUO34mX7Hgl4yudUSJuA/GRUQWSXR5N9FtBwiffu82Vs8PUeMKR648ns5D
         OXAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100190; x=1798704990;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yldGDzeuAvtbWeGFoHnw60NN3jT05tFNcWmDhAIHNDU=;
        b=eLT/BxOZd41x7SY5p+n948iD6dyro/1pg+sKtCx4gfYvsDweG+zED7njb5WIVW6kRm
         WEwRyy0hAHuPhg7HNxuwH/yRr4Nu8dltKDLFqCqN/MENoRB5I0rv0DLoMmZGHddLcsmP
         /k93s7JQksEd8loVClu99Q+VqjTutLUuIucV6K2RTW//oRMry0Y1H+lcGQQFBcUNYZrH
         daWP492CdA5tD8C0N+dZzoltnnnS8nW63fxh0olzW2BoIXATL8srNlz1WvvPPcKyQ3pI
         +Ua26jdrypL8PsMnfh1/MNqcn+XmknEkl32x1GRF6AetokFKOix/VMoo5Y59nSchBxKp
         GzFw==
X-Forwarded-Encrypted: i=1; AL+hErEElTiEfV0Rbj4CJhLRk0jVun0UXvYjCVMXWJN7vdTnij4HDTTdfANXcorSQHhkT6pAMvu0A/iNhUrW0Hk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjqMe/IzpwAjhJx1xoKa/HYTMLSqhecMSNFlGEFM9TFvjT5FX9
	quX6D5WFmgVJ1AA1irwTDpi8mUZZnWDf1tnOD/ge6DuMMtK5SjGv/HZ0ZHadN04ez27gjYB9IaX
	BhzXkTP0eUfJQacnfVhkiLRLJMA+6f86gZzjvjVQU+UPmsPXOISSTdxlN21ZOaufNixg=
X-Gm-Gg: AZFdTZeu7sc+GHEN2xY2YLV4n+RkgU8XGv4wiHHeYgBAHasVQ4l1fjEaFaztA6JK3/v
	XLLM6VOPNz4yR+WlqQMJPa7WuyTXllN+JnWHnZO9IuP6N0MtYkGAOxG72UCxxNIpGiDCCzZt+wT
	2SI7+C07qLC1pRrRXBzl85RSOfFzdiVdxojR6rglRhcxakwrVN7X0DQ6yhRgW4h7/v+1IYLB4mX
	3c+MK4hv6kLzeC0gpckFcK4ZLQcGTji8w9RZEs6HF4EAgrV31tvQzoJMOHSK7ElWqYxe7zyP2fw
	DbyMdYmiSvG5EgCa4C478SJrQfaFelPQGdT+mG6hg0pl7D2pF9dWl4T8DBMirMq8y3iWFyOKaqF
	iWZMLlEhjhshkwNIeHEYnA7kxQBNXJo3AJzn3dGOwz3DPmuGQ6P2Y9nBq7oRdFudxlPNzEsizir
	dHQKJQ6OtWdwYjynQ=
X-Received: by 2002:a05:7301:9c87:b0:38a:c7c7:8f5b with SMTP id 5a478bee46e88-38b27880cfbmr10247637eec.12.1798100190305;
        Thu, 24 Dec 2026 00:16:30 -0800 (PST)
X-Received: by 2002:a05:7301:9c87:b0:38a:c7c7:8f5b with SMTP id 5a478bee46e88-38b27880cfbmr10247593eec.12.1798100189714;
        Thu, 24 Dec 2026 00:16:29 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm60862913eec.24.2026.12.24.00.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:16:29 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH v3 0/2] Add QCA6595 Bluetooth support
Date: Thu, 24 Dec 2026 16:16:23 +0800
Message-Id: <20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIANjULGsC/4WNQQ6CMBBFr0K6tqQtFIIr72FclDJIjVjolEZDu
 Lstbo1uJnnJn/dWguAMIDlmK3EQDBr7iFAcMqIH9bgCNV1kIpiouBAlnbWqZCNp6yku02Sdp4L
 3SnNeyo4pEh8nB7157tLz5cO4tDfQPpnSYjDorXvt1cDT7mcgcMqoYgV0DTCm++pkEfN5UXdtx
 zGPh6ROEP9NIppqLTivdauqWn4xbdv2BqZesWYXAQAA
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
X-Proofpoint-GUID: TO_dyQQSxoOKgRCBrCiu3Ey7Ej0Q6CcW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfXzxfzNFARhO2E
 +DM2D9cpYd3HaO0p1/KD5DdVVq+PUadRvRTI+Y3ocuqKNy/APQfyKgpGGaqoFbX5N4zsSckwbTe
 DDQnvfoa1oEgto/6aRfPLq0c+8PaVN6aA0e8UKt9ZnLqNzfelvCFOpkJsuNB8gPOQipNyIrSyBQ
 10nSiGwSR6NIaKx0FD8Kxa5Zh4+tncDUOOjBhuTWs1/utpqr3xX/JZQVM+K7FtmEeXnvNJ79aO9
 UEZfJkOD0IvopXeCGjL9mKuSfjTZh9IeyNXXgMtAgy4T/H6a9/aNLWSfqCiKu4KP4E7cUrlETbw
 QqZeEX2L5hxxxU9O1jWV1AWoxlN3R3c27kqMj4+YM1PdJYiFX1OAub0W4oHgtiyGyjjSJ/ZXK7G
 ArNVS5tjNLCZrV+xNfgvXPKRFY8LtJYEypCVSwGROuIMdcX7dtZDkl5ycSJrWHIcXv7szUNAAw8
 ZlkxUBnx6USEzd3mH/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX+pDoO/rYjAEU
 PDdkcBvk0rjaVrJ8dhvStfbhNkAwqS6ZoOZh7U6G+EJuCbfS+Ym/O/rAFHnQlu46yGcJV2a/Vnu
 XMRyYELBAl8xuCim43XMruhULkcCsBU=
X-Proofpoint-ORIG-GUID: TO_dyQQSxoOKgRCBrCiu3Ey7Ej0Q6CcW
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cd4e0 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Dei6p5SHAAAA:8
 a=pGLkceISAAAA:8 a=COk6AnOGAAAA:8 a=epbeU1afslMC50563UwA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=FO4_E8m0qiDe52t0p3_H:22 a=M-Yerj1wOn-OpK7r_3ei:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240032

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
Changes in v3:
- Fix hci_qca: add QCA_QCA6595 to baudrate change event drop/wait switches in qca_set_speed()
- Link to v2: https://patch.msgid.link/20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com

Changes in v2:
- Fix dt-binding: remove Linux driver references from description
- Fix dt-binding: correct firmware-name (NVM only, no qca/ prefix, max-speed 3000000)

Link to v1: https://patch.msgid.link/20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com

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

 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 41 ++++++++++++++++++++++
 drivers/bluetooth/btqca.c                          | 14 +++++++-
 drivers/bluetooth/btqca.h                          |  1 +
 drivers/bluetooth/hci_qca.c                        | 23 +++++++++++-
 4 files changed, 77 insertions(+), 2 deletions(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261224-qca6595-bt-support-21fac1145d0a

Best regards,
-- 
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

