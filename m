Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843505;
	b=luO7jGmvfIfDMF1alIlcfZgXL82SvIIqQfEfYLr6ufPQNAwTTfS1nfUWPlHD8kVjO8Zu
	 UiCJ+lHEKAYpGF8B2CzrzS+6vQ3TR6ipdSKnBKaildTkuDJqxgIxqqryaJSDO8RcX+ji0
	 4j8fyHimp5QDyje/ue07Uw2AEjsXn0Nl2f9Sg22p5DTyIjzhvDtBMerz41vtmEG+QpBrT
	 zAfdIogcvkD5m13coNclI0RFHCjMgfyj4u9BU1GuyG4jP3pYIqtf5GrPqNn2rrOIHRPRy
	 ujb41TdiTQRaQ5GvawV9Ietu2c6p7bQiq/59U+82TZEF2x3zdTcHlnSt5jzZil4y9jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DKQ5+9hnnsoPej6oz0LhKVDyGYf9scAHRWsYwsYORCY=;
	b=X6BVOHoKs8gbiEDKXDWVHa+tw7wzE9GSA5nbxktzkNDSrY58ItExIZ74a5V5BNzkTA57
	 m+08o/BIleTiTWMuzylLhF7TAHIXY2MnA3jDYe1j+XH3YePOf3cDQO7yCdtif7rqBMS5O
	 THhrvkOngXmdYGWDEg0/GsBfsSZnrgbl/IphdCwnOt1aJTfE3hQO4CZKVVL80/atAr0mU
	 FCKW6xu9UdIRz+7Bzvnz0ONu+IYU5QA2YMlLtSiEWMDITxorfgAKdW3UVdap0UsZI9dWh
	 el+FzXd+ru0wJU8zDWR9SfLIF4O4EXhFHEYfCslgvVRZ5a/Cwdch2rC/EtECOPLx1pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jyyPfeex;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VaKp0oZP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816F8606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jyyPfeex;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VaKp0oZP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FqlYM2114847
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 19:11:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DKQ5+9hnnsoPej6oz0LhKVDyGYf9scAHRWsYwsYORCY=; b=jyyPfeexAdulC2FF
	t+UArB/OYYFHUfQwdIDxE3pI+xZbVx8G2j0Kh621yb4U98sfOknJC68zqS4um5RF
	KE5zNMbG36PG1cbhbgqHOPQuP5WNy5pakNHml2/u7kfVjJMVel6WVZ6AosaL1BvS
	CkjJJD0c8F98mLhCQ2Y3NaN+cHkjFTq8lV8Bd0un5IGQleNw1R8uBfiWlZl97nN1
	pSN77G3aqDS+BL2tO3FW7swHgQaeu4XfWHx6fchl8EAQ8tvYPl3dYhHXLJ0vTGro
	4W5bkU7p2Vvpv/lmwgsC/yTXXOlnQxPCo165WPJkfgnXSimGgDFJ5NmVEdW9hedg
	ECx3sg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8muhbfe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:11:44 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so2894684c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796843504; x=1797448304; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKQ5+9hnnsoPej6oz0LhKVDyGYf9scAHRWsYwsYORCY=;
        b=VaKp0oZPKMVBR9eKixe2ylMlSke/q0SERuNdozKnft6ZQheehHYqi/Imuxma5A+pGz
         owTGqhXK+0HvROMUZOvQ9CAWZg79upIUYurOCkZoEJdpSMAYFpWGqIVfck+/bWGCjx0e
         Wpk6Dew0TGPLOGA0C1o7MFTiGa8rQUgKYguXdq3OQjJ3jzroi60OtgriI+Kc82MYk+pH
         gbBLRSaE0ENtEA6ZmOR7uyAWd6mn3Kh2ZhvWZY1iNHC4vpQ7kL8iyHTozAEJhk3a7UGB
         3V3SRiJ8K3Qcjx0hXTbuwkaRCt+3QDEntwLeO7pXoq8ZeeDFb61lGkFgK2RkoJ8CNq8M
         nCSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843504; x=1797448304;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKQ5+9hnnsoPej6oz0LhKVDyGYf9scAHRWsYwsYORCY=;
        b=RNcjDgqqZkooHlmA5JYtsZ+clgvVZu1fPExgfh6+7HwPC25tJZlFNdlNChfhVlk+7n
         14fTDe/uXj4pjbItGG0ViQUFzwHh1PI9Qv+IlyLz2JthVJNVZ76lnaJ1da9VUQjKlsJE
         KB780XImLbgfg0XPDHNhXZYxvd2QZ/ojF+F11tdjMkCrE6PtkysHhBAq5KQPXJNbyjkY
         3EWvT9WG9KKXphC4FGezmx5o1kOYuslUmbjme4TZgpgCYR2Byo0o7XHCnZsGuWcFmfF8
         8YvMQbATAlta+/kEpzHqcmWR/GG4hTH+3/dbl9MlFz2UzFEOh5RerCH8/iqor99Ls8P7
         mYzw==
X-Forwarded-Encrypted: i=1; AL+hErGp89Sk5f4bFpWPyq7BPaSyKZ3Wz81Q3Cj/34PuJokJUt1Tgv4FIQg9HZH/qKPO7JqaT1oNmsvbWlcgeZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Bby8yi6vsgYQuIa5FwD1wHtjNCW6eU4Mcw8uWWscxuEOO3S1V
	7Rs6A5S20KNRB8y6gyv7+zkkmdbfu7YB6MBOBTX25wNufRMvwX3LKhv4EHhr6SvuoklZYzfpJ+J
	xfDH2dDIER9/Jd1nc6InT0roKGrtQpEtVZwHRzvQyvC9Q5BiAscNAcBVRBdlnCt2yvzA=
X-Gm-Gg: AZFdTZf1IdULG2DvZrrULRvq9L1DUMjhq7OkcpDZoaAe3kgbYyLqaiViBsPJzt1u/JC
	YYlujxEg+6HXwftSj6xqH1BYLO5BsrRQzTCxr3+eSWs1Pzp0h8+oDAP9FCsD4Y4wSR1Dcom0Snf
	Q680LDb42NuJszfVow6VQth1kJ+eC6O3k4HkYls9gJymHDEommox2znteuLAvNaxYWm/uNDJKgZ
	j4ZYq0AWS0UlGncjVhJeQxg+t7EeKUGGMLZvooiGHFlRNooxSzqSQRjoxIogMPj+J/jh7LduXRP
	1c4JqjgPKonb7Xl3ylZFqv0bHFLRiu1PcNfOkkm6kDgusGhckyokBeuIXgg81gtFsCnTMgYPoSW
	ErZiCfAT6QBvl2lDsbyKPtQ6YPQaHxvDPFaZF/GVslChkic5n33J5SU1pf6rpTj7j8X+h6Zuvy+
	I+ZGGiIut8h+4=
X-Received: by 2002:a05:7022:b1e2:10b0:141:5281:8a41 with SMTP id a92af1059eb24-1b5fe8139c4mr2724936c88.9.1796843503778;
        Wed, 09 Dec 2026 11:11:43 -0800 (PST)
X-Received: by 2002:a05:7022:b1e2:10b0:141:5281:8a41 with SMTP id a92af1059eb24-1b5fe8139c4mr2724911c88.9.1796843503142;
        Wed, 09 Dec 2026 11:11:43 -0800 (PST)
Received: from [192.168.1.148] ([68.248.129.193])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6a2b5bsm9689780c88.12.2026.12.09.11.11.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 11:11:42 -0800 (PST)
Message-ID: <340705ac-78c0-45f8-9aed-515bb0eddd86@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:11:41 -0800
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
Subject: Re: [PATCH net] net: stmmac: xgmac: fix RX split header length on
 multi-descriptor frames
From: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
        Jose.Abreu@synopsys.com, netdev@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, abhishek.chauhan@oss.qualcomm.com,
        sarosh.hasan@oss.qualcomm.com
References: <20261125192531.1940982-1-sagar.cheluvegowda@oss.qualcomm.com>
 <179572118090.3135.17761933543011019663@kernel.org>
 <918490e9-21cb-4ca1-88cc-f9e1507d920c@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <918490e9-21cb-4ca1-88cc-f9e1507d920c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b19a7f0 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=djYDpCgIitZxdph7ACYjJA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=JL5vLYDMviJG9gMARocA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: VlwEm0tIY9AyLMIeZllwbmwlr8cU0I3z
X-Proofpoint-ORIG-GUID: VlwEm0tIY9AyLMIeZllwbmwlr8cU0I3z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfXxKF2cmwoIbY3
 vigyK7cEnQOKp14wDuD7Nr8jjNWFiy3Tl8YX2IZ1JA+f3X6tvhJL8VUU/DO3KyprsQL4b5oGUuB
 RJeE4X/EhKn5B//FNEyA+9DVZA1fKRY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MiBTYWx0ZWRfX0hSn/7XUU7n1
 iKdyHlPo5VehjFs6VlX8ZfpSLDeKLqqByeFxiLlqWyejvPVbLJqzTIbycXjvDWfxJqbfv24fN2W
 FaGxYpEMtNNM1TOtuvYfitAJ8Xl1HTHw//nQpBekOksquzcHq9a0BEa/JreiV/HaMObYXzqCvfT
 UrpcfW1pDr7kWtkg7AtNlY3NVaH+nq7Y13bIm5NS4JsJ3DY09+R3XbmXAPNQ/UDi3y8tv5jG4l5
 1MUtoejoODXiIoAPEOWam529SLh/G9Yb8vdFC2XUqpSnjM3mBoA7/Zf3BA6IxEP5nXIBpROeBKH
 1X3WHpqp5szuUa5n2qWH/LRM+riHy6nAuiUr01vVWoIG28VxW3NGYpbnpFkuTKmGrTgeBNckdHa
 Hc9YjGJQB4D6snp2gSYp2Pf+kvuoyqrghoL3Qgj5vNLbqZGTuODosP2NsQ9HFl2j3HJs8oAdJ+x
 IcDZvM6igjgWhIeOTQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090072

|On 11/30/2026 12:33 PM, Sagar Cheluvegowda wrote:|

>> A stale read-format des2 is a page-aligned DMA address, so it gives HL=0.
>> That leaves the question of what the hardware writes to HL for frames it
>> does not split. Does the databook guarantee that HL is either zero or
>> accurate in that case?
>>
>>>  		*len = le32_to_cpu(p->des2) & XGMAC_RDES2_HL;
>>>  }
> Yes. The databook description of the RDES2 HL field says: "This field
> contains the length of the header of the packet split by the MAC [...]
> If header length is zero, it implies that the MAC did not identify and
> split the header and both Buffer 1 and Buffer 2 are used for storing
> the packet". So HL is only non-zero for a packet the MAC actually split,
> and then it is the length of the header written to buffer 1.
> For the two examples:
> - Non-IP packets are not split with the L3/L4 split mode used today
>   (table "Header Payload Split Support Depending on the Packet Type":
>   "The DMA does not split the header and payload").
> - For headers larger than the buffer, the SPH bit description in
>   DMA_CH(#i)_Control says: "If the header length exceeds the receive
>   buffer size, the DMA does not split the header and payload".
> In both cases HL is 0 and buffer 1 is counted as dma_buf_sz, as before.
> Commit 96147375d49f added the L34T check because on a single-descriptor
> non-IP frame RDES2[1:0] holds the AVTDP/AVTCP bits and not HL[1:0]. This
> patch keeps that check for FD=1/LD=1. For FD=1/LD=0, the "Header Length
> Availability in RDES2" table says HL is in RDES2[9:0], and L34T is not
> valid on that descriptor, so it can't be used as the condition there.
>
>> [Severity: High]
>>
>> This is a pre-existing issue, but is this des2 read ordered against the
>> OWN check in stmmac_rx()?
>>
> This is pre-existing and independent of this patch, which does not
> change the descriptor read ordering.
>

Hi,

I replied to the AI review above on Nov 30. The first point is
answered from the databook, and the second one is pre-existing and
independent of this fix. Is anything else needed from my side for
this to be applied to net?

Thanks,
Sagar

