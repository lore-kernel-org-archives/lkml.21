Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334225;
	b=lZzGzI0F6hGvuC1HykPgem/cgn4eFlQUGsj5xcwiRIQL7mAlZaREFWCAmkWvNmWMF+jI
	 9CqFdLpvTaWvJFAC4Ci4xNO9A70DIFJA+M/5VblINR6egYWL8uYPb1piyn+PwuvdPi5PP
	 oHwrgjaLtJ/bVKZ+XmfKqg5qD9KNvclfSK5cHMNpgo2Ymvny0OcQ3YQNUZeoT8EsPI0J3
	 8Dmk/SMcrPtYBUC13UUG3QPzOH7e3bEH93GyiF65QuEd+jtWWzX5ncgukDjUlLJ2zykG7
	 ClkrUFGhj53fgqAPg+3fG2bNYv6CsyghIt3xCtC4o9AzKOjtytIemnaxndNLNaj7eiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m5qkY7UbcYBbL99rc7U0muB7S79Qry+yqgTxRUM3gkI=;
	b=tGzI0SwBhH42xnFd2kKSEUFTm5dYZXhT+LS2njJWOjCxesg03TTzQ3PeHiSg7kCTguRq
	 CXXd4ttEyt6o+FCvz32cn6/tsAXeYqxGZhFl2mbhOd4gnt8GiqwkYRzkONYXwe4azS7hq
	 9aT0kUP09ya8in02XTmyLMz9H++OFGw/BYZFtwxZ2iShmGC5f/2Oe2J+EvFk3hSXa7aae
	 PpgriaKPRFszh8Z4x5saR8LbCABXV5Qxpd4rqJxnLoZsARdfhHVubhv6xd+1s72jlVqzb
	 VVpc9xP8Zi5XZBPBh8Dp/b69VsxkAMhO+3hATnNwX4vUC6cOk7i30Lo1h8Y6S1C0I8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="TI9/c0+I";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HLSv+4Cu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB19606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB19606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TI9/c0+I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HLSv+4Cu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA6sLO144710
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:30:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m5qkY7UbcYBbL99rc7U0muB7S79Qry+yqgTxRUM3gkI=; b=TI9/c0+IJSXdYFmI
	ZGNl5o35hEm+6Re376PCsMMo6I6wcuPs3N+rQecmoYEelsPWjPW3wz95CUX/eZNg
	BXdkfNNUVQbEJE34oxprkjUlAoPq53e9dAzozj4LUdRMmlQzn4r15mIlYva3lJ4h
	HYdHENtLtWGjQCTe3xLKmJZCChLEHRgFIjwk4kaZirXqWdxK87ZjmBm+qebDkatq
	17iwQB2uu8Ry5/gyHpl9VgQq52yTwNdptKo9wbNkqbVSnerFtU98jhDC1A4FeKo2
	8krB8OcEdUgwka/uswWz37BCYR8nP9YHWIDq/z0sXB61fky0nfJjFzCTZkqTMEAd
	r6qfMQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhmbw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:30:24 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55f803d850aso10619921cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334224; x=1797939024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m5qkY7UbcYBbL99rc7U0muB7S79Qry+yqgTxRUM3gkI=;
        b=HLSv+4CuxMN4J3bF1fk2rmUAaj9q8pAM7wfemCs8SjDj5DIrNE13R+9jTcpuBQIihu
         nInKDhcedHKBXhY95ZqvZ7fk26bUEfp1cvVnuyoKuatkU46xPYYC91f6/nMqumV758nd
         5vOkyupwe47DCGqEYGF7Ogpz8ssf2mJDH+rHnQzb3pnULN5RebWet9VsK5klXsvLxEH9
         Cc7Kt2DxdEqIv+qqeVYQ2zNl8iuok7RH7+EDbHJWEBOmiQVyyvGDAq6cHaXy4ajADBms
         zlxE9L/mcFBb3T+aVaexjB2tKHsQx1Cqc5ggsjHTwsiiGuqsNz7G9Adj2RCOdgB1cfeH
         qhuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334224; x=1797939024;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5qkY7UbcYBbL99rc7U0muB7S79Qry+yqgTxRUM3gkI=;
        b=Gy26gYM88krNcMM8Ru0r3fpvqqaXd4vTvZ4IJbGMO5KAPBKfhiHsuqWfkube6WHXlP
         EhvIHSqmhDntrPkLb+OS7mgf02dVC37Tz1jeA9vptz0FxlOH9k854RCt8gj97mVXqIpP
         BHJmNtKvjuDHlCX6K7nu3KNt5yc5Og4h47DtS9IZU/qk3G/a3XCgSiu3AY20a5aZ6jTN
         sxOZZ35WonCz4aXQ2IeLgLYHKj8Wd5yQUld7BgSPGOtVQpeYfJkauxRs8IKxpG2cJZxb
         NPo4bS6Z3H7iGKgpSlQ0U1dhCzRW5uLtJoC/SwPiKlEYxHj4g7wStuYqis8qambWnZpO
         QJrw==
X-Forwarded-Encrypted: i=1; AL+hErHbSgoq1QAM+z+pDZv61BTNul/LoTL7QQTIxwazy8wPQu/xGqs42Uq5Z8IvpHfHMYx4ETgxnDtG9VFFJ/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5K6IeD7xVur2fWpwOw7TTx4xvtF/XSzxGUOIpC9VQpduzIALj
	8EPrjmWfFPd8djNkaXNBmJhkhHIxyJvYlPLlumPtNm9tjDi3V6ptdMz6O9Crk9d6x0Ri0zOLDPI
	bkM9yXYZEd2sDTEdIFIoRMKM6aBa5FI7htZVwR23zJi9yLWXT5TTdV1vCGD8oXeTbBj0=
X-Gm-Gg: AZFdTZe08tiqf4BPGFtL25OGDU8ZIiArhND3DKZ1ms1T3iRDYhJ+wyJD60w3EEYXVQS
	1NG8o41kEY66ReWFJjV1eW1+3TOhKG8EkDH0WX8W0jD9xCMPDsWRDa8jEvL5vgbbPJUvjqUHPM5
	EhrexhsZ7G5namSYhb5jJmst2olan8Y/OoaoUXVL6qcQDHzXRWdaw4U8IvqyA80qSAu90nOpipi
	yjfkUEIMEyJ7+QIVoGXmJGHnqyNY6vLT+1m82fo+wIA+SMlUi7jwOHaehrXo0iQd2aqxbR8ikqq
	WGbIz1hZArDLXSJoh2g0+fwvTSP876T//Fg8a4btskVP2URc+GPl1Tc8eSkkfdJWfNHtPkSnEMU
	XC9L6Yg1w6W+vrSDlgNhYrP4ucgIGnPkBSMG6BfE2cKC4R12DNAW/6OVmk323SEsd0YEFu5xES7
	tV3stwfk7OlFXFxA==
X-Received: by 2002:ac8:5d0d:0:b0:536:252a:dbf8 with SMTP id d75a77b69052e-5602fdb81a2mr32246401cf.14.1797334223337;
        Tue, 15 Dec 2026 03:30:23 -0800 (PST)
X-Received: by 2002:ac8:5d0d:0:b0:536:252a:dbf8 with SMTP id d75a77b69052e-5602fdb81a2mr32245701cf.14.1797334222696;
        Tue, 15 Dec 2026 03:30:22 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8d15sm562607a12.34.2026.12.15.03.30.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:30:21 -0800 (PST)
Message-ID: <6162175d-97c9-4655-b404-0467daae7fdf@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:30:19 +0200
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
Subject: Re: [PATCH v2 2/2] media: camss: video: factor pipeline stream on/off
 into a helper
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-media@vger.kernel.org
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261029123107.28705-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261031041154.308030-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261031041154.308030-3-xiaqinghuan@mail.ustc.edu.cn>
 <2390bf61-4e0a-4316-b147-18beac2b87b3@oss.qualcomm.com>
 <179730876205.3750818.10757791282486815026@mail.ustc.edu.cn>
 <16b8daf4-577d-48bc-97fc-80d46a31422a@oss.qualcomm.com>
 <179732818987.2283109.9290228283533765433@mail.ustc.edu.cn>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <179732818987.2283109.9290228283533765433@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: i2V7emR_r43TJdp-SCX8PqvKzlJzsUni
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX2qWZAvxJqRaL
 bP1eYkEmJbKMIjJ5TPQXCSX+pcete+p79FB6w2a14kcQwPWCZmi3pke/xJrpM3w9h6MWZyIfsOD
 7L4CnnOT5w5qnzlE731Wjp9fc0rr98jQy/c+N5aCzXTpTixjv9f9FLFhNi4MzHAkPw1LZ5vqNA7
 4n2o7wSm/5j46iQ8vXY6qc8vnScrKqTV6C5RM5+iGdWxoAS1y47nbaIub5l+HrFSAzUUmqqDgWB
 ++iKafx3txxCzPhK0SU2rkCtBTPnkdoqPW1QQ00YM6MR9O9uMrm3G2xBYSw+eur4ddDu1KWhgWn
 EA6b3SmZrRRPd2UXWJiIpuBwZ1eE89Z8GpAjFW1pF3aXaZQjKdUQi8UTB8q5sdCzohWZ6EDPiHo
 QowtZapK0Cj3JTBB1rZCOO9eFuckyRblsC19wv/wU4f7s6GI09He+iBzfosCdGnNxIhxu8RXSYP
 m8G78PiGtJ6UZL/HRAg==
X-Proofpoint-ORIG-GUID: i2V7emR_r43TJdp-SCX8PqvKzlJzsUni
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX5DaUHL1ac/oi
 TRLVsqW6haqgybSyoKIDxIt0g9P7YKXxUg43dFu+p1pln9Vb6xGb3IlCcMSPPXNCecU0bTG8pNy
 NSvuhg5f3J3vcS3WvgEwSCbE4ubVp8Q=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2124d0 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=s1e1fveLiGm7zTVKWJ0A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150045



On 12/15/2026 11:49 AM, Qianhui Xu wrote:
>> Stream stream api support address this issue. And i think is proper way to
>> move forward. I plan to remove legacy support and enable stream api in
>> all the targets.
> 
> The 06/12 CSID accounting covers both halves: with RDI0 running, RDI1
> propagates nothing upstream; a stop reaches CSIPHY only when no source
> pad still uses the sink stream.  08/12 and 04/12 undo on next-hop failure.
> 
>> Please check my patchseries, the v3 will be posted soon:
>> https://lore.kernel.org/all/20261125182326.2767771-1-gjorgji.rosikopulos@oss.qualcomm.com/
> 
> That link is [PATCH RESEND v2 00/12] from 2026-11-25; no v3 on lore as of
> today, and v2 only turns the streams path on for SM8250, SA8775P, SC7280.
> 
>> Concurrent streaming and routing on one CSID with multiple VC was tested and verified.
> 
> How did your test pass v4l2_subdev_enable_streams_api?  It is still a
> static bool, false, in v7.4-rc6 (v4l2-subdev.c:59): S_ROUTING returns
> -ENOIOCTLCMD (1073, 1097), QUERYCAP drops STREAMS (717).  Does v3 set it?

I am really not comfortable discussing with LLMS. So please check your statements.
The v4l2_subdev_enable_streams_api is used only to enable userspace to be able 
to set the stream routing. 
The driver itself can operate with new stream api without this flag set.

~Gjorgji

> 
> Your 09/12 rewrites the same two camss-video.c functions, on the same
> pre-image (0852eb6f1315), as my pending v3 2/2.  I will hold that patch;
> my v3 becomes the csid_set_power() leak alone (parent_dev_ops->get() not
> dropped when pm_runtime_resume_and_get() fails, v7.4-rc6 camss-csid.c:697).
> ---
> Prepared with AI assistance (pi coding agent); reviewed and edited by me.

