Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345362;
	b=ROS8pdwVHcb6YxVunQg2568T9w/dbXFslpfrQxEYWTz9el0t6UhcVSOJL3bnvtZqtf84
	 uYsr0qZ2UEXvl2ScN0Fw4tIOJ/a8ip47unEgvz+reuZgcHRPKplKru95i2+TXJw47yx2+
	 Eoi42hxSXj9TIcPv8sTRJvYQAJNSwQq0R+Mv0+rE/mxbVOcqXQB5Orv5XZJbZmudhJ09O
	 FK/rnD8iTj0yvdICsgHBMBRvdvTRuuYotTYI7TBUj4mg9DLizElWrDe6nlk62NN5HFGhm
	 BUlAnFUCpJAeFvH76hwUWJlgeBD5x/0m8Ym24BqT1hONmIcFtuEyuTk6aQABhYyCN7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LOEV3yI+uCPJZ2EMdkHwvNOdRZ7fKKOyWTAIf9YJPsc=;
	b=p1fpzV6u9HHNtXPbzvpdK118/TyDjZnjEKzCnpkMVnEDNiU1QL7dzn6pzwS76GKKOKrf
	 uE4ycI9VAyQwVaMq2ZqJ3VG49xf/nIX+ju9ANTiJPvFPYSdm6rD2ZzqEwdS60V6j13TW0
	 kGXa7zaOPmgrDvoD8ioDnDslAz4Ouy4lWzJSwghsUj8ZhSIMKQ5Dgk6rfxUD68vtt5h0X
	 W8s6yKWIlKwKUSEfZITJ5lJzml7R7HLQMMINUxHR61clk+IgMhbybw3HZAKtnqRNMbyy9
	 a5INSHUN2Q582Y2IuJJQyYnWCLSoStMNlCZcaBdnY1oKJXrWcAMYvVGL0ANfWHnh4Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVdCWPfZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBcrKePR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929D9606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 929D9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVdCWPfZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBcrKePR
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1fGJ4091065
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:36:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LOEV3yI+uCPJZ2EMdkHwvNOd
	RZ7fKKOyWTAIf9YJPsc=; b=kVdCWPfZts3Ei5eqW+1D1+bgEBEwx4lAbQ9+cqDL
	MdxlmmR2Cd6QZ6O8rOtuwIXpH70BxYOSC0jl1x7P0ico8i5XjKarBoix26G1VSml
	Aqep5Nr0pinkqMmAGIhuhUb2i5wsy8KdIvLUp/Tlu0lEWTAbe5H1tzKqxww7LMry
	jkcKeNnh6oAusi73M9W1oKU1Z3AzgJT2jpZvDwLAtLRminkWb0UOK49KfCnerRz6
	Wvsm/ek7tfoqIveYzeOOkbCB1crlH26vVdhfTRN4XpqLIUtR+NGCtsd2o//eoOyA
	vWygGdDD1zBK6siW2P/9HsvBLbEtJoKPGsP+k8lnB4zYqg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbuf2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:36:00 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso982514eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345359; x=1797950159; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LOEV3yI+uCPJZ2EMdkHwvNOdRZ7fKKOyWTAIf9YJPsc=;
        b=MBcrKePR/a+VHGE0T9SQnlAlnw8bVfvCf8dwX2/cMbQoihhv6NVWpskwfbGD6JZ4Sc
         pivIbvMXlQTyzuoXhlmO8MldomIkpcPigoaTM0br6fkahXPTw4FyMz0UY4diQXIww+cm
         9LJUruhq0JI4JFt4FsCQotilzY9po8q2ACz38P1g5+TxSG0fHaGDNtL3gfoMwY0nkHei
         uaho+mY/b/HEokDuYmCJxK3RZCBH5k+eoFo3STwxNUrgwQFZdntnTOMda99VBdKwP5Vu
         2U54H9ZIIUQM2JMGfQj3xt0cnXIA2JuENOD+4hs22dmC4NK3NQdVfx3Nffzf94wpAdmj
         rNxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345359; x=1797950159;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOEV3yI+uCPJZ2EMdkHwvNOdRZ7fKKOyWTAIf9YJPsc=;
        b=jOiSNo+oMywwLUVQaITSbH+BCNQtV71WXlQ8jVewjoNTEm6m3C2OIp08ANaMOdrMP3
         +W7KRbDd+15ieI/U7U5nWvT1wCRrT6nle46anxsjfzec5rdon8ImhdGT4+n2M4x1uQxW
         Yqh6YXAlSitFuom4igRPDfcMiL+DtnithZqLMbL8LIO6AXfEzxfdhJTSN0FI4geYumw1
         lFep0EM6uD0bsVyPvYbvsUAxvCRnwyQoAZ7J5PLFqwVa7A6jfl9XZLgtuy92JjlNp44q
         xzUXHO8MaUuV84+xI31ToZJv7HR+B5YHcarB1ZiEYE0wf2mN4KswSAwpqyB0RVkRQjSm
         g0Xw==
X-Forwarded-Encrypted: i=1; AL+hErEeA/HQxXCaXmseM3e3dvdOHB4Lz5kpen5T5fOwGfVLx8QnDesbPp7IiI9Lvt/Z+joevXjpEHQjHQqwB+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlu0bOSJ+y16btwcfmR8kKYwfV7toy7wnrR6Aa/hEKYJ0UJWCm
	rwwXPilCxpx90slWUAYyYGPmrBR6qVf8f2dUiJ+GI8jF3Nyp4kI68j5U91Yky/S9Y0f2/Qp94j9
	ZHhSTE/p/CQ1HIlh0a7fvNPplNxCEd27fzhP1Ijcnmt0g5KdyK2BGGIKHflymUMc3uwc=
X-Gm-Gg: AZFdTZfGwVJXVVoKomE2YumSTRAhrdUfFNyo2In6DZFoM8JS5XNQHH1fPGOkKSnjFZu
	iXqMM77MWpnyMdk0cbe4i7YgGNDJPdcb5RhOScsCRvflvIA9Vb+6cV/mbPWNyGvFn35ZBPsziKE
	/OkB7J1qs1iORvPwMQ9BKnRmKfW3gd63Nfv4BfvuS1tuMl6D3WWhdHDHaQmGaar+T6sFrQIZmnw
	1/5VgSULRrbdP8GEwliMPASrARnyZrH1i9f1vkiyGhQOoZXaBRQyeAgZJiwHJqHvl2CAYxraO+i
	SmZtlrYhKIxvunUiBUFNynONLJqz5z/C3EOwNiNoJNb0Pt9f0p8kIXDoOoUya0ikvUfPs3h1Orm
	vY/YWba3iOyWYcyBCrd2BThUhZ03G7ss6XTa8F6sxHIFPlfGttbL6PnIQ8QRTFQlBRthQ8Z6i5o
	9L8YRCDf78IWABOnXIZHpSXckmZA==
X-Received: by 2002:a05:7300:a14c:b0:386:cef4:1ffc with SMTP id 5a478bee46e88-38a40adf81dmr3141144eec.12.1797345359235;
        Tue, 15 Dec 2026 06:35:59 -0800 (PST)
X-Received: by 2002:a05:7300:a14c:b0:386:cef4:1ffc with SMTP id 5a478bee46e88-38a40adf81dmr3141105eec.12.1797345358641;
        Tue, 15 Dec 2026 06:35:58 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm1468809eec.24.2026.12.15.06.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:35:58 -0800 (PST)
Date: Tue, 15 Dec 2026 22:35:52 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
Message-ID: <ayFQSIv1pLs-vYTe@QCOM-aGQu4IUr3Y>
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
 <e6afc75e-c599-412f-890c-649049abcf32@oss.qualcomm.com>
 <ax-JWLN5Dc_jIU6l@QCOM-aGQu4IUr3Y>
 <72f07481-fa66-4404-bf8f-4b1d40e9315e@oss.qualcomm.com>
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
In-Reply-To: <72f07481-fa66-4404-bf8f-4b1d40e9315e@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfXytP/IbnCdC4T
 mZo50sq2VC9BYTsnxuaGmtQBSvwVn7kcFcQFrCq4QD60gOSaRxO90eT9d+j8X6Z+xOVYwaohp7v
 dZZSXOo53h+rf3J2WVDTVXTj6NKeYPo=
X-Proofpoint-GUID: hQm6EwmbVJ9NDJGK0gvZnsVtHTYnv6iF
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b215050 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=F6Esq1VOtc7NinodXdAA:9 a=CjuIK1q_8ugA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: hQm6EwmbVJ9NDJGK0gvZnsVtHTYnv6iF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX/5MGZPUQKlBV
 YmuTVPHFDDql92C+7qpbJ627veOTkF5DAlxytHjZbT9P3Mfq0P4HnEcSYSjUIWX+bk6cJtfQj5f
 wLHMvnpVvcPQ0plx2c0UFyVpWI6f1x/UFqq09Hl+F0BfomnPaDOBM6CU3oGb+q5zkscfK3Yd2fG
 F4Xzfr96HdGYxSU1qmToOn6eM3E+5uWH5GldXKGeTBQqNNi/C/ZaQB4FgfuZTL618ib2KzWDy+G
 klSypBKUdMakPyQfXye2r0tHO2WS9Oltt69MiDMhOZI2wpwxd2wGJMjNMxr1Dqzg6FQiiHarm56
 DkPQ8xgTG2DxMkdVxB4/0cZZ57IkoJPqyUPUheGUeTL5rbZlGIggrOaufW036hjTdY8BC+8ldCt
 rUhIBnTtTHr/MWgmjNHUtfZ+/52qWH8FrhBrDd6Rv/VccKV6iVRo2nmy2AryNivjphejfry3j1N
 xT0dNq2oTNocce0879Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150058

On Mon, Dec 14, 2026 at 10:33:25PM +0530, Ajay Kumar Nandam wrote:

[...]

> With your three patches, Mohit's GPR callback-registration fix and the
> SoundWire recovery changes, I've validated four consecutive ADSP restarts on
> Glymur CRD using next-20261209. Playback passed 20/20 attempts and capture
> worked.

Thanks for the testing, Ajay! I appreciated it!

Would you leave a Test-by then?

Shawn
