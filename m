Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845092;
	b=qu1ZWFvwqm7AI/JjDgb7QHsWnMy8Th8O14GK4yMy4FtEqWxpvX1Oni/N3BUFQ/C0EkgC
	 V/DoY0RV0pEHH/a/PTt2Q6AW4u2pXdPk/nHL8bpDaAGQu0hIwB9IYaqq1xpRw3jfvJefe
	 aIa1jRYjaY7V+rzh6RTJ3DBSkwcWsoqzaaAIdPD6FyT9pGgp7atv3LcjZU8gEp7+uDA5y
	 wEoWNa77XG6Xf41FrI1iv5KT16QM/A6QdSA/ruvvOBR2w3K7e3V97rBwJ6iypAGvGCd4q
	 TeDfA0qEK8CZBepOn+Mgt0ZJ6kGsBjK3lGsmzz6fho1RJ+radcURuCnlNr+Jir+xBmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
	b=R2IHfQAJN4CfWgHUB5POIM3Jb30Izx9dLkgCKSvK/ONySRjv7/2IwbFPgmh5IZCrPT42
	 WjeZ2RBfeY8cSN24OgF9xkAzjh+uVwIlY+4TtTFpHao1N8vhq8qRPWOo/XTuOntRuslyh
	 HSrxl8wsWc5Yg5fQBlVQZ2QKxo746XQPWJ4bDR0lLxJSGeQdNc8Nn97v/P/V3WHfrBFpg
	 FbWZ2FzY3hhvFVsTsj0+9I1OPpgXdkZOGs4qfau1VV0CmCl6piyknm7ToTWP8embnlYPf
	 78pXw6KIjA6vYz7RFYLB0gZJgVvOWZjajstz2yZbIIyoHOm4JaXkX4GOYqRxRojEiWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KbyxxhI/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEBjgTnA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCC8606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCCC8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KbyxxhI/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEBjgTnA
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL8jlDf911351
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:24:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=; b=KbyxxhI/1NXvghG/
	UZY6us0sRAPL2+pLW3OsVPwUrfaT4OlvF4Zf2756wRzo1HWxNbL+fjAREsCrn8FK
	xqjvUgicwSedk7IikVvUqkF42MoyqDWM8O9b2w7/r7dWUdMVQuj0LjGTGQP0AYMU
	um84IDIcoxBBm3R9NugncRwA+zSHMxthlMMYbZbYJanF5B+jCDHlm7vfx0v1qqEH
	bkqE6fXTJQ/lk0HOYOyB1Vx4TPSHBkPzCo9HfT/lwTeYPXdGCHw1gNfH/q3QxEUc
	7RwQYhiTm7TTiqFUndizilLVcCXwlh+Xbwgrg5/YmiU59RGz1JN5U4azHzgted+C
	Al7E3g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx84wa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:24:51 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9550c070f4cso3485085a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845090; x=1798449890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
        b=UEBjgTnARw6R66/0IifQlqIMBgufkkEJdlqBUmJf7LBQg7QaVg1swo9AQxX35dI+fV
         hBLl8Cs5f4qJO4UhwviGjYXFBUCToTJZkzKwurKXQJJ6jQM35xj6077hymhCxXfuWZvj
         OqIvQ10QBAD/HpE6dfZC9H/7HiMo+lv17JsB/2sHdNd6Of0VoL+zSSWsRWxD3gwtm+Bh
         K+Sx/em8w3uDP98wYw/Dnn0qUZEBLMXQWloornBlwU+dMbySOUswwf1CNKkk3X1N3/pL
         kK1SAnDGGBfKM2xaMuLwgmgoJuDXoSlFVsH2gRPWSX9wfBBjrBSDPkDQFKCDX+2ATBvi
         FH6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845090; x=1798449890;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
        b=mvSdZSfZ9sy/6OzTdzc5Juh4AjICYLrpuAZu4PjTk69S67bh3ITp5Q7XBhvs7UAs9W
         xV9EliA4fs3Lexa9kcWIH59nVO/ToH1H2jEYAzR1QBFgKfE/p0nt/SzOj3cBB0QvAbHv
         o5ZevXRILjPV/a44DXu4noUcOjE+gknZkRPmCsPRVxRVLnqcUzcnF9DFU3wLnuO+huWz
         mTIyTY8S4AwCyiMSwoxHS3tMDudWwhUIkxzJphyViRMTgac1ppeZo3156Ia0p0sQXNr1
         u5VQCmiSTPWE7x/n3F+Cs0/BMHA/Q9KBjx/jurDV5h6K4lQOlAeYaxYbVpX9Ki1bdmNQ
         G1YQ==
X-Forwarded-Encrypted: i=1; AL+hErGwGwUDOs7Opbucr7CWqJY0jdjnaoEOQAQlbkU0ir6gQhcKAkiTg2vDU0N3LeEq2KWIy8NeY+ADNDUZ2rI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJhUaYxh7kte4M7wcE4Z+ZaNqkc/T+hus8EiWllBLdd9RjF6VZ
	RFz81rBDNM0nWZj8S1sakBZzgcJ+DSMILBAilXZ1AfxtdvtkczriH+u2BZ0SzOAK3pVbgR0cimc
	JEw0dEHLkclKqSGadMTukbGWOfLgpKq+trkYB1EPYcs8Kf2mzqpiKFjkDbw3RqAvR97w=
X-Gm-Gg: AZFdTZcdeaisnu/r+39uKLlc20NmQtWcsTgwW5wP4aIRMCHeF2Zni7Hn7NA3qZzFhds
	rTfvbLgsAKVFbjR5FRhnxCyfIklisgGkXzZYeb44ustUEu964/CIz/V2HfIXIGu5m3cpY/SQlTG
	WeiFJdfS34ppBKfsD2DbFsj02LytEDJGZn5MbfMYVmhkuhaZt4/Tc2Yl8/tcTGDn6VyBSskMZ2b
	9tBKd2pchptmv3yFNTpciuBr7AaWeyvcsrq1lsHjPNZ421nk5xT4U6iDNofKWqMpCiktX0iQwrm
	/GohF2CrqgCtb5EsOPfj+OAqoVoXbxyd+FQfAFSGVIi4OZIA8xrKRdq0hDrTWC+C5nYr/ZW1uvK
	dUWSO5xWgyKEfX/2BXCfx3nqvCtzo/r1+wtF/w6ryOhTKzDk+6fEurYFN32QDmhdozfTxwYbOI7
	3mkhMhQw==
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr126086621cf.3.1797845090045;
        Mon, 21 Dec 2026 01:24:50 -0800 (PST)
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr126086131cf.3.1797845089405;
        Mon, 21 Dec 2026 01:24:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm159421666b.54.2026.12.21.01.24.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:24:48 -0800 (PST)
Message-ID: <73a81b6c-0ae6-488d-87a1-ec78caf744bb@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:24:43 +0100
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
Subject: Re: [PATCH v16 60/70] arm64: dts: qcom: msm8996: scale the CPU rail
 through the CPR3
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-60-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-60-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX+7Q5OYLcMXeJ
 mI8oaRAEAkbPipeUzsXTEfQTJlHq4hFmvIybqofXa0uDfl98+YikU26kAPVA1XeVi4y3o+GIof2
 qst2M16CeDlpaeyi0z0pRh/iHANlzR8=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28f063 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=zaS6FyYYpdT9UCeoIB8A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: Rdt4iQ0D6mZ3qMyIFdLm2exepSTtodaS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX1S67+7nN5GOG
 CLzXgxwkVTdsoHhacGsuAqy4ETERE7HPR7Nyujt8Tm6PP4kZjp/AYKXvDTqF7s1dfnAsY/E3CDg
 jweXSklftdpq8XlYgqIfBrmvWFXVKPGHFersTOJ7clgV/3nseKjLoSXXL+LJOB1nptfXV7BHaMk
 Tsg6hWZxVFMc6tBmB6GIBcQf0Yryt4ZDh1uFWDZKaUZNwiIa7qhnAaH5Cc1+o9tcjbLgwcXDDeA
 JJwU7CA9mhuujONuNK8u3qQlqW1J/y1/TeaxD+rw3QyvBCSYVGODU7xMzW4NcEFq1C24AO2SGop
 uVMkq8+kZ7juoc0bMp/rKGmO5XhGla2sAdUp2JGnKuOLWQQMgr17HoFWXe1YuPXGVZZjn0njKdn
 7+NFrpC1jkU9Ez9IFCFpoxm8yzndCMBMJPumbpoA4GFTGEkg8tpZRMZ5T1/R9DQfzNbaYeiHhgH
 TUXI9OgqAUOZH2ebJ0Q==
X-Proofpoint-ORIG-GUID: Rdt4iQ0D6mZ3qMyIFdLm2exepSTtodaS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The CPU rail stays at a fixed voltage whatever the CPU and fabric rates.
> Several boards also pin VDD_APCC, the SAW-controlled PM8994 S11, to a
> single voltage, db820c at 980 mV and the OnePlus 3 at 1140 mV, and the
> MTP and the IFC6640 do not describe it at all.

[...]

> @@ -816,6 +869,316 @@ cpr_gfx_offset_voltage4: gfx-offset-voltage4@207 {
>  				reg = <0x207 0x1>;
>  				bits = <2 4>;
>  			};
> +
> +			cpr_hmss_fuse_revision: hmss-fuse-revision@13e {
> +				reg = <0x13e 0x1>;
> +				bits = <3 3>;
> +			};
> +
> +			cpr_hmss_partial_binning: hmss-partial-binning@13e {
> +				reg = <0x13e 0x2>;
> +				bits = <7 5>;
> +			};
> +
> +			cpr_hmss_redundant: hmss-redundant@24f {
> +				reg = <0x24f 0x1>;
> +				bits = <5 3>;
> +			};
> +
> +			cpr_hmss_aging_quot_diff: hmss-aging-quot-diff@221 {
> +				reg = <0x221 0x2>;
> +				bits = <6 6>;

This will need some sorting

Konrad
