Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653814;
	b=Iy/DMurDvuZoJ5uQQGLcqTCjeA3CymqrCiSKserR5Z2DDBs+JijcZA9rPIXiLcfluoLf
	 4AAr4ZMFhNoaKag/ZoVLwAmbZuKMh6KKBuzX1SP7b5A8KjfRm1uRqoge/ed6nE7p3pGdS
	 DgdKkGwoVOu5XLSQtdMQW+gG2+yFdWmkvcMyani9N82J4EZsR2KtEGN3uo/zHYK1Tf1CS
	 tWUMEPofguLzBlfqXBy0SyLZ8KAWYqlTl38g0Hvk7JkT2Z7F2no/QZL4fJtrf7pZZ33Fz
	 antyrxfdkvV3cdOwJ8KkXROlue1SRlBJDtClMhR4hIumNaP5wQulY+dplXoml8ADoIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=;
	b=qtgKmOHEf0hkpEjtgNL5/u1FnW653i9rSyq4jT0O3CsPQ4sU7i8zFTPqxMxMwxFNrm1K
	 7gZGbDNxp7qcJpTu18+lw5JlT1UcybDDWLa/Gq/SzAo3FUj9+FuDNDrt1oAAs98CYIL67
	 oDUATwZ/0QbMEC24VhLW0eCpnTqurvlPc8jQVPO5/r5++VlxTXGX3fAMqNJWMeHcmQ7qp
	 Lk24d7Te2Ez4iUInCMm8Wn+SCGFiQJ15MqmgFz48bpCTL4gN8hq+eFuZ7Fp21+2Hetqws
	 QTIyFBVztxpF5MjmDCmaZofbRWixePfY8z7AfBGa3Xrm+dlArs7WM3NdQnS3c25jGkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="epM/H/l9";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MehqipYR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1DB606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E1DB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=epM/H/l9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MehqipYR
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3Pw8E1377578
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:16:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=; b=epM/H/l9Q9hBbksb
	Z7ljspfq/AYrro1mAM1KB4UJdDed0/U0zmMyAbqmQEeajxq2aXddmjUURj+V6wGQ
	tsynW1ltDO7wq2HUitkQSp3KYvViC/Fs8DdYJdv/ZRnCkbES9e6kAcgB8xWRRLIQ
	Pp2Rjypl1p9JMtt1IflUwiHr53n5fjxIOSVUJG+8b4WGylkFRs2BwzrquM0ihDff
	TpoU8qWMA3VD+syYlnLytUSDY9VwTE37kRhjd5FzbI0A4DA74bThQDoA9atCs4Ar
	RTYFgED6b3GZoz0ltglT03n2NHAAr3BMJZZ3W3zhXTO8yqeBNlV1TeY5qGuGVnnJ
	oLyTfg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ug2y7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:16:52 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a66so6217252c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653811; x=1798258611; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=;
        b=MehqipYR7ZE2SHmV7mncoI/nLLHkbR74yKKK7nT7kz+/trTJSO4BYcVdvq0Ryd3xDF
         LKA4RB18/x0mkRoipvv5UvXj9k3m+6nW7abwAO+iJmORBSIY6cCOaImeCeyA8zFztmGY
         GObEXbbmO7en/MoQsKCktv5fTnlDq2nUfwXXbwwDWpfwAqd9ZGt/AY0oYpr6Z9jGT2rC
         XZ4fH/WsbIeHMryXARtZTa6g7/LfQcwtOFq9vRP3kR2WvMflkHg2Sddfo7m4+BnefqhY
         wTIxKDei2C5Sm0zu3z6u6HFZVbxKbJsiseNxXPB0LwzUYBuVfZABVQBJTYeTSyQ4M2+P
         P9Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653811; x=1798258611;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=;
        b=cnz0Ff6/MBcOxpE6JkxuYo3lT9CqnasqRekIRaolvDnwAueg6/fNfnUq6gDDwIQtyS
         tF+mZoibr7Dv8vy+FIlwzDwKtPoHA1oHB/ycO1wKeYvR+dlJTXicio19m2SgzxZgjEbu
         vPTo7Da8ABravrKfZOFVdbxDS1SFfK8iQHacTXYb56S6XNUhTEn8zVXsYQo3XxVerx9x
         T9zqzIXcx+GpRg2wODAOkr3D91ht6ef1Bqrkymiq4k8c1SzzpoFCeDQhGwKef2y+3htf
         aX/lINUuG/+uqIZgGzmb1GWIF/Fm/mRaW+fCS9tdj7OmRla9N22AFhK60P8G2FylXVJs
         nf7g==
X-Gm-Message-State: AB4q+uEzscmCqw4i/7/iFyp5fsXRFpK3wWITXNDn3DwGrmrtAxtyrCmp
	aHpxmVlNJawkD3i9Ywootm7fGWCGm6H1K+0jbvHfFiU2u+RgxrxSXBhNNK1hPKwev59wpaJh32Y
	qIOHadHPScvmUDVtFU9h3qQeizQbrK/f7GN5Z3X7t1tBGsEiGJ48lvxpzg3idzJaZHNQ=
X-Gm-Gg: AZFdTZfujtGBJk87oA1Dzisl+MscqGo9mPvY1nkGPvC6kMv67IBnmbJJXmk6UZobnqE
	w9aslq0NrY4GPHbTgWKFny/umH3BS57KgXOffrWcDJueHsjpDNjBwn1ySMyFp2XQxHNQuo3EplI
	UMIEO6+Xpex1fBTtVaPfgNscwLAdxBYF5/ABePFzO5UjVCRkjcRpxW+E6SKB3AD83T0inljxCEj
	oRlEvqqwoW2f2HZB0eIGnw9nvsgvbyY0ziaoToPBio3gm/i6EpT9Rqn6NMvcjuaadsciQ0QBY1V
	8wjcGig4WsoJOuxlF7gX0BU+jpSnhntDmocE1CLP4aY76XokaGv6vLsqtHtEL5R5HUvyJ9b/ug/
	SB43B+gsnESo1yVTD0LZ5dEAiyvgq84bBA0TjhZ+dnYu/ALegOcn/Cg2dNvLCAqAPmd3WMn5V9z
	SYqc3mhI2B7oKAME48VaQ4iyQRqj12c8KaXCUeM3pIoTOczFA35cc+SVjM89RZspuAb31+S/gD0
	td+zS5scDUlcx20jg==
X-Received: by 2002:a05:7022:b18a:20b0:1b3:b455:93db with SMTP id a92af1059eb24-1c1c2f55c3dmr320131c88.24.1797653811136;
        Fri, 18 Dec 2026 20:16:51 -0800 (PST)
X-Received: by 2002:a05:7022:b18a:20b0:1b3:b455:93db with SMTP id a92af1059eb24-1c1c2f55c3dmr320069c88.24.1797653810571;
        Fri, 18 Dec 2026 20:16:50 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:16:50 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 09:46:33 +0530
Subject: [PATCH v3 1/3] dt-bindings: interconnect: Add Qualcomm ipq5210
 support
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
Message-Id: <20261219-icc-v3-1-4ec48fa6559b@oss.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
In-Reply-To: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX/D37IjkRaMa7
 3F0U7wYmmMdEE1kqaCKf2rogpmMvdTZvw+eaM5wH2qNYrIGF9s/MyVmwfnQcvseeFsyNDo8Lll8
 4X4WaYu9XDsnASTc3DTW1yZZqpH/DrP8jXKyNn6JddL54gRwoOeDaYBxsy+cA9f8kgSs9eGQOp3
 rP9NkvYYe6+0/eUpiUh4SNu4Wgv2+gkSU9VyLQJeh0UdmeMEw8yUuqbJoXLZAAlNY9qExnjpQep
 HLUhEkx0eYQ+dIFzDIMXlUwgCXpyQVrUeFsx7rANtuT0pKME2OO+bOeNVuU+hSxwUyIjNY949ax
 RmNEyFr6BCOuT6oWcGrn6yPI4ish+5g5KlYHHvhlXMy9EXDQMTxysEfWfvxKVjZlHmyHqQH/ETJ
 JrEdkF6OFv9aaqDSv3cXoa5/ISm/RUWGUuSmWHa8MqSUaSEgCIdpD6gvFHddbnrNF0F6oHeSCeI
 mTM8EAbDhsmHElwFTGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX9PPMpQrYZeOC
 S+qojPyP+Px8DBc+jt6rz5FP9RbrNWofI54pNb2Ls3479Ig3GJ6WiDtlHoLN3ZxQd+OneD/QAG0
 +EZrhP7sFHUzQVpsLYQAGvzjzpjO3WM=
X-Proofpoint-ORIG-GUID: rXTDfVUqbbwJWsSK-7KHjuoIxYM3JvcX
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b260534 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LXs94aH5GLyjx-_FEpEA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: rXTDfVUqbbwJWsSK-7KHjuoIxYM3JvcX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190016

Add master/slave ids for Qualcomm ipq5210 Network-On-Chip
interfaces. This will be used by the gcc-ipq5210 driver
for providing interconnect services using the icc-clk framework.

Acked-by: Georgi Djakov <djakov@kernel.org>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/include/dt-bindings/interconnect/qcom,ipq5210.h b/include/dt-bindings/interconnect/qcom,ipq5210.h
index 44f8d35a372a..370d7dc7ceb3 100644
--- a/include/dt-bindings/interconnect/qcom,ipq5210.h
+++ b/include/dt-bindings/interconnect/qcom,ipq5210.h
@@ -15,4 +15,15 @@
 #define MASTER_NSSNOC_EIP		6
 #define SLAVE_NSSNOC_EIP		7
 
+#define MASTER_CNOC_PCIE0	0
+#define SLAVE_CNOC_PCIE0	1
+#define MASTER_CNOC_PCIE1	2
+#define SLAVE_CNOC_PCIE1	3
+#define MASTER_SNOC_PCIE0	4
+#define SLAVE_SNOC_PCIE0	5
+#define MASTER_SNOC_PCIE1	6
+#define SLAVE_SNOC_PCIE1	7
+#define MASTER_USB		8
+#define SLAVE_USB		9
+
 #endif /* INTERCONNECT_QCOM_IPQ5210_H */

-- 
2.34.1

