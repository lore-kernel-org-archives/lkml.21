Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241839;
	b=2GQ1tC2e+px3jHNFEo6YbxoLLbISsgUOqTeCQMwsLy/UxRnz32sRrxVrG/0moKx/1dXB
	 1lfL9N87LqvpNlADwJv4JN3WEHvT9MGOErNoIYelCHXT7/6UkFBhrogsZ8nnRevi57IQR
	 mC7dEMZoEEP3Xve7iXUW1fAv6rEQSgTKPZ0e+jAbhhN/oD6PM+8tCenfedeO3TUX6RRek
	 buFZWEYGimVZZ8Yizg2jld5JsDTmxwkrSwfiG0IZOZ4Lzvh7WK39VtYc8+fQpgioBG4VR
	 zTJwfGrcHGqCKgZyF5b5D546+bT1+YZc3RvsJVzdra83h9UM9Kmp7eLd6/OeJrsoh3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9nynzq+GS1TLZNVnCkBTPiD1U7Zp895pJItZLJK+ZJo=;
	b=pHPUKU7RfXYypA8RAHEpMMxMYGqOTDouaO4OLu02U2U7mI+/81xIgK//qqLELlzpMKNA
	 0Pt4lL/YwV7f9cBzPnYMMR4/B7/1L0o+dcQeWPUeNgtfLaMegfB+5fCg5jLMzL9G9r9V2
	 8OsYDLdanfQhZ7jZercRq6CHwPWyvm8vD3wbN9Zix1g+EH/s4hW7BmLGXp2lPasJ+gJYJ
	 2cb6DN4dKS0XlQS+drZVbDMzhwbAu7eXyRFylGlcwi7Xi5XUApF58GANzjom8fzpb4YLY
	 2I7kgDrHT9LG8aXMHfKzjummlrWrOkCzdf6JqJaD6L4uHZmXWwdvNiaJuIHs7R1XvcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="O/bbhA+y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aiCAfpgL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C68EB606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C68EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O/bbhA+y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aiCAfpgL
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8BZVl1569090
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:50:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9nynzq+GS1TLZNVnCkBTPiD1U7Zp895pJItZLJK+ZJo=; b=O/bbhA+yB2pQvcg5
	BQtJ9my5lpKZ/j2RfOZTvGlW6S2UGG7+dgWvbtFixsQHiMYIelnR363zFXIs4b5p
	SndqPcCNKBTPVeduiLdpXMhm/PhTetAIxjlZYPzFZV+FEAVFF3gbD520SKFqrNHv
	zUPw2KbytGskRzvNQDi4cMOguBtEFuWis0wUl19pd3agvOyw3nYGvx76GqIc8UkK
	CK5yZCooqYqyxAgsliXWjDzbrS68YgNpBl4JzvDWMK6GqwT4aWGdZ4cVcIGHlm0v
	CQI/jjvanKlQvUA3geu5RoyWOn6A7cCleJCtzP/sZQn0OXXbrS8z5w63hUM6OqTW
	4vv1XQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0d2q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:50:38 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e6cea06b1fso2513439b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241837; x=1797846637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9nynzq+GS1TLZNVnCkBTPiD1U7Zp895pJItZLJK+ZJo=;
        b=aiCAfpgLJ8M5lSCDa+XCy4Kylg24Bj8+eMu22lovtoz3KioX0AmZgeGt53C3cgbcqv
         IkD9Nj9FiEWcGTiaSoQRmxwfvNSL3skgDrzPZfGiisNhXCpPAmb6KdyB3Pn63cIDFvzX
         vzoEcZrcS0fEZjG39+qO+WF5rUW4jUk2dWufN3OAXdSO4NNl15iPA7fe9RMzMmCru9Z3
         Ng6ly5gm5Sr4KuLusjkNWY3zkgW+UEI7PYvI5I5W5/02u6iTwEXH8HBmrCyac5lPAaUU
         aORfz1NV+uDn09OOA5oqiKMX7p3iEmm+EE7LvhLQIFbOIU/Ydzvz66sj+se74GKo2x6N
         vffw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241837; x=1797846637;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9nynzq+GS1TLZNVnCkBTPiD1U7Zp895pJItZLJK+ZJo=;
        b=bzl2kscoyW9OqlMADgB/RZOFjroSl/JkCi0yhho1lc34+Me9nJw4YPKV/MZeP0cATm
         81T9LUaljMpKU6cLZkmOnG9UH2k6Edx8X8M/MNuDZio5NigMW40jDZMc/va/sD4MYE1D
         jRpzitd3GyMlzKzXZvH74jr/e5OoVb4jpBe69d+e1uXrmeap1qrYz8rCmSctQOg6om36
         9c674ySAsoEAkcSWBJAGPbiEBJeAwZKgSoQCTvqc6XlcxCfJC4d/xEBu0uN2mK6LSkdY
         OUeUTpyXAc3cuS9y57QCC7scTsLYBJY8VKC4CBCfIr0rFg5/vRMmBszeI7BnuGf4/3W0
         QGqg==
X-Forwarded-Encrypted: i=1; AL+hErHokzWibPXZtsbz1A9CUMdg6nI4lJtt2Sg3hIgIURnMfXHsTL/N+NirzITgQHoCbLSHiY1kWK+YN9zRYgI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJnot9UCZfH+dVQO9h1j4poEq2R31D29+ynqsxbz7VPf0vgUs2
	1egkI/t21yPm1udACgwDDur/9Tg3Mrg+JovWpOBL9TCx9JIWIMwt0fg22Hj3djSikttOS2Lioo8
	Kx+oOt30dgFAjmN5w4dbfTtDf5mcEssxhWtqUGt6+lqOKLdt8K33mY3dPhI7+3GC0l6I=
X-Gm-Gg: AZFdTZdNOinBToO6bkRtz5CRySuJSxujnkHuFfm3rMOAj2NlzmrOkP8X0h0i99aInIW
	8LPKXF2CbEW5aYNuvkJsMkgrF6Hrk3KEgKhOIqAdkMqVKlbhE5Kvnc0XY2RZn+n7Xv+TSrEuKw5
	FwoiTXWDBmJuAVZmBndWR+BKdU+gZ41D9kBJt7zbxf0AhxoCk1EyBrmZbONmOgv/NtCBWInWMHo
	dP/32jLP30lMkvGTYDQboXb0UYuzPWoTR7icK/YR1rA7aycHfHih8EHC1UQc1ytuyNUwB8Y/rp5
	OwKu/nzUDqTIPlQiccEm3T0o5vIJ7KNoCr5RpYLPMV4A+pvD+M8/M289ZPQ8Vat9PNYmZj2WmlS
	TSWXYzzr/gqZd6vuNkSeCaZxmRAa/89AFbmYAHele9JcPDHQ7W9pO3rvU8ucmXsmBk98urnE193
	AtkBvV
X-Received: by 2002:a05:6a00:2e02:b0:89e:b291:89c1 with SMTP id d2e1a72fcca58-8e984cd40b6mr5537423b3a.53.1797241837436;
        Mon, 14 Dec 2026 01:50:37 -0800 (PST)
X-Received: by 2002:a05:6a00:2e02:b0:89e:b291:89c1 with SMTP id d2e1a72fcca58-8e984cd40b6mr5537405b3a.53.1797241836997;
        Mon, 14 Dec 2026 01:50:36 -0800 (PST)
Received: from [10.218.25.112] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4564a883sm3103200b3a.47.2026.12.14.01.50.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:50:36 -0800 (PST)
Message-ID: <7053f7de-291b-4bc3-addc-3cf61a4883bb@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:20:31 +0530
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
Subject: Re: [PATCH V6 2/3] arm64: dts: qcom: monaco-evk: Enable SDHCI for SD
 Card via overlay
To: Bjorn Andersson <andersson@kernel.org>
Cc: dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, mani@kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com
References: <20261105101955.3732723-1-monish.chunara@oss.qualcomm.com>
 <20261105101955.3732723-3-monish.chunara@oss.qualcomm.com>
 <axMafWsx1yK6Wfc1@zenbook>
Content-Language: en-US
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
In-Reply-To: <axMafWsx1yK6Wfc1@zenbook>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7FRGRvXtT9XBRG5ICGiv5MgG3sV3CEc_
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fbbee cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=ISnrlQgaCVGRGYcWUn8A:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: 7FRGRvXtT9XBRG5ICGiv5MgG3sV3CEc_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX4IwNn+jGirFk
 BiBo74XwfMPZF81WBzbtFEccwoelzypiKY6ppG0MpI6zHddQzB3+JfA4f15RwVwOclzhp6IFVaF
 elJENsZwFnxMqtEjnIF3AfzbDLcc/77BXcN59zsw8uG76fJirvBFL+NP0txND/y3pP4cbc7Xjss
 mjOegyn2w/jVjRay1MV2UUUPIlPCO2CQcNDSQwfmmp9skJ9x+jTi/ta59GeA9rP51RNTVdGy/Na
 0rCM5mwekFtvY63uKl6yw4WV+he23EFA82bpYZAdYFCStDah63VAAVq8ISTBsoSTnyyJOWMF2d9
 HNDUjg59tTHKjiWOwUTrimO819BJEf+qzJJDSc/cc3SrT6ui8+69ajRv+VcORp3yk5hFSu+iWi8
 vs7eB8dwetuR4X6JeBDQw0spwROjGQIoLGt3G+15tUjuqkRBxN1rwOCInFiGPBCoQETZ+bcj8+I
 Fv+F4m+Y1zt9oDCvZtQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX2NLOiyIKLOCK
 515Y3BO/Fs6CfRRIwrdZXOicMKBgn0pK4nFkC/Q+QRzURQm4N3c1qq3MzD9YW/BxhHgHC0WzzEb
 Ydxw6HA6WhXMnRykmAkxDY69se2A40c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140039



On 05-12-2026 01:25, Bjorn Andersson wrote:
> On Thu, Nov 05, 2026 at 03:49:54PM +0530, Monish Chunara wrote:
>> The monaco EVK board supports either eMMC or SD-card, but only one can
>> be active at a time.
>>
> 
> What does that mean?
The EVK board has a DIP switch that routes the sdio lines to either of eMMC /
SD card. The host-controller to both of these is common, and based on the 
position of the DIP switch, it behaves as per one of them at a time.

> 
>> Make the base monaco-evk.dtsi storage-agnostic by removing eMMC-specific
>> configuration from it. This allows storage media selection to be handled
>> through device tree overlays.
>>
> 
> Doesn't that imply that eMMC support is now gone?
> eMMC specific properties are added separately via overlay, the support for
which is added through patch [3/3] of this series. The host controller properties
which are common for both storage media, is retained in the dtsi file.

Thanks and regards,
Monish
