Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576780;
	b=S7AkENXe5vPGhGHx3BRNotMJwwXpbIfkx6P6VC4ALqOo6WhnVHDrPj44HhmNe+ltd+f0
	 ToU4gwar+362y6cBO4eWnwgGWaeu3CFkpmhT8zT1bImWLmVXzoThTu/GnmOptgcsYtRxP
	 IfLaTHv40KCcztV4Zd5RbKecC5EjiXHKiLHhB2x5zQgJnJRRL+xTaaYgWBIslhZim+Jms
	 LOZ+3wVjcFZeioSo7C7nsbjPv1dCHABl1b+RE3HmdPetEPY6SPBhWfojQ1JmfCsSbcjq5
	 W2L8Ih+1cLSXuoPuBwrQ5jKzl7vVOBtt5J5UMCleOPgRWjaln2sR2d5vKzxoJvVfBkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576780;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mueNhu3cZ8ay9tIAuWZznKqOfWjRM+N8h9x1ICippLI=;
	b=FpIplOYXN4gykNv+dZRVNIEFRhb1EPrsEgwFZKoxneOhPRsZWcWNSzrjxS+mALHc8lYr
	 eEIxZvEndQyxsbG7zehR6HtUtBGgNE7jA5Qjw6jzLltxKySvESd2m7AOKxBCVrb10f6PO
	 p7RJ2Tp/oa/qkHnPUyw/v79ylnQrxylYK3PPgLPTc1tjB9dECmCIEEadnVED8VBVRBVYd
	 dxh+vcs6SRJhlE2x6amJln/VHDxL86XpE1m3xeiLI1i+2ZM0gp6rseJdriKCd8z7eVen1
	 Y9Z1iv/dtWyIl8NmA8htEFv3g14VXYhyQNBbsjQmYjqnh7fk7AQxiAo3a/pC9ieRibg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvQdy0TQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UVoarq6H;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2661606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2661606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvQdy0TQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UVoarq6H
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6KjMo1693206
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:52:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mueNhu3cZ8ay9tIAuWZznKqOfWjRM+N8h9x1ICippLI=; b=HvQdy0TQvoygW479
	d6KBKYqr5b7B156ZySFIsyoKgVTeMBK+29Fjgr1muqbriWgdqvSX1+QhDmjGsrIt
	H0zRUr48Y+O2YJu3Zh3wInXLbvJUGum25fgGW1ZNOrqYEwSIFIJYO8rSIp+K5psn
	i0l3UvAy/jOx+YXWZWDtEONJ4BLJj+ES98Kyc6uWbE59JLIopS4SnB6f+2zMBKkx
	odjyvFXCMc0MWiQ54tW9n078zooEKshA47Cee4LhDT2inpla2D7fIjBqlEIJRq39
	bHSJ47afhMv8Uy9vVZ4w4XI9ONLeqGe83d5kOoA9WEJknkK5zkYWdnGqca1JjjJq
	Q4OWFQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp03rd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:52:57 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so1974375a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576777; x=1798181577; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mueNhu3cZ8ay9tIAuWZznKqOfWjRM+N8h9x1ICippLI=;
        b=UVoarq6Hx6zzKL4nTJmWDrghCcXvn+wv6qLCzZYJhiXRF70Ij2qmYs+uFBH2f0KkNX
         w8QrGMLA67xgjDw+3glxooLcheUNHIV+npmSLzVLDcrCjsQQNyXcYd9mEp15VTJBcZXV
         kdR5pN9DjLB1p9BLHNNqhtGCccU0SsFWBx93UTDZt8RAgiQobj05PrzlZWrDzKwcznoU
         mM8YtrbDKMdu/37FEKpcXry4eOIsmyn6RHlMlkIgZNlV+0sZne23X6/TOQummlUyNw/g
         gBcCVOdoWVUukHVaqUh6YIor7mmOzR6HJRupHB1QO5p+w78t+DzWY2vVlh/IZHV8Zf8f
         XYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576777; x=1798181577;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mueNhu3cZ8ay9tIAuWZznKqOfWjRM+N8h9x1ICippLI=;
        b=I3o57uhgA00yYL1WY2V1QayGTRvwHWrgTp7IXCiwRo+kCv9jLpsxunyxNriUzTHTvn
         wny+zJtuesplUo9qZWC40bWc3poaE86mcHOkoVpqdHKoGZaKyxjCROzv1nnMOeIe0/pP
         Es9NLNiLf3x9vFZxyTYuzvk9hmW8BNjL793b1lNsuEp1DRfTQrSMyqQ7KUm57EHRppKT
         PZlRhO4odn+M7ztsM+slvDkPxX1GAM2iF7QCS68NhyKh1wASzrSh6kqrIWCZtatplVXj
         7A3hDNSREaw/wAmciwltnBjHVsq8maADzt1VyNy5cU1FdR219fJuP4jsD/k+xSEs3Z1G
         pkmA==
X-Forwarded-Encrypted: i=1; AL+hErEYHpArGoXdhqXL2y9Zd7P4D48gKyYAzyRSB45kr/0UnZ0OT0cKQmgA4szLUkDOmAzQclVfyH0TJ9Wk874=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMRgkqIzKdD7jFq+xWZK+L6SHLz8CAyhK9ai0Ommef33VA/zsp
	NQXgKCUUbwBvx6YGq4pFQqxOrb3JuCPIcFjxwxv5HcJiA78ks/1Ni/icB2lOjItz8BHiuIPsDkn
	wpnezw8/pvyO2hTSUi/1nL4F9nzHAxb4r30yueiqe1haB/Tr7KjwPNwJsN1NYpMsAo5A=
X-Gm-Gg: AZFdTZeTgyiAj85hJ5TMD8xH89FW2AVFI/5WnH4siKAnbx3dmfCtaz74w/mjgiJU/2C
	+9LLY1LhiHcADuF84MoIN9LwZNQ5Cn0Fpdtw+O8QJPDoilR9v93Hm1k50PHbjl+aoiC/nUK9qmw
	m0NoJ2Lv5KmF3KVwbGzCkWHFrq6avenryAz+6UpJ2ww0829uYNYEmDWjsSXE5Wk7+gC1BIbb9YG
	meGuQB5JRvdv7nzaLM/cUL5NQsPm85nh84yU+riMINsekPlHDN8bzf15YezS0+2KBf7PnYJ9zqD
	DS3vPzRRw1xOIyQ7PxjU6Ehj8QU1lAB/lujewy99Ryrre9MsJh1XGTj/eCTwzvEPDZxKHMZwShs
	eix8HiPgGW7BCWjTFGNrXgSb4/6VaMM6gbaS11phOPzsBzTgfjeRu8IAKPemhZliM4piag88xkC
	jcWBPVTSETO01j9Q==
X-Received: by 2002:a05:6a21:32a1:b0:3fa:e66a:fc46 with SMTP id adf61e73a8af0-429e9082082mr4572916637.17.1797576777029;
        Thu, 17 Dec 2026 22:52:57 -0800 (PST)
X-Received: by 2002:a05:6a21:32a1:b0:3fa:e66a:fc46 with SMTP id adf61e73a8af0-429e9082082mr4572890637.17.1797576776524;
        Thu, 17 Dec 2026 22:52:56 -0800 (PST)
Received: from [192.168.0.7] ([183.83.143.116])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm8146495a12.1.2026.12.17.22.52.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 22:52:56 -0800 (PST)
Message-ID: <dcedd3f7-5095-44ff-bad9-b18b3921971c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:22:49 +0530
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
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto
 engine for SDHC
To: Shigeaki Asai <asai.6265@gmail.com>,
        Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Cc: andersson@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
        konrad.dybcio@oss.qualcomm.com, konradybcio@kernel.org,
        krzk+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, neeraj.soni@oss.qualcomm.com,
        robh@kernel.org, sophon@radxa.com
References: <43b6eb8a-e447-471a-b304-f7052980d619@oss.qualcomm.com>
 <20261214121305.3289635-1-asai.6265@gmail.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261214121305.3289635-1-asai.6265@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: rnnAey3eJt2cVVJvqv5u7Clrnsv3iDN3
X-Proofpoint-ORIG-GUID: rnnAey3eJt2cVVJvqv5u7Clrnsv3iDN3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX+Ci3fA7jjfHe
 +hL5A6c9zEmmzZu7mvD1MTSaaQHFxdrAgqybZvJQYqrlPqWH1AHoc9Rl5GjZeY1cPIUzCeITYC+
 DKbj+8c2b8dTGJDi0eMT3ksOjTlMKHFWdgRCoRL+Hz9keDsdZl0cJJGAfMyWj/aGI2cgsFqy6+f
 rmhDEs76WHKDLc62k05vLCGrgz1dyzzDFJMAlR+JwhzjRYa1D42GfSCstDJwM5Xstk/cZLO2LaN
 aHSIzOsUlk6r+t3ZprG19ROitvYIKa21OUlDtVoW606/dWJlf4Ijy7WiivwepF2XRT4GNIXzbkM
 j3o/o1Stqboa9yfkT5vHyICtK37LyeosEy/phoUXwVMTmkYqlD30/jGZrSNIUihvdKqTvGYScXN
 8k0Dm2tSFKbMLhIM99L6dsv8GW3wkoJavhzT7Q6pZW0dSyohwXwcWo5U5qbwi0gf2O5hCwhKJVj
 JNau5dYrI5XwPEhBa+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX0VB31ZOn1ldi
 XH0wxN5zJ9WpgZo6pVBQT6RNxe2b++EakRR4V5z7Qnl5uJ0EaK+0WHCEM8Ilu4n8Xip9W8MV9T3
 mLPMVSFWllu94+AgM/TKlCba8bvwa0U=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24d84a cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=XzOezUabs8c3tTZfMsHh1g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3PXqKgVaiWb1JZKr758A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180027

On 14-12-2026 17:43, Shigeaki Asai wrote:
> On 14-12-2026 15:36, Kuldeep Singh wrote:
>> Seems ice driver initially deferred due to qcom_scm isn't available and
>> later probed successfully and sdhci-msm try to get ice handle but seems
>> unable to get and device reset could be due to noc error in QTEE which
>> might be causing this issue. NOC error details are usually captured in
>> TZ logs.
>>
>> https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/drivers/soc/qcom/ice.c#n569
> 
> qcom_scm was probed at 5.08 seconds. I suspect the ICE probe deferral was
> due to waiting for the GCC and power domains.
> GCC and the RPMh power domains probed at 17.05 s and 16.75 s, just before
> ICE succeeded at 17.38 s.
> Also, sdhci_msm remained at -517 until the reset occurred.
> I don't know how to get the TZ logs, sorry.

+Wenjia too.

I went over serial logs and seems ice probed late but shouldn't be a
reason for the crash on emmc-ice.
We may need TZ logs to check QTEE behavior and infact debug tz build
might be needed too.
For fetching TZ logs on device, I recently posted RFC series[1] which is
not complete but I am going to post v2 very soon(by today or coming
monday) and that can be used to dump the logs.

I don't think I have a setup with spi-nor booting combination and having
sdhc_1 also enabled. Will it be possible to repro the issue so that we
can fix in firmware also if needed?

Also, can you please share TZ.XF version for your TZ bins?
strings tz.mbn | grep TZ.XF

If yours device is non-secure, then we can have engineering tz.mbn also
for more details.

[1]
https://lore.kernel.org/all/20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com/

-- 
Regards
Kuldeep
