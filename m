Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986704;
	b=nyXzeiHmuHkF+ZsZgyre40eDKKF89J6EUxTeQRfb2KJ51dr2M0nMqfV/IJ19so8369Sq
	 Wq0/aDtTTSAzc0qtoQyqLS+AYfRPr8M0+LCNBxckbhbMHH3OBiExd8TpxJiOLE0OPGQvV
	 4qrT5O+nQ7DMuxR2j85eNYA/isGWdS3fakjFHd2SExBM4YoPt351FAtPJ22Flzlzu978p
	 fnH3y17ZiTnpcTIA6QYq56XowYO8Ex8q2yhLE7xzslZ/2z5aMfFesSeMSIBHiyL1b98/d
	 KwxmBiVBbOrcSNWO8lWMWoNmDg3dZ4cUuZPYME5E6Ir6xYoZF9/Oh1j39LfNqsGFJOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hcuSM0/nLIVnUtTSfen5tKI2JnUYIilWfxYKDIrnCic=;
	b=f3w0DtbsgN4yVXDQYxNvJgAUn3ads25P1jJHku2URlNtFP8/Ps7LuWNwkcEGHfap2WCp
	 aJ52XtXC5IKV6LL4vvohM6BtcRJMWGYIY7UTsVQNVn6LIYvoBpXdgSluF/eLeHqSB0ODn
	 al3PEMIUUMHAwdQJvnj/pY83dzvbfL6vhXOdEwgd4ufik5ow52qWAkNRoUtF4TokwuHIE
	 OXwYt1dMgScB9aWDdsYhWf7jxrtNfu6ChhOB8kZs4K8eHdJ6nr5RtYIsjdscRY4dRsQty
	 Ns5v6rJiVHkK8qP7Kae+Pnb1aVjsTB5t9VGb3irPk/gn4Bk34HGxLjaE7IjIYQ9E92Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oy51CGFZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvrNh+Ne;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB588606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB588606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oy51CGFZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvrNh+Ne
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8ppLe904660
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:58:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hcuSM0/nLIVnUtTSfen5tKI2JnUYIilWfxYKDIrnCic=; b=Oy51CGFZOQnmfNKn
	4W+E27s2XxLl68Z2zGzeZbRy01zAhyt0uVlPwvUHMIHjLeXQZu50SQYRbzZKepbR
	xp68LiJzLCerfCB2ip+TjvbAe7RFrTrpArJIXecWl5BKxlQ2kcWxCLki5R0vsH/j
	/KRCiL7V0Q/hkwjIwlcM0RayrPoI8FeG5FX1U4RqN7X1JcNPgdTtGQLux/EpXf1k
	TWknEgPOsN9GaMG6EAGIi5b/UUIegYTYPDDTFaIvDeJqat0mjW6UnNZF0jqMiS2v
	/edAjXi3TbbIAYizPoKlKdt8y/aD5d5P7Z8+ddaLlOSz6u/BfleTKwfaoJa92KCO
	Fq8vpQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa413-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:58:22 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92110774491so626236d6.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986702; x=1797591502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcuSM0/nLIVnUtTSfen5tKI2JnUYIilWfxYKDIrnCic=;
        b=hvrNh+NeTo1xtCTO4Nk/Fu2ThxHcemWtan1dFeAHDphcQQ/meO7leNDAb5pkb7TK5G
         S2GJUbYsSNeMEADVRMVZ1J6FvyqvGuSbr3TSyd3XNoMI+yfOb1HCZIgkrmG+oj5p148w
         UDa2GlBBClqFC3+WpQwlY7+eeSYleTpwoEK6JTkuLF1tH0X40Ytny5zbVMTBX/HgcIy9
         lxSgnmZbbXAvQ/a19CRXNGK5JbBHLKx6qcuDR0qxOTuDLDcVlck1E2GF43IE8LlasHp1
         fkjjJiu1oQZIiZqJiUyqMQsWP40Ao0VDGjxzQvfdEhuEpduNoaUTvp8f5ZSJ61niCySN
         bFUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986702; x=1797591502;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcuSM0/nLIVnUtTSfen5tKI2JnUYIilWfxYKDIrnCic=;
        b=xE3u4yamRXGHBD/hPGbByFKJyddbl9PGZywRGHVTNc+6JeSiE+jwxitaG/ps04xIfg
         z8+CsZriaEZDyaUkFLoWU+7bLXNZolmzzpoxMPe9x6y7fNk4zVwSuAkqfsHuVpuGnxeZ
         QnQ+cMtZPc/9JfiQRrMOTJciUpGE0ekYQSAeuJoZU0Mc93wNa1eFybjY5gJnqZXak5p0
         0kKj7SmJsBprOCn5ueQv4aI6LoZcU9sKcOmxFuB491VcTqC5uDVxW5fmWRAkUtBYfWEN
         HMbmcG8UtSZjxcB40Hy5TCYL/LQwg8hcPtz35oIHg7TEUWXKmlS0GBypmv6ecK0j0iIX
         YHtQ==
X-Forwarded-Encrypted: i=1; AL+hErGlf1faTkcmTdEDhimh/3qznmf4z5GTMPtTV8AD4XW8smWCRCnM7hC9CxBz2Nw7g+tJc3PdKvz0PXj15sg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHf2grCp2dEsgAmjrtQpbTJ0KsrcKpBGrMdI00877qIh0Q7bE0X
	EHuuw24pt7F1LgEVYGhveeD23T64RD3xEXIcNnxaqozIBCkzh+XJ5a+ZuJevFyrR+amI9FIGoxB
	ayH6CjqfAmwG1njyzgaSVHrj8FGHiM2U98D6lg+SvNU3FTsvqiKlYcU46/Klix+oc9Ko=
X-Gm-Gg: AZFdTZduwabz8j7VbjAli03fdR1uTypU+2Qqqi80bjybmXxD/8sQYXqPGL6vuVzMbcR
	QotX/pU7Ao9n3ah7mgU3K6zV/LwQdF8T4myayjMLAVX4apoqhMP/vYhUScSW5LAXR/sQ5AZ9V7z
	rtYNOV5m1EVO9kq++owd845JQFBzU5xBL9JVyzHiuIEvNckvXDtVRW5ozht23sRgB4sXh2UP1yO
	G3QQrqKB2kw7wHXORzC8cuP328pHD1BEtX8JAL3UwWuK9qzUGI5tMMbmk5rC1/GW1LW6mInjbhK
	ViePjWtHQjYNqFPw3/xx4wRdo2rlowSxU1U4UsICPSeSQuXujxJ6mnkxUHdI9Mjvj2b0/fPyAj6
	K7lEHTWEwBV3U4tEyuJ9eX0+DY9BxQHt7AVAonnki9zOkFSn7oqCPiIeczpqWwlWyLPD3B6w=
X-Received: by 2002:a05:6214:1c41:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-923e56f99a0mr41398816d6.4.1796986701760;
        Fri, 11 Dec 2026 02:58:21 -0800 (PST)
X-Received: by 2002:a05:6214:1c41:b0:921:2f88:41a2 with SMTP id 6a1803df08f44-923e56f99a0mr41398316d6.4.1796986701332;
        Fri, 11 Dec 2026 02:58:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab174esm68866066b.65.2026.12.11.02.58.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:58:20 -0800 (PST)
Message-ID: <891145b1-3048-4d17-acbb-d0adf85f2879@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:58:18 +0100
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
Subject: Re: [PATCH 2/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Enable the
 PM8550VS PMICs
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-2-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-2-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX56nQil0VMVyE
 EQMvkrdvZ7gHjqprp80TMx66vc5JFgc85+yDpa+Ew2pAoDCdMWxAaY+0+U0+MuEWqyHDC8muNN5
 OtGXnHIK4Exb0QuIu0CGQRpTlXs3zfc=
X-Proofpoint-GUID: bXMb7-Nw-JGd8WDQxaUIBlncIq3XWZkK
X-Proofpoint-ORIG-GUID: bXMb7-Nw-JGd8WDQxaUIBlncIq3XWZkK
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bd74e cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Z6aSvY0GZWINIaTATK4A:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX89Riz3wXw17J
 4sN/7fnklJSCfmM/zVFU6WDf+tmqzH68dHLn8uv1ph4J7BuIt37brXAfhaFqv4M4lgtcA6ga8oV
 ghtR1jSVsct+rZ6i5Ejh/ekMsMjimqVKr91/LBj5snFupAsTQFfqSIF3PtebtgzwqQ4nXGyKCEF
 Jr5kLrJ2Tc7PFN/f+YNVN2+gkujEDltstGSCEgksXZ1ytRAQncQ8JQAY2ESx2dMqqcu6l6Oq+4p
 FB1VeyP2jx5LYIw5qkbPTKgOI5bo257KsNnhZn7vdnoXERTTEU2m16m6ASLAwuW5saeKQradwbn
 k8FUSQ3Y0Q/cWOmHrAeuOM46k+tnOqPoTBzkZwsTfpvOJphf68nogknNaUloR1trgiEmCobZrkR
 WXM2tORRwpHFdonRege0CpHc2IKOfDQqKmdVLPoe9TXMC/D+cZ2Xo4kwfFgZL73pHCesL/wdqeX
 PkuaEYHUCT6ks9qRIjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> The board has the four PM8550VS PMICs (C, D, E and G) whose RPMh
> regulators it already describes, but their SPMI nodes stay disabled as
> in pm8550vs.dtsi, so their temperature alarms and the thermal zones
> that use them are not registered. Enable them, as the QRD does.
> 
> With this the temp-alarm devices on SPMI PMICs 2, 3, 4 and 6 probe and
> the pm8550vs-{c,d,e,g}-thermal zones report their temperature.
> 
> Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
