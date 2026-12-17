Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519475;
	b=F92Fk60HyyKfkr9av+rCWl9pzhHT4zfDxjL3LZS7UfPpR9prdnuu48nIncGra1vvh8JV
	 7+D9Oik1I7zLVjFeKlBQ1u6E9ZiCe9ePeiU9cC87qhaL0FAU4xPatiXOHNiJGZxtpo/+1
	 JOzFYUV5c7/eDsde8pSJgrPVFyoaALOVGPUIIy9GhQ7nDJq8y17JZIui2FwFXT4epx/5b
	 K0wWFLtuXrwf26Pii/YpRGsTiYX/5tWqdwhTXmknNU2JUJnYT2zFMe+nFEF2jBEYYHBQ4
	 Qw4lsj2fjTipnBA7hwr8AlVmQky+Gl9icIWFvxOXodEZFhCtRjj58Q8/ZhAZacbjrbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
	b=qjuDzLyo0JXWJVfGNgArBTi14LqKpRpSM6E/LkqbUpY2NECkpDy3ktb9IlUSZHLiLx/4
	 5nT8mOmN6XIeNW5y3yqFuHAMJUmn+6kqrnBbX7A6TRomcd19dGHbOlcazor5y3kH8i1AC
	 y6Itf3qG/h5jBZphHz/GIDhuORg8AX58Ooje8Uy1m41v087DvZl511oVI1iHHy+JFxXqE
	 IwH20fCsDtPuUSUaAe+S2ys2xzir+DWrUIP5t8H/WoQki1PvJtzgtmwHa1hRPrls3mJYJ
	 BhIcm3Pswlt1CzF5nMWyNdKpvGC9xxrjOLqtmCi13BtBNLfUxcltgftfmRl5Jlk5zAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I0POC1vZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dzjwWKr3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE3A606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE3A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I0POC1vZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dzjwWKr3
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHEVMPc3327925
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:57:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=; b=I0POC1vZbIS0k984
	ehTaNxQaoU2acWiMlFF+JbGllalAz8vu+NeYd1zCw5/YTvsiRqp5U3oQfWu5meOn
	QJxbDG6wwEIsyly5lg94X9wI4F+B9xOY4FFaQh4AXisfFjx49rgRW7j8mcnoGiGh
	HlgIW982mmclv02/jSxBip+SSj0Vq80jgm/AvJzD16x5deKS/sotxygEiUEfYvd1
	stociBVUaYoCui/xUr5fR7L4ygeaekTqqG/DoMP/eftFXV9WTp+guh1MNMT/bMjA
	vnZzNzJLqnwZpgC+Mfk+lyC8w3weuj90cmfDn18EI+vzh19YhAsnequaN1God2vp
	FxYJ2g==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjwr3qu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:57:53 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a1887059f0so27970241.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797519472; x=1798124272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
        b=dzjwWKr3XD8i6oGQyIpw4eoEzEDf2HIUYjf7bttq+qWJ1fTR9DjfypDszTtlLNM05h
         cptGaRvCkIAo/W/1mTajqGBVZctY6m13OWNp9rGzlOmkN2o3iasPd4Q5f7pZQwCGZuX9
         nm6E4qyuwhRzQQ8Q90XS4CNIBAhP571D66URSNB3rxMMtNohjr0SgOmz+PAxG1yonXcE
         9bHfzZyH1J+Cu41+H2a+DELhi9tkUC7GwnVZhFLho2O1K/97olIBBpK9LwM+Kuf3W52L
         D49ri50+sR7WCuzdGi387ngMSTI3YW274GxywETRRCNWKuUDOhrOl1XxwkFTixxbe+Yy
         CvzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519472; x=1798124272;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7/gMmyvmVYriJphpwkXGksUC02akC8zptR65WB0Ie8=;
        b=qhGKZ5KjrLceIf9KOAXmdSR9pzzvywe8byC5aw40vwu9yH1BSK3pK8zxObnOQLpnl4
         4rispoVD/TWMF0sOMhl+Gp9vDTtBll57/LbLyi41M/W8rmJowwuhT9t2ccmU+9P0Ylqk
         OpYI+mc6AqfT9Y82ZoIsWILBitRD9XbQGJMOq+bD6HPBJE4qyEqrGGkz87/oXM1nHJTG
         CD5Tm1iikh4BrZCgx/lc1HApe3AWC0zMMRIYy/INawgbLJdR4qgrrmfPTyT2ZvahR6o+
         QmFBzQUJMW4wPkwGcpRo6Zlw2ZMl93VqcaD8I0+kzj3l8PKFXG4auvkgGxGDKTk5f5Ho
         s7SQ==
X-Forwarded-Encrypted: i=1; AL+hErEYagW3k/NYRgV8LJhAFM3wybUfELCyx7LcKWIrw2K271e6jfEDp43sMDGfiMfG0h3JhVCq5gyFqAoisBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYatgi/9hR5PKcTagTHdVH0jcyw9g6sI6X2zQJDhi+pT4Kzdnt
	EdqryoqLcRCqxqWKq8NyzoR3bo+ujgSSAlIUwiwC6RUCfhbfRR2aasBfwEHFNm+6hUrQruMNHDS
	xXEDG9MWnYgMIQ60bYfVjMC9+Q7PVIvcOfEsIyqvE6/KLFmIu/X06YjkYhktykyLu5G4=
X-Gm-Gg: AZFdTZdael2NE2BW4eHbo5wumXPKWKdTKl1C3A+rqgsvEX+zF21rPrDB1nawYX2YsGd
	zUe2lLcYGsGZySLO/yT7+D+nus3AYL3z9TOauCAgyw3mGrWTep0p4SYE6ykB0JMCNGPajj4J7nl
	rE5KO3WUBC0Ec/VHyZbGYYv1ZxJsOW5GyNcg24GrvnOTdwnKIr6BukexIJoI5f0YKSFQJBCBOcb
	1gxXY760odC3U5V4exgy3EclvZpzwULIh7NKeXKMyd3QgOwdcX6I2KobtIjhpHjYzJzfWqq9jzp
	oQgqyDirumoDjy8tgvrcTLALlZYDTduMgyORiFpJbox2Hxov2hZ9uz/bJHweAuAmzlQN9x+Nse1
	CDqN3X8m0JJHDIFh90pGHmjuVmFzCn6S+AIJ1laT6xNum8H+ZXwxGG7uOUtuMgBSuTw+9ZuPV4M
	fc4sxHlQ==
X-Received: by 2002:a05:6102:8643:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dd6c1c16bbmr713136137.3.1797519472508;
        Thu, 17 Dec 2026 06:57:52 -0800 (PST)
X-Received: by 2002:a05:6102:8643:20b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7dd6c1c16bbmr713126137.3.1797519472025;
        Thu, 17 Dec 2026 06:57:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm2923749a12.17.2026.12.17.06.57.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:57:51 -0800 (PST)
Message-ID: <eed1da5e-a790-4448-89d0-ff64831c0d81@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:57:47 +0100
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
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Michal Simek <michal.simek@amd.com>, Doug Anderson <dianders@chromium.org>
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        Julius Werner <jwerner@chromium.org>,
        =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
        linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>,
        Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        Chen-Yu Tsai <wenst@chromium.org>, Will Deacon <will@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org,
        Catalin Marinas <catalin.marinas@arm.com>,
        Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org,
        Saravana Kannan <saravanak@kernel.org>,
        Brian Norris <briannorris@chromium.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        cros-qcom-dts-watchers@chromium.org
References: <20261113210918.356261-1-dianders@chromium.org>
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
 <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
 <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
 <716a7ff2-b4cb-4d5e-b23c-7417d66cfdc5@oss.qualcomm.com>
 <CAD=FV=WuirD+ADZW+jhvYRdif4_FfEFDctgYRmEGXxCCowNwUw@mail.gmail.com>
 <e1cfd37c-5f51-4292-b05b-008828909610@amd.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <e1cfd37c-5f51-4292-b05b-008828909610@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfXy5kMyhZEK0uP
 wefInGs/SNzPejSdwStF+WF3vNNb6VOpfY+RrrQcU6uqO0iLtQTtLdEN8/e4EWYAMMB+mp6iS0D
 pKhBuprDbCLqb3sCt04Z+5WGjavP9/E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OSBTYWx0ZWRfX5rhki1q4+hMB
 CSLHyxaHCElnhAV65jiyR2vXg1wnozX1wdRikqjFhoaPZokR7QaKMCHiO+kHZi3QRoGHt8RHhSN
 LF0UxzB81dNQCCKXX50gSWnxgzqabVQmUWEXPHA2GYRXBItFSOmWY4mxWZG3Pa49XfHNj1xgDNl
 3F7+x6NKtKFXq66uw2WwmdM7WaC+mcR9UUg3+zXX2ZJYUE3QE83k1uOT8fL3JYvuh9aqvWdLeec
 d2vcwbjCuhKkrsSHFBb3rgUlAxS329GVaAypysakDJU0aMblAePdTXmjFxcbmj7+BSdAH8xACSf
 t8ec1C+GkgwdoxyATe8KN9B9PUAmbK3dnMuxDdkOUcYk009w5iZcu1R4PdAZxa82XEtb4vd1yx+
 5ukIJW83g7gGw3NWpwlPnwEtyXsll/ck96CCgrucEPRuyiRovl9WbS+R62+J+Tw8FjLUdW2tjKk
 MBXGkuiCDUj1BmA+SCQ==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b23f871 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=cm27Pg_UAAAA:8 a=66ue7kCFh25jMv87FVwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: PwZX-mMaBXVDsLef1yJhWL1RIUT_Yyyk
X-Proofpoint-ORIG-GUID: PwZX-mMaBXVDsLef1yJhWL1RIUT_Yyyk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170059

On 12/17/26 3:55 PM, Michal Simek wrote:
> 
> 
> On 12/14/26 20:34, Doug Anderson wrote:
>> Hi,
>>
>> On Mon, Dec 14, 2026 at 3:13 AM Konrad Dybcio
>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>
>>> On 11/30/26 11:48 PM, Doug Anderson wrote:
>>>> Konrad,
>>>>
>>>> On Fri, Nov 27, 2026 at 4:13 AM Konrad Dybcio
>>>> <konrad.dybcio@oss.qualcomm.com> wrote:
>>>>>
>>>>> On 11/13/26 10:09 PM, Douglas Anderson wrote:
>>>>>> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
>>>>>> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
>>>>>> FIT image to be built with:
>>>>>>
>>>>>>    make \
>>>>>>      FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>>>>>>      FIT_COMPRESSION=lz4 \
>>>>>>      FIT_FACTOR_DTBS=1 \
>>>>>>      image.fit
>>>>>>
>>>>>> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
>>>>>> FIT image matching what downstream ChromeOS build scripts
>>>>>> programmatically generate, makes it easy to use `fdtfactor` on the
>>>>>> Trogdor kernel image, serves as a template for future Chromebooks (which
>>>>>> could encode board/SKU matching metadata in configuration match subnodes
>>>>>> rather than combinatorial `compatible` strings), and helps community
>>>>>> users building upstream kernels for `sc7180-trogdor` devices.
>>>>>>
>>>>>> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>>>>>> ---
>>>>>
>>>>> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>>>
>>>> Thanks for the Ack! One thing I just realized is that I messed up and
>>>> totally disregarded Michal's feedback from v1 [1], where he said:
>>>>
>>>>> I would consider in this case to put it to any folder. There are a lot of
>>>>> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO better
>>>>> structure.
>>>>
>>>> I don't have a strong opinion either way. Do you? If I put it in a
>>>> sub-folder, do you have an opinion of what you'd like it called?
>>>
>>> I'm not quite sure what's the subfolder supposed to do here - just
>>> hold the ITS file?
>>
>> I think so? Maybe Michal would want to clarify?
> 
> Yes. Just its files. But up2you.

In that case I think it's fine to leave it in qcom/ itself. If some
day we face the problem of them becoming too numerous, we'll just
move them.

Konrad
