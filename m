Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222749;
	b=o7GXf/Qd08BgERUcbkJDIovx+xeSx3c8LdBXy/n4pNn/D7qxN2Jl3mIx7K0RdxTguzIY
	 KgdFZAlt3pVXW8XvMOSbHQJrybP/oSzZzV7JUcGCLTCMJGxqQeF9dASI6moRwAiB4F7Nx
	 8D36i0PmyxrSNXJXVORsVON/onGUKt/JIs0jARtY7GdcXN+yFQkbR46JplGb3V1R9IlDd
	 Sxl+GBL9W7Uc6wCaTtFDsDwOH4hYnQmzzvJppu7XiuRPG1pafFwegitWucGYQcxTFClk7
	 vWCqXjRKYxnMbOMk9o1E6Ai30lUhMWcNwd47+ERnTyZ9hDXKGRnUtqrxmTj2qB+LKxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KLqqJUoQioKM3Bx6kavIr6C49cNmDoae8Mec/7IEuJ8=;
	b=bk23qOH9ajA8EXVKGzT6UsYgV8JYLgDosh3jtgO1YkN4d4lwcWyBOKPGwPmEDNh15L0X
	 FwGBcjeO+B72yhSjYBBy6SCHAqTUcSbY00dVSIC4KAOOrLt1SuAU3H8snIsQCSjINKUgT
	 W55IjI/8iN0lOt8wJtlkCNt3G4dtIJp4BYubYhXy53yIzQYaNJyYNVw3KU5N2354B905Y
	 p5prnegwRC4ZsO28hzTf64ZQt1mzTrT41iZ58tnUofXvkFEkcOX+f+MCrwaIcXkDd3cPK
	 wpsc2xhj7sHICykpm1JQrtNANQhxKIVYXRhdks7iVF2MwLveulw6eAJcGCk3IOd+kvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gTWSlBPH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSblaPnS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524A6606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524A6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gTWSlBPH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSblaPnS
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1Ues977862
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:19:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=KLqqJUoQioKM3Bx6kavIr6C4
	9cNmDoae8Mec/7IEuJ8=; b=gTWSlBPHc6Rn7PgWTe/1sbIKEve0frEXfoe+zD7D
	/GDWVKJVYCBtvLwKeiAfjTAaram5Ow7OiW+amIULrhTn60nPdPeL37bfrCqu+tUv
	pBR4wJEMHI9psYRiOemhgDXsa1rUXn5Q8ADXoDuM25sLsySUJf8DbO3yYcvwzDDI
	/DLl2PqRG8lW3F0g+kCnTNZY/Pe+ZYQNdqZg9TeDN7dFjDldmEuDFUS2Wj7mXZEC
	UUXxm+1/XXzUWRtV2HS7TNFmc8JgnytTesg9uZRNl/LmULhk4Gn+psTeE6Ab9CzD
	KB6k6xJvP8r+npRPO6187hFXWH3VSBo1XFPHw/7iKQz48Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js86bapr0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:19:08 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9545d18b186so17125185a.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798222747; x=1798827547; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KLqqJUoQioKM3Bx6kavIr6C49cNmDoae8Mec/7IEuJ8=;
        b=MSblaPnSL2A3ADbGmIC5kj6uR+UkvvRbIA2ghC+V6JP/66RAdLqHgfrWDYlv7I8EBQ
         JeYU9eqLs5g/eL/V6E3ASkdFHgmKsdx6POp6l9nDfxUKWkXiS0I5ETuhhBsHOuy21FJA
         Rqv64BHokG1h1H4A7zxpQbVXJ0epcp3Gr0exuDSEcdxZFpm0V13CGNl9BTABx7++3Bk/
         ZpG3V9x4NaSFviu66jcSIpiLvkRfyP/vg3bVfj0sf3XtwwJAJ7vOp+QKqscFpkNfjqRG
         kqEjXAP7DCWr0d6lQowVKC79rYYAXqWN6QrXt3OzfaG2Lz3F5MEKKJ6PZnJfyheyQeYX
         CiyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222747; x=1798827547;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KLqqJUoQioKM3Bx6kavIr6C49cNmDoae8Mec/7IEuJ8=;
        b=JATsqbzhUHvqHmYXUkOfNNFn38EXZHbKHw3I0YSYDKXAh0kMybV3wMaIWFqPODbUc2
         05Kmn9EVSDHRrxXmC0r7GDd1SX0bJJcQQHlMzNXyAWuj0FDpwjRgq9L2/b206h8lNQDk
         v6mQ63/pPQtTKeQCfVa2k/EmZsJcA9uFM6lGM1xEdZ05F4kPa52dMPYdvvL/JuAa1k43
         Ea4E9Cqp+gxOVVMnGggHvlLSViUqf8Q7PraBQXTjD4vc7vxX3LyCJRv1pUiIsBPIf1Z2
         GOCxckv+pmbTWeupSdX/d08vy6fYd8Tviku9Tsuj0QbdwOKZh1XyLTL83VSd3IZiw84u
         fa0A==
X-Forwarded-Encrypted: i=1; AL+hErEzoCtbd0qHOxiMuF940kmBtbTRhF/0xYCSMva/jrC3PFc1GhII/geGmFuXtqhK2GGw0y8NIpT2kT2oNQ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwDW6Es8iDD7plzyKIZowdLaUUrhWaE4823j9DyfUN4+EO+Xa8
	lEUlljagRhK5YCmwxtAMKfs1MKpT8uPONbaXY+wlE1Fy9VGrKO69VitPFP6DSgcsPKjlqwkyrV5
	j7n5l+fHbEMZynVJiRyH6isNBlzWSxepfdMOe34bt1kL8oVp5eXd90d4c75VwZo6iJNw=
X-Gm-Gg: AZFdTZfDDA8Strb+GsVAr9TpGWHx0CAEeN9qe4dUEaxFK/OoTBTPpsjzbJ7XMl8KlwV
	0WImsh2ESQkc1WYE/g81cBF9jqU38CqNKstcnybnNOweGU9GpoueKzssyXjXqCZy4JAZ2loBLHO
	mb85D1w5SqrCSRf41lP4lpNJNaGZ2KEJ+mH0RSbQ0Zs4bOYs3ur50WAA1FuNcOOEby161yc40WT
	gliXxCrO1TWmnyiYCjOJ9ae/WXMk/SfCVrvyznYHENW0xpgZOAzQMW0tVAkP11bIkpFSACJ4kgJ
	C8KeluHG+Vi4t5KfP9comX3peMulTORT725uixm+tV09LbDitCOaW+/FM42AnXso35fY+zHs/i5
	dzxbmimqKZseMoTZgQF9ZKbtnZkfTN7OWZ7kJmC2qVg3tm2ZHLEX7/26KfsERJjdJq3YJ0tv92G
	FUNEauq9Lk+iQ1gM6fglWi6AOTZt5dr7UNXXubvqmzqQ5gMSJRUwlZezr/U1ge1wfKmn2JgpMF
X-Received: by 2002:a05:620a:f03:b0:93e:c12c:f147 with SMTP id af79cd13be357-9562c0043f2mr2388959185a.81.1798222747536;
        Fri, 25 Dec 2026 10:19:07 -0800 (PST)
X-Received: by 2002:a05:620a:f03:b0:93e:c12c:f147 with SMTP id af79cd13be357-9562c0043f2mr2388955885a.81.1798222747143;
        Fri, 25 Dec 2026 10:19:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c2557cf846sm25698761fa.23.2026.12.25.10.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:19:04 -0800 (PST)
Date: Fri, 25 Dec 2026 20:19:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Liviu Nicoara <lnicoara@thinkoid.org>, Burke Cates <burke.cates@gmail.com>,
        Simona Vetter <simona@ffwll.ch>, David Airlie <airlied@gmail.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, robin.clark@oss.qualcomm.com,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Dmitry Baryshkov <lumag@kernel.org>, Xilin Wu <sophon@radxa.com>,
        Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Message-ID: <3jhunpvvr44j5ubthy56j2yktvgbodhyibcrz65expluomeli4@sqlk65pwhkko>
References: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
 <20261224232857.5670-1-lnicoara@thinkoid.org>
 <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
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
In-Reply-To: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX2Z4TFYPhPb1y
 sw0vmCKYhAAUmCqX58a2DtXhxFSu6rfprdpPgQeULKkz402fNM5XDisWJKer8SJyeXDf/rBWCA0
 +Xe0+IhJKbHLJBpOWNHHvx9OxfKkiVw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX4uI5LvxFE0o2
 S6VqdZobAjXdaLchVhCtw+GCJy9tV2TXyR7eydHYkVacZTx92brIt5txH2Q7VvfRsx1LDLG39aw
 l0gmVDpRVq1lwV07TmezG/n/7OyFujEGr2de7ZcKPc1xd51o2JBrmyDI/fsuX/Aakn5JDBCZbpA
 cWWcao0qcPyE0cX+iTN971R1WpHFH2zQm6ab1Wn926WHppl7vGHcJ+XEFSGOoV6dmATZg8ZmIzS
 wEmn3z5Qg6Jk+wnwZrvabNYFg+CbhXjXRuJ5quz5cVtkVlW7GH4VytKnqZ8kvv5Ff9b2+09fd7A
 nLqcSljFxdSJQU+/3zIsIwKyijnwX6Y67/KAeAoj/NbDOHp8GmKJL74OAz4V3CuLE/pg4At+NFu
 xiuGnM/jwTnB9e9l56+YptaHuNZmORpks/gXPh91phL3O46y3FuG+bAbQb1U7edU2H1DhdWReIP
 v/0IrnQqFG6jKkGdf7g==
X-Proofpoint-ORIG-GUID: FY3zTnD9Zt52Pe-U4ZbpooOYt91-rcK0
X-Authority-Analysis: v=2.4 cv=Cr8q4X4D c=1 sm=1 tr=0 ts=6b2eb39c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=KOsBq0R2AAAA:8
 a=edmAom6DnboRwdwsD7UA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-GUID: FY3zTnD9Zt52Pe-U4ZbpooOYt91-rcK0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072

On Fri, Dec 25, 2026 at 10:19:25AM +0100, Thorsten Leemhuis wrote:
> On 25.12.26 00:28, Liviu Nicoara wrote:
> > On Fri, 4 Dec 2026 00:58:15 -0800, Burke Cates wrote:
> >> A Tested-by would help if you find the time.
> > 
> > Following up on my earlier status note: the organic
> > disp_cc_mdss_dptx1_link_clk -16 failure has now hit repeatedly on this
> > patched v7.4-rc5 kernel on Dell XPS 13 9345 (X1E80100) during external
> > [...]
> > Tested-by: Liviu Nicoara <lnicoara@thinkoid.org>
> 
> Sadly this missed 7.4 final. Wondering how many people will be affected
> by this -- and if the answer is "likely quite a few or many" I wonder if
> we should we ask the stable team to pick this up rather sooner that later.
> 
> Burke, Liviu, what do you think?

It should head to stable once it is merged to Linus's tree.

-- 
With best wishes
Dmitry
