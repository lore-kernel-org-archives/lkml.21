Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001131;
	b=grhJOfYcCcfjnAxOroNVwgTL0DwdyMeba1gntvQ/1ZE+UqYz9DJdH6AdmCX3OmxTiwrH
	 xXa5gOK1QWE5PSnKPGXLHJjPwsIPyYUPuNb/lCKAHp8C+saoJtereNh+YCZF+QfPVqalr
	 fVq7VrGi0g+PNQmAvP+1xxrt9rYVIAHGPgsdNiYN1VxYPSR+1QqxN9Grif4sSh83ye+C0
	 8pfg7ntzUVAdK28sen6jPMA6X5KW9tqOx3eh2DBPJNI++EgBsCKWndyo+y0+Wc1rbbVNa
	 fsoyCXHKic4sWCpBU9N9tSVMwffhzDz+3jG4lLMEYvnxRd6MlbpEbYi8UKsJME0H1vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d0+qVhZb4dnsMSPKW6F3Wod01tnUgTmuAzoEuo8Z5Vk=;
	b=XCY8BHbjJZtdABiTdI0CMZNAhDbO/bOKBmwCzaj6rHgc32V7kdK9jk+q35nNCO3eAE0y
	 sw1dtWsUZlJwZGjxFHo8+4qhiYNkWb2OGXRALqZN8aSurh2UzxleB/BBhf5EtMKzhJJzT
	 yYD6otLz6LHVZfYesqlYmb0hCQb7J45T0zNX68V/dHNQsULO03Ryq+jz9g7BUxCSpUIzF
	 wtaFhPJQreYYRPFtGUvVtN5U79UcvNGrBZn6PB8Fo1RnKg/o4zmfsD7+kG7QfJnTOUtwv
	 yPWmzMYvZ2TXCSBzi9pEPfvhRSQhcexDA6qj9D8JYWgLe+83rgsVKmzx7PeDcUz03JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VKo9NHWC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dp+Mcn8B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9205C606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9205C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VKo9NHWC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dp+Mcn8B
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvhon2837556
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:58:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=d0+qVhZb4dn
	sMSPKW6F3Wod01tnUgTmuAzoEuo8Z5Vk=; b=VKo9NHWC8wKsVfkvCH8JsqIZ8az
	kE1CYXgdbkUNjtnUAvRzzsIpre6x4WwxTiwOcG8MyqANm6wsUGNXI5couGp52aNL
	XhrRPuDI/G0V3xBYJlCA9NWz2glkhYej73hI1c7WMthrkU1U9qmtOgpLXv89NVVJ
	61A4lLmyTvovW2rbApmTk2zvnxQjLVenW8HPcB03InaVanSPs+lSeIzSakSC4+/s
	5l3KXgH5ZJAGqIM+g2UgEFNGc6RgR2SRmjeW9FkfwES2BzuEbpTUm4Zf1OCS2J+R
	0jVWBbk8ZAJYbTDY5cAFw/5Kj/lkimSu/w4hKLmClsU/8sOP+Oz1cgI8g5A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1urpc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:58:49 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso856117a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001129; x=1797605929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0+qVhZb4dnsMSPKW6F3Wod01tnUgTmuAzoEuo8Z5Vk=;
        b=dp+Mcn8B1RnQT63li3/oNt+kxSznRxdk8EnqOieiY8iTbWq9a4vt2eWpS73HWNxSjt
         ZuXVB6C6T8qqHyOfcNqeffylb5cC3wqT5i1bv+YEzmlGrNYOTbqMDkXddnuGW8hJ5NY8
         XjXkgZBO9jAvHQ13Vf4m0s0TxEbe1PIfZoK/uio+eDBORFDDEzRNa5df4aiKFoGr0+N0
         VEW2oPqyAKsl37himkK4go/woYdiytdkR+hXU3qlCymLExxMbXW7gjYO3OTh9xyNya+x
         0vmNX3Dxvn/jNcFaNf5dmxMG3pLxQ2vIKfwapVog/ra+/GiJ0jtR++AV7MEDZQHQlg8k
         fNPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001129; x=1797605929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d0+qVhZb4dnsMSPKW6F3Wod01tnUgTmuAzoEuo8Z5Vk=;
        b=st3z3CU6XJHeY4FF2f47SYvmUJRQYX0q5uuoC2c+56XaF6NnmpbzX18KZznfg2xJPk
         0x1WI1mb/JKg2pJ+/9h68knndxY7PbgC2fvtUd3QIkrHUvbkTnSTQSIABBA1O8AzPQJ2
         GgV0MBVd1OrUCVwaqSKgfu9+J671ZV1Im4+icdlmN6T37wYXohLqVm8fd1kfkQ3tK/FY
         wXvw0yS8IjvhaSRqtGHogTnHfwwcyIBa9urDDk3zFTHrTydUGoFswc7PCEoNMgQgYKB3
         WF96btDPBoGTEUJC4vdBRCbEELk/hQLttgRXLdpBNakvBCJ/27fM0BE8cMj7Yz9t1kws
         Fe9A==
X-Forwarded-Encrypted: i=1; AL+hErEYX8d39b0HKE2IjfNVrDmOJzFqLLlThT0eaHRzv05WMX2ixsP2dFWHvRpwnMqyw85sVGnEHbQbZnygjf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNiLG99Oin7H033uCd60z2P/Rg5JaFij01+eMw9mcDYtJWj8/w
	oFn7jp5pDGL18NR+mynfOT2uelG+MVWxhdKOtDMAXDjIbbie1cNZS5wzLL5DYxuMCgL5fFUlBbO
	earVWc+bU+ZW07P8YcT9BA38vzZnuyLmSs6HCrZQtRNLe1IhOxuszFEa3rdtn+r6RUkQ=
X-Gm-Gg: AZFdTZdyt6RSNI7raLOgutBrFPI115C8pAj/AlOenFW4LTqtW4EWnuPimtWfDPX94e6
	mX8vb1HI+Z6+fzLlxYoVRuCRmVRYaRVGiqqlF+C2grFmXEJtGDH92BYXfHrz5OpNwAKlwXkiqVt
	U5qhEWgeFaxF/eV5sSTRJoZ2VrU8E+oHokbcCxTNw7iq19QvJMCv2WPxiHGY7NMmPf+5nC+NScw
	bLGWd9HEUIwwo6t5lf6YpHxLP6ASoqVYf01R9ikbolp1S23AY/GglF2DHLY1ir99hAQXsywcLh3
	AXf7cecVyGcIpy0jbtkXf5jfBfJhnyU6id8dtW8rGhDv1jFPggNKhpAYiMZLQB2eK9salAtsgh8
	MFVKu0zgzWKdNumnxrvsdpolZoBuOwVgRQcCeO3rCvXyf2i0Wfpgak8UCgundCmH3n/npBh2uA7
	7SR+XCcAtNekg+17Cnn9LEmqEg/cpipYEDZk00PHvZh6XGhcpHfIAbjew=
X-Received: by 2002:a17:90b:528a:b0:3a8:545a:9e87 with SMTP id 98e67ed59e1d1-3b8ba7ea0ccmr2468861a91.15.1797001128898;
        Fri, 11 Dec 2026 06:58:48 -0800 (PST)
X-Received: by 2002:a17:90b:528a:b0:3a8:545a:9e87 with SMTP id 98e67ed59e1d1-3b8ba7ea0ccmr2468829a91.15.1797001128323;
        Fri, 11 Dec 2026 06:58:48 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3ba213sm2622204a91.2.2026.12.11.06.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:58:48 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: serial: Add compatible for Qualcomm Seca SoC
Date: Fri, 11 Dec 2026 20:28:41 +0530
Message-ID: <20261211145841.1261977-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <9ec98ffd6cec85ad77738128329ec77777a1f69d.1795517676.git.yadu.mg@oss.qualcomm.com>
References: <9ec98ffd6cec85ad77738128329ec77777a1f69d.1795517676.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfXxeFdPfuyBkNO
 Rk2fpGDAjuA/5KTPBuEfg4/AtZYDP71+8CpIo1GVlEHmn66pbeLYy3bp3Q/3jkWwU8Nc5hA9wBh
 sbiTKfaaL0GZmAv8pFYWsuskLhOgqw+DV1Be9LPhmLpF72Fcq7UJ+WmqT7zun96l7BeHjIERxLb
 /DICanE6RyNaz9l+8DjjQNTDO4lGpwrZnmZLDylmjCQX8HZu9iY9U6DDvNGMJJ8Zz/yvWNAUQpP
 Lrm1Z5V7kOzN1O3zq8obqpgtV5tM2vcrHeQvWw9HvXuQfFA0Hgiq9HB10zZ9h2OLwExvuYhEgQA
 65y2OhIf0Ot8IZOftkJGzDZDsKTd958MPJlF4UlXxX+oRPA3VBFAWYpp+LpvkWrDvm6vkNUlvzw
 PMc/6WZgSEnUhOy0qkW7aAsPpt/o8ONIorHjZns41n1Ltd0h+PuxyDnLCq/U4gFGE5jvodPiXIC
 QgKI0Z1LdQlsk2nuamQ==
X-Proofpoint-GUID: tWdAtdFy8a9vPFBaEVzA1TtUo2pBPsyQ
X-Proofpoint-ORIG-GUID: tWdAtdFy8a9vPFBaEVzA1TtUo2pBPsyQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX/bIOihUwnhP8
 lQvIc8QK7mHafrNC8oMyWBV3UKC7LvV1cqQp5phM+EYzlAldGo9mg0A5fUPGHRprwDK1FQ6o6q2
 OqLldyUtNUGVTLGYLhLxjHsoK6Aktm4=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c0fa9 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lyWWFILrSlIJG-8nHvwA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110059

Superseded by v3, please drop this one:
https://lore.kernel.org/r/0ad61e54ae14ecf042b85bf073f28f22dc9730ce.1796844750.git.yadu.mg@oss.qualcomm.com

Yadu
