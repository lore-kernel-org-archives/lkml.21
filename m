Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001688;
	b=ybNHrZUsunDs6a37rtfgXT820NJFCZlgSH+lYTvdp6mVljkBCR2fpY5MfsAx5BfE6/SD
	 DO9QZkuURW7Dk52drY8U3XhPzkrkpMFKGD0VA4RwQZH+ChHyd8oeYRrCTbwKo7lvaZz/s
	 sq7Hyx6SgMy4FlFMnRKTx/5pHmO98Frs99kVm6CCt1IWfqCi4gEJ2SxFVJY3LWM+LrM7A
	 1/WcQuNHQcuVI5w9OvD3GzgWhyytFb6l0zmb0x7R9/M9ybrDulRg5U3Zi9CvkPRmSvhqV
	 EDDToIDdXi965053bmKdX0mRR6Cg8hapJrP/6crqRfdQ6p3r42a6hDGDIDvmPQUhDsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001688;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=44czQzisf/eeZeKzmILmkIQcDWd7LOPYVL9phen+qqg=;
	b=hT0Tyx1NuXY4pUtb3U4qBegH4L83bvDmm+mB4bZrGWnhc2e/zJJaW2RFBWLA4/bkiUMi
	 G3rsPrqvMrQyTwv51BQ2Mv4rg5nEcqbjYs60Dc0KiFjN9o1sNo8kw7C235P9Hhi5lv6n/
	 R3dSJT/LRtaqke4ihMydgpbbSuDzwnRQjZFQUhfbOdij9/f1ox4OMyJEPWJk0MmDLY/EC
	 shgct5qYEO8KrL++ebGPYu1D55W+bMDTg1SPxevwHMhmxf+ZGijbkWIARLv8jv1FCHlnq
	 MdsiS4UjENlGlH+FYfQWGIkJBadU4azpI3SUKsNyqg1VL8CKHTI2yFBD85mGo9pr5fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1ZiQ6eb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xm0r2r9i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80C5606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D80C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1ZiQ6eb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xm0r2r9i
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvOUB2304148
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:08:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	44czQzisf/eeZeKzmILmkIQcDWd7LOPYVL9phen+qqg=; b=K1ZiQ6ebRm3kHklO
	yOfIGWSs6GYKiP+VG/vje1Zg3YWntiYmHVGQONIuO3xqmgIIYxSmOmpNFfjziKgP
	FMHXI9HKNxj8ss89/DPeObWrr4Rf0LxOOBV6i5s23Rp7h5irPcxTE3aR2Errzcw7
	P8zS2peN2KCBEr2NkA/2HqUozpz4Oq4DiyhgcCn0imOwg5mF/8QcZJOnmoksgu7+
	/OqhXNMbYmmIMarfbNc2fQfDVWGodiSAre++0DQBjDUP8Vu+GEpNYHeLtGLABJNv
	tJjMbE2BpGz2vmM4Gwd9FmHwC6zoq63k/KUMXnp2Kney+GKOhLV7yGfrN1LTQtic
	vldIGQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhsey-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:08:06 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db0636d859so35087137.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001686; x=1797606486; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=44czQzisf/eeZeKzmILmkIQcDWd7LOPYVL9phen+qqg=;
        b=Xm0r2r9ivjvM0vqPei+REb9P5gostkXJ93zl9qs9ceM6dB5nzGcvSN1yzZeejqUaoD
         uMFO1zF5Gqg0oocSDVqwSqhklBVh7MWqsUIfDlVUWdjP8wvsFfQZFoIckDiFEGFyr9JP
         qP/qd5ocUBX6MPFfTS2ozU1bndg+oQbvoz24luAUwkwr5lPx9OXRM0gpReNnFXt5cuyd
         ja+del2Wvme3DChNTtBoP3HCvWJ+n86nU39ljPeISkXkJiWkwfiFZyf3/g8MnZgr8YGP
         IAhjgSu9tW+IhvT5C7LHWse94ccZ4IIEiih4RIy5NmQgoKIM60Wv8fPIW0pkX0dhj/kM
         eADg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001686; x=1797606486;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=44czQzisf/eeZeKzmILmkIQcDWd7LOPYVL9phen+qqg=;
        b=eajO1Mwtq92MMfuzCS8+tKVb6NTwwiFeUrOiXK9jOgBlgU79aNuzW/cU67F75SrsOa
         y4GkT4Foe9HVnJSmfhdJqacmksTFpO4IFFcGFCOswndHyA1z7PlzpO4yP/P39l9TBYFF
         q4GADapg0QnAmkj16LtjaeD+OO/KhDUtz3F8IlpO1PrzmYmImCix59RrhguCp7SvEn9d
         vBKe53yLmx7QlVOdFkknkW2QfOrVdy30PpXvy1MAaKH5bYd5MOBoK15M/5hFTXxuwrnY
         GgadLRmSUpkM5InM4qjQsPMxAfHz6gI8Wln8CS4RVx+D4/NfX9clFq131E50JUzrrwM2
         nCUg==
X-Forwarded-Encrypted: i=1; AL+hErE3jtg8z3uE+oH+cWJ9GsV35trAg8J1fb/Wr4MELYCj95CCmzKsH6FGc1gprXtsuzIz8kudqzLJMQRtKT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkUGyFW+v4k5qIMKTKoAgbSishOXeuA6yGE9pOQYpgfljHex98
	IVVcvPn+VTFxjUoy+oHna1oA2OKvFRy8I73kTq/1TMtONiuntVk/mFeQBqXWm4XZqDvEUYorpzR
	4/M1vbVZkY5kxshgVZqpm/EBoB3tIAVmpAtK6uYqWeNP6KUinEAIKLETfYvg7tkoy1hg=
X-Gm-Gg: AZFdTZd+abNELA0Sf4DM2GSooB0bZO4h53IIYlnXaFpuFPLloFVmBLdVbZjUQ+zBrYI
	25ALWk6cWNDLL39hEH/e/0Ntdxz2QLU6pNw/RqOJHoRKEFlnOVfkPG6f//yqJpxY3tdPTto7xPG
	qb9pi/o0U+sM/ytqNjaRsh0MCkaQbIg4ouiPzLkoTx+EVjqU3568lslQAl8AjIpDo0eeKXNROtN
	NxT55W81iFuB604fuupU52TvekdtVpDsp3ptdnVjkwFXA2+KPE43zWOu80sA1F/JynHYTJdUqfR
	5+1GkeQPROjvYGqqC1+TpH3Ge+jJwcotgSS0UZ7/1e8AZd+XjR4SouO2/ukga4qtmmjBIcTyFNa
	n6Sjekil4rXk45IE5ertOO+kFhwxLv6E3cYWxfAyOVLa5iQ1CaHs6YCxz2SOssTYkoZqB4Po=
X-Received: by 2002:a05:6102:a15c:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db72d4307fmr1623131137.1.1797001686089;
        Fri, 11 Dec 2026 07:08:06 -0800 (PST)
X-Received: by 2002:a05:6102:a15c:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db72d4307fmr1623051137.1.1797001685356;
        Fri, 11 Dec 2026 07:08:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c25c05712bsm313910a12.12.2026.12.11.07.08.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:08:04 -0800 (PST)
Message-ID: <4c95e031-318b-4a57-ba63-900ef459950f@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:08:02 +0100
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
Subject: Re: [PATCH v2] firmware: qcom: scm: Keep VMIDs >= 32 in
 qcom_scm_assign_mem()
To: =?UTF-8?B?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Kalle Valo <kvalo@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209183521.320587-1-ramonjesusmiranda@gmail.com>
 <20261211145753.4046323-1-ramonjesusmiranda@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211145753.4046323-1-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: WSWDbzJHr4GFdV8JrRYspiycAEaNwKZi
X-Proofpoint-ORIG-GUID: WSWDbzJHr4GFdV8JrRYspiycAEaNwKZi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfXxJ7TfehnH1/L
 rVogHzPRyPfuWpu4IdbuSKKQrrcNz7n7AZWB8vkZco/VpJ5un/q2v8Hj8cfcz/+z2LgWY7sedu8
 U+JOU4P+EYVqn9gvv4RcgcXtiK8W48ClJpxz8fVwCGaN3CiazFq523BeUmXWK0FhVcCknB6vkUf
 mKPhq/fYS8A9UUsNuphWr1mP60Igbk774AwrIguwZiSI2ZnfvQ1cMtzPh3wqonAx0FM38ElNA5a
 4pIwlBEdVJ3MTe53smMI5WRUEAcZXNJfyZJU9R1IjKBEf5J7xIRF87uTgsPdceG/3uQQAVmOPnr
 JLpufOhu9FLJc4Ke5aMJ6aX5xHm6KUmq5+4G+oDO0ZjCH9gAVvGiZ+0RMOAnRqt208KJvTcYtno
 NJGtX7dOILcWZqlbvZMPlIgh6aPJz1ryVtDdFNoFQYJE/3YO7b3NlbbqNKVjvfbGbews1TGH9y5
 6fdWmyVxMga5KhsFtqw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX5p6Wa76jaDJ0
 x6CB5s04Nk/4KfIlaDDP9fhhuc6bwzh0BultLOEubDthpwZ3+2qeEN1KKUjdxGOQSEISbUgR6dh
 mAIYRY4J7WecFENfhXwmqUAZ27j26cw=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c11d6 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=-YlXB6fcnODxFENd4mQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110060

On 12/11/26 3:57 PM, Ramón Jesús Miranda wrote:
> From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> 
> qcom_scm_assign_mem() collects the new owners in an int, so a destination
> VMID of 32 or more is lost from the bitmap returned through *srcvm. The
> next call then passes the wrong source VMs and the memory cannot be
> assigned back.
> 
> Seen on a Surface Pro 11 (X1E80100): assigning a region to VMID 0x39
> returned *srcvm == 0.
> 
> Make next_vm a u64 and use BIT_ULL() for both bitmaps.
> 
> Found and fixed with the help of an AI coding assistant (Claude).
> 
> Fixes: 968a26a07f75 ("firmware: qcom_scm: Use fixed width src vm bitmap")
> Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> ---

Thanks!

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
