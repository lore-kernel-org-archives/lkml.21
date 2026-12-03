Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306866;
	b=b2LQfM3xstZzKHck5O2pAdruCPF1orYyvQNosj9PWUeS7opau80nO4+ueeV1fBLs9tUX
	 iVqCjDeqaPzLFPyjO+mmN7+qZslhcpgMlJbH2iVQqKet/IJl5zwqkjjuN6iqOvK4ugYJI
	 wD9LwGInfEam8BytWNoKeI5HoeNRSEe5sFVyp4O5K1AznC94cCSCz4d9if15kO7ntXZal
	 x8Wb1RhU+uW/4K9B2kFHW1NcWw9eEDSQ89pwh2EaYcsupQg9vSFDKBHok13BeGQC4Olg5
	 mPn51f/NvEcqifB1W1PvUUYuVODty0ec9Dntwn0JSiNrH9S8YXmSyUUqQztAhtWQ8WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g4XdcG5kslrVK+CEOlcdtdNx5Tf3OioM1XD0TJd2v/Y=;
	b=n1aTn/qSwjM8VkkwQumHIZGK5nyta4EyR1gWdNtMA1AMamHq+VCgYO9FZiyF2MKhM+XE
	 3+RAMYBOQZfilLPSROcdyzWdwvvZjgDCCuTbZ6LPhO+NRdvx+CFl+OdeLHvQdk6gFcTA9
	 5fByvuNZ06yC6RDG1rqvSj6a8Cym5FMTZz52qd4r7p+0xCSDDFmsUGzuzUVdMcK67ltWz
	 XiKR6EdKOoxzpkuCpfehbMQVNzgsIiiM1Hl3jbGElLFgPNFsqM2iLcz6dr5jdeRS4tzw7
	 lAaw0yYf6JyaP6SOFfS6zGIa3LZS7vr0P7L1L+Jc39chr1fTShik3Yd+WDGW1f505EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QYy/0wGL";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TvuvRNI2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCCA606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCCA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QYy/0wGL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TvuvRNI2
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmAp33646754
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:07:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g4XdcG5kslrVK+CEOlcdtdNx5Tf3OioM1XD0TJd2v/Y=; b=QYy/0wGLhDBfVmQQ
	7KuMWVTv4PvVFBH6RW4SdTT9vcQQq7t/359ev5dHVq0AvX4Q6A6/7leLjwaC8b2P
	REaRoXvZh6hKw+qH4XwvwNOYivBHIxkab3nAnHJN2cikpq+W54vGYSWVO3lteK1b
	wiT4fZX1SSnO3v5tXAZqckFVPZHfwpbVR8ospupvHXgFrvbYcRSeHFA4Qu8yyaf3
	8GnsbFEae39D0aac6liLreatteXwCFiRQ9Y2uPjH5cD7BBuWPmhWTH4Zyvl1/fTW
	wFnLqetuTsyvwxcNEAZtC/oPXF3/dKcSmjeKd5uOEH6niHULGPIVxIuCB7/hn3Vj
	9dy9Zg==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq0fwa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:07:44 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5437a1d6688so1821888b6e.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306864; x=1796911664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g4XdcG5kslrVK+CEOlcdtdNx5Tf3OioM1XD0TJd2v/Y=;
        b=TvuvRNI2vW0LdikhZnn/rXxfQ8v3sTGvuiVWK4PV39oJb54i6HnqhgMf/mN7gOwYVE
         yQ7cGmL34z5iDWYddTROP2qdOesv2tAbFlNuIL1o9QQp3p1DNSXo13rHPa94wfiawWT3
         ZJDqnXobs24+8jCy8/+uZi0vkPlEn13mqrg8Z/3l/dxffYhgm35LOnMc98Pm/7rO1N6G
         u2aB8lsjiRi/W/+xqiadDFgLa0011pv12Bhpz6AkbdV67Ux7UZwik7XEY0ME96FWoVE8
         +nkfud0zQnBcidLdQLmAcNbZnb4Cc6bQxo5Bg2BPE905WaFqYVJz23UPi4GPGTELOEDy
         ziQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306864; x=1796911664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g4XdcG5kslrVK+CEOlcdtdNx5Tf3OioM1XD0TJd2v/Y=;
        b=JODkz4NZnMobH4EM34/KtbAcPVN//cHTjsREmUtRuvq5gvpzx9E9znKlKWgN+2l69N
         zxTuhpzrQYGAGNAKqymUhImJiB5dO9kMzf3fsAuaq4z6QS3bNuBBibxEnF5LVDxSThJG
         W/8Zo4vcDGrwFlNGht2ra0vHPO45SL8/q1KCeHa7MTpiTVzRk0ANqDWetdD3d9OOQP3T
         MlUqxH0b0I8SIroJmM8vg/+D08wPSDgGkJ0JiVVn//vikf38ruvNSw5RpgPQQCf+AQne
         ny2Q087rObY0Whr8Y4PJw0qFnFQkXtaBxfS/+mZyRw+J0PjgsEEeaiJ1aXcsPRFgnTmh
         Ciqg==
X-Forwarded-Encrypted: i=1; AL+hErEdrbPH0+W54ssMxQCmPSwSinMCgtsuKw6SDThbUH8xpyYP6YqXLbThq+0F4FWKkOB7dFsZuZH4tDWc9ZU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VclaGhxLsTB9jZIONgPiu0tWxe2ThSwwWeBTVvbgAknsT8vxQ
	ATTJF2rnIw4m9ippftsWUgV38Kz7TsJ9OSWZqe7cwG5Gr1PXfm/miFQIBMklZyzMZUZh//YIvz0
	HzUOBkyDBWy5M8F4A1wPPP6Adb0BzkWPcz085VQWnBP/6A6QOVIQG+TulFxFi/5odGPg=
X-Gm-Gg: AZFdTZeG1wSrPkIxuB+U7kmsX2/Y68Vq6FRwbAaELB3wJ9jT+jJ1F8LsrLZycqr8So5
	yHHASjhO+OZ/PTjswT13lCtstnBaMFIVs96kiCollUEZZQ8g2Pqv+Y5IAvkMOauqURuKVF4b4fy
	2DZS54fBJriTTnIoALRTIzuRaDPO0TSmiBfC/5e16ghbtBZwJxwKIKLO1VjdUNbt8o03rMADwJ/
	WI70LqKfaCC90487gXbVlpiWj7LLTDxSvbFfLcu0okp8bPyYTLYMwhJ34mjfz54i2IFNuTeSLPB
	P1WNPTcVn0BPHDsTNnmUe5TkEUbNZFMQYfRlSv1YCQRh3Zey2nMXhEZdbDTDu/ByyrsjNoAm+2G
	C61ULQWxlb+IlfVW/WUYrH08zzO0G06M6cpiBa/OTpvxgixajMLLLi5nlVP4TD03KBNXIBA==
X-Received: by 2002:a05:6808:124a:b0:574:6f37:6720 with SMTP id 5614622812f47-57f0d13ea57mr2257626b6e.2.1796306863902;
        Thu, 03 Dec 2026 06:07:43 -0800 (PST)
X-Received: by 2002:a05:6808:124a:b0:574:6f37:6720 with SMTP id 5614622812f47-57f0d13ea57mr2257560b6e.2.1796306863395;
        Thu, 03 Dec 2026 06:07:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0776edsm10994312e87.73.2026.12.03.06.07.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:07:42 -0800 (PST)
Message-ID: <a126e3f7-c9b6-4162-818b-57d065cf18c5@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:07:40 +0100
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
Subject: Re: [PATCH v9 03/11] arm64: dts: qcom: ipq5210: Introduce RDP504 NAND
 variant DT file
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-3-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-3-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX1vYe02ZJzRrg
 CJrWw6bcrDdss8Zg65PSjYnuZlWt1dn+aDmeMCqfpsnaafKCMRf7Y/Rx9Z9SCRuDE6r2m371QNh
 lMOKWdMi2SSlMkmHFnGsNai0njm+wwI=
X-Proofpoint-ORIG-GUID: cPA2ru-uBPY2xP_9in8UdmgvPOUEOmv1
X-Proofpoint-GUID: cPA2ru-uBPY2xP_9in8UdmgvPOUEOmv1
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b1177b0 cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=W3Df5E5sNX8DKAjKbO4A:9 a=QEXdDO2ut3YA:10
 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfXxefty/Q4ZnEN
 CBshIt+H2bl0f3VhvU/5kD/UqrbXZI98SZP1Rx6ObcNOYO+dq2SISR+imjWnEfdsgdS6msGSYp3
 id6Bcsyi6OUcixN7TdhZ+RCUCNNLD456jnvyHLjZWROloDtn2J00e2FYaalJEMo1QzevUbiuYj/
 J6Mp6GvudsJNN8eel/T8kgV/fNgeQVrjuw0G9hRrIO1ZJgLXfJ+2zQPg1QmBvWB443SnPQQvEEx
 8QHReZDEUXjnEz6oeDahx0fy9kp+uLMK7zOLcRMypkLXp0BSsw6k1ZjpPFRK3dDlWjwEiMXTsvB
 jx+w4Qi7gRcMpzqysv21dCCtEErkIVt8nvibUe7gAylte0KI25MxkbrToCJhlRyOa26ad3zb2cq
 TTGTkibV60JcjwbHUu+R7PnPVIMCBiubYWodS7g3ZjErEOO+bCS79tOOdpwpRtbpfm6ebbEVzrQ
 YFFx3A+cOOGSi6pH3/w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030056

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Add a DT file for the RDP504 NAND variant and include it in the Makefile.
> Enable QPIC NAND for the variant, and enable quad mode for it.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
