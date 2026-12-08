Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758204;
	b=q7wUqqbdbAOkBBJoOVAWy/HU9RCxXN1SBOXieweFm2LQgCfeT6Yi0rHk2nvkel/iDOc8
	 tluUPTR+SN4akXc5zrdTf99WJ1zK8Zi1KkM+AuUXhbe5sdaLEqnhuLybQvBZK7guUY6Vu
	 pwREkvpei/UmAOHqpXZGMqN8OoPOtwwVgRec6Uj2aBwi7pUwprk6VBGCN3ao9yp/zR93L
	 WcfCijt7b1OGkYHFzm3z2V27+kjEK/FJyfwlsLDJFbSNJJvEzRi/bx1UG9sqFNXxBkCPT
	 ui3X4Rhj3ax5OmtLKtUiWghFeJafhamRc7W2J6VuxBn8FdOGBu37HoqyF7PmYl2q5wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758204;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KU0CqrOg+I+DA/52+PGJIa4IqUvI00bQBx1czwXomuI=;
	b=CKP/kZJTPUflTM4H1b/2sM4d9eAPIeS7aW4OLS+SVO/fgrJ8yZPklzcteHSK+JutoY0m
	 1jhKfWmKRUZaDRKHziXTwWkuIWL7pip2HfBlnpIJIOtgpu95XcI3D4eypOeN6gPR+M5dz
	 66TQshmob1yUV6wQ1weMmH50VLxcOrynKocYLsVkf6FGFcmgqRe4r7fc5qQqsifU6kYJ5
	 Ot8mqD2r1KyTN7j0L9mKPEX3nZARzyiJPYBjYbi2jvFb5X2FxU/k4qkrMtynAkb7uo/1g
	 V/5VduCx/l1s4DedmrXyx4uVg5xJVLESyjDdLM0DODZf+nB8MoR9R+h+3H+1dEV6rQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYADyrc7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="aIZtFIx/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F348C606A68B
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F348C606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYADyrc7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aIZtFIx/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IsEIX1579881
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 19:30:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KU0CqrOg+I+DA/52+PGJIa4IqUvI00bQBx1czwXomuI=; b=fYADyrc7KyhBpX2J
	amqGDIliUDs52Ge3yNLj2Iiuhf8jqPVROR+EcpcMfj1pXOAFmYU4ajBpZasTTFiR
	cF83gM3RD/UjA8uvCF8xlnbMOJt73J9TazBRFa/mtOJB4PiJrzsI0+g0T+8cTPoT
	VgC4nSNRhP1eppvYJ6oBML13uNxV0gMV5EFonQuV98n/4JPSG2EUBWy/qDqZL2nK
	R21mNF2TJv68eMofmoKjlK9CxEs/tZ6NMv1TOIMWQibcx5OXUeTg+jj4LY0zypGL
	GDNFyUcfSft2pgIOuOGIZov7NPPalL/GHEtjyVqt9yGh0CuEaD4AIiomAXfWXv9/
	sAKFMg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee892q8m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:30:02 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e13604fb3so73094241.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758202; x=1797363002; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KU0CqrOg+I+DA/52+PGJIa4IqUvI00bQBx1czwXomuI=;
        b=aIZtFIx/8VJ/zIEiaqlQuRlvP7n4T3T9YU3GQac09LacfueNgCEb/oWNLtaUf1DuRS
         zhXwIGWoo+OTQEdg6WNBbDfNbcjoiJsJRQYPdW6kqSF9v+RDAtsmN5LKvH2vBNou7OOx
         w3P/BVtz9rlhJN1ZA3orRbDIDKFiPUKl8FlZA5QYrt3KmrW9t3GvpseYgLpiwbF/QEOj
         v991NTLItGmI2rzUkGbTnHFmQ/lUd3J4uHkwfGWHDXhnbiUAxRGpPg8zRO109Jz6ygkC
         RyWQOkyf5ynQtujpm8l0i2uRF9FbKzjN7HjNlpjk6uVeGlP8jO5pu8hDSphcEhW+Fp/+
         MB2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758202; x=1797363002;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KU0CqrOg+I+DA/52+PGJIa4IqUvI00bQBx1czwXomuI=;
        b=LHM+I4VrEvGxVYw+2gKrwVsBCfkARAUQ63G5O/Oj4DmqRqkZirjzWLUlSF4NpKR9xY
         ef2G11mI8VQHFwGa3m0ozxkiPkYii1R0IfcUQJh5WXu6u0I2bZUrutLSIy7SGUrySQ/S
         5OTATWxiCv/jCfZBKbOQzTPTqcy/bl+86rDPuQjkCFoymDw3At5SaSE9zkk+Gbs5bjVl
         eoP8pBTspmqQ/rpKs+exl7WUKFUFzU/nq2dGfeL4nZHMyIvRuCmNccUpg4xQnLySr1Jc
         V+KttsQSCpbPHQV5qvkVLYDhQTSj+Z1YtW/5KVjTJiR7NO+synCLkvA5+h4L0H9GF/R+
         KX1w==
X-Forwarded-Encrypted: i=1; AL+hErFbZ6EN+On0UqN8VQ3QTmYl0INwwCew2tNefuibffZ78VE8xQCk9Hr3pyZ7S0RAsFUScIwwVVMI14YkNwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvNJ/FCiRLer6tvRb5DK3qNWnemNlAeC3+3S1r2plm7IUpBwNT
	xyhG9CeT9UeWVv2GZFvVMt1sQW6+1wwNdaEfAgB0YFPFTN5Zu3gScTBIzvZeMd5xRAWcH4Z2SAT
	vLwpIkN5evNZ7UdP0CtiGYlT2Bj6W1qtMhhX+P0VAiS9Q8/9D3Oab9N+PaGspq9Qzats=
X-Gm-Gg: AZFdTZc+MHOTyMdB23CEFODAX0u4ly5aq2CZozpVoCJG7yE4j1vz7lTvTncixGzd2Ay
	A3TQG36HeJhOEAj9SbSFMSJUH1TBXPf7b6dCCzms0mldUmPdnkAwcJ2Jb/P6cbYR8x9W2XngPEc
	GVCQKbR/06LWOUAvbaPHj6lpc45M0v8jz5/UD9duAEM4uz8vBhf5ZujosuEMcDyNavzzTLrkj0k
	Upn7FveBRZ8RJ1tuoI5ytffKb1vw2a/tU7WraUnUvwidhSQHKZsdQszo54kOdAZp20KkAFi5O6A
	UMYMA233YRviS17cCyoAqLG8Kdu38dkl4pdv9ygajYVgFP/uzRqm3hhq2bRyAZo5cyAK0WMUszS
	zCYAOyyxyRuq0e0X8v3s2ozDwPnHlUxJoJ4Wz1v3D1onsxiqLLZsJmXa+
X-Received: by 2002:a05:6102:6449:b0:7cc:2086:34c9 with SMTP id ada2fe7eead31-7db48ad04c3mr226858137.2.1796758201924;
        Tue, 08 Dec 2026 11:30:01 -0800 (PST)
X-Received: by 2002:a05:6102:6449:b0:7cc:2086:34c9 with SMTP id ada2fe7eead31-7db48ad04c3mr226792137.2.1796758201081;
        Tue, 08 Dec 2026 11:30:01 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm974050f8f.49.2026.12.08.11.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:30:00 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 21:29:47 +0200
Subject: [PATCH v3 1/4] dt-bindings: embedded-controller:
 lenovo,thinkpad-t14s-ec: Add Gen 7 support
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
Message-Id: <20261208-t14s-gen7-ec-v3-1-1cd317a26c74@oss.qualcomm.com>
References: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
In-Reply-To: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        platform-driver-x86@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1121;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=aW/Ws2tcO1sy5bYtB2QMD9F+QpXYhZTfqTiGgY5aZZw=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGFqxVPBHtCy0orzcSp8KxMuPs+un5CPqpnjSM
 SBYebf+HViJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxhasQAKCRAbX0TJAJUV
 VmwID/oCABPQsAjorUE7PwFwsT4bKtbNyvk7mwBEDBaTAv6/srU/i9/ddPdz2EP823xGDuFnKE7
 fCifpOy3t9JfIfLXfIBp9wm3U8gJKfdwXrYUl8MSlqXfjlBryG4QWacIUr94IXSIQj5CmpI9Xqz
 PIrId4vt6P3wch82GftBwuwI7Cgl4nGGM7c7Nf9ZTWeg+ybCpjEkyJJpWc5aYj5A7xqtMi1g7jm
 WQg0sq+XgG/hhEXlIAG6hqcpusrI8iVBBOT2+uOH61Uru/DnONbxX7K6KzhzgSgGvhsnAeN0vGB
 l5lFVOO5Cq3r+YAtFhGrnv0y3DmWqUmDsLMlbh/vp4JNNNRxxxXwRR8wKgQNTJHCg4+ZB/b8uAL
 NAiNArBlOfervFvM5VZxmFhNvEMrnrNyQn5847nc3xUpKzB2UHBo1EACDhcNf7qONoLqFos47zs
 UbAec8f7cAibZZI9L5EFIJT4Ra5B2/sytM0BzPzEp069DRWAfHjtf43A1ODC+E20/w+QqSCKreF
 g8yDe+B1QeHQ7lI5+ev3JnZgfBur0HF75A26pyM0sfzALbmLvL8DFtAJUPK7EKGcRg2AqalwYbE
 ZiLb22mwDKVZKXZbqM9UFlbWdm2IDazsbf5IbYMKfpZFGAnxd/z25h9hRbwFmERQQgzuKFIrUhU
 /gYi158gJcjrjtA==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: UMMmY8aks8pdTMzjGP-1h5Sxueuncge1
X-Proofpoint-ORIG-GUID: UMMmY8aks8pdTMzjGP-1h5Sxueuncge1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX8PJeJ6wh6JME
 uG+srutOCi1gGVTwSjtu97Hl4WCxseywBLnUpjRpoDONqaa6pURwpHWYpMbcJ44Evw/4q189SSP
 CRPlcx1Rb5qc9qQIp302yV2PpBlkGK8ofi5msGhtdixtrhVzi6vHzHo7aFy7znQ/tFBVH2eNQMR
 95SjNTejkxzFiiya2GtLAxdEA09K4E3HLUBX2otPg4/8Tztb9nlwJdMS2RzN+OgV6O74T1Tsux9
 ER0pfO66MAiZawvHK5dPgJBQqEpT5fD3r2AXG9szg4i1TzVugB+icPkYpfPjOSB8YOXM72HczsQ
 YZNhq4Y4WlelkzFsqMcKTtnUq8hzfQ1JC1/K7n094Z8dZkWRjhlVkDbEAEcbxi0Gli70LzpyxgU
 I4rqv5PcqZuiuqr9hyExlbOy3r16lZO+ONNLazKYtkf8CXx/SvOCVuqmMeNvVeXSolTkUTS7t19
 623YBQr//Tm7MYEfXnw==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b185aba cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=uZMt55wJAR8SEHwxpHMA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX4NlWFjT780HB
 AyKm0KptG3BquAweZHoP8tL7OTSX9HHo0vgnYasVbPLssnv27pPcKIes7XVMcz/7Z7cQqKOmyhz
 2DQZ34p8OVeEh7/4XRafsmePJUq9CnU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080070

The ThinkPad T14s Gen 7 (Snapdragon X2) has an embedded controller at
the same I2C address as the Gen 6 one and reports the same kind of
events, but it talks a different command protocol.

Add a compatible for it.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml b/Documentation/devicetree/bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml
index c87ccb5b3086..99e5e7ae3cb6 100644
--- a/Documentation/devicetree/bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml
+++ b/Documentation/devicetree/bindings/embedded-controller/lenovo,thinkpad-t14s-ec.yaml
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: lenovo,thinkpad-t14s-ec
+    enum:
+      - lenovo,thinkpad-t14s-ec
+      - lenovo,thinkpad-t14s-gen7-ec
 
   reg:
     const: 0x28

-- 
2.54.0

