Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480614;
	b=PhfAjOFkzivrHk5G1RilUJ2frtPHTU+79RcYTgp8KJv2lrz/nB5TqCsnfoSYP80ITQh8
	 21wgnNU1v/xqicFehA8xeVwOYmbnK+jCSNZ3kkp5c8HxkhpyTnSywJNU3O13zRJMZQC1m
	 1qxxdk9Jdk9TEx++OEujyGl81+dmDjoVoe57JE167KaPyzZ7efxSi3G52pU6Jiw1bT2Ro
	 1l0RAnRJoetcvJwOPfoC/uwtFD0vkj53+7LCyj7eymh3cM1s3QyrSJcZdwFiKdV2pI1N5
	 BFcUa57xMguReDP14L94gTcT4w6QYDvreZsRWuTsNVrCe9FJTcDglvybC2usK3C0PpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480614;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zI7/0avjpLfjDtqEugw48oJYacSZNGa91EIeGOt1+4o=;
	b=jeSXZQL99NpRbr3T5hArZ26Xr4a73ReWDw4cBpWupQHDIRpjeDDFhGHt5p8w8WugDV3S
	 JhpzDp19Gf9/NF8+B3UGB5GlFHvZ5+6Ii0nRagEQeMSoKsBqcD4DhVdgB/Mlk2QBP9+Rn
	 ZxoH3wtxte66Is+vEdmw2jJHu8li2zsip90OC8r/fMVVxXyfllrTjfFRmxNnuL67JDpC7
	 kUFOj59WZxQOCj7FfwwQdBbZHTIPqCGBORC8cRMX3WwTetQOgSSQqD2599WHkSsFCjZ58
	 LZHpRr+ZUhUmc2Ihvv/2haEUIDqza7PMRhwotUXGUtTTWpAZfa1l6qUPZQd8vPTzuyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="l368dA/4";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BMODf/oO";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED712606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED712606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l368dA/4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BMODf/oO
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSH6rUL2602626
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:56:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zI7/0avjpLfjDtqEugw48oJY
	acSZNGa91EIeGOt1+4o=; b=l368dA/4sDICaqnhMFPWmV2j9qW5sRLj0mPg2u6T
	COyHj6ytVzpCVA8F2rGlb1DH1qukC6Xhzzcu6rEtXZ/55STb1OTCD1SKJlksu2hI
	HhTelVh4sXxwKoEue+K2FTWpYFNd3O5RbA2j6n1qd1GWUws/V0PsijjKflOnCD5b
	x7Ie042YnzvvZI7QEdUjr/FrjpORgDLRDSMgmjP0IlBJ+RH0tXXFC5S1lvN30DlU
	+Co4ehTMrCjlOLcP5sCT7eO1d89ZNMX+5kP55NR2uPKY7CREBVgkRWHy+n6Osx2j
	ooqs149odfyjaT839LFQoaEaiHZBb3OF+tI1gASbUey/rA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs04pw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:56:52 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9308eafb465so181384385a.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798480611; x=1799085411; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zI7/0avjpLfjDtqEugw48oJYacSZNGa91EIeGOt1+4o=;
        b=BMODf/oOpBMKU9B1/macTxlkxad1g7iX6QBP8FlDCpr+ZyOe9GWsAGmsEh8KHt4p9+
         +Nv+jT4lcN0FiSnnkP9A5smPoMjReg40ZkBxO2uAWdgak4/kZZHxNuWeQ6UBMH+IXULy
         FqeIT8p/F/xZCnI6owBhCmfKMF0BF0t10rX+mLi4BK8qxbEMyH6QKXC3oDlXtYmDl7T3
         7ZkkVI+CnsnHbth4U4fHUOnMkBlEKX0UsVUVjiqXi6zIRCnNv02uZ3fZF4d2qzPPfj7f
         4gkDqQAYHZkcH/al7ERoKtK9oQefgCP0TIY4pVQpRjnW3ieNA3UZXQAhfK2/MOf+6Ahw
         vdig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480611; x=1799085411;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zI7/0avjpLfjDtqEugw48oJYacSZNGa91EIeGOt1+4o=;
        b=FP+OzwVs2pIa2eVlrh/mwzxAG+1XCRH+oBk6JeKdkTH6zDmTdLSbHiE7hmg3DoIkYv
         FBTwydI15N2Kr4fU40Qdbdh7txCnyCYYANEli9os5YTt8RUvFL8t9qULzNe4jJnqZYeL
         ZG7drRQP+LIhF7wn+KgjLnuiif5qqx3Lp19nQmTfIOzSDVyudQ+QzrzU7OydaVMzFkuS
         zjtJzkXG0+wa6VFLsRC6bqPBYzsNONPgvoa/2+GShw2sF+3Hj0INPlte9haNeCE0onTl
         jQrOWUgz0FH+nQZRExlHdJ27NYuLA9w8n7vq3fSSK5dPo8+HuqTwasMcVcfsPI/8DYjs
         veow==
X-Forwarded-Encrypted: i=1; AL+hErE0LSm1LRfy5ccM2vMqCRwS9ulf89yR/CpawI01MDPHeqt2fDXyFxsbiqitKmNwmeBVf5JIAcOrd8ujL/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOOenoFT3ouYY5BdMprqgYk8Vk6+/yZ/Xy1UoAxksF3dX2Vc7E
	zjHM8O0b1UbQD/2I2hUx9dfX/ZkDebu6DT9XVlUM0AcHbU/Q+TRKdx/AQQZuaXs1kCIOFYev4Ni
	8xurtRAaGnqCtCJeNRvulN3Bmj7tvD45To8IvXkro+lM9SG8J6cVh7+yh4S6CCm4MAshrl/4vVJ
	MPzg==
X-Gm-Gg: AZFdTZerigzn/z8SbTgSa1w9c3KAkcIFHAbJ481FsWSgRVqAXZ/LbG0Ko+ZhRpFprfs
	GMomnmb69euTGOtoVcDJmugf4MZ5LUCqsYT5rESN4vAfg3P6Y8yle3TNco+9Pq1zh6LGvzLUypv
	Sb3ilLRMqfFicg1XvELpAhZx0GkkXpon0qQD/nttE5EBKX0RKRtFctXB2EUt7s1tRXGMIkwBoyc
	D/UJeHIiepa4lhnY00dsW8c4aPkIhqnEiNBkl0goNYE23XWC3l69I32OwjufUPHsHaycoJR+Yje
	zeHrrvlzlTXDpZhxUvfXRqoSaxleV7fxmoRqVwuxjL7RCHOKIgvjHFS/K1QE5qgfnyKbUaahVKm
	8fJM3y5RTfVKU14+5Nk8JRQRt5nAVDI/phXMuR01WU6VJDrxJg6nWN3mtpayPX1t/LHgeFaULg5
	FK6/kVQD2gS9z6i9pDBu0TfhIlKBx/6OesF43PwXNBh6e+PDpIrY4aQ5gILHwKjRl35Uel8waf
X-Received: by 2002:a05:620a:2688:b0:94d:9170:ab5 with SMTP id af79cd13be357-9562c6cca07mr4054187285a.64.1798480611117;
        Mon, 28 Dec 2026 09:56:51 -0800 (PST)
X-Received: by 2002:a05:620a:2688:b0:94d:9170:ab5 with SMTP id af79cd13be357-9562c6cca07mr4054183685a.64.1798480610593;
        Mon, 28 Dec 2026 09:56:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c51c15dba7sm36994431fa.9.2026.12.28.09.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:56:49 -0800 (PST)
Date: Mon, 28 Dec 2026 19:56:46 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: River Zhou <riverzhou2000@163.com>
Cc: dmitry.torokhov@gmail.com, hverkuil+cisco@kernel.org, j@metarealtyinc.ca,
        sakari.ailus@linux.intel.com, i@seaslug.moe,
        gregkh@linuxfoundation.org, linux-arm-msm@vger.kernel.org,
        linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 4/9] input: touchscreen: nt36523: always re-upload
 firmware on
Message-ID: <rwqgsq2zyqtnk3ij5hkvjaguvdbsw3vbhdkuc4g77fum7setiq@puvsz4m4ic7p>
References: <river-v2-07-input-cover-20261228@163.com>
 <20261228162012.6506-1-riverzhou2000@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228162012.6506-1-riverzhou2000@163.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfX33JxWL5jD3Qt
 s83TK59KKcOsSjrWeaIXEHhVK73lG9WHT2atB8xOMrg0TbHHl5uba7I5bqO6QOz/FjDZazbgjUH
 2mW0PolrBbt269iD2RP2GcipgExDCnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA3MCBTYWx0ZWRfX/6olLzumC3MS
 YNna3HOT78SHIIP1cWAbeKbFSMXiT4h2excy3aua3n+w7VyTxDPd/n2Bpbfr97QQ+Fmuvzx1v+/
 EO2zWJnqoBvoSr/rLqbZQtmrwoALadN75l0IBb4ZNMZ6trShAUs7UQ8r0FF4+K7ettq4/kkwI8w
 cNNMbkQGTBQQ9eHLhoV/scXgGO693Kltlr0PK7q8OAaYTJdWpbLeKAL8AUyq0vCs00h0huo/84Y
 10Xn/3M18IyBkbaDwG3m8pmi5EQJ6tmvB721x61ThurHJnTAU9KlPSp+oqLOm9dl3ZuLLsUMyV5
 grU7dun6OHxWIwtjJDlKwORGna3eIvRQ6dDRgTeiGoobpIdY16w3llfNzzqVyNoh7tgov2qtK9W
 D+yyGR+unFeutYLOHcjRVfyFYxQ4ToOzMXf+qpHhqqsQPHLKx3+y3w0UiYR4NI37J/MDHj7KpHA
 AiwarPyiQdxs953B8lQ==
X-Proofpoint-GUID: zEGAnk2ryRi_DK42k8J2pMSh8571w8Yg
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b32a2e4 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=Byx-y9mGAAAA:8
 a=QacANNmYWxhPPeJ2saIA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: zEGAnk2ryRi_DK42k8J2pMSh8571w8Yg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280070

On Tue, Dec 29, 2026 at 12:20:12AM +0800, River Zhou wrote:
> Signed-off-by: River Zhou <riverzhou2000@163.com>
> 
> ---
>  drivers/input/touchscreen/nt36523/nt36xxx.c | 32 ++-------------------
>  1 file changed, 3 insertions(+), 29 deletions(-)

Please always write commit messages when sending patches upstream (yes,
even the RFCs).

-- 
With best wishes
Dmitry
