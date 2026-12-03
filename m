Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305485;
	b=4kkQjWFUss9cwYK9W0AkZqY6ZqCJsi1F/z+d6LIeYChI07HZXoUCgVrEFV8s3R9ZvKbT
	 AjQlLA+28ARcboClHXqQxiqdf4wTSLWISpsLPZG2BbmALPkdvjnyJCfScvha91vMUDq+3
	 BsJkrC9E6AlC68ruc43H8OjHDavY2L4MP3WwcZedaqICkEcRIvc2CS4IwA6W7zeBbuoal
	 Uowu7Dp97uZCto7rmUf4Qv6nAc7uNpZsiyDyDQVoFg4/aVFbxIvSs3c2aXVM3g9zWBQn/
	 8JX8RUeqT1FxQE6/BkoJ+7T8MUQeo08K1XIg6sIglqzph6PS8mWcuI5vepBprC+kDQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305485;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hSAp/31TYmxrX+AROaXiQFdfmQWyd+mB9f0NzOThH+U=;
	b=xCjhV/KgKvdl4yeIPj0jMkBZHiovXVGc/SVStQHnTLVjJnRGmdw38DH4pf0ULCsn4uVv
	 IzMbohlNvD+DVIelDMtpSV1ulu6wxN13PU7qm72TvNBQyw/Bwd/8Cox0DtgvSB5ZnWY3c
	 gQSIAVi/f06Jcl9MPHjU8JzIgXOs8uO/UUZTARymeH0UhVOaVNs5J24YNbmbQCwGtm4GV
	 aX6/SJHYLlL/NviEiVg28/2HD2KLVb1r+8NomjtUXS+DBD0CbR9Kn710J+hBGlS6zlc++
	 HJvRC4dpBhLxE1hVAidAbSCYuUxW68ovD4VOwRUQJYvdGFYImyTUJoIAPaLWeDy8tPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a/5ysrIf";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DoIUI4L+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365B9606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365B9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a/5ysrIf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DoIUI4L+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DG5eQ3103016
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:44:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hSAp/31TYmxrX+AROaXiQFdfmQWyd+mB9f0NzOThH+U=; b=a/5ysrIfu3Xb2y79
	rCmf1H3neVTZ5HqBUpFaO88Of7cKWfAxW3Jop/S+iO2xdVRBfOiWaAGfUby/ET2L
	DHUpHlfMP/mV5+ESeYN+uBY0llcCqSh629ORzi2bnrdpGxOA9F2JVH0asSIz3r6Z
	/oiQK+j58CWG9XdeZds+N8DHd0reEUkHeo8BbS03zba/Z/bj0K0nNXlMr3An6ITQ
	eR5ovUM4oiDdogszT8SOreTetoQzffjCPd9GqbD7n12O+pnLAcBUeB4seV2bjGTf
	HyWlz9TwKuTgvJ8Frs1bZoCkmV4RE9EECk1STJ8dIMRIQFdWpY9cvy5mX6m7igxA
	oBzXJg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28ga21c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:44:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93edac5877bso224083285a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305484; x=1796910284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hSAp/31TYmxrX+AROaXiQFdfmQWyd+mB9f0NzOThH+U=;
        b=DoIUI4L+cGYLIsM3C784Maq330//T44IkJxEyzWwFcawk5GLuu0tPwzLS91ekjWrSb
         FFxxhzdIeWD9b54mnDN5ltp071t88iJGvBp0JZ3KvYmRzyTsj6oljD49/22s+EoRkbRb
         J2Wg3+7ZSVB6O796mvnl0VBk3K5i4/CI0pkVpjllnhDcrGvtDp8UiGKE3CmhhPWuKjTT
         cZfzdKh7oJ4EhMikXQNYx4n5hN1TANO4oBmRApYX4YZm4nNbL97JaRPNpGf6Z/80MB/P
         ayg8hTcwRX08BLSrn9W2uHz47saAXwJ9MIeHItUJFWOCoVjh/VrgefFnd5UsYlA9C5W+
         zDTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305484; x=1796910284;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hSAp/31TYmxrX+AROaXiQFdfmQWyd+mB9f0NzOThH+U=;
        b=xdbtE6olYZv+u/WyeReWTcQ5uRQDcjnnd3SPGtiCArBA9ydk3gnEpSlNWfTCGkVHnp
         2ydn9RUtmmWhTPJn+wsWXZnTJ16hmy21PFrcF7PhYQetZatKroXuXJ2Nw9CnlUtELv6c
         dn+mtpNw2l9Ng5rgaY6IPk22bUdLVKFSEHZZtpI85TDWIdtVSmF5T27bnTaybufSSaRA
         fPlgGpaNXgAinKsZ0f5kd785j28Q53jQep1lwM3Qwrt5YxtCcCOX3jzo7Wv15Yf31JDg
         3YODsMwP4ix73WNmDP9KxxRjyOwJYa45p3ShZej2WvNAFqmrcbUN0kYbrdYnYGZyOKjA
         ec9w==
X-Forwarded-Encrypted: i=1; AL+hErEWR/fuufUrV35rQjIrInEXFCBwKNC6SF/3/3vojUc0dxGy0ZhFTH3y2GKEvG6zGc2Us/rXPkHb9OI2kEE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dAK9W+TstfBcCJPgmtHe/uk3lpaqzhv7FzNHN1lQvxT9M7srR
	9ZNajwEOEdWfiNuTvDiASOq6JYH8fFt8FP3aTKqJYSpjTFrGDtNwrTId9D7MzpuHhrXeWYJ7NVW
	P5i4F3rua/RCVJXQzDDIVZZ+GAmQyMNFIAuR8FZXQ8incWC6lmEIaLPmN8CQzTkUZl7w=
X-Gm-Gg: AZFdTZeaHGHOEgNE7ksTgxCxGCyec6ET7kHDVTR/qKLcBWkVmW5hmY7z8w2wlc1LxQn
	T1rA6K+90Kbr/9nyJvwSvVj7D1GD0060XTq2rXoedux4Hc4rnyj7XdQkrhtmv769Y631lSt/O6t
	WVoNgX+Lc4qrabg4KPO1aBtiDgw1OQuWKgnovgfamfsj/VZXtX8JrRm+0wFhnX/iy/tAqFscrqK
	2qYNBlVd7vf7MTqHNrVrfyZVGsjNh80tvWLfP6mETmphyQluFTmZiJolAZnJPTLppOHUCP4vXK4
	isoX9fW3fNzFFuBMMyzPZFQV7CAW6f3oE7POemsFT6s+TKTlzgmwNEs70P3MTdyHMvQ8a6z4W5E
	26enLZoKfrILOTrimT4Tuuy/O4oPq0LNnFBtbVkT8IRmIK/Ao0U6HEkk0Sgwrk4ysiPM2xg==
X-Received: by 2002:a05:620a:2315:20b0:945:c5b3:6356 with SMTP id af79cd13be357-94a745a82a0mr265450585a.2.1796305483398;
        Thu, 03 Dec 2026 05:44:43 -0800 (PST)
X-Received: by 2002:a05:620a:2315:20b0:945:c5b3:6356 with SMTP id af79cd13be357-94a745a82a0mr265446685a.2.1796305482940;
        Thu, 03 Dec 2026 05:44:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm17323388a12.18.2026.12.03.05.44.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:44:42 -0800 (PST)
Message-ID: <71c1a404-f66c-45d3-9755-0c6b7faf44a5@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:44:39 +0100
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
Subject: Re: [PATCH 3/6] arm64: dts: qcom: pmi632: Add LCDB regulator node
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Michael McAllister <me@michaelmcallister.org>,
        Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli"
 <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht,
        linux-kernel@vger.kernel.org
References: <20261109221453.658316-1-val@packett.cool>
 <20261109221453.658316-4-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261109221453.658316-4-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: WJARUjK64ALEQxx5m8VNxCXTv0BAsiNj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX9jSv+x71lJfH
 OaUum2evP9mxwVc5wN7KQAPrRBwHOAqEJ0VnqpzJY32NSYLbafUGT9kJRUmEGGyCeKzjX14Ti2W
 AnprNVHuYfkasvdSrCHOlOH6Eu5iCDQq+5jMIt90N8kbfmYBX11qLPCrzHNUZU9m242GdI/+f/C
 s2hJnoJqZkgVntJQqpyII1kC8TrsBHyA7VuEHHdwqCSHIth7gooRi5tRy4SLPvgf5iwWfmC/Ehm
 EE9v11IFlzH6ElNFnkZj5AT0z1efybK4+/yoo+8j4wuOc/MldQWRmPYwBXCTa2kQJntz9CTOZd7
 TX9lCMqAH+ODTnlrKypqX4Ikxqs0aWuuMObh0trtT51smnW7OBV/tBpDNxq5xw5RkMJYdyBUux8
 y+Hm0MI6d7+NYMha8zQ3JtOzQUTV6tRP2gfPDtAeIhiM6MbN/tGfIR4N5kvx4sVkps4AHeFciKn
 Skmi64dSgNcTkyGL10g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX+AIYO+uS0n0G
 u4rAce3aOuD+5FFHfyo6ebOuIxaAfAY7e6J1MgdVvMC6PLbOVodfCb5WsagJkRS5Tt1DlY4sVK1
 lsSLIGZ8AI6gUi0iHKEdHiKPAdSJ+SY=
X-Proofpoint-GUID: WJARUjK64ALEQxx5m8VNxCXTv0BAsiNj
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b11724c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=p79D37Q4YYVdUAewaoMA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/9/26 11:14 PM, Val Packett wrote:
> Describe the LCD bias regulators provided by the PMI632. The ldo/ncp
> nodes are left blank to let the device trees fill in the voltages.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
