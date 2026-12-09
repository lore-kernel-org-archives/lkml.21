Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826403;
	b=GZ9uk2MtYL96f755iMF0/P42czlecQViMeGTJ5T2Yog1k7yTXOUh8OwkP2G0T/BDKLk8
	 bISKgWiOiTxBvdxzd5epwab6TKz89DCDrrGpdYnwUeVUp4m41fu7LfWHzu7GwzTV2MpQH
	 kiy9Q/jn5PnJZ2UfTAEa1GX5PBkEZBlHK8tep6NIpsl7RKBwhF6DVLZcuAd4HZtPR+GBB
	 A8O0ohc81iSefcn9HPT59zauppKiaTupicrpn5Htd8uH8H4Ez0ntzmHe8oiRJLhmcVpRk
	 i+3It85uLWJLuJ0rJP9PpjsUrLlKCXTjghGdHZjooRwy9lBKnIWxW0UTXz7bMJqbryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826403;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+sJexTkI66ARYIqkQ2C7W3BfhH+Nb2xeAeqIJ1kD7RY=;
	b=jzf4mdjIr0+90SVtqXt6ExomZw5kKeLhyqiYiAReDMuSdWH86cbKu2BeqPjsCD7TT6EC
	 vnqk3hwlPwJP6FZ0VxEzON+B2Y/EmQHe0iq1VOL5CBmAQzSh2ACFI/WuJVhOvDYC2rYiI
	 ASpLNLq04dSrcp69DnRhm03TBen4LU67M1R7LLsew8Xc9uXFw8o0PzZgGE1jNARDh0kNV
	 BSxbAr/XOV5AL87U6lpSDcZ+LD1J+6ek/H1PAxhUonUOXeUa2LOlPQs9yIFNlVy4Y99jT
	 397uY4PltFjTDElcg9w99usyDDeArGFgijcN+/tFbcFTTK2bKHzrHOJW3TED94ims/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M0DuMebU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Usk375aT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29176606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29176606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M0DuMebU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Usk375aT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASCPf2324241
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:26:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+sJexTkI66ARYIqkQ2C7W3BfhH+Nb2xeAeqIJ1kD7RY=; b=M0DuMebUvP+a6KNe
	mbppXpeYyC5KqR53lH2lJx9nPK0IvX6ZulUvaO7tZkZRmoOZXI++r1WJAaRDu2Ez
	3hrqzeBJkMTChEOEu6SknUisoy3fXvgsCaIjvdRPu604UOAZK3zvXpfEEO6Ugrhb
	Cscqmeu6M6NyyT54Tn/R/yjpBYKnVK4YAPD3MUJfpyO7tlZTpYJEYD/JlN38TJTM
	B8zt6N/u4Jp7ViHz7H2nXgN/6hkqZDTjzsaPUIq+a478qM73Bg4QnT5HziF5wcli
	nzyiqIMfgjJ+s2tyC6F1iqmJvoh3LuI3sgdlVidHhSsStpUbM5WeDPMs9yNh8I11
	aIqTFA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amhspw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:26:41 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0120adf7bso32305e0c.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826400; x=1797431200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+sJexTkI66ARYIqkQ2C7W3BfhH+Nb2xeAeqIJ1kD7RY=;
        b=Usk375aTZE5ITIPyvlHl7rUBc0eCG0f17wsVqE09HL0DYxpO1dyIrWGZ0jaWfk6G8h
         BnypKZ8AvMcYOmX1AI3OwWiGJ1bcWELOngn18pBA22+fQ1abI8cyuCZIb1/5QhIiawGg
         zf3jspbGN4tjPuKekRsxjYq90LKNs2K5bN95dsrIror6Xuvyp4qpUBg3bv2Mqjj+lV7P
         xBJQk5zwQq26Ywi4sVSMLFB9p7QLVYqTr1jkq7r6En5gOm5CwEJheT53fkPo6VmQvpNj
         8hjAzKYzVka5cHK7xhFW4HFmhv0g+3yETQ4xJCqV0kLWicGNIyMnMRAgwn3sHAO/Gdhf
         GLpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826400; x=1797431200;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+sJexTkI66ARYIqkQ2C7W3BfhH+Nb2xeAeqIJ1kD7RY=;
        b=SGbj19FYFrFyargUAqNTlTAt7wBO50AZpnXUa6LrMkWyw5ZGI2DSCk+aNHURDw3MfB
         hsvECw63028iZsWhezJJkjzGKAy7ZunNRNF8F7Eup+faHFHoBK/Uxt2K+93h2CVa+5+Q
         Xg/0o+SZsn5mu6TEkR+o6NHI0I+teW9BArvDOOFJR6qUScOKydFLQWqSZEbYwBDCxqCC
         sJyLyFJedPh5huKRJE3zdQ6rgAPXzCTpDBrWcb7FBiUVFwOolJeLZVHoK2xG0oaFuTlP
         BhZNmONC+Bv4rwMmWEpl7efYvJV8DsdD4RIvjFaPd34Bt5YwwiKEHy2CbGuZlWvkTiEq
         6jTQ==
X-Forwarded-Encrypted: i=1; AL+hErEI3N89nPgyGQz/SuS5WAAkDJHGi3SvWkrHrf1IVExHt1i8e5j8fIF7cE1xBqJmRDZ8zeJ2EdIEbvUl+Rc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEBh1JC6MoPiwk9wPdu1gDXCw26xps2GBC7JnLKHped7/sB6sr
	Ph4BKFiQ4wP7ogxEftEV5ZUnp2oPcqlnzOK8hZd4OMx6jx8Yv4b95Xs5BY+Z7YV1bX3U4BGTm0q
	TdBBvItVccBJo2GG6Z/c+ueHkSWpCuNokxZC0rMbFQoo9C/j/LB9pgcAXiMtJdBr1cSQ=
X-Gm-Gg: AZFdTZe29TmuHufzd7qTwQ91J/rgiw1axgRAQFghQFA62uQeebbE0VghBrzTz4VKW+Y
	QVzxh6KEyzHF/tMf4kitZ+4PpwGkDpuhZc/5wsEjcNDYAD43DMz2YBMx1uH+CZ4I/R4IQ5H9iDb
	lsgOnRiWJEherZLHBVQ0AM9WaFo9TXh+QY4CF6ZpcVqELa9cyjwgwH5Fiq8pZ0C2biaKzb/BgVx
	0GP8JWUV3yaXy4euV+jwF4LK7b5VjYcSEpL+a5ItHkKdaKVfPGPYQlbtJ1VV+1p85nr+VXlpAB/
	6ScETMRzba8rgo0OtruA928ju+8iv/2v0OAW9u439pWkqEaD01mBS6RWoeKfofRG4L0bUZDcV9Z
	f30vHijXUqg+Uh+eqKLjb0XBvJtXa+ZnEjr//Ry2ZntkX3KaL9ivDgumj2c0DHEiGABQT8g==
X-Received: by 2002:a05:6122:8102:b0:5f0:4838:5646 with SMTP id 71dfb90a1353d-5f056536cc9mr615512e0c.0.1796826400443;
        Wed, 09 Dec 2026 06:26:40 -0800 (PST)
X-Received: by 2002:a05:6122:8102:b0:5f0:4838:5646 with SMTP id 71dfb90a1353d-5f056536cc9mr615463e0c.0.1796826399974;
        Wed, 09 Dec 2026 06:26:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c114f5sm84656166b.52.2026.12.09.06.26.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:26:39 -0800 (PST)
Message-ID: <266a9793-305b-463d-ab0e-85b3e2386b0d@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:26:34 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564
 clock node
To: Alex Elder <elder@riscstar.com>, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, p.zabel@pengutronix.de, andersson@kernel.org,
        konradybcio@kernel.org, abelvesa@kernel.org, arnd@arndb.de,
        gregkh@linuxfoundation.org
Cc: daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
        lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com,
        alexandre.torgue@foss.st.com, marex@nabladev.com,
        changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261209141839.1235590-1-elder@riscstar.com>
 <20261209141839.1235590-5-elder@riscstar.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209141839.1235590-5-elder@riscstar.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 8lv0F6dxENgJoVhSkFgFhHyPTmoW1gff
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX4tgtZnRAIU3p
 ezHH6dML9bYCxdTK6Z47+CEqZWsE07b6+yFRi36SuvmJQNhmvvTGehy9Wd3+vJe4wugNtQyLARL
 AqgVgzCSjqDKx+tpE/Gu4LU5lINDhcIBJHTCD4WEnvHvbQtnwNf8rvHxoVS2okAdcg2+W3NtPJI
 SZYRnJnUEpW45hrMsyn65fpiaedRaoRRUR2PhPMsQpiBraFHShE2kTMQV6v8pOJ5DKbsid5FvO8
 ZtbATxzAwnD1OuiGO2yg2Y1riTP/R3h8bclF80Kfcn/1bFIHzdLA1/8kVelKOLL/t/Ow5t+7IxZ
 uD2zRGMQPcMUv6tLyTdQ/KWKmuPGmEoSu0+Pyv53QvmdWBmVIMeXfjQykYSpe7elrEKumvULOOh
 ZMM3FRwtHNh+IGdsRr8hAABvNifbk0tAekMp9mTT6XY33jJS/6aR00SFy1ijnz9tHZY9MazdhtX
 9A6kt0IdeUUbYpe4swg==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b196521 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ee_2aqc6AAAA:8 a=QLL7eEPBABKIuKF2U1oA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-GUID: 8lv0F6dxENgJoVhSkFgFhHyPTmoW1gff
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX9VCIWWaz5AjK
 SUjQMtETNgwkYYpIfN+x8gc1NOE7s+ybp60EBRaL6oaUzr01cB6XUG8UjRp1s0bAxBZD9wCoTFF
 iHhsd5+/Lkr2nPGm5fe+iXHR/CXJZCU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

On 12/9/26 3:18 PM, Alex Elder wrote:
> Add a node for the clock and reset controller found within the
> Toshiba TC9564 SoC.  Also add a node representing the fixed
> rate 25 MHz crystal that supplies the chip.
> 
> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
