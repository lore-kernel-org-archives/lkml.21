Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118791;
	b=WpY+nI7D/eWa2lcKCqu1h4SDFWnOYymmY7wC/yzzjxCftqGnDGLKH6IZ6yN771EqVfOU
	 qfxQVE+ZaHZ4oNOybCSK/reXg4F747YcBwRvyGm2QxkclZpnXIXC+nkmVNuDuJhn4mZ4K
	 yJ3u3F8BeF6OFcJcs4/Rj4pX4YuuegjpChIMB+HYVPH+7F429W+/yzSkrjxlxhangLCcV
	 2xWiyC5Phw5m5X6aHGovZd1x9dTngDBsnPo5X07vaGLOMm28eFHNBr9FjrlZeqUtjjCKa
	 txRir8ZPdAGVbEGacJ23tg0eEt0IFez6kbeP1PKxJKaOiIKOgs09QFZt9wnK607NY8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118791;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OErKkHiRJgnz3qBnSgNQ3IsdgK/+rX5RqQeCWhU0ADU=;
	b=hhLpIzG3DMrXqeRwQvyUyjq9xEGrk+zZE33dHhPxMYo3ZbeTmstNCqhFOvLKkGdM4dDc
	 F7ZRDJmcdpROv1BJ+q0iV1PlPXF3RccKY9E0Ex0UzY6biSdZqAhjZrcn0J5oy05zlPY3s
	 +lDUNfWOXCHFWcddJryLrgm4HLl1mBphTaJy8BwGoox2rUTY0AwFlI2Yx5xkTa1OMhcJV
	 KjgyLFTd3jEBqglgzVOoS/i488b/Oy+koGG5xYytzvQh/gCcITCHpWiiqqUUxioJGqfd/
	 quRFVsouRqQizHGp2qdbjOT9EcSHtlT/TLEt4Baf9AtljTQc3nVHkVH/7ewYY9t5ZqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VARgn06u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eILknhOy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC05D606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC05D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VARgn06u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eILknhOy
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3ROX2481129
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:26:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OErKkHiRJgnz3qBnSgNQ3IsdgK/+rX5RqQeCWhU0ADU=; b=VARgn06uRaZ/gtV1
	1liLjAa4OHHdQy1D3fy8Djkzij0r7sc79ULp7yJrtQEWnz0lfttGrRjkWSjYlNzk
	zDuwfHp+X6r1Ez+jmtTrnx7GNA5pe2MQ2BPZWqzri7K+eS8c+qZrlSMBaSTk5YmN
	M2zwP8ivzsK4UgMatw9JRELFyU4GJ1SZBiFpf2piHUiwCz6E/1AJvKhFOgDozjNJ
	q7VZjoLK07psUVXROpd4jW5YfxN13iPuZBn7NbR1+adupDLmIuL5QrJnmcBHwNPZ
	rvbi/FqLZwqkiMAc1NKsjZEhkYqlPL3K/+PD15xQuxnZ5AIECCA1N6zLE6PeeUF8
	GiksCA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpda7a3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:26:30 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb8581b2f8so2470072a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118790; x=1798723590; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OErKkHiRJgnz3qBnSgNQ3IsdgK/+rX5RqQeCWhU0ADU=;
        b=eILknhOyjIv1uV5NgQPTzSkau5KkPuUC1+y9Dcb8iHhlXI4X+ltFKsYIOnXDr5RBNG
         uq/zh6g4wgfA73vOXsCzwMuFBhL7j8wk75UxoLnMCJ0DUDmlp/pN6kVynb/Jn58A9QgS
         UGxree81aTXC2R4TckCH6ps5zSUvTYV1kFPWJc34ZsINsFpo0qUyKWq11iNNE1P3GUmj
         tjLQMp5ay+3dGDUtCEcR5CEBUXs/gj+xWAUsIuhrqhudsvqA2PQDv0Wz0iQkeYCvWPAP
         iG4t2DUU5AfFdxAT7T9+fkBPAGPhYW0mYgQSkJs9stIjuqX0rvWZyr56NlIpVaLagN82
         IlKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118790; x=1798723590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OErKkHiRJgnz3qBnSgNQ3IsdgK/+rX5RqQeCWhU0ADU=;
        b=pWzSoKCt1GCrYftwxFy9JCCUiKdgSA5CnjPQzNSqh6GSNZAvTi4fdze64Jqn2wbWO+
         VF8GtBvNcfvojzTjBW4n1DbUjXe7ma2/pYUph/wQ9lRzCFJS/VX/22SVqUJVrQ11/ybR
         10nfd9p/rOoDRyg2hMtknXtpOaej1FwwaJC+/qH0XKE8EMjprlIbWoMFxWPHEfo0e155
         0v1oXmcdcPa2CVAXiX5PNK8YCpUv0AyWw8a4M1mqd/T5U9sQA29dDirYpOsl1CKdG/qv
         mYYVH9meB04abdNEKYeBda1dxTxchjtz3GIMWEGPBKku6lbGGruN+7fy2F7vDF1oX3AZ
         xGgQ==
X-Forwarded-Encrypted: i=1; AL+hErHJHCAXCJk48yrS/IR2dJa46ARTUQtOJvnyobYPLvWfzi/iGVRtiJZYaH04wNgJLuThX9xqUmLKItptOUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWu+KdtmfbL8lYkuFL+0FmgCMuwnD8LzmuleU6G3qmHX/NngEq
	+ZS6twfbOVNZXY60IPxGv7v7vJiGJ37pqqjgv1lnwb9STgqgtjPbkOKAbOX7QfSnwkXC8APpzSK
	EPfY3lCEtTYgUg4ulepAMyTJrchwhWQNKMflSaeNYLUnOLnb5dAvNJoXX2HEg4lKIQBc=
X-Gm-Gg: AZFdTZdf6144o1/ZNo3HDZoVmgmdnyG7G3oCkhcWqatgk2Kbdzf9yGolMwW0nhlgYbC
	oxd9StF/CiU6vcP9Ntq7MgPqe/vLrhPJeOg1i8pmjKFyVE+0Qwp600XU4k8XNgmKpfhA/S7cXPR
	mNw9jKcamc+3Dh/690tyl9PqJMCGX5iaRxotJ63OmABy5tkBSwaviKAkItiZHLqr8lESrrRXPCt
	iaKjPDW7HtJ0JHPXzpi3h2fHVj+aodiGOZiwZGHVclZTX5JIqFE0w6odWXSf5mIejUl9BqF3TrA
	mcVT5SFWrb+DtvBLBROqzLgNQUZuSlOIMs977pkuyS1f6ln4K2HlcJUvtZbEoUgSXOcYXmO3qaq
	xK5/iNcz5aEzys1s/J61iWAqeZgl+YXlidqEvElN7ji5xivYjnWBMtU97p34vDCggbeHvIqUy/j
	eEEhmOVMrbOYWzQ9aZligLwSOcJ41CwSTKaSZIcHOGBEqezLAecWcgL2NjlOKyyf/zYatvqp6bW
	oyhQGjLrw==
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr5392383a91.10.1798118789563;
        Thu, 24 Dec 2026 05:26:29 -0800 (PST)
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr5392372a91.10.1798118789101;
        Thu, 24 Dec 2026 05:26:29 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4215073a91.9.2026.12.24.05.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:26:28 -0800 (PST)
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:55:51 +0530
Subject: [PATCH RFC 1/4] dt-bindings: mailbox: qcom,cpucp-mbox: support
 multiple regions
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
Message-Id: <20261224-mbox-v1-1-23822f62502a@oss.qualcomm.com>
References: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
In-Reply-To: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118778; l=1390;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=cerU3WNHrkVxmgNRLAailYqMF3iXnXKyjhX1Sz+opdQ=;
 b=o8onMG0/fFkDiuzmZdPT4Ky7uy9f1zD5h8FEayZmOBOH1oLhaE+geKlaOJ4b5h00TYnhrJK1A
 iQCHJxy6yeUDJG6SMXgJD4hmslJl8ZVXxz7d638nXR+t5IBQo9c8OLM
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-ORIG-GUID: OE6CbK-T8pW9KT2Mt_LSGlNMHi8EzNVw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX6hJYIaaQioHo
 uhLICJLV1VcA6HufX8wPQZgUW/VjgSAshKX3TahrWwQQYEBjQJr0eUjsuhG4bgG/JryxymyMzDv
 Y1943pRcpa5qXQH+7OueWI8+/ON3XSOUIeYGgdLi8Ha704MG/KFActekV5zADSguQiC6mwpYg2P
 cNHSbqYREp53JmK7+INISAXmVqLdaHa7WCBFtrEpRGgfmUTzij9cPdUXXVw8hxY7LHc3sPgoIHa
 QXFMp2AEdoySgQlgxgPJIjbytbWXH1thZMOPPHWYoh4O3WRU5k4PTYK5TXFx5qt/G1KAv8Sp2v7
 FPn8gxWDsvvO3jfB1lvbSOm88Guhw03jqoM0H7M8fXBMkUogxVU2Pi9aUQHuWvSW/TIne45d4Vz
 z5OTYxbJJc+uJ+NxlvJMBlWroR1wtDkgnNY0fqljMLzTQswPzbscpALrQJPWYH4mKsBUaSloPH5
 8qs/7bCS07g+eWiD/kA==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2d1d86 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=xyU9riZhwRvQypG3n0kA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX4jv/02zMl9UN
 yxsQ7hh59pmme94ZfucB6DzCZmKNkIp6yByQYo5FbrKj0uC25Ta8trDEqz9Dk93p/Ao4xxoFyma
 MGbMtmgVnavr9rEYV/LDeZsVaLMle3A=
X-Proofpoint-GUID: OE6CbK-T8pW9KT2Mt_LSGlNMHi8EzNVw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240053

Describe the qcom-cpucp-mbox driver dt node.

The new representation assumes the first reg to be a shared RX region,
followed by 1 or more TX regions.

Mailbox client now encode the desired channel and region in the passed
cell value, the first 8 bits describes the desired channel and the rest
describe the desired region.

Signed-off-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml b/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
index 2185920e1b5d..9f27fe9c0cf3 100644
--- a/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
+++ b/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
@@ -29,14 +29,20 @@ properties:
           - qcom,x1e80100-cpucp-mbox
 
   reg:
+    minItems: 2
+    maxItems: 8
+    additionalItems: true
     items:
       - description: CPUCP rx register region
-      - description: CPUCP tx register region
+      - description: 1 or more CPUCP tx register region(s)
 
   interrupts:
     maxItems: 1
 
   "#mbox-cells":
+    description: |
+      One cell encodes the channel in bits [7:0] and the TX region in
+      bits [31:8].
     const: 1
 
 required:

-- 
2.43.0

