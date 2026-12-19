Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655125;
	b=uV2BkCA9PdMeX9yEJSLSW3ZPechRbsgq9P/gQDYa5acW2b5ZPl+jdTueXZrLYvNYzSKx
	 gfBZqwZrx2wttvc5Aw++Wyzw3ES5IwaJ26poUGL9F/eQ/KbC138Novv/GrDKz0RvXNC7z
	 tcnQWSogyFd/ZwwQONx2OFSoy/4EzE4FY43d2ti5i5Biss88457vLT8wb9w88u7C9DcET
	 lsEmp8sqrUjyCINg5HlOjGeeENFwUsw7oJgBvJo7k+u5HhwhImy0iWbI126AyrVZ2n19K
	 iaKMGVAD6EsNNlOUwVzHBIcF8z1Qtk0umgkVZ2s0D1CYSiuIRHlGlmbTwtqBg6Mg8Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655125;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=se5gRR4yrHsLwZxrqeZYR3FqjvZh1PU4Pe2bMyi7a0w=;
	b=cD4BYjKyGud3AeadjMCYSdcBiOKhOPFWSwxpGWmXIOnYiJGZhx1h8fqcOZ4gncMQlCge
	 BTL3UJSYMuM32yV8BoiN0bTR2zs3BlrVTVaMq4VAoQ7iNIqzWOdCr5uOUA8Z2w9CLcSnP
	 zg+/W7/GVHLaqW5uUqe5LDy8eC8LHE/aBVhS4D7Ze4qiKYY76baLnkPVx3NeuhN4fxhs3
	 RyGmenhtHJ5Ug9aX/JFh4qHUNQWU79ygRpqR7+k5nYxTu3iopmGqLNGYm/GTBpbt2Xtxo
	 hSNNbZb2xOqJKa+EXFyRr01NOjGuu/NZced6FIb1+NhdKfMa4kz5eWQdxe9t9FPML+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JrugkF4z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RmziUAuy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AA9606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08AA9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JrugkF4z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RmziUAuy
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3jjsb3228495
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	se5gRR4yrHsLwZxrqeZYR3FqjvZh1PU4Pe2bMyi7a0w=; b=JrugkF4zlId5W15b
	AwW5zLjVwIw6B09YuPo9Dwdqtew7mDnX2EzpbPa1tm2KTZpXo0Xht4VdhHItexwZ
	AhdkNldEWzy6S73J1dABolGyOCwOYTiKGiMw1QecxbpCsVwjBqXsXmp1zM45sp/p
	H53ez1khwTTdYhu11fLAKSNYCOGrEnleSx0GSnHDmeVQ9HNzX+/BaQzYprwV8PUG
	rGGnqIZb4qHf7DVHN6T/DggCzCcL6z+tf604QzB2pDJxs/moSULTKZg9jh/IsRn+
	4jkZEwvHrJ4y6cHv4yPYQlIuZ/vWGO2kB85paDWY8rNi+DsAcBPwrIWO2o0snrx0
	SGaCKw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8g303-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:38:44 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso7255318eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655123; x=1798259923; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=se5gRR4yrHsLwZxrqeZYR3FqjvZh1PU4Pe2bMyi7a0w=;
        b=RmziUAuyjMKWaB34e4aAQVXLC62DqbB15jwv7ztXptAxvD40pUEyiufTBHnjYgosqC
         4hPR1L3fj8WQ67YPVKcIn0nHizEi+/cmDAISx8Ys1JQ9Tk+/NwhNyMtWgxy2oIw1uPwL
         ywnkISTWgtTEDe7TuFOwOO58nWHZyBmst4veUl/tFwhJoj/Twn7gUqGOGmnEumVfgM/L
         FUaL0jeBYbhhnc5YEHNnO+489YbX3zJr3eLYJI/9rOrfPP1Yc4ydYiXHA1r0C6Qd0zwX
         /g62FUKb6S29yPTNK7INTHUPrDgIwrFuEJIwWYe6fUGmWimcAnOuC4Fz6jeKMV7+iUQq
         Zd5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655123; x=1798259923;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=se5gRR4yrHsLwZxrqeZYR3FqjvZh1PU4Pe2bMyi7a0w=;
        b=NNUVQmIsM3R3J9lWhdhVS3Q5MMl67vuC5TNN6ke2ru6NFqJbY7ChuLxMyzOfoHBM9K
         Xhh64GB50znlusEe8aCE1FEntR8tYoJZm/anYqwGpLZueSbz5m6fEq3m51xMJcx2bTEB
         MOa4EEWdUeXG5cCDbsk7F9AI2uasIBmMTPoQAnnyukQJjW8Yql1nfsNzpQR0AQxgmpUU
         3dabC+anuV8nfhvkgKv6vH2BJ6yAqFDySs8eorCKuXkwYvBwUcHZ2VG7beycRkBeZgFd
         13L7x0aHYNml1PNHrCjYkLk9NcOXRsyInSYLwcUadh7FQP0E+6kOdmRv8Lnhef2fE71H
         9J8Q==
X-Forwarded-Encrypted: i=1; AL+hErEF0/ILuYUJuhQmfodFpbK5mCOpfO6a2pnTsZesEcDWSrjuxAKk/bTELEhc857Dy4FsR0WLirsDLOdlXFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvCdC+iGksjGcnEPrhbKjBxG1IEphbhEmokGND/juvqlxLcmbZ
	JlXWQh9W3I95sCIJeJAnlZdQc9jWJLAX1J9Fb0F9N8rbFrY2L8C5GtB1drPjSl/JHS6upXX2Til
	8V2ies4MGkEDE14btDN0lqfHed59ZU19XsKfsE1vTTmVxl4s5kxX1Byn8O8Uo9YLYM3A=
X-Gm-Gg: AZFdTZeq6gj8tfTnbyJI8DJvXB8nFnyrHj7A+tW9ySues6Ys8I3/Z3YbxLBqxodal4h
	rsBXPVIXeyulRciS+DZpsdMSuIo3cTxZuv/Mrl8hz0R7PrWsmXpsqaRhkUoi8NwG2zT6I5/PCKa
	X7XzCClI2N3cANFmiFUMW7uzsZPfCCofiM6XPrd5xjR7XzGebtN5G9Urd/QruKYmkTcP2svlUMs
	Ja2CJ+SGq+/QJMDGFvsaEz8SlzWInyBcQLFfpNG0BW5c2GJOu5R/D2c7jjvfjEtzeytJWo+ltkY
	3cs81X4wmYFLs2K9NESDa8nHka4xUzyhJrTOMwPCd8k5HmqscizDKXqgVV1SAGuh6VbL8Vgh1UU
	yqCQtb1fEoTV8cWYaL+1sNHEambxlAqSOLyDSVteNvUe44LSef2sOnBpEO+9CmpN/Y+bmYsw9zw
	IaXMBry1XQWVGiSKP1WnKfpVaUyHjqie+unN1YQz491KqnaeQpMSQGbDAH/KScU0YD9ArRPwkHq
	9gkcqvEuZwItu/l
X-Received: by 2002:a05:7300:a887:b0:386:9a67:3be with SMTP id 5a478bee46e88-38a9a3a745emr1071221eec.23.1797655123290;
        Fri, 18 Dec 2026 20:38:43 -0800 (PST)
X-Received: by 2002:a05:7300:a887:b0:386:9a67:3be with SMTP id 5a478bee46e88-38a9a3a745emr1071182eec.23.1797655122746;
        Fri, 18 Dec 2026 20:38:42 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:42 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:13 +0530
Subject: [PATCH v10 03/12] dt-bindings: arm: qcom: Document IPQ5210 based
 NAND reference boards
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
Message-Id: <20261219-08-dts-v10-3-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: tUJDbDijD4I4XM3sHfPHMlFigzJQlNgT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX7Ec+LJdp2zxy
 asJef9MCcgcKpZYmXny/R74Cmn5H9CzJPwz1ul+g8JKUxXqW5TbaQkNx7sw1Fv2MalIiVvZqLmM
 tsBzwROA3558t76yoTJEtRp5Iaic61I=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b260a54 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=86s27Q9GrIyfIKd69XkA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: tUJDbDijD4I4XM3sHfPHMlFigzJQlNgT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfXzQH6v2lZcnjh
 joylNzZuhLm3W0YuDamJfr6NmZwwh3+B8B27UHtkdV+S83lFYse6hKOF38JkT2DM98c2ciUXFEQ
 wGEa4DMzDsbDOVxH37SMc2Ok80nGwh6tkAZtgU4/xx5if/e/PbFyZAUyEPPqz+MxWry0IqTHNmE
 mOJU6pJlYiEON+diPojOR8njXNA/aome4IbBeK1YKRLTLJR7XUZY3HtNgjAwNPtRQaRNe0SwkaK
 duKVdiheLAPJ4oJJZsIIBCiY4GBJCu2HjNaviAIARNNhpquWE+B66L9mdYVE6rvce7V3XsXk7iU
 mqYx3h/9yhw0hS8oX6DPtDNcxNHn8/vMWggkElnnnYzvk9Jvzm3ngPDCCYE+ugPosU8NJWkrNHn
 9tvwqNLBTzCE54FWdUxRoKrbl/Gqe15OVZZxf2FaM0ze/tD9r7cckUrYDIw9LsAzpyTa5KB2N3g
 32mmokCwal4y1qYDAfg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Add IPQ5210 based NAND reference board to the Qualcomm binding.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..71102974ca9e 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -132,6 +132,7 @@ properties:
       - items:
           - enum:
               - qcom,ipq5210-rdp504
+              - qcom,ipq5210-rdp504-nand
           - const: qcom,ipq5210
 
       - items:

-- 
2.34.1

