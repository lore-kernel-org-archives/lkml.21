Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810897;
	b=aulKoCk+e9lxBVv2V6oLIxmH47vLQXHmXOZQ4P4d6GT3QmrwRmmGFFGtP7Wg4gKosdQq
	 IKSeYavF6WkPJmUMRutJGtonS+1lyAHATqHimgsty1dzXI1+jcyf7PZePMbxd2egQyBSJ
	 2RaQGmSxN3epGgmXx7AeVS7EU+f4c9ZI41NX9Mo9Mww3RXBubczTVR85i9wVStEQ3VE5J
	 tzbM7Jz/du7KnxgtBc7gUFJZ82oSQ0HiLK0UmZensQmXFiMCnnXv6oAwYXB1NwD19amRd
	 N6zQjJvAF61lh3q0nlSjaDW2cNaS2df+6uey6q8BhKkoNFLnyafZ/mYircXBVy67hRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f+ULOdSvNTFtA7wtAWaIrFDEXJenX4bJlZD4mYjIwkc=;
	b=mTOYqEOrUrzPzeWJyda/GjVbeNRA6/da0NJQHptxnyhi0SpZVXf8fiZXnB4G7zihyISV
	 Ed0PJtlx8atEZj20op8V2fvPniEG58zcHn1/pL5AiNDDxfV30eTZ/Gzv/h9a/D+VoU1K2
	 XXM5qz9Ld5cURPTHA6GQdIhYm2jzGIekB9njrBglnzv0q2z1ZNEtB9KqxU/QORnPjOFCR
	 s5snmf1LWeRwooJ9jDT4NvQaQ5OF4nLVSYq6mzUsUVKcZMGesC5dg5pjgwcOUfYCTusnt
	 utl+Ht0yWejVMF3vC6DIQpb4OHPazV5fR/GRsTWZXMxtcBY38n9STKSpQvXTr5Vo2VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GwJNICF0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZD7WTJ46;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC298606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC298606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GwJNICF0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZD7WTJ46
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aGRR1467387
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 10:08:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f+ULOdSvNTFtA7wtAWaIrFDEXJenX4bJlZD4mYjIwkc=; b=GwJNICF0KPdAgthw
	fGZBirpClfhh7R7f3fykczxCs8Zntd96u21sK2AigikKy27RIX2hqRkKXEuhB79Y
	+HCcKUf3rWhh9vp0aLyOoznGUls0jeVp6xP7ncl7CfGpPMgD4UvW7nHnGx0MS9xc
	tXwX+NUubJZlDJQIZQM/QcvVtDQS5lVxG8VtQRYTXPT8DCHj1ygN5GrQey+49Fv3
	a7FU06dfIuxX4xq///mdYH0LWsMrH7itb+epr4FDLSQeO+noOrcO5tulmwKmhxkc
	2wl8Btiez/ALhI73GXg3zpVLGhTuxr9397Do283EnL6Ouag6SrzRq/gWosPCNheL
	JeLWew==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jereravvr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:08:15 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so1451811cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:08:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810895; x=1797415695; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+ULOdSvNTFtA7wtAWaIrFDEXJenX4bJlZD4mYjIwkc=;
        b=ZD7WTJ465s4WIZOHOzaa+pS7mhEDHE7s8fGQLzrGfNBJ7ee1TFpJXxhMClBmrXbm9e
         xr66f2IAWVA3JF09VoCsqk/HYXplrepFR4yRMsnS1evnW78brV5yNGpUYERj8yWuS2cr
         VV+uV0KqKI8f3SeDwT5ekub4x/DLiN4aNdlZB/T6G4nMNxZgO6vlG71JpCiJBF916d/x
         vnac6iUVH9k2/j4ibeetyvYPC9yYfzAvGdhBGU1mJfT5Dqzh9GxaAC87in+sls6v34C6
         ZybvYlj8mPPKReji7Mb6l/LakOtWwkG8K0wN49U6zPeSc+9VGqRS41zkKKP5ayUu+SrK
         1W8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810895; x=1797415695;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f+ULOdSvNTFtA7wtAWaIrFDEXJenX4bJlZD4mYjIwkc=;
        b=VMO/YcLbrDBYnyGKipIhmpyHjR0OxciJCMrcF0TL8ndhv0O8SHcw6vxptnNu2Hmd/H
         OI2DfksgPf+YgfbuYkAOZDvcBTV5piT9LhuZBKS+EJZg1JtjS3Mk+DZelagzZ0pamYQh
         bCd9xFRGxEYHOTatWoo7q4CLGZ9Hxau12Tt92cPOfzmt9QFvtYcaUlci7kSaRJuqzM+S
         Q0XU53fC841SjM5z6i+jG4awO3fwdEH40idorKaObmXj1Pb716UIHM0T3tNs2FXAcbX6
         xUWQtQJ168sXzYcRXae/A2CCYsWXNFGSJt5JZ+UcgvcN9vhab1v4vMEK23fvvi8zWUz3
         7l2A==
X-Forwarded-Encrypted: i=1; AL+hErHVIrsTtZg1ZLu2hpGyrMUopS25Pk3Iv83uHgymXgGpG3Twla+5gW0DnjdYhEV4BcfK8F7Xxve40jAxE8U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ynb838D69H6kUaJ2DJ5sunwEkesU3P+GAD6X0ZkhsREpPgh8J
	XyErpHsw9c9g1fFMntZ5RZOljLR2XD+B3kCDuZ9fkHOgU4K9vTVaX3ShIlO4UblrUvblV67APQk
	eVbLwG4Vbr3M4n6ZTtbnVAjumMUE3H+E3k9gpVMRr3v40D4e05Ipw5SdiO2bSGQIsSxc=
X-Gm-Gg: AZFdTZdiiR0FYvno9RGi2vFJjE5oNNrjbMdMSax/yOY2/3UPBtkMyzPYQe0AsG1cQxX
	IIfe2uEPFOjEwzhvOzdqHTVn8IVrJ7JOM/eVmheN0K1pY6jZkpebb4Q12+rapa+Y9T/BsKo03px
	X28Nm5FgW8HXQe+SNNhf9Nkmn7MGWsN77SAMT7iXHjTiJA6evdoqZPka862eC7jNE+QjL+J5eFV
	vRPzzkfaEtw4lBS5C2eP87pyuqLTsp8sEd9SxtsgbiAwouPppGdKO7/ixBuf8V8ltpql9AcYWu1
	3y/S/9h/JHnjX8rE7pqNaAyboaOXa2fLjP1aCbbpetENm8Va/EcZFuv9BEn4poRHzJJz8sqq7/F
	F04pxJ6F6uB8mPlkHFqZiwy9I2ltWSGibtJjddQPYsbaScVKdS534pmN04AMCv/IcTPZw8Q==
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr9107701cf.3.1796810895069;
        Wed, 09 Dec 2026 02:08:15 -0800 (PST)
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr9107381cf.3.1796810894588;
        Wed, 09 Dec 2026 02:08:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9863bsm64329666b.82.2026.12.09.02.08.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:08:13 -0800 (PST)
Message-ID: <b385fb1a-b94f-40ce-99c2-9d2607014555@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:08:11 +0100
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
Subject: Re: [PATCH v3 1/2] usb: misc: qcom_eud: clear the enabled state on
 disable
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
        Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-usb@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261124-qcm2290-eud-v3-0-4f31aef8c1c3@oss.qualcomm.com>
 <20261124-qcm2290-eud-v3-1-4f31aef8c1c3@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261124-qcm2290-eud-v3-1-4f31aef8c1c3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfXyzvPkJ3wcSzR
 au1LkA77floT3Fw2K2c+wKKmqAFaG55LHL5FDFX3Mune4ndd7Lkm/1ttPkaJHeCQWsY4GMdYncx
 6KK3LqGcaEAYkBnT1Qqw1sLsR00Vw00tursSAVywFYK0F+kRXG5GCXt/M5HA7V8NMG0YMrX/dZr
 qba96Hh/DWnV+PoNn67fVcLbC3cVlSAovi6/ZcXeZwhCk/srfM8FvZeXEDoZy6wmehoqbkYzCHi
 ljpsgNVjOCPzQjSQC+j43sIZD9soYuLKNP8BtBiPDF/iCv51gZUzgb7P9xa86T1J0BeiIb6v7K4
 F0n8lxT71CqjYrt8/jPO5XG0oUdyIatqcx0/kUNJOibQxNZoZbyikrx8e5KGAQvdTscOkB7fRYf
 JJBuTyFMZ2+Ed/51SYtXsY0tOcvcVOx0Gg2UqM9yElamrBiPeQPuXZg4HLvubnHw3gmFgR3axme
 EV2ft+PeQkPIM3hO6Kw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX9hajxFutnG3g
 0hZWsqKV5z6CBZuym8DCWyhnR+AOxajNBtlRhpw6KaWRa2EN8MEQGP1qVPKDfvLz7mswT0q9qUO
 AVMQLtrhGcQq2zHidjpE4Fi6pCK7LB0=
X-Proofpoint-ORIG-GUID: VgiGzvbEY4E9i8561GABLZnIB12acExN
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b192890 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=-E-to5Ux1U2JvTKcIZgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: VgiGzvbEY4E9i8561GABLZnIB12acExN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090037

On 11/24/26 6:46 PM, Igor Opaniuk wrote:
> enable_store() sets chip->enabled when the EUD is enabled but never
> clears it. After a disable the "enable" attribute keeps reading 1, and
> eud_remove() disables the EUD once more.
> 
> Clear it when disable_eud() succeeds.
> 
> Fixes: 9a1bf58ccd44 ("usb: misc: eud: Add driver support for Embedded USB Debugger(EUD)")
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
