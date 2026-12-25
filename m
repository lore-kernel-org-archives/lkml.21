Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211793;
	b=SUCLOJrIM493iZGvmc5VxucxuPgZRcrvXys5s5/sAQN/hP+ztabak44sN1OZfpy+mvlu
	 zGvgEXPLE9z8J5IVSv5Ho4WGuG0SWjlkXDA1Lwb27fPyNpjwnEYm/GtdyGV1Za6Yf+tfI
	 LSw4zdZv7p3XSPOu8nx/UIazJrHk45q0bPw/mFFoGKoPyubfFQtm83nP1LhdK7v9y9V6g
	 Y01pTSx7h4LnkfJNhse0wviAXIVuSUJorfqSMYs+gARNr8kz3TbGoH70dx8xQHm2fF1V3
	 BiBvSABgkKhFYp+b7ZGIjzMip4wfiH4+Tl+W6QSnSrqUTSI5d2vzxPXxgaj1suFTg6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Oh9NiDFZnO5d9rf7JyPcpcczoM1YZ2XZZDpmj1i7Ilk=;
	b=a4YD+mjs1BJ8M9wb0I3XCaUI+ZI0iAqBer011Tw+rsPCyDzK3erEALICA//bGNlQwqhJ
	 c68yeAHZNtcgH8pLSyOBq0JsAkKwTavT5jk72nWCymo+7zzHJspbehdwggJZSKPv16z1L
	 CWLbGzl0QBwGePZWwSZas1BdoCTjEko41ZtwPtdIW02oL+gYbqQnJ/xZYM3RAU0jgmQle
	 FfeE5bI1Fu/7rQdb6ouToPxH0+FAh4JJ1Xb+nJviVuuGFTk9e1sdij8IASsd8+RN+sE5x
	 tnGJ9J7NU+0W2RNZfTr0lMO6IWKLGh8IKySxw5ueEN5zv/3nnKoW/dJZEzmy3oO/IuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iyVhf909;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5NSgDPj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A57606A336
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A57606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iyVhf909;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5NSgDPj
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCAuSE3138547
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:16:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Oh9NiDFZnO5d9rf7JyPcpcczoM1YZ2XZZDpmj1i7Ilk=; b=iyVhf909Kvo2LsfE
	NwIG8NNSfyGN5+fqsMiR0r4R78QGpAgKd9Kd9Byua10EFEui9eQKwe7emMBdI8lE
	IoICBMBbKBRizbkt+IW+Zodelmt3iOP2ZmTIwkmxAL2vMfQCojLouRM/owgTbIzS
	lVDPey5py6ubPdEbLQ9hpjRBWNRTtXm5M+ZXb2nAwpfN06jUnRvkXICcadXOBPV6
	98CXz7IjNyNa91taSsUyVk51QRujHDar4BBLcwIUXYx5YpV1JAnzjNLy9YjC0S7K
	IJxRFYR0UXrpK6ZXfDoz6S9XPx8vUkNHxbi5g/l4mRNdfiVNrns8Qe3IfBYJ2ZVQ
	DjO+uQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfjb6w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:16:32 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso5141667eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798211791; x=1798816591; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oh9NiDFZnO5d9rf7JyPcpcczoM1YZ2XZZDpmj1i7Ilk=;
        b=O5NSgDPjtOgApOsa/uZpmJiDBaKS3fPNqio54caI6z+V3Bt0O6OSfIQz0E6g+M5Ij4
         C+U5m3y7BqIspQWr8GSDPCtWmS0hkC/oxb7+REehYy+81AsrjH+QjkSb3vKq4Jy604Lv
         jurCeCkfKc3mNaeFnHebsI0Gg6ZI4XVXH501nAqxMxQFoDNjZg3+BlcmXEUrJnomzhUm
         faCMO+Ize70wJOSXOkl0Mur1ROg2DpJEoamBekRvtK6d0Nl87xYwPwsHoNpazKYAq11Y
         Z2NRmuALHtt5hComa/TjXWNj1eYjpJz2PtdGvQw/7PS8PFoityonfp4hyFr6ApwPmO1L
         OgPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211791; x=1798816591;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oh9NiDFZnO5d9rf7JyPcpcczoM1YZ2XZZDpmj1i7Ilk=;
        b=vUoMrG+AaPJrBqDItSs35z86qxT3n4abh8+wWg3WGOo3R+QLqMCsT2ihT5K1AV0MNV
         wK8hCnW2TH4d18b7HFjHz2qMzz2qA6sbNUvf7/8b3WocSKsSgsSXXEiU9D67XGTOoZsX
         jFqhS0/rPxLNcidWQdbm6L2ngy0tn06d7fFCbQh47c187ZGbYoQ0Lo2RxcIclmyYBZnu
         4Q1OSRJ80V2Gx0t0bXoAP6ULklKv7iM0BDaf8skHGKWY2LA2fKqvqwhf3bbIjz8YsDkU
         3Y++VyfXTkh8lHHGt5IDz4GmyuYemBLaU6N+oyoygITq6MPvdpZJ9+uCk1QbXmQs7gVN
         RkrA==
X-Forwarded-Encrypted: i=1; AL+hErF6mt4s+0jcLMEH1RVtrJRYWZjD/p4ELmz1oehOCTVMGy1nc2QFuIhV3MQy4JuVgSThyYvVdxv5YZd0z8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uENC6czKomolwXaMqEHVmeo0QPx1pEj/LynFHJwYyQXW1lynMBr
	sACCjTSGKGzj2ppGNbSNj/Cec/5tbdyXcTGZErWsZRyAW6IZUSyq2osKkrObDIsXciunOQl0tao
	1XDOaVPOf/ETxXuGP9iRsnh1PaViG7Tz9CTQ8ewcGvEp7DvRd0r4+vVE67KgemF6gK2c=
X-Gm-Gg: AZFdTZebdKTXdrewjQUO1LxGB3z52kypv0di39P4dY6/oqKLqMTE+E7M3fDyFaeBvnK
	c9pFHZDGj3Op5WT/aLsHz1OYn4y21+r9jpqHaD+oy8GRp+ekmplZBuKJE6ENk+m6vfHmOIlTUL7
	Wh8mYTCJHeTiHbfOlKWP//d7SBc3+XWnt1NIKBnXID3ya4fW/WytEOaoaUE5qcsjvN50C9fOOMh
	G/CrboUO4zxAtUnMkDQ2hKqfmSww61c1QtUWyWwNA+mbF8RqXXYL9w7q59wkd6efWqd9C+S2Tah
	Ir0q4dO0FIHeQLxJFQ3kvdxIaxTuhXrXuJJm7c3/2VD6p9Icv0IiumNMO8hYkwSI8aJkV0QlN9t
	7EvJKy40JWf3TP1jiz9OuzdVfdxMeVzckrjhJIMqjBS+gX2QZzZfamnL1ZUSbnrx/ZoeY0CFTa6
	lKfSMTwa3VDd5uvaI=
X-Received: by 2002:a05:7300:546:b0:369:d8e1:7bb6 with SMTP id 5a478bee46e88-38b2795e9admr15271899eec.25.1798211791500;
        Fri, 25 Dec 2026 07:16:31 -0800 (PST)
X-Received: by 2002:a05:7300:546:b0:369:d8e1:7bb6 with SMTP id 5a478bee46e88-38b2795e9admr15271861eec.25.1798211790977;
        Fri, 25 Dec 2026 07:16:30 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm28674378eec.29.2026.12.25.07.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:16:30 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 23:16:20 +0800
Subject: [PATCH v6 1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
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
Message-Id: <20261225-qca6595-bt-support-v6-1-873611105267@oss.qualcomm.com>
References: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
In-Reply-To: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798211783; l=1988;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=oXZvcFiNe3gkuXzMeiuTzQHtRQqgBCRMg8Js8qneHME=;
 b=gqZyeszBML8mYjhu1+B8b71UKSMAdxw7wPrewiwUlA4+wjSWKKp/mT437Pp3c2XMt//btbwMB
 AyrORTW3FsWDrmijCL34rfIBCR7x3KNEmANrxsHzc/BHS+UVWZ7n5Ky
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfXxDJZx2yl0FjO
 HL5ZFOI7LV1+WCL+4FTa2PsJvEpXATGJKXJCfcr3m2V03BeP9TUSn6nUFeY1DLIKlh6xtG8BdJB
 z6bzKIORJyCg8BxoaGFv6kM3RF2jtVw=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2e88d0 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=GJwfwH6uDBmCNSumD5EA:9
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: 7f3d0hgqWfccE2GsR8w8_FhLKOZlrmAS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX7+Fi1Dbvhihk
 3+lyJCgKm+tfDw05F4N0vaE8jzMVaoetXmP84F7Ge5pK1SZVDTdTJEe6smcEJL+94c9r3fMkNYv
 Duumf1QyTiI2PwZMfol81pVYUqHazc4TFg2ruZwg6b2wam2Vt/wb5y/uBYkd53/ADBmHh8xUoin
 U5pqe4b8peY+i/FZ+hVuqR8HkVfR1gaS0/YbwiWHRDySagn4Lc7vtQpASna9ylssPe2A9n2QfCB
 LSeV1TuXfcf87Ffw0QGHlyLIFr13Bvd1v/nSmliejjhlT8OhIV0ViE0LWtTYFq0GHOjdtFMRTTF
 2uLx/hZ2BFJaV0ogGDCbmOec2uvCyuE661J2vmHqCMnDjeDHKobvfF7j4Dw/HqttPeAma30wnLg
 ciw17JhI834w+unOwEcCUX4iHER70V9RQe0o3CZRZ9AuhLfhWRdJlFTk6sf4Frd09h+lF1AUoyQ
 zL9Oa7lNik/4mN1favA==
X-Proofpoint-ORIG-GUID: 7f3d0hgqWfccE2GsR8w8_FhLKOZlrmAS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250060

Add device tree binding documentation for the Qualcomm QCA6595
(Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
controller in M.2 Key-E form factor. When the PCIe device
(0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
automatically creates a serdev child node; no regulator supplies
or enable GPIOs are needed in the Device Tree.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
new file mode 100644
index 000000000000..c301afa7f0d8
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
@@ -0,0 +1,41 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/bluetooth/qcom,qca6595-bt.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm QCA6595 Bluetooth
+
+maintainers:
+  - Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
+  - Rocky Liao <quic_rjliao@quicinc.com>
+
+description:
+  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
+  Key-E form factor. The module draws power from the M.2 Key-E connector
+  and contains all necessary voltage regulators on-board, requiring no
+  regulator supplies or enable GPIOs in the Device Tree.
+
+properties:
+  compatible:
+    enum:
+      - qcom,qca6595-bt
+
+required:
+  - compatible
+
+allOf:
+  - $ref: bluetooth-controller.yaml#
+  - $ref: qcom,bluetooth-common.yaml
+  - $ref: /schemas/serial/serial-peripheral-props.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    serial {
+        bluetooth {
+            compatible = "qcom,qca6595-bt";
+            max-speed = <3000000>;
+        };
+    };

-- 
2.43.0

