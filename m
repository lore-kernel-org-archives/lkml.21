Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119327;
	b=POyR6UFzGsdQWMzF4kNZJ85nm8sF2HX1r0IMI+Q12MgLTfC9UPRlQ6pqOfS9yAIF7F11
	 OUu+bGRnviUMcuOMsau0ypAh7K/kexyXJG7xldxwJeAK+dfjGJKaY9yXMO2L+dwwUxPuy
	 v+fWLVhGMUDQAdp9dQfuY94fbffFE8miT69X8VV4gnVRbX5VjRxj9+6XUjgeUFXJIxL+u
	 QmzzsGcJ5uCwtrlCl0NozXMuoLOvU4UNqLsvMjZzC5wbRqDLkDIYbZimZVsBDN1pmDX5r
	 pd5RRdAkxyyQeY/KQ73jOg7xQg6a7yDY6lki3Y2A1+ZeijAEBTIUQMq0OC7TTMy8cjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119327;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xtl0dexmjfIZw7nj7uA5tvGjjUSxQ20Bzi4NREtSAmk=;
	b=5FNbrDOrjlYFTWRWlTIJiaMvcGAEjm73Sceq1EV8oh6XVQjapvtJkGhik/b0jYnfFofV
	 Zj/LTVO94084frBWOFDh/X2Kfuc9I6No+m51pfXCICQVe8uzjw0iXGTpqhMziL78oU9Wx
	 fdhR5yMu1PGpgExT8OYJY55fmrjlYu01d5Lzkuk0Wwe6x0GjQL1+v+ckosUR6tIhqZbfJ
	 rnCXl3IkR0mmJpAsXdgOwYZ05+C2PErJXE5FWeqPHEW4KFcu/L92GBeLFE1LPBu4hLjT6
	 TQEepw7oGX9Yfpy61k2RybmFkQJPwwBl/Sm72GE3/eENZJh5Cf/9+AMuqe3MvXAqDLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bSiiIBQb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qn7Kf5Ba;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7848606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7848606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bSiiIBQb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qn7Kf5Ba
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16mjOL469130
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 10:02:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xtl0dexmjfIZw7nj7uA5tvGjjUSxQ20Bzi4NREtSAmk=; b=bSiiIBQbEOxmDQ0b
	mmuJ3UmnFSIt8bcNJJijFi2+s3p1WRnZyp44gVnSXFsfei5RWO1fG/GepctOh4RI
	fuhs72k2jtsXAXnKIaGd9Bbp3x8wO/4lbCtHLzVSnWJxNh5xZFnUNcnryJ+EV7iR
	UylQWArVcaRMUG9i4tPyn39pRXINJPzFTpeyE7wNumaFqOfwsPj2+GkC44caQCYP
	Dz5ycqSpwXWPFBr+tFf6dQdcOFF1RCts4ru1jiXpIW+AAC8YStDyrxqfn2JGLEcQ
	XOHNmNPdf2wFCJ/kCCMnZEGOYBl0ckGZK7SeIVn5DKmslBLAZ1hj788NYuvARToZ
	D3erBg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa20t9y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:02:05 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f04004edf1so73491545ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:02:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119325; x=1796724125; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xtl0dexmjfIZw7nj7uA5tvGjjUSxQ20Bzi4NREtSAmk=;
        b=Qn7Kf5BaGJoP1hsBJG/NRYykWBWMH9laS+oRZ0w2AwL3d+/8oA71flIuLOxXCKPyUv
         sutNSq1PPPRWc8t8ZABHNOki1xsNNqm9qtFx2s6nC08k1+NgtmHijMIxHDpudWBilJZc
         wG4kVvLst+vIl4t3io5DVCAucDp9MftcVxgLvE1cOenIE+nGTZXoZID5VM9bjpEG3x5I
         XWwreSd6zHkqtyjNBXcNi5VLykS9AIZ8cGCn7ZAd/UOd5312oi5xdcKnd80/KkATXc3N
         0zU5zT8vwFLyDpmexI6wNzBztzL3Rf5l23o4NCTrFq+z9giK5iVItO3QBS39gBn2THtH
         lvfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119325; x=1796724125;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xtl0dexmjfIZw7nj7uA5tvGjjUSxQ20Bzi4NREtSAmk=;
        b=R0yM9mLXRv1aqD0wsJxXIKKLEb1Oepf22SSVZPnS7Hjg1YrAXi1TOuod99RyUEuECk
         HUpOh3bpQ7TXy+NhQuowFYLt2nrYLg8/pojUu37YFrf/FfSoYz4E7COBepIhbZG8YFOw
         OU3FjymUiGWSqS5eRZ1bN/lBOi5pkofJwbHzVp0MeCheUqocni0yMgCcJ1osvj/3bRB9
         pYWfCNjPg9bn/egKU4bvzJADbMUBsXWt1kPfX3CZIyTD55xtesg0vccoXfLXy1/Vl22a
         TVrOuXmEgyRN1yYSconDsql36QZNRuEqDqOtbQa+IPXqJvDgHyAUCQTDvcrNUAV/JkZL
         gf6w==
X-Forwarded-Encrypted: i=1; AL+hErHitQcf9I9Gak2LEwJSrRKN/c2sabtJIUkxZhS2/fVlxAH4gCexLTOfm8A+PsINm+fMRIQcD/PcCcw1xEM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1J6I3Fdi2Jg/Dk8OQjNLXdTUF0MqrmH9jYEHz2c6+bvw+5C21
	bToHYYLSs4vs5CCGeDHUIxWp/QmVyPPEzsNhi/gzzmkHBMdmTPm2Yyp4Au3un5yISLXHdhak+86
	ZxRc2IC0jLXFzyIWbiYt4jrYf3Pvv00fg5NiJWv++qlfhbEkyHRdJYGqcN8srtNg06E4=
X-Gm-Gg: AZFdTZfOO3Cw6VWxm9ukkrWmB9YnpBZJieSAu/vxn26DFjvUXvsu59XQSxXwOrOELIA
	yqPlm5YTDWDSNnvdRhclNPGFdFTOUtsDRBSSfMZMLY1Y8+DZ7EMq8+JtjAjfC0s5/KaMB4HLoju
	PKEV9U8kCZQmf+gdpjz0eqbKDrV8gw2AtTZYm2gwAjgk2jdDe5hURQmHSUVEsUVrWjwFZlacaqi
	RCcCz4LBzU3NUvJxrBjQkOaAKZ1pGga3m6uReS4kK48sV/2vjlAv7Sumsd+c2WtjGhKsLHChOJC
	JKKfSw/qcaJXTGHhA0EaV6cwDnMyXk+Ff4WSiW0AjmTsqhb56v79lFyKiiE9PeJAFcsC/Omm1d1
	qDQEJ18PYJvA6ggdXuZTpAZZkdEfGM+kn4oV+mVnRRZTC8rLZE5Ms83toBj9iPNj/exWfdexzQb
	+n
X-Received: by 2002:a17:903:1a06:b0:2e9:8202:5083 with SMTP id d9443c01a7336-2f03f181800mr331424565ad.55.1796119324547;
        Tue, 01 Dec 2026 02:02:04 -0800 (PST)
X-Received: by 2002:a17:903:1a06:b0:2e9:8202:5083 with SMTP id d9443c01a7336-2f03f181800mr331424325ad.55.1796119324099;
        Tue, 01 Dec 2026 02:02:04 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f051a566f7sm169953575ad.41.2026.12.01.02.02.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:02:03 -0800 (PST)
Message-ID: <0fc5f49a-963e-4083-bd55-1544feb4334f@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:31:58 +0530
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
Subject: Re: [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2
 labels
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201090219.414376-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261201090219.414376-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0e9b1d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=jadRUFQIl0nd7cZS4csA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: CjLkr-GwkhqOFjj_s6x2hBNsqWsLTWwC
X-Proofpoint-ORIG-GUID: CjLkr-GwkhqOFjj_s6x2hBNsqWsLTWwC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfX0hUoLtt6Kq1F
 5j7gxNsbSOntHQRb2dayNYAiSYY25Ksza9ffunUxjjUSIoUtGTo9TVTpjGXgdbc8AcWE5PnWiIl
 SrpoYoLNo3bjndPiUYRpENL86SwH+HE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfXxdGzYITro6C4
 r2XcHguz6OVCZEx+D/E4Q8r2nwV5PrYStUJgKcGdeSBp0EzPPQUtzSlH5tAPfRqt2+/GIyRSQ64
 suXARvuuqU894FUw2mTebG0x7HgUCACEZyF2mWSoFS847hhvDdiAWHU1U5ID9y5jfAM9nlHvgJp
 jKBnfnYUG8RVy0JT7lN2Huf66hERB0EXXGQtYQ1d9oweIujtG1Kn9cEXhHp07uKbXZV/k8ocwzf
 XOP5vydGwmGcNtTFsmFJMh7PVUfflXIZRRDak0zpWTQsXTuvg22n1YGmgI1vLvi1ugxpq4P46X+
 Bru/fDd9cATTCfQjpfZQsF1Qd4GIe4hHVkFpUtGGG1tCw4hVFS2lgzmPt8aEK/2keWpG/Nnaa3v
 lNkcASw2wPc8zMiEYoXJmrMxmapw28/C7efP1tYmo/yci1BIi23+QS4Muo+ehdYxSjRoJkhXpcH
 vVhqX722tCzVVu63aDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010039

On 01-12-2026 14:32, Shawn Guo wrote:
> Nord has three ADSP instances. Add labels for adsp1 and adsp2.
> 
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
