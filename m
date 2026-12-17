Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479800;
	b=ii0cG0WHp2PZ0wQIPhzK3m8+dooSTMBizCJbpzX7nmf1yDAafxGiXWUKAx14UK47MDKK
	 hv3L/uiJlx1wIWLem82W4e4RIwOK7BODJOVviazqbvgZ2RdXMsK7F/Zc398K2pdDI/Cm8
	 YjBLa6fw0IZlS951RLuDsDyxgYqft3kfzKglQQjy8rpS8ciHKT3ta1wzna5FlFwBYhfPg
	 qad0Ba42VysBp9YYsrgzZwSgRa6OqNFZUAtWXX6gYDxXL/L7fpYJaip9broLJ3YLH82jN
	 vfAxG99XpvCwrEql5CO+t7O4mVIW3RdiZJtYoHwgNAYqZCPd6lv/8UMfOnN1HgT+CnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uykHRqDHee5fPml1KfrnYwjbxCTPClUauiQd4p08mw8=;
	b=AdfBJO8r/bL0n4NlSzYJ7m/8zZo2eGoBP77yCUTdMNWbvDkMj3izWdjxdultgtDHB+6I
	 U7KSOsrDr59VVLMzQWfcRFXoAGuPumG7PTOJU2I/Xz7ovFllz7n5p4SmHJeESqnngJuF8
	 wW0ugLbzfA4D6WL+tYI71YimIcAhgEG+CbftIdHUnYLc+uU4UoKM79Ua1nYsRtXK6yla+
	 I2vA95mbFLmrsiT7IxneJyJdHc1n78/1v3NNcD4LWAq1iQKADJusDxehNOFAKB+2EXE6H
	 V7jrsbovozGjtXdcxpp2ty8oFVcqGKRwJS55OLGasa96t2G/CTB76XBtSwUZ4gpqgXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=StGZwY9J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlfJcfoI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C961C606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C961C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=StGZwY9J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlfJcfoI
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b5Za1317959
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:56:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uykHRqDHee5fPml1KfrnYwjbxCTPClUauiQd4p08mw8=; b=StGZwY9JFoQyUuFm
	5hM+eeUIB7efSXnUntbbA0s12fSw5l0duR0ei6Ka0tMKD4aEZ+A/5UbTUsTUZcLR
	hkyncacnZfGw5hJPPoSK1H5PLVs9TgmOWj1GtCNiP6Ae4Nn8EwvM8upkupa4sQ3O
	8ui32mJd+VTVUEB8YJLWYoCkwis1cM9K2PgGQNWhQOxbJBRu9i8zAsmZeEIdRf3D
	Zpn5AGZdIF2yVuZtpXkcuMPuiEYR2if/A/lV3BtG8U0pNAXxUC4HzWd0Vkjvy+OG
	ak6MFIMRn9hiCgAZMeIan2m8Gh2jx9EXh+zk/KIZcWzi4JjB95stCPTafUlc3W7V
	un1Grg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cgqh2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:56:38 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso301889a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479798; x=1798084598; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uykHRqDHee5fPml1KfrnYwjbxCTPClUauiQd4p08mw8=;
        b=UlfJcfoItxLOCLnOa9qWkbwd8t5kTtBLnguR4ksHm0PJWhjtv2NYgMuNt5rtthgfU3
         1daKWc63UMNGSaiJ+DWwQ30/h21ue/Cv6WoTu4t/uIKt97+O3i+ECOz/jrJ1gLvvnECF
         y5L6KAPsiNev9A45degFqqnRkt9ar79tqX3LhGclQMStBLCf0GBJ67+EN/mu/uJWRGGE
         tTA1e+LeHLtLOff499Bc56j42Jgi/vK7fWRS4Gv3eLXjAyanhpn1jjQAFQz4dq/c8T0L
         0mCkldC4EBGyLZtbwqMGjWjNUO6UqGTEjst7bXxCzZol++v9A/L05o8lBGnY6AOAIoTD
         RaMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479798; x=1798084598;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uykHRqDHee5fPml1KfrnYwjbxCTPClUauiQd4p08mw8=;
        b=nn6jkaGqumTAvyCjOdL+SihWExjVFlTUqf+gPO5CMEeTbYGJ/Fc9ks7cskv7Jz6F2V
         V/FcbmjiOKYVZUs0P9GjjfZ+9HFmlqS/N8VvPXl7FXwnhAmHunAfN8WbSJcIZirtqoic
         YFa11T+MBZH+by0kmUvWc85cKaFTK5vjDNB3++OgvdQIev5f3h0kGmcwp8X1nImR+sqI
         b81rsLdqZxvHgmC1spKC2EYn1Qo2dgwGqSKbBXdrS0vpwUCjZ9Lyn9BMrHFlhN1uKYvt
         az9xeFFAFpDRkVzSfuA1vi9cSbr6HrRSHVUmQ7gZ9cuPtOae+A/7ZR+narpXUtCixHon
         6sDw==
X-Forwarded-Encrypted: i=1; AL+hErEPi3NNlKgomXSUlkvqKPFgihNufRuaWIjb2blqS4BRnvSvfiHxSwTm79dBhAPdBCq2gg64HnBTArsPBZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGofFrm1lDjT9MEuwU3lSfPlr7oLOg4HqTFePNDy/ApamgH2F8P
	xIAZpahbWBSE3rPBImVYAjp9d/1eIxeXtgiyEZh+gW2JEZcbOJUudvitodmXW/ZwTDf+sAcyCOn
	UbdyLrjhKBi7QOZ7Y176dp04AvqQWM6ZwKVLFUYP4I2LSGE/F9VOS5w8GO50kb2hLaCk=
X-Gm-Gg: AZFdTZffhky2jV3rg+v0COhAQDu1N3102GauMS3EAYnvcQiZ72afTuYGtF5UidzSiyp
	Oi5U6yn8T1LYfCeD2bVBwlQhpCvR874uj00w5CSh0l7jcKQ/kN2JookW5z5/GRolh0kOnfMURfI
	cdC7e7LvcH78hUnI45Tuj71yGRYxYJxR4sXEHqE35+uJgrg/e0P/jFqKACAOSk6qEtMeY5FmEiv
	4Y0fQ10VHRyKW7DmBoWqm4wH5OSBZPvo40f19/6/4QsNddWkq4VhZxtpnlCFrXejJawRtQHKOpR
	S0sT/0vxPNkOOrfhv+POOsEMmlbDVBwwLLQMpNetTdz7txkrBefo3hfWu2GrK7zHH0po6St2II8
	jpVpb+khYUxpzeYLNPhtWLr1F2ya0GrViFvEsJPcVIl0t6ahhZacshMPJtrgy2pSF6jvsAXsMOi
	MRrGfczu7T
X-Received: by 2002:a17:90b:1b0e:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b97021653dmr353256a91.67.1797479798408;
        Wed, 16 Dec 2026 19:56:38 -0800 (PST)
X-Received: by 2002:a17:90b:1b0e:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b97021653dmr353224a91.67.1797479797917;
        Wed, 16 Dec 2026 19:56:37 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:37 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:05 +0530
Subject: [PATCH 03/12] dt-bindings: clock: qcom: Add Seca display clock
 controllers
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
Message-Id: <20261217-seca_clocks-v1-3-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX8nFdOV56800F
 YnzbTYlDVuY2eKDMy2zVsF55gswEGus2jd4W8zuCnV3o65qFb5LXVMwpvwjyHQ7LWuoIDli29ib
 8vszCDBc0WzHi51PVh1PSQ4re7znW7o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX8fh7xV7LLAMY
 BT23BQMLqP/aADWBEBZ6lZaZKcnBT5nuaEgiPsxmOkBsIluxWFjORqzJYrcGkV4e5N3xusqxhFe
 7iAbzeECLx9bsNKLohb4cQQGNEyHi4N2AlUpCDr8K/knQvbiU5PhzE2kmCoGg1oIFx/guukqvrY
 20Xu24xxS/2vgQEYTcmXorlj4vVs1wTsXKcAqz2sj0H0HycOSJRjTK4oXRnBsXZCpN2/XH2anrb
 O1qh8M2IrRyPAekRAqW1T01X80LEe9pkBzZZ0F8nq3eojpRdUqdXItju3M90u4QvgqCpalAIzC5
 uM1sAulbbriRXQgwPPVV2CdfOHc+F5SoswWKCTfBUhIo/Kyz0lkznKHUfdCkI1zJ+6sF/eMMPWq
 1sa4wOgqbdCNqJWf8Pbi0HYLhPZuAamUlzNk6Z8ixcwucu/5ydO8gCcppBzQLLRfOAng7wX22YP
 kK2ppgBSODAVcK9RHTA==
X-Proofpoint-ORIG-GUID: oP7yg3LKy7eT3FzjlvUbxPiqs0BMEaGx
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b235d77 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=cCJowmsVNp1gUWugTFIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: oP7yg3LKy7eT3FzjlvUbxPiqs0BMEaGx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

The Seca display clock controllers are identical in register layout and
clock topology to the two display clock controllers already documented for
Qualcomm Nord. Add the two Seca compatibles so the same binding and
clock-ID header describe both the Nord and Seca display clock
controllers.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
index 61f58fbd5bd21c7f36081e7ae066176fd19a5811..b9a3514bc599fcce6d764ad80598d2baa95cf5f2 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
@@ -29,6 +29,8 @@ properties:
       - qcom,nord-dispcc0
       - qcom,nord-dispcc1
       - qcom,sar2130p-dispcc
+      - qcom,seca-dispcc0
+      - qcom,seca-dispcc1
       - qcom,sm8550-dispcc
       - qcom,sm8650-dispcc
       - qcom,sm8750-dispcc

-- 
2.34.1

