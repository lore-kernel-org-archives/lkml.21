Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253287;
	b=Fr3sU8QS7qvGacjrOzSaAftfZi6zqcc/gUiq8oKxEdvFeaxkzI6qxwi+r3WsHfVIuKK+
	 s7cTNfFbm4uS9xpnmlUGOb1RG2bce29K4Ci2DRI66e/sigiq3YDF36r1z521JVJJ2tSdq
	 3Y4ihAiiu7edd+JSxMiDzAPY0IZpPdj58gYj2v9oZUzxH6sTHWR62vh22wGO0KERpLaNZ
	 pLxa0TukbyFJVAaD1rMmbAJemQ3p9AdMslhKm6urK9/Cw6s1aGTttRCL1ZdVOt2QD5EQX
	 Ri+QonhrnxBOF39DMM/GBCFjZHaa70KFHYaT63ADg7D4xmAmmB3BhUSuohE03Bcp5/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253287;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XTAJHy/O2WZ97w2OfqZ8YHH4sWvI+us5zvNDKe5p58k=;
	b=mG1r6UltEB1Z1JWOD8rVq9WcppIsqOpox62XiSIoq9ZKV2B5SWCqXnFCrYeqhesKGJvc
	 AIZCXLRwxl0iqFhstB6xrd8pOFXOnHxhRlcR305WsjWXOxms+FS/GCWfI2/T3c6F5A5/x
	 ecj6JBPL3ZRoxMboHFkEC/dlTY8ZpAk4XuH1nSo17w4adJI/RtckD/88vsIMXLIUpQmr+
	 zVuQL2JXoLAgbltX319voLursb4MQ132MEYpnsQlHWlw5lsrhLw+YYxzLXGzO25yIkG23
	 Q9RscvhHCwbcoPzv6BzOJ2hl/IfZQLK1XXwBBCeqO5k8koXKfa0dOxYTQciP1b7MaDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n03gkNM9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ck0wwUh/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E01606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3E01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n03gkNM9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ck0wwUh/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHE7F1078980
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:01:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XTAJHy/O2WZ97w2OfqZ8YHH4
	sWvI+us5zvNDKe5p58k=; b=n03gkNM9jJ+RN2MxJQguVed1o5tEKwJws0vXFAo/
	+A+2yBHaWgOMc7ppqLAy7jSD6yG5P7vfdXcnhC+mRqRV/fG51yf1Q4AumWldzW9j
	/WN/AhT++ZAdSMoU9igWivcQ9Rp4fw9mgwcGQcyGJPPLsTWDo1h5scttLQOXCHj1
	xrhekGLL64gaL0Yet5UQe8dHNWQyMOHdy7Tqmiltpu/jcsEMZtRLwXuaLWkW65yA
	uCLEKwXX4EMxsDryk9Y/j02zcF7clJHUT4vMUbkkbEkMqM20B3jpD/1lMpdUZ6dp
	xvCh0a74gBJSDuPL9+lWF6EONyl8HpXUtH6bn1L7LG4+ug==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grcqc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:01:26 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0b2d9ba4so3058256241.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:01:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253285; x=1797858085; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XTAJHy/O2WZ97w2OfqZ8YHH4sWvI+us5zvNDKe5p58k=;
        b=Ck0wwUh/DbmtaO90bU4SQbmhCi5cSNSIszRYnrR6wZbduK7O0+S8yDkPyCKmqAidA0
         7ifdDH/eUjPq/ARrkEJPj0/y8k6JlyvlnGDSVt/oUDZcgx37BFRuAvngtn1VEFT+gDMo
         paFiWEXyDOG3uo/XwOcMijbZjTX9HDxHta6lhQPjuqdRp19uxHhwzWQlUe7OOXgMpdLf
         4bHQ4uRs+ixD4PLvS0rGwZfP6cDGlo0YeFvvzOYlNquFIi0ylMqdBVCTeaOeC78z8sR5
         tqSn3qAKrUnR7Plv6F35OUltUIZ0Tj5dS3RU+jaZHOuarEPOxxVph4Ks7dShK9XUj5V/
         ZVCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253285; x=1797858085;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XTAJHy/O2WZ97w2OfqZ8YHH4sWvI+us5zvNDKe5p58k=;
        b=uaBMftoDBlX+QEs9FMHM3/q3+wsNu9dz9NLUQqlxDZSpdeW7caqFDAzObX33PiZHvc
         4/hGhm3w+w9uwrVpYKPyikrpOWo/rMTsu8DbUznmNfsmEUsTs8ygMiEES1WQH9FuHxDe
         +WAIhoqRWwVdHsC+/UPkXgLfZKuBy+GNIG2bbjlqnsd1O1VqRNFFDsBGVGmdn6jFKuYU
         PqAbSbtTPSsdcokSzJEVxNkXuFC97IoJGctrUUTIzQyD4TL+bFEW7fFTluvZV1XwHM1P
         gTX3f47EiY0IMI2aeAl3z2oL0B3gGQnn+rsZXMvYhbzcN92kCtxpc5hy/TRmtwQrbIJM
         OGkg==
X-Forwarded-Encrypted: i=1; AL+hErF7cLFd9Ia/8afj9aWRM/+yyg1DMw0r5VO8CCBbcoMdgEQVgmAh13pNwodm4eIUqfQ93PqFBucU/QG8F2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHo81+aFgMfGmHvu0ryuLWI+uD3dkzSS0a6DvowAvbUsP+fCJ7J
	cgsd6+yvvjsSmdDeCEOYXTuMaX6UWHuKqy+cZSmnEwzk28Zbm1oj1MBu/DbpCIIqGJEKf7UxSej
	cxviA1MLKVoCLhNkFiiWq6hy687dTFNneBJy5dWqZhxSLnaZ+RgKaIWyhkSYIP1PpZs4=
X-Gm-Gg: AZFdTZcrzNaMnRB3qPF4w2KeGKhgJK6QcgmPNn/5r6EgsBEdPes6U6zcgGno/SMOQsK
	rd9HIxS1wY8i8xFkKj/YcRtn3B1VXM2V8aQW4OCfPtHD5Y4lFug3HUXfR38nKJwSpSPtXIHw9JZ
	TiivuZRAzrhVeAJTbGcMiO8HghaWGT0FPlZtgCQrTlORZN6XYksqwRqmyB7L7f6didL+KRyEF+A
	uQWMXtWweOf/bbXhYnp5POmmL5XABKC3CWMcX/abXwV/qCm6pQRnN9qax4gOHNLP3q9APhxyJJX
	2287C7v9wABvCQTwSiTCJSsB6AmoFRlgB9fCj0nTUJOhK4RqtlwiLpR8QPMtecH299vIBJByK/A
	YC+pylzbNxuFctkrspn2BmTlMl6S6vORpnpdofkDSE036+X6pf2UGflI6G15r5dUYPAGw25lW
X-Received: by 2002:a05:6102:6c7:b0:7cc:226a:f977 with SMTP id ada2fe7eead31-7db8e1b9cd6mr3280311137.36.1797253285104;
        Mon, 14 Dec 2026 05:01:25 -0800 (PST)
X-Received: by 2002:a05:6102:6c7:b0:7cc:226a:f977 with SMTP id ada2fe7eead31-7db8e1b9cd6mr3280236137.36.1797253284539;
        Mon, 14 Dec 2026 05:01:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm260469425e9.10.2026.12.14.05.01.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:01:23 -0800 (PST)
Date: Mon, 14 Dec 2026 15:01:21 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
Cc: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
Message-ID: <vctyaxifdnqnk6tm5jhepvi4nny3a2n6hofkrdm5nhiyajv2v5@dehtvxw5m2hb>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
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
In-Reply-To: <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX8mYTwaiJz4SI
 f3FUg+6tSVY5JOZ39PEupp15Lr2Bf3v9HdpRTHBC7plZ6GLgmWpJz54VJhI4tdKM4QWj0XCiWBb
 5wrFjcpoXqBHqGP4jc43el0ZeY72IYY+WNt8io1hZPAUCM5f5PAlCNT/UP6NiYKKKRUfLB+gGtU
 qp8bYiHnPa16INSnBx19IQEe4omNTRCUxemxhOrDW75IGmpQpWvDttoZyZwUDvT6/SxnmjpAjuM
 7pUyVYvkHYQodLW7yujpo5PI0T5skOrjNn7dab/UQ9Na6zqYNnxJgn/+tR7l+siKe11Hiyvm2At
 j3srwMlT/5vhSRZwidIasfdQJiBHO+km+N0qPp6TW9+m8kWrCZqJJ7VsFgizU4UtYzt9L8Qlzb9
 jMue3yoOKT11fXBOqSOZkPCG0knyq1aIOJO8lQSFcTh2zVx4GbDG1hhbigfVciLcFg2g5mL604G
 ahFVotQCDmI6nR9nBBQ==
X-Proofpoint-GUID: rBgmFa8U-0GAM1wdp6cii1TrUSTMzhid
X-Proofpoint-ORIG-GUID: rBgmFa8U-0GAM1wdp6cii1TrUSTMzhid
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fe8a6 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=FgQED-ao8xzG4Paq8bEA:9 a=CjuIK1q_8ugA:10 a=7jBqKnKQzRwA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX9n9qZIWPRLjJ
 MpuNLG5r0VffA65ndvs30Zb+14UhpElWtuBmnlBFGw1oAJI/p+gehVtdU32NpvkHrmZPHNxG0TA
 0xLQkG3oKGf24LklgCe46Rn2lMa6rwI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On 26-12-14 15:17:06, Yuanjie Yang wrote:
> Add the Chrontel CH7513 eDP-to-LVDS bridge, which identifies itself
> with the panel ID CHR 0x408c, to the list of known eDP panels so that it
> gets the generic delays instead of the conservative defaults.
> 
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

Append the EDID to the commit message, like the latest commits.
