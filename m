Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988114;
	b=HlDGfMSbxv9vWk1U5SvAV97euXBKoIVQ/EQKxpBPQGr8aXsDgMIyGYakq8hCSKokO5pK
	 4efoaLdt5L3QXpfk+E1NQj1+LSiNYeDWLJqI1i1Tdto1zxcQ13BqZAcUROQONxP2Ij8IN
	 SgqPi1Zjs2JHpFCL/yQnw1ZwperQ/eck6CX4343uI7J1InTu2pY7XqT1zLjU1J41su48K
	 KNGiPkbsMCBumqsl2n4XEZwto5G3iCMiok7BoSX+O7KRZ5ll/hDDeTNO48oHqw/PJHAru
	 26YN9kKSOaKmLSIzfjuDmUWZJINcXnWFwz9WavG1Dovz4OGaYm2WFVscih9pqLSQb4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988114;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
	b=dlhm9YX2OYGhZQ9kqaY0Og72VQ9gYqhQKU4plFbeAKLi4EG+/GV9JJunmz5egUFYZFnp
	 DUEz5QSnCAd2uPoZpht+LxrXWoe6O6+i5G6MuQcWEsKe5z3IuLWNyXYgfAVFI2YwE2afP
	 LxIpqsMeQRZVm3jRUiU+nDnFm42NXeTegZKwUky+GTaNoXxJ207ba7YEDZhwOIA8jxXxD
	 vyh3XFbg7ey+1/o43Bre0/P6kOCYenfR5nn7mbltuJLekR+T5UwuXai/g/ZWhjZiPjlsz
	 G3BzcaFjeE/qZrww/+nN1kB+94K3xvXm7QDmkHnxWon2ehr0QIQzpRpe/1xabrjHbRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ecLCgC7c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ouwchxum;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40EEF606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40EEF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ecLCgC7c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ouwchxum
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8ppIo904673
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:21:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=; b=ecLCgC7cF58s2qCq
	s1NfWDb2AF2VHa5p63iBX8NWEamSKlGG33MYEupnqNLv736LzUjEDhaag0e3u8nA
	uYqLeCjrOAaohY2lQdjuRFfYp5yykmwZWtbaPKaGhtakk0FrkOWulJBNI5T/PYuj
	1E1sR7fXWmxR6AtjGsMRxXkM7RR/SF+bWIqlGapawDKoDzX4lM34vVjJqkn0bEww
	0bwf0+7UNSV6iif83lEmKRvzHlfSzEwdBKfX8VUB940RmeNhsVonN4iI9X4LyJNt
	IGJ/R6vPp9fAUH39ZQ61sDlN8J0BLKIrjyhnSJyDm/3wHKzbUe76qmx3VH6HX4hF
	+Uklyg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa6u0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:21:52 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5364f562140so9755001cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796988112; x=1797592912; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
        b=Ouwchxum3GQHcxN1UC6NH1d8IKY521B7yygUgwUONskQp/AhGnKopRCFWiiw5VrnlQ
         sIz1KMbCaxGGA+qwdjGIBCyO0iNu6++DrGCYg0nqSWu2fy2tEiARTvvEoLHiaPmCdgBW
         bJm2UpCeVfXY5q/j/5v2jVvhcALuGf2lVyqJc0ioxeVOTh0u9OIGvJMT4zsqC/w8k2Nq
         AezGfBb7WXtdG8Wuh4pTu+ncAKqnCYvdbFxfvYe3R3P58JNa9EdWxOcvI+2J1avy2G8w
         FdVEBGecq76X0eNP6fCX1CsJnTfwqBCdb9olZaWnuNUHfTysn48aQV1dGmVzUpVNU+g0
         Ucvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988112; x=1797592912;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
        b=jOSuZutkX5L/OuShpMCPTZhCqs+c5hhxHbD3Zj8jo5bHec5TPPWrAsPN00reZ3gTvF
         GDszY6VKqK2ZJZgHPPvfKs0A5fDONzb9WFke4PGdVULkviYegZT/eCucngx3gqeJNUj5
         raoL1C/Txx7Zwjt72m8n+cKYHx9RmkJbjcgND8n5PHbdnTaRNN+NHP0oRVdA44wqmBLD
         7n13sDSGf4N4bgb/OBMIKYAoUycDZ8aaylZTUiU+fvQLnIJ1WCzK/R3t+0mQ1CACVNPh
         sRVOsJZQ5oI+Wb++EKtPse6i2Rc0mgXQ9DZKmA77HOfepDgURTanTU06BiUwyRJEIHl7
         u6Uw==
X-Forwarded-Encrypted: i=1; AL+hErFZaAsQIb6m/uCx5g2Szzpy1I/BFGNQGFnfHM24CQjNCOdJu4wjYLQbR4C9SUf6McHDcGc2sTeAHLw72kY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TmTSI0EeDeeDcFKm9MUzNzq5j/GrN3jm2se+RBNewvME8XkvM
	HB3ove9Lx4EwnWU3aG9KxX/0eyjHBquq66npvymOUZXX79Fb7+VrNN5bYUfWgtXORDa68hzHYOm
	XxOoKdwGE9C7LIaCLR13LzjpPV4/ws0tURo2AnfeDkC1/xeMZTX8RNZZPFDlAY1Tt52c=
X-Gm-Gg: AZFdTZciH2uNSW9jFjzxdAhQ2z5IGjJPjtwYhjfFOKeFVj1x9vZFWsG7bsqVBapspWI
	Q9TBiS1wYgq+pMdm4PJSgVoO9po9HT+ZLCChu9kC/dW3JXJV2B7Y0PK+IV3Pk/On266feD/4VY0
	WCuTj+iNg/yR2kkOuhKHMmNn/8JEZCCMZWOLgBRb7XtS4rWe71BOwzISFxCquBergsBybmiVtY5
	W6RWlmC/Nhn8+8L+17kZ3tm5wTiuC0AO35T2qIXgzeQtD5Wb8t/Ah1w2zaRz82sDLbP+nqLBqg7
	Q4KcRBiRAPlZpu9EL5AhzGkr32uh3eul3roxk0tEqFFzcAIljByiz3CFzy77JstwmQYNax7RSZ6
	V8L43iNV5J5TtLmNRoyS2LI1UV9sm5uA110xXCm/vJjio3n64jR2PPv8PLzIEbMyybnHvRWPTRn
	UNMw==
X-Received: by 2002:a05:622a:1389:b0:55e:8625:4870 with SMTP id d75a77b69052e-55e9d4f3132mr16511691cf.5.1796988112237;
        Fri, 11 Dec 2026 03:21:52 -0800 (PST)
X-Received: by 2002:a05:622a:1389:b0:55e:8625:4870 with SMTP id d75a77b69052e-55e9d4f3132mr16511251cf.5.1796988111781;
        Fri, 11 Dec 2026 03:21:51 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm5292129f8f.55.2026.12.11.03.21.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:21:51 -0800 (PST)
Message-ID: <cf80422e-d6cd-41ba-b97e-aadb99accfcb@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:21:50 +0000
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
Subject: Re: [PATCH v5 00/24] ASoC: qcom: AudioReach Active speaker protection
 for WSA88xx
To: William Mantly <william@mantly.vip>
Cc: abelvesa@kernel.org, alsa-devel@alsa-project.org, andersson@kernel.org,
        broonie@kernel.org, conor+dt@kernel.org, corbet@lwn.net,
        devicetree@vger.kernel.org, konradybcio@kernel.org, krzk+dt@kernel.org,
        kuninori.morimoto.gx@renesas.com, lgirdwood@gmail.com,
        linux-arm-msm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org,
        perex@perex.cz, pierre-louis.bossart@linux.dev, rdunlap@infradead.org,
        robh@kernel.org, skhan@linuxfoundation.org, tiwai@suse.com
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261210181618.29458-1-william@mantly.vip>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261210181618.29458-1-william@mantly.vip>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX/sEv8QRsTcmV
 FZoGoyNcZt4l58imHPSSEieq8505b48Z4RwRpeNzeanjJ9H9ERoP/4oJhDnEg0mIQjSii64xa0W
 V2Pb0kQtWtWRq2CoI2Xf1N5BknLKWkU=
X-Proofpoint-GUID: OSmGiq5UjXV2oj5ieG2tJKsEAWHl2jkK
X-Proofpoint-ORIG-GUID: OSmGiq5UjXV2oj5ieG2tJKsEAWHl2jkK
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bdcd0 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=NEAV23lmAAAA:8 a=hoNXsKQCc_rKPoSDKJIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfXz9S2dhvHeymR
 CX/EyJRB5cm7F3wnVX8vcykMUXAo86az8nRWUCv2zdqu8zWOXgt7y5sY5NwxoyySGxFSgfYTHFp
 OhPOhUWay3Mg8BXhjwP7CtLrAbKYPhdMOCHxxsRun6B8aU6gb2nSqpRAu7ae5Pxz8xJZNCF+mbd
 YtPBdmrqqrDz//nRXtt+aAMfDDFek1PE/vKH+tm0aQdgU0U2/SoLGKLAqWUXA6H+LfzMDO7ouXd
 VCHp/DGc7vji9Ce2HHLhAs6c+p7RAGo/+mcGx6yMG0DrS0Qs4GWvSU4THR2EyGAUUnxHTg8cJWQ
 vcmTBS3TqAyK9rgsuZzLU9tGK81euFQic6VKdtinapm/ypw7CEjighT6V5zaVwIH9A6x5CUm2X8
 Aa66KuNfCRK1JSnBSAI+Z35sXH+tTlKFHv2pItIgW/IML4sNp9SXLm3LZ1S+cLXKmxdNnT7u+fZ
 fFX92e/hA0S8NKd0OFA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110045

On 12/10/26 6:16 PM, William Mantly wrote:
> Hi Srinivas,
> 
Thanks William for reaching out.
> A data point from a retail Glymur machine: ASUS Zenbook A16 (UX3607OA),
> 4x WSA8845 (woofer + tweeter per side), x1e80100 machine driver.
> 
> Without SP, the speaker digital volume limit of 81 (-3 dB) in the machine
> driver is the loudness ceiling. Even with a host-side port of the Windows
> Dolby tuning, the output stays well short of Windows. Raising
> platform_max to 87 gets roughly to Windows level, but needs a software
> bass limiter to avoid low-frequency over-excursion. That's exactly what
> SP should handle properly.
> 
Exactly, I will be spinning a new v6 series hopefully today or early
next week I can test full end-to-end on A16 including the full tplg
changes and share it the details.

--srini
> I'm happy to test the series on this machine, including calibration. Is
> the glymur branch of your linux / audioreach-topology / alsa-ucm-conf
> trees the right base, and does a 4-speaker Glymur retail board need
> anything beyond the CRD DT changes?
> 
> Notes and configs: https://github.com/wmantly/asus-zenbook-a16
> 
> Thanks,
> William

