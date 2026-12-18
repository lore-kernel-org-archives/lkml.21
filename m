Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590257;
	b=YgQ1dXFyX6fCG3tjyIWR0eQPK8zGIb/0kkS1KpTB+jTinBgC7UuKwh4DZGeiPvVxaJmE
	 il1g+N1YyUIDirPaZ94gXcXvhqgoE7RxfKOhgA8qd57juptUq3IPd4VndwKpF1qd7fcwt
	 YOW3gMwrwl/Mf51zUUrv+uwAOeWVKySPybTdc6pD+65yMC+nig9WneQ/Zg+16a3ERaeWi
	 jv0PFFVlMc28h10jS36rXwcXIH5+BSeGCpyqLiveNksyBcyakNQXwe44J4ZMUkOglbPLl
	 8LV4ytu/WppGVyyFmz9gF6HZwqVNdeYf4NXXLlapXT6KYPbdwKjA0rcRYjXNj+P9ztQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=soFXvMsqJSfQshWMJ3itZrb7BCzesD+QBUxKlHIY04s=;
	b=W8Dlyl0+UDN9csLQ13l/GgsbvOBU/ZwkKhYxTon6nw6Kij6qSzi7M7Dg8dfo7uWkotMr
	 Jhsks3TZceUGJn2uEXj/pJbn4aOW/GprZsFb9RcgdEV+J9Ba9l3BpNUsuxlXey7M9du1n
	 xrc/EyNyOSVpsZOyIP2PFTXesTRjQrUBAqfKiPwY8xOLFZLs1SK8DfjTWpoBAya1Zxz9P
	 4e0GTm8MSMfOWd86vaY/6EjYSL/tfDCy6E1O69AZ+Vo861GzH45AboySrFX+hWQIiYXHY
	 c4mxik01e53gyKKmof2w2l6+tXHoks+FmMpgE3YGwIKXoEXYcyeU7DhQHAy4x+YLE/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SU2pMz7q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vl0wUvjH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86824606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86824606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SU2pMz7q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vl0wUvjH
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Qewv3767992
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:37:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	soFXvMsqJSfQshWMJ3itZrb7BCzesD+QBUxKlHIY04s=; b=SU2pMz7qEZoMMWEZ
	bOtba31LuEERgSlAfQliq8HnwAcGyRtOYXzo8cGcIxdIxaU0to6k3GBnIJimVxd0
	jBb/JtwC52cflP5/EeXBTOnBXWzMXlSWv1XbNQWSufOHilErLWvDdsGl3omMcCYI
	3/n585vGm1zoeOcm8bSoKracvQzD/GJPJk8KIA0qPUuga7KMKtbp65Ren0+mxyfd
	J+u6qq4iC5d9c98FuadNL2ZyCHLhsy8kLQgG1HvzDTSD8eAi+7oHQRsi/otC6HLA
	5QsqA6hWYRCJdr9V5jr17l9lgdRK4iOequyYrMo0Ov3YbgIjg+7dmYN4tEEW9GBF
	rpKPew==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vau2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:37:36 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94fd8fa45aeso23251285a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590256; x=1798195056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=soFXvMsqJSfQshWMJ3itZrb7BCzesD+QBUxKlHIY04s=;
        b=Vl0wUvjHfINEORCJMiOPpus6G2K61yNnAtaaNSx8ocvYTHMIty6gEr7PcM/RU10LFX
         EQLHHL1/RyGRNQay4g+X4skSWjUaF71fAK1u0O6JUkqTjuZ29sBlsPKBbd6Ra/gD2XfP
         BC3ghb0mcY4NPa6sbO+6+n8L57GFdDTDwIaLSpPrU5vxjvY/yLJgUnR9zcpPgyJ9tDiZ
         lgtCFriT29TTWcnMAtM8mONfN612uXQy9Qai5bl7dYqXcDquoiNAlHZA+vJdOYOTcwHr
         HybP6q+i07xFNSG6o944o9LU4EUZo8sGLw2jKW0++pAuVFk5X46GYKxDKILwk8sTjjdV
         FkCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590256; x=1798195056;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soFXvMsqJSfQshWMJ3itZrb7BCzesD+QBUxKlHIY04s=;
        b=sUOv8CLY7kWzYdRiPVOWQ+Ufb1rXw8JJlb2DBNJ18Dt1HD7meFcVF5GWI8SMNTL+V+
         HktTqoGRDYKgltsXCpcx7QXxqGcOX8csazeV+PEnYYLJ/LW65UehgTFYmbCbZNv9TDfH
         BnhjCxBGkHdIV6DcGe4RajK//yvrI/VCRM5p4dYzItffy+2lAmHgHHZbVIsd+4qOEabZ
         8avLLqxKged2uiZVQNcckOSK2g4FVz3gz5OAUY9XeZOGhRcPdx11cdmCvbQuxjZFOuVY
         64L8Pk2Fkz4/jadTaD1PZ0hbo3WR6uDh5GEKkV02M/+z6wj73kaUFqR3so3c3edyPpIM
         aLSA==
X-Forwarded-Encrypted: i=1; AL+hErFB1dZUjf3bHvKmkurB6UuGhEiD8qQ0oduSPxUyRbXNdgasYACpVOVdTfObYaG1gTfJpD43VuSxq15zXew=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8PCJS87OEX/2PdVgFqRTh3u1jFIhN2YWXUzI1AcpYzFdfxBfK
	NM6AkI61708TxpxgWuNO16HtEybvOSnhHwT3auyCwtwKhH2kT30cPk5U6renjJ5Lc42G2YuCgPe
	qDM4jI62q+ycO1dkvZYBEUMJKfNDU0fimaQ2GKGubO2WToThibYPybg1Ir/cpwXw3m0o=
X-Gm-Gg: AZFdTZctdpA5IUnSDkhVHFhS8mhYDgHF+BwW8S4ca1wFSoISgcN5j/d1IfyUjbO6QZe
	y/4LLPwOYr8ZHRQD1UN8YyqJM94g84RcpU09nasyvpcHKNqbIRDgoGAbYctuMSPS1L66kWzeWpI
	eDlxO0UWf9bAnZesllohrqlQ9Ar3519/6rHzBCi4Q7yNPXVsl1HWyhLTGJD3EVIrCPGM8bknOVc
	CKF/fVZFlXJN+ds2ElikYJtYcEPYNdaYwVjOme5vgzS3FpzmZTFZiGmIPDyp7djIIQi0NyoG+aa
	anajFCE6+AWE8F7LfbSpNloGji4SJCxJAHV8REfMluaXNFHVBj24YudScUjlidM0PYyq8KlqvMC
	tKj2Hen6C9BnAYNN2XIVBuwi6sOu/ka1L6lKyh9d+snrNmdDnHDqOFaV6zw45CRiVQbA8hP+/QO
	o1uVGxKQ==
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr1110668985a.4.1797590255787;
        Fri, 18 Dec 2026 02:37:35 -0800 (PST)
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr1110664285a.4.1797590255259;
        Fri, 18 Dec 2026 02:37:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4305f290sm1553922a12.28.2026.12.18.02.37.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:37:34 -0800 (PST)
Message-ID: <b12e6efb-2e47-4e7a-8449-5042e2f7d462@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:37:31 +0100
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
Subject: Re: [PATCH v2 1/2] pmdomain: core: Add devm_pm_genpd_init()
To: Jesse Casco <jesse.casco@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Abel Vesa <abelvesa@kernel.org>, "Rafael J . Wysocki"
 <rafael@kernel.org>,
        Herman van Hazendonk <github.com@herrie.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217204223.54227-1-jesse.casco@gmail.com>
 <20261217204223.54227-2-jesse.casco@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217204223.54227-2-jesse.casco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: KgDuGx9tNsy-fdEB53cBfkk39uSL7TN-
X-Proofpoint-GUID: KgDuGx9tNsy-fdEB53cBfkk39uSL7TN-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfXz2djWfk98wU0
 YPw0BFP1S26iGvU3vcTLgj2XqBTGM720lJGc2fboqtUC7+s0SOIBHH4FE4fB/HDL5IXAd29GZ9S
 R8/ya7ph9piuOzIRsAqwuX82/zUNnkh5sNdM4w+hAKdxN7cY4saXYDRTCvssfXfQxIT1TdvNljT
 YPZhoHwX72JTVvVKp6xfCMTm6zVojkC46CDY04tH9ZPJZtGUnJ8D0mukYLq3e4AGo69URJkKW8I
 dEk6pXe5fqlBL8YIwyvXOVJHWnhbOunFBiMk5pYGj65QBa9muN10HRBP+aPInuPUAgWncbUYs+x
 sLmx2CP7dKKtDSu7BAAbSXIczWcfOGTz6Ovw0dHa9CDhPRS6NMJZoqvTL9Rf19Ft8oqUkCNDfTR
 QHX68MlYF/9H75cRg25/45BUjLhTtSoPDYUYBffnhoW4olNmxjIIhrCWM9chrJ9pmCIAIPsaY8P
 EzqtcmrjJvDDCiZJ8Bw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX9TPGQJW8c/UH
 an7elEjhFBPtT0JbD/scDNCzny945LlkbRBhabcERxO5mkv4W1LaKg6wd+xd5p543Yv9DukgiB9
 pkbX9/JcC0rHquFxZiw06h2rxgI8S+4=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b250cf0 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=6_NylIQNqh7gXqHMozwA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180042

On 12/17/26 9:42 PM, Jesse Casco wrote:
> Drivers that register several PM domains have to call pm_genpd_remove() on
> each of them when probe fails, and again on unbind. Add a resource-managed
> variant of pm_genpd_init() to take care of both.
> 
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Assisted-by: Claude:claude-opus-5-5

Note: this tag has been deprecated for a while

> Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
