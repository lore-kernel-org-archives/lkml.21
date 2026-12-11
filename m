Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979261;
	b=mOG/uj+VSai0r+1gv147td9iH5s4XhRx7ewgtlp/scgc/AxLR6argIW3N2xMa/EXijhj
	 rCI3UdUZtGoi3NwI0Hj+iKoz2v+DUYW1PeobjRBLJaTYSruAR1pHNkfAEwBkZ+UsXQDN7
	 EEkPpwBNnRFW0X00ntcnewAmxd4ogFMpVCCHMnpdy0RTbCGlxcrk/CQH/UUWcEjgp1Wir
	 FSqYh0gBa/aWeba6y6F1WNAXtps4zSRyuqISCoIzu7iav+lqVgAA4EWpHmFNysSxl6dzY
	 FmHReWfLsyODDmf/Cy3PDETBSt/UHGa/VJve3lxJSNZ7XWbD3yrFX5LFbbTejJIpzCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1Bzk+ChG6gQCKXepcGi/18m4zCXjf2sJBEr6SwkC254=;
	b=fT0bLZqqh9cZZRJeZ3bWnr1RPQS/yi/0EsQ8Pqjla+wbnk3Ze/lfj9/4Gd7frw5/SmV+
	 b+2SJs9mkv7Tt7CCPPhft6WXJxUr2BKHH3UYmvgD3f4Py4TV/vFngZfyt643fnRrqCqXy
	 qMTwexmGyggh/3VcbJHcKUA72LoK5B2nGh7ojXRykGxgLz6LlHdbQpbTSwHblwvt9F71j
	 j6NuqBWBa+NznvhDQYplmsF2PN//6vkfiowk4ABNOOZGnKPKL8xefOIT28JQ3LlaaMFov
	 guAs1t+VKGQV4bnzmJPS8sQN24YJbZncaKaE5AQa4FG2NjufpK6HlBw8fqI3Iidg1/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DgfW4q+H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fS1Ec2/V";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFF2606A690
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFF2606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DgfW4q+H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fS1Ec2/V
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pYXm2019707
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:54:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1Bzk+ChG6gQCKXepcGi/18m4zCXjf2sJBEr6SwkC254=; b=DgfW4q+HW1Zvu4w2
	55J+onpFAqwqvDy46l6o4fI7zRR8Z2ZGDNzBNv2af64M+Ex3lPsuKlmniQwRdoyt
	95L/bCPxSHv6cVbTO4CVHalwIQmi6A6T5nrXMbfNfY8X65Qs+yYhu/QpbMb7UKLW
	lxBasniwFexRVe/6YJZ9lsOTM1pR/HKtwQ4007Vv5S8cC+X7V74L+LR1m8cypDus
	2P3lk2a3WiF+U1B39yFznFe19tlC3kfqhk8OF2UwyZ6DzTUyghFC5ynSlp9QHIru
	qNjsuWXV1UbNVtorzoCl8J4jwWJLjWZwExxGtPNWFmoARCe/YaNlOg2t3814i9bm
	fb2Ugg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1tjar-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:54:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94965dfec53so15590885a.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796979252; x=1797584052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Bzk+ChG6gQCKXepcGi/18m4zCXjf2sJBEr6SwkC254=;
        b=fS1Ec2/VeGTLgIoQY6Q5ycaGl27wcoQGsSrT2+ANqAaI2WkaBtbhEmqlWrOdyUigDO
         G0lf051poX31auBvllPhbYzwvC6x3oEOOv1kHvXtnajZ46bfa2kie6YawqgBkj8ALieE
         /fbrXunzhV9F/8dofQWSpH2Yw7gY4cw1YqOjpOnW5N4xhwu5tHyoC1JGkmfWs0mX0UbL
         rlBmCrBfeLdZNyjgNo90nudG50No9JRqGm2NsS4vK2Ru65rVYZmn9NZsnCkAzjt+QMhA
         +LT4CdDIN6CLIMujHpdIrSvcR7xVT7xbCuQ5N1j29bAEFfWkENfCabQfopKXD7E+0uZJ
         pYpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979252; x=1797584052;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Bzk+ChG6gQCKXepcGi/18m4zCXjf2sJBEr6SwkC254=;
        b=Sk1HXJg66ZsjWiB/fQm+nLKILU+nKU9h32XCCNCCcdB5gHhdjmTyWltY7MnZjta4FJ
         BBASC1mheEkNHmOq3MflhQTeIkcMfbEprFH45ZAS5h7DvcpFpYwtx66CQ2jLZDEq55Ih
         3GCEQ0+A2KgYFQ0MQqXzxGSoykvFd7zRcRBaX2vfgYk7DnSMJXn6nP29NswWquTHK8DE
         zvVs5VEhuvA3T108S6VEsYWyD8PGfeKjjbdsshRfr//lmNilubSTxYDqJw93YT/I9H6z
         MHLR49QZ5pXlwUXct4OtjmnUEaKSmI+NNZJaK+AtdjE4n6cc2DjLJD4/a3oLxohndf00
         KYFA==
X-Gm-Message-State: AB4q+uG4Pp9QwXqfzbAwKRgEZMY/4dUwcS6cPN1Sh7WLxvmISZ3LjLzr
	XwswTop5740/82OjhAbZnkreg8nYSsLqQonaAJ6wEnqiYp996Ch64OOzOjsxGxgpOzrKPyDNWj9
	y6GQQO4urY0jExzNvU14FmcdPsgkl5YDOliZb/m0s9WHnKW+RWMTgt+Ss9kmiXdnJ1lY=
X-Gm-Gg: AZFdTZevNPO3uZWkR5uwgXlL6/aX6bINs1Mvnp1uiCJuWS33R8ZrBl6GfDABmlZiQgO
	TZPyAuS8Z7t7mQb5q4tU5a5e8jexE2PhvWAvqQCE8ps5WHzjrc8rPrOqgYan/b+Hl/Keo3AIuCR
	Fh4+XK3KPs0x99+w9hb0EneAL66nwzirh5pJPzddCeNNZIBd3cMT05Z9EXoM21zT6+ac3Dy9DWv
	ntM8md8ubjQeNohIQWMbdbU8U3ivNh2GNbQRZfQ+lycaQCKULKst9MUefM9LQdY6J3lVlgu1OY8
	WHuxUxBuabIlScaQ55S6tRbx0TMczzNMRQQE2bhM5NXWMbhG0zD/RfV8BIYO4i3Mz/kwuEtsuHn
	kJz9Z7a88NCTfy0nDgfaD9QZLbP6XPvyAHRHSLEUbxXgc3XE636lOizbeEpSJKCUxf7QgULg=
X-Received: by 2002:a05:6214:1943:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-923e4a1bc1amr38893486d6.2.1796979252567;
        Fri, 11 Dec 2026 00:54:12 -0800 (PST)
X-Received: by 2002:a05:6214:1943:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-923e4a1bc1amr38893036d6.2.1796979252024;
        Fri, 11 Dec 2026 00:54:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d097d46csm56936266b.40.2026.12.11.00.54.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:54:11 -0800 (PST)
Message-ID: <79c913e4-286e-417d-ac5e-1f8449af2778@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:54:09 +0100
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
Subject: Re: [RESEND 2/2] remoteproc: qcom: Skip unregistering uninitialised
 SSR subdevice
To: Lee Jones <lee@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Alex Elder <elder@kernel.org>,
        Rishabh Bhatnagar <rishabhb@codeaurora.org>,
        Siddharth Gupta <sidgup@codeaurora.org>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Alex Elder <elder@riscstar.com>
References: <20261210201321.3595380-1-lee@kernel.org>
 <20261210201321.3595380-3-lee@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210201321.3595380-3-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNSBTYWx0ZWRfX4iymzON8gOt1
 H11qawHZEaB73BEWRVmjhuZh8VXNdFBQHy4rcJwlpUTILY9MlQ30nv/U7EUSiMPnGOmWpCAXSJg
 911Ap47WLVhHseXVjVKvUMu5wMFAVtUuvFDGpC7NeKRSWiijQj1XlVvSyew8DUIL/gJnkqzMjTE
 U7WC9E97UDRkq6hP/IG7+GC6MzApl+9Sr/rbzo0L16dzpZq5ZkT/1ULaxCnWwV0bMThUHMEpmzt
 av/IrQM77tBou72RMCbjwP1N9O3lxcMr/h8qnXJe6tZuLFn1O2byg4a8f/m0byqf5eNA374leZH
 4SXXcvRuiPaJIckakXWZdUXoRDkqRuPLG0MMQcCOVSBj8aJ0q1u9aIrKs7wff2yQNvjrQHTOXRM
 gSICMnUn3n+N8lrUIdUYD+YxOoU6yi0CbQw0mEd66OHnbYaa5LMhlPvNvvkRWa8146dmdLpliFg
 +GrgxLNCWwLyjT1BQdA==
X-Proofpoint-GUID: 2DsH_0kyWudvXaIWspAJD_H6rg7SrjN8
X-Proofpoint-ORIG-GUID: 2DsH_0kyWudvXaIWspAJD_H6rg7SrjN8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNSBTYWx0ZWRfX0Ytu+x8rGQGY
 QVZqgTLEgTdnCo8AwkqLxwwm3QGxHq2i+Bnh970Lm1Vwdng68B9cgyXGM9YZjSwwxnaQzW1PCMb
 gjaQg5QH/PC7Fk5aeSpdie/MhZkcZ/w=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bba36 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=ee_2aqc6AAAA:8 a=EUspDBNiAAAA:8
 a=5itxl5X9QrTMCbPYAIgA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=GvGzcOZaWPEFPQC_NcjD:22 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110035

On 12/10/26 9:13 PM, Lee Jones wrote:
> If qcom_ssr_get_subsys() fails in qcom_add_ssr_subdev(), the function
> logs an error and returns early without calling rproc_add_subdev(),
> leaving ssr->info NULL and ssr->subdev.node uninitialised.  When driver
> probe unwinds or the device is later removed, qcom_remove_ssr_subdev()
> unconditionally calls rproc_remove_subdev(), dereferencing a NULL list
> pointer in list_del().
> 
> Guard qcom_remove_ssr_subdev() on ssr->info being non-NULL, matching the
> GLINK and SMD subdevice teardown helpers.
> 
> Fixes: 5abfe5cf0b83 ("remoteproc: qcom: Add per subsystem SSR notification")
> Closes: https://sashiko.dev/#/bug/linux-5594c348-0c41-4482-b001-481878256d30
> Cc: stable@vger.kernel.org
> Reviewed-by: Alex Elder <elder@riscstar.com>
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
