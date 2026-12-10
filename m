Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901634;
	b=BqrsKMVm/rpX7pa7B/1ZqucvIYvj08/flmLzSWACFD7TEFJgnYefSsRIXukDn9DtUPzM
	 RkmDnRUfjgprrYN6oetivIylc039U2DtDivG28h6fHGdP0e1UIgDxsFc2JigcTwly/cRM
	 fEGATXgPKkI8WAIDhtxt5aOoN0aOszpF4pedjuBCr/x1a7DJ9Il/NssSoT8mJdyrd2vJc
	 tQEgvtLKl419VpOnHzDuroB5gozrE4MDoyEzDau4qNmW20WP856NRnyPwKsDhf06VeoVE
	 VvVFETVThyzmKC60EjVt/rBM/gmLpafaSNySeDWzFt5QZEqtXuA8Ntp9/8hg7SELrYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901634;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r5x3E9dyggciz8MYbHkn2Bifh37POEYFR7gZ0rmskW0=;
	b=qJluxS9sBCmvAhkz1vqVx3VDX9hhrsGNYcxFE2J+OgdQwHGwlXKbG9LnC9yGx+RWBPyd
	 l9xNlP9k67j6gQfPpZVP4zibI3d3ZkkT9GF81YkvvC253LFfMFGaJ4FfQ/SNRTC27SyYu
	 6sVlRlIUo7zQhXcoqqHtNiqVUCR+HnZyaJqD+jG7vOrvs3jkjlb4MSH16XvdQE3jMku5z
	 Ww/dRDC8VgcVzBSAYYx6p4rKrgnd7eBghelPQO6MKP+pfi+4vJ8giTYq5M8p3L3tI+umP
	 SaGyWKW+k6/7VTi/xa8UzEYVTaciWTS+HU/6xGRhUVZ4V8BeGRT/KO7jHRme55ewnXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UIgGEFLi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VAZlzvlP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7B2606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE7B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UIgGEFLi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VAZlzvlP
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAA0GTR2397033
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:20:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r5x3E9dyggciz8MYbHkn2Bifh37POEYFR7gZ0rmskW0=; b=UIgGEFLibYRjr8bW
	pQHV8bgXGznC7rYiOr0+QFiWTgUyET+7Epshtpl4+mDzg5JMIookK3xXIy1Bg/D/
	+IQD2CuobP6dwUgEPhjTJlpFG6F+Z0wxAm8qZzYvyLjEyFVu+YYH5Z3o7r1qKR3u
	4WZGa4wonJwn7ZyC4Juux/Sn6IN0+VyrWhLkni1MtXkz22Q7ZrDHxEVCBy8FP9LS
	O9HEiiVG8S/OPiTLLk7yX4YVy5kY/BB7n5b4fMBZekjCkJEjfaKY1XmILoubETF0
	fNSmrfVP+E3Oc2a73AE2GO7E2UcG3nw9jHFeeM4veZf0jM65fBDm5581aemkHEe7
	m9tpxA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n9e12-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:20:33 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d3ad11f50so3987561cf.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901632; x=1797506432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5x3E9dyggciz8MYbHkn2Bifh37POEYFR7gZ0rmskW0=;
        b=VAZlzvlPdsR+GZNES+zwMowjnFHjumZWU7EWvgg2s8Ul1wJa8huhyKW0Btp8decMng
         YtR5cKpkRRVVeK5qBovmOorDTHegjMhRCOB93eha1b4MXdUUWxmPT0cxlBTb9cZTjcz2
         MN2tx1WGH0vNapLendp7QGgKiA94yxitfjUNnIjL4OVDP5/hf5LNy/DWOUkJdNWGx8GV
         fWXjjeD9ZeTyA1qw08fpvy6g7Cg8RFkIYIkMvtU+w3fesxNNRpr8Dq+/TQlJs6EvM+bX
         RkhCD1BZ7l4dRTXuOSwifg2yXlgzoPrz8qX/rDEIL8L600tVuHThB7gcOfDjsoUbRCZ8
         QsGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901632; x=1797506432;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5x3E9dyggciz8MYbHkn2Bifh37POEYFR7gZ0rmskW0=;
        b=mTra8E4W+ehCBrKOsoJXSfWGa0N4XfuOhfo0Od6CRZwuOHw956UMzpzd1I9L9MrlCs
         U4IwqRvUNn7v93KGQ+kUV6wJpAD5tN0RjKZpYU5fZv5tC9lWXXIGRQDzewqlkpBidowj
         23GQEh8FyBvn67z+6aDK/TRUoemN02RIFwnCw/pWFX7+AhH0pWbUtYT7xEJ8Xve17Sin
         cYfY/EXFCSdT9eIjipfb9TMcz5Bfqh5Nwv4m7LhNPNdL/8qON+MLWVkC/7ayE0Jh5T8j
         DjodUUaZIwF79SGOgIae79DewYXuF8HqHCCCcpB8PXdg6k5bquX8Reu4Kpz+bZxVts8a
         JDDQ==
X-Forwarded-Encrypted: i=1; AL+hErEUngRqNXNr3Pz41lnVrYXeg1b4hBMvwg0div1MxULr/V6pUUURzccPZCuGPOzF1eUXk1xi2ctmOac3WXY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/C2Sw9jlESF2oBm6XmMTUoMH+20GTUJZy4Bcr9tbFhNf4mI7Zx
	kjArZ+rX4O9xNRJAGofMuiR/sQtmhHGObeB30T+UlLWR/342br7N1TztI5KMqAFE5lsjmoHJ48E
	GhaHVFx7/0mM+dtzrb2jznoFPaETnS7aR6kEzA4kdJSTCHcaJJMBHGYmrOVudZqtEKlY=
X-Gm-Gg: AZFdTZdPG/2NmTva9Ob3HxzT6nE3QopvpHhgWeFy6UsliqAMOGuCELbNR+xYv1sYF1P
	ADMP3Uu35QAmun2coPJCmUAJ4ev973cBMcS2ldPC56diQbWMKILT2kTUPKPuZ/5waG31ohq+kIU
	7iKiY340Wwj0s2H6srU9HAPc4sc44u94EsJPNF8TkC+lmNYXUuomYkl/hBqji8fOT4UJkIy5E0d
	5vCLh8O+EuDRv7e4imGUwfuiK1bqj3TK5JN9X7R4kiXZ2gkyYigzf1um0Jiu3qYG4ZRyJdQs6xl
	2Ks9pFrKTMxj0mpwfmg7DvOutEsXXCbVGRGfmBk0MkiWnttcaL6gQAfKoVcqgWDlc5Mfrqe8vFz
	DNK2OBdbArNDoS7BiKCIVZVeUolm7QE9+q+2+TSHCwqmPiE13/JSDkZJe09Eqxw1GK2gg7Dk=
X-Received: by 2002:a05:622a:e4dc:20b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e850776c3mr59818961cf.4.1796901631801;
        Thu, 10 Dec 2026 03:20:31 -0800 (PST)
X-Received: by 2002:a05:622a:e4dc:20b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e850776c3mr59818671cf.4.1796901631356;
        Thu, 10 Dec 2026 03:20:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55979839d2sm182391366b.4.2026.12.10.03.20.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:20:30 -0800 (PST)
Message-ID: <30d5a682-ee80-464e-9047-1056425088c8@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:20:27 +0100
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
Subject: Re: [PATCH v3 2/3] soc: qcom: pmic_glink: Add GIO pmic_glink instance
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-2-52d78a8f43ee@oss.qualcomm.com>
 <7355bb85-1219-4f0a-89d4-a656e0046ad1@oss.qualcomm.com>
 <d0e8fa85-69df-42e9-8db4-42d50c6cda85@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d0e8fa85-69df-42e9-8db4-42d50c6cda85@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfXxwgI03CRHZhw
 VNgGRTiJ+mLVDJbAYBhx31qnp88PjTqZpPRCn4mUOmhoIAZWOBPIy1+hJSELcLGGWBJ+opqk0zh
 Jt0/+aitWe3a8OKniSHUmK9sFWl0y8MiScLtAv7JGV3KF1DxZ76MYv63TmnbBc2FzwrZKWk6+kI
 KyTBTXlX/Rw3MWR7vZX1/pCZkZ9v+bdNrQnEej4JTfMDf3J/YLctNYN9peszXh/NnXCqAEob1WG
 2bni83pL9oe7ZWa4ubDWscQJmMGam5S0e2rui7ECf5T797Nk5ZNcir48O2kc7qKTQ0RpnFxmIev
 a18ohxuREgaMg2qQPBoR4mG5lRSyrj6vJDW6TwNFD+h/KGqmxGhGedDhRAtIRS2a4l48hvchpf/
 znpNpMgQSTSjUFTKvZ4KYZ1Arwws/iOWRCFfo+Bv+ttYJtNZZ0KFi6Zl8jrwozX8EX3Nz3tZbDC
 pG/ibabxd+s7yMb8eyg==
X-Proofpoint-ORIG-GUID: PvxaFICk-VMZDpUzmA4b8R3UMRTOfmHj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX0GZThyePXhVk
 ZJdencYdUilTwq/Fox0tODU7AOdhkDM8F6u+YFcwYNncbeULn1aBynB15RVky2nRvpkQC35tQTu
 Dw7bxDqwmh9KOh9Nx5tnhhRICbsyDEM=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1a8b01 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=dbF9DJgcRSu8YSJjJAsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: PvxaFICk-VMZDpUzmA4b8R3UMRTOfmHj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044

On 12/10/26 11:32 AM, Fenglin Wu wrote:
> 
> 
> On 12/3/2026 9:01 PM, Konrad Dybcio wrote:
>>> +static bool pmic_glink_gio_handle_alert(struct pmic_gio_device *gio,
>>> +					u8 peripheral_id, u8 alert_id,
>>> +					const void *payload)
>>> +{
>>> +	dev_dbg(gio->dev,
>>> +		"GIO alert: peripheral_id=0x%02x alert_id=0x%02x payload=%*ph\n",
>>> +		peripheral_id, alert_id, PMIC_GIO_ALERT_PAYLOAD_SIZE, payload);
>>> +
>>> +	return false;
>>> +}
>> If this isn't going to be more useful, we can just move this print to
>> the caller of >handle_alert()
> 
> At this point, it has only added a debug print. The IRQ handlers in each
> consumer driver are expected to handle the alerts respectively. I wasn’t
> sure whether any alert messages would need preprocessing before dispatch
> them in future, so I added this default handler, which returns false by
> default, to add the debug prints and allow to dispatch the alerts
> through the IRQ system.

Right, what I'm saying is that this seems to be transport-layer-generic
(and while at it - are we going to support transports other than glink
in the near future?), so we should be able to move it to
pmic_gio_handle_alert() and remove this currently-dummy function that's
specific to the pmic_glink flavor of GIO

Konrad
