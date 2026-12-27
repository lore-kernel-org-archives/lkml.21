Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798331600;
	b=IhffTs84MQfJMQWxeA2B1SDXze624L6lnmsYOiePhE41BT7glK6obAbjk0y0BvSWPI1T
	 oC9Q8Yu2mg21+yO70xx0UTVOBpUon66AUoAGuy9PfihKmXZg86IwGK7HGu++9Cw/ZJ4T1
	 ncCQXQf5YC+ybJ5xrDl9XVWD09mNVbCkhOHOGwG1r2LScexIn6PUQh9lUVvjR7tnmp1JT
	 MXsHOWMkcSRAMYvIjUgtmP1VwIbeeXqoIiUtywkIzc7c0AmkeEtxJMEjJNBh6TVCQ9GyA
	 ppi+RtD4bjS6NjpLvYYwQNMKewQxmouW8gl7heAVY8yzl7qssYcQJuuOmr4p93nFeIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798331600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TUrW8oLTW82P9moi8g3yAAGkVDIAEY05x0mo+SsFZO0=;
	b=V1ikjWwqbF8SyMFHZiIOpMiRsDx422Gdgpm235AZIfEhr71nI9w08KW2J8cFf8pfXuYl
	 2qbmsaH4nA4GMPpIzH/qMe3zlI+Yx6UbESgwCgFWHffQobpG+kxHampUemMGwH9KWscQy
	 0+BrE69walWwtejYH+fZ6dRhE1ZGeb5f0ftvldye+TJ7O0pgx3IF2yeeY3GsnXqkYS46Q
	 d3krDP4yM9RZqZy14LvrzPfOu7mxCpeYledrgo7mJctG1aahU4A78O7K0HfxyNUif+X/a
	 JF0a45CefkMTwgfv/3e3Q34IL7rFTZ/nRbOoMAgAtxWV3D9yggC869AQ3BweXFTsRBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a+FVYvQw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZH4X/83Y";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5B6606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B5B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a+FVYvQw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZH4X/83Y
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQMaSMT156501
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:33:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=TUrW8oLTW82P9moi8g3yAAGk
	VDIAEY05x0mo+SsFZO0=; b=a+FVYvQw2cj0qYw1s/YTtg9JR6oSwLbc+sDYgweQ
	qobzfH92A7Nty7NN8eQRJSF6bP+gU5vzY9YZ9wtwh3eB6JSQdJAkBMkr8zKHMTk6
	BCm83JbGPuHEufGkxZCeLevwSql57l66kF3XiQ+xlPaZWkN61tFR8RyNbIcbGrax
	1ym7ekMpLXwKYS9io6+RtLsLtSUJlwx+eRr/yMd1d0HsanaK5WzYNT2XEqDsTV6n
	FfJHlzFJNX1UlCdmTdkzVZB/wriinLRMnPjHCOB8FAhVOc3zxrjtIAw5+hJfSaDW
	Bd1V2Bgd/Gt1xLc+DZAuqBpzixlRvp6fIoABxJrD2A7ysQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55yhn0g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:33:17 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93cb7f9bb86so882617885a.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798331597; x=1798936397; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TUrW8oLTW82P9moi8g3yAAGkVDIAEY05x0mo+SsFZO0=;
        b=ZH4X/83Yy6Nl1/c6UDpo2EyXcehWRXiE/+Hsim0RmQWXwaeeRc0SRftToZX7k87kfG
         OQcZVPkUmj95+Hyr/+QZF5kPJ/7zgneQ+fDCBXsFeZZ8z+CeCmi489wIVmaMqrKYxTnP
         pwJeYl2eK09fTMcjCrKGp7+yuUf4sLpzWGQxMMJRqIH98jIz/DkwCLX6wjNyi8qe7n5p
         1rdYdhbFwPxC3IfwHa8gfDhqqvZioSb1XtNHVk4uqHFob7ogU9ZhoJmzCC0F1rk4iASJ
         o/7LE8kouPn/4l7MkzC5vEeyCRf/rLadY3OD1uqLmAOzVXZDRoqfrPPOxlI036Dtlpjh
         mg4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798331597; x=1798936397;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TUrW8oLTW82P9moi8g3yAAGkVDIAEY05x0mo+SsFZO0=;
        b=AY/Ll3u2hoS877U0Gzt+O/Kz1O3gr9WLNtDzfYJI/3OnmREvpPv/Wf/em8RIcu4RpO
         wxxhpl6G3EcWdTYCdeSU7L77BmFJbkprio3bqHMbA3D5pMWq9tvZBwiZGqlr/X/mVmTu
         bG2INP8DpIvHSSmra92l3V1ujxHkC8bnOHUgnt8+q5B8seu+IMp6X9ZrH0r9sUfT6Tf3
         UtF2nbC5QgkayPH4/cOFW0ZHSFNOXvgoPEMxJVRL0urZW4MpdwdhIJ/VkkKqQ6zXsk2i
         ksPS3Hs7NBsGkj2AAYrb544k4g/KFbS6iI8aOLrMvW+9NiDGn1YGBzTQ8UPcY7ru828I
         HPaw==
X-Forwarded-Encrypted: i=1; AL+hErFucplyggO8Jb9T/CVNiIU6V0tKfV8fZGl+g+Jt7oQL9cpBb9FfmiVUCoLD9nPr2hRO/enVd/cgyyCxCN0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb4ETXwkXnFr0BfLO7hpo4ZfkJ9lcd3n+go9+naJ90avPi+nQw
	yB+wD13dA2jYlmbVPZSdYIFtzdwSn8l08j+zoFWGNu5u+fuVnNKVoFIdlkWZPjh+1arFGY476VF
	b2KayuCaLEUYQI5HTYqte7zHoBqOFtMzhqhGiBk+wLNUd2ONeXslt6BIQ+mi9H9MNYgTWKlXHiz
	a6Yg==
X-Gm-Gg: AZFdTZf9H5WJ5laIsk+aV7vumnX7xqQwzQqmA9MTXiZcpEgZEkzUpJhaIAOw7YzfpvK
	8bAC9C91SEqPoHfRUJ4GeyqAKtdyMbc8tvz6plKD4MYV6AQRjUklEnZONzOrGVn8buqyv5OOYzf
	RFWsWjmfp5lje+KSZ1WZd2CwbSm36wypR8F9+axCndOyZYqXOPtNGjHaGn5hABVtMXkpB/XD3HO
	5YOfiT6xt3dW5eS2g/IQJcy+ZNaAuokNCDCLezvLL+KdRaq2BKITuR53dkH+zvTNut8NtjNPzw+
	z+DqR1Zz7KVy1rXR9UHnvSttvCCUhIYglH0dIGZz/SvdIcH4rsA7oGtKNcfeT9oI8+E9DO9vdcM
	8MLvV84C+yA0rf5v5cI+MEKyjxFDQbh+8GEvHSBjN4sHYpKtM3W8bxLPMdn1FFc7irsmGuVF31E
	DKXJtEekT41snGG+9VaBjwjRaYt0jFHovkVI1ZkcSQp0kUlgHZ7mOcarNlxilF6U4yXAdbq0oI
X-Received: by 2002:a05:620a:258b:b0:954:9838:2264 with SMTP id af79cd13be357-9562b26849fmr3042173385a.13.1798331597333;
        Sat, 26 Dec 2026 16:33:17 -0800 (PST)
X-Received: by 2002:a05:620a:258b:b0:954:9838:2264 with SMTP id af79cd13be357-9562b26849fmr3042170585a.13.1798331596861;
        Sat, 26 Dec 2026 16:33:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6842sm4364571e87.6.2026.12.26.16.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 16:33:15 -0800 (PST)
Date: Sun, 27 Dec 2026 02:33:13 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>,
        Andrey Derkach <gabin278@gmail.com>, Gray David <3059305632@qq.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] misc: fastrpc: fix use-after-free of fastrpc_user
 in dma-buf ops
Message-ID: <x4rwohrpplgly7gdyin3excdjszfq33omecq6flzhfftqi7flz@5inlze6on7wp>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
 <20261213144138.99522-2-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213144138.99522-2-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAwMSBTYWx0ZWRfX9BDWUIhWajrk
 NHRfjnn7V/ft19PQmDvAKhTN6eQZ4R/+afsOxYPqkW4hn+/OYCDNdWRIcdvUoox7LgWS17B4LC/
 UTV7hQ2xwdxoyZN2ksD5NSofYFxsZlg=
X-Proofpoint-ORIG-GUID: 9Arfwke6mYX2CxiNUfok1XsiS4uvk9ap
X-Proofpoint-GUID: 9Arfwke6mYX2CxiNUfok1XsiS4uvk9ap
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b305cce cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=WpZiZIXuInD2bgGw8VAA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAwMSBTYWx0ZWRfX+5+RU6YIV/44
 GDzcqJaJrJpwY8akCboWcJSi53GsiUiMGwQOpPuNdks6w2CdV8WYpxCAtfHj9R0vacbZLSoZszj
 5g0l/Pz95UoXvq39JSNvqvG1sHmHZ7gc18YO4lVWoevUSJkJeTBtZwgwLDXLhP9l+CLjN17y7gR
 nLbpwobJEqgUKAnET8st50Upj2Di3y/oyLRXYOomyZd0OFtjYk9OjpCZ0TzWBNr5sx02yevqBHN
 LgqM0qg+OLyc/2U7J7BHaDAevTmfX5sRiB6t+Wy7r+bXKeND0EGyHYkQUnsOkYlzhBZZHuweZHg
 MCPw7IrXx4TAcWwIcNiXGpGuVQpDQ3ZDsDCxL8JXqupubNeOSQ8uj3JEYZTnqljnwnOhoheaV3n
 UjmbbP48F+kLjZg4bhVvFJPhu5mX9XMiVR4dRiT2ciONQA6SLtLsXCh6WW6Hdd/7VMQpxt3Utt7
 JAQKuTjuNn7xM5ja88w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270001

On Sun, Dec 13, 2026 at 10:41:37PM +0800, Shawn Guo wrote:
> A buffer allocated with FASTRPC_IOCTL_ALLOC_DMA_BUFF is exported as a
> dma-buf that can outlive the fastrpc file it was allocated from, but
> it holds no reference on that file's fastrpc_user. The dma-buf
> release, attach and mmap ops nevertheless dereference buf->fl->cctx
> to strip the SID bits from the DSP address. If the fastrpc fd is
> closed first, e.g. when the remoteproc is stopped, the dma-buf release
> reads freed memory:
> 
>   Unable to handle kernel NULL pointer dereference at virtual address 00000000000005e9
>   ...
>   Workqueue: events delayed_fput
>   pc : fastrpc_release+0x34/0x70 [fastrpc]
>   lr : dma_buf_release+0x40/0xa0
>   Call trace:
>    fastrpc_release+0x34/0x70 [fastrpc] (P)
>    dma_buf_release+0x40/0xa0
>    dentry_kill+0xec/0x2d4
>    finish_dput+0x1c/0x90
>    dput+0x3c/0x40
>    __fput+0x110/0x2f0
>    delayed_fput+0x4c/0x68
> 
> Taking a reference on fastrpc_user from the dma-buf would create a
> cycle, as fl->maps can hold the same dma-buf and is only released when
> fastrpc_user is freed. Instead, save the handle returned by
> dma_alloc_coherent() in the buffer and use it in the DMA API calls, so
> that the dma-buf ops no longer need fastrpc_user. Remove
> fastrpc_ipa_to_dma_addr(), which has no users left.
> 
> The crash was seen once on Nord Ride when stopping the ADSP remoteproc,
> among many test cycles. Whether it happens depends on the dma-buf being
> released after the fastrpc fd and on the freed fastrpc_user having been
> reused.
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Tested-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com> # SM8150 HDK
-- 
With best wishes
Dmitry
