Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876152;
	b=OTEdyHbZI6dDCquEHe6EIHTdKXJk0Oexkt8GgBY2Pd6ByVlquu3EFbae0T4LAu/9q6dD
	 YiDgIWS0LswCaD+5PwEPTVrY9Dr+ZzPpRMZDyoyofXvOLRepecMgwx44+zr6taZGJ0vLZ
	 o2xAxXPr3aHzO1/SGAvf+UFdtYYC3KufBbAv7TmffYTSKdvebFDsmYFDXGMDMzRora06g
	 wCx5BCQ2M4JzKBj7mOaB7OEPh34ZAeL25gp0P58guZ8SmkftPNKKsprRCXeXkDiBMlUTJ
	 XdPTYu+3P0QB5Oe7Kvl33ZODq3EwRWwK2BfIx5jjmjQc6EOcqYATOU4T68k7HNYom0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876152;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NKSag86BKBIn5el5MMYzDVhRhQ8kYzfWqWUtN3GI2G0=;
	b=ii00xmckM287tBVbx55SX+dfcJytcMvTLaMlaIHsi11VfdwtQCHa0XTdsTVNs3HVgdvl
	 +FBq/IzLc95HIt73l+zlkHjTTMBA5IIuQqcymeIuGSfJILPqsYcScvN2EtaweWE1dlSY6
	 h0FE7MxubbGix+svoMfu1ivtH56bWcegh9ChSQ5tnGWbcUZO75TcJB8TBDEXsf6uiAGSS
	 s3NICfvrMAF0BxRZBmDfWJJEGizI5kl5y6q4o5PHUP1PTOWQ9xpBa2xQtHxcu8+LCyeFY
	 kmFmMP1e0Vy9n4k+F0ccmpMFeUulOtRT58O8+F3IgZYkscsjMSqFWAq/tTJNvs7c6Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLIMqnTd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVt1du4O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2710606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2710606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLIMqnTd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVt1du4O
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LtWfJ237085
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:15:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NKSag86BKBIn5el5MMYzDVhRhQ8kYzfWqWUtN3GI2G0=; b=YLIMqnTdQL6P6Xhg
	Ik4qmXAh/+1O68EleSpwhLFl3jkQ5T7ExXK5uQxuVcREFbA1e2HgHFJhtcQ1A28/
	BDXDdMFGp/x6Y20NPn0d3iDsVlnqgVvufb27SOE8b+1HFUquMJ0Fb/sDN+tPpaIB
	JFy57YHa7X7+xp0X2YYj5yYNoMdAy2FZTkVQxfdckK5h2LZvX39Zujgm9JFzuxcQ
	bLA/XP3bq5x/mAH+giR2lQMxWB/8oHV89qKmvPpYKAtdcDJdhVFFX60MbcGgiiHU
	0ZIqAp/HPKFCLFiyRlQ8bCTDXw6ii2gEgmE6BWgCQCd6swx94qCfC56EpzdMx+on
	uWvxiA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqjxxv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:15:51 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e052d513b9so210759b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 20:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796876150; x=1797480950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NKSag86BKBIn5el5MMYzDVhRhQ8kYzfWqWUtN3GI2G0=;
        b=HVt1du4OvfjzVt2etkY+N6NGx7R+7AXNadUmgi2oVxavBoSYFk4CxlQ87esVRP9eNP
         a03CAwfBu5mVOtx+DlwdACJqaV0XnE4ngxACxYBH4kGSdQWTlFDpcGUiROxc6h2wiJy4
         L+KOljiiax0VkfJQDzGeY9bPT+BYaIFZ8730b9fuyIch79rjK9Z84uMzeDEb23R9TLJa
         yES6xjxjmS8I7WV5QNbsNz8Q12Rg86PSNpSkStzAcV6hsjXROx2u0HpKO7sThuFKT+g7
         6ApKFVRJ1eZJt1X9ccIyPg7wkpRSSSGW41BG/3blEHduWfO756/VLS2siDeKwhOL8O5G
         V5ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876150; x=1797480950;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NKSag86BKBIn5el5MMYzDVhRhQ8kYzfWqWUtN3GI2G0=;
        b=vdKFQkgL+xj0R+olgwPScpmqSsHzKRPEQqjf73pGKD9tmT/8VyBM/CzkY/Yb3fDUvs
         WtO8I39ogtqe+t4PD4A4agtdaLIhxVULpQnnDY1JqZNe+x37GZWhBagyaTBuzqp8hRks
         OhJZHMZFFMZCqiHt4CEttGBEB7gqyGFCjBk2Dln9FUbkGogaGm47kCQzuT8TCBljogeM
         wh7tY0/eUtFRIwx76Z7WQsxT5JdLE9z5PK0BY2E+ohkggrnei0XFefQaxhrDZ2DBK1+K
         M1EH0BJ3e32JBuxdwUgIwbOagU6Vl4t93iMN/3jYSTtnmFgyzo4NK4e6xhms30Jj4y6H
         rUUg==
X-Forwarded-Encrypted: i=1; AL+hErEvFRIXkYFMfgDMgN7le6iKv5IXP5fkpBWsAVvaZ+HtFqtLVgbCzloXCq7/uSyE392dqIxmNKTtWh6ypc8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGlFcU6oZvN64DKtlkh7oZXFm4njGX+HJ1DetxLyQ6meR8b+cF
	h8drdYb6fH9db3yUp9tvWZU6M5hEWzlfOMGNbzOzImyAhBoAxqyzl8wO4URmbUqkbMNGWEyvWDw
	Nj0RWy2tGZfITruYNslcr8WNlLgyGOHL258NAtfJst4zcGMZ88gFve5kwikFxq5VI9sE=
X-Gm-Gg: AZFdTZdtBiTWK3NxLmKJiWON4amLM7N4xtL2EYbg8tKNTVyWrSsf/xRQVICr7GQbF7H
	pvk84xp0bCQkHuSiHFLvmMp1x25fq9igGQ0TOb/cY5WSsZwaDmvs1jP7ArUQVBqcvOw/oV/zJwG
	y+7beAaArWoB5iMkkrnkk8WqAU5tIbGRddjEKDC3FHLGNoZ44zhjoOLXWPsBKfOaPFZ2px0UMsQ
	WSjlwFcWxHSrwtgFeQt5qDgpxcMlNKZPgumhX/zwaGBnHz93uczOHWuJJxE0jPEiva+cCu8+Hw4
	tMHDFW7D9DkEpO/nbkB4MZSNBqQGDGcsfSfTBQZtuqROeuRjhRKG8ONpCfiILjkKzQ4o3pdGIv/
	QogBxcrbwDK5GyT/vQZIqz7y/dTdaYhqjvSqpiTwwHCpbAkXRGuvyo/mR3pp5y1c07FALvXnt2e
	vlEGC7DNsF9QHReTvGNQZ7ijf6CeBRwLV7K+tdHkmMGRNGYPZ3+BSARE4Pkn4=
X-Received: by 2002:a17:90a:d10:b0:3b5:c67f:1aaf with SMTP id 98e67ed59e1d1-3b877307c5amr2739340a91.13.1796876150415;
        Wed, 09 Dec 2026 20:15:50 -0800 (PST)
X-Received: by 2002:a17:90a:d10:b0:3b5:c67f:1aaf with SMTP id 98e67ed59e1d1-3b877307c5amr2739322a91.13.1796876149946;
        Wed, 09 Dec 2026 20:15:49 -0800 (PST)
Received: from [10.149.35.245] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0543f16sm1288014a91.9.2026.12.09.20.15.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 20:15:49 -0800 (PST)
Message-ID: <49ec4719-4f6a-46b2-b773-76a6cfa5a5a4@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 09:45:44 +0530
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
Subject: Re: [PATCH] perf/arm_brbe: fix shift-out-of-bounds in
 brbinf_get_cycles()
To: Leo Yan <leo.yan@arm.com>
Cc: will@kernel.org, mark.rutland@arm.com, anshuman.khandual@arm.com,
        robh@kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
        ganapatrao.kulkarni@oss.qualcomm.com, trilok.soni@oss.qualcomm.com,
        ashok.raj@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
 <20261209100326.GA8500@e132581.arm.com>
Content-Language: en-US
From: Sawan H N <sawan.n@oss.qualcomm.com>
In-Reply-To: <20261209100326.GA8500@e132581.arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a2777 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=7CQSdrXTAAAA:8 a=Q8kNWXnoHPTqEvdzy20A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: m57VbAZBK94vcCQW8gLbJqyyNDZ94f3a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNiBTYWx0ZWRfX2dqqHjuuoVY9
 mrCmUhijgK3NTwwaZQk90x7aurxrBJ9tmm1U1R6X2qcgM2MeHpWFUKtzcvy+nKOsb2O1be85WCN
 vD/GiqlrcqhNcUj6j1spwjsf0bT8eCg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNiBTYWx0ZWRfX+/4F8SI8Cs5E
 Y65yGD2Qh7B9kJmOkROWAVl0XAMTC+eybMBcQqpEJuixYCA0flhw3a45lP+LkvjN6ki7F5SIu8M
 LK9yPlA/CKZHGGXCByFqAXAZwgn8dAoQL1X1dZ79AncIzJU5zqxvd8Tyoinaj/bKmR1oIo7u/0t
 CeLHpAsK86gnAtrJ8ITxxg4Ns+wpl3g25+3y4KrJeIG308SfVqC6az5SCRZ3nouEntcjg6JnzR6
 Og2A1Ix5gtlggNa0Z20cKJtLvUtlUcp8iGNc1FeCoq/0Vb++KixpHVLr06Nm+vGgFLcEdmDVpGJ
 XTCE/joSqrWa5OzGMqDPoROqP0sHKPXXUqbmsZwcogcMjB7bxKrNCj0ukAFW9M0Q+mx2vGBbxiI
 hw3mcbein1piqY1U70u717rk0Dsr2NbpyAfNK3l+DsrsjdbpbYCGtcFx0vQu86WLEjWVtPTdIyW
 Bpl41HXuUtmbj1jqrlA==
X-Proofpoint-ORIG-GUID: m57VbAZBK94vcCQW8gLbJqyyNDZ94f3a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100016


On 09-12-2026 15:33, Leo Yan wrote:
> On Mon, Nov 30, 2026 at 01:32:17AM +0530, Sawan H N wrote:
>
>> @@ -187,9 +187,13 @@ static u16 brbinf_get_cycles(u64 brbinf)
>>   	if (!exp)
>>   		return mant;
>>   
>> +	/* (mant | 0x100) << (exp - 1) exceeds U16_MAX from exp == 9 */
>> +	if (exp >= 9)
>> +		return U16_MAX;
>> +
> I'd use exp > 8 here because 8 is the largest exponent for which
> the decoded count fits in u16.
>
>      /*
>       * Bit layout: [ 1 : M (8 bits) : (exp - 1) zero bits ].
>       * It takes exp + 8 bits, so exp > 8 exceeds U16_MAX.
>       */
>      if (exp > 8)
>          return U16_MAX;
>
> Otherwise, LGTM:
>
> Reviewed-by: Leo Yan <leo.yan@arm.com>
  It seems more appropriate to use exp > 8 here. I'll make the changes 
accordingly.

Thanks for the review.

Regards,
Sawan H N
