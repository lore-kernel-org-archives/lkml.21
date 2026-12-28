Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476788;
	b=CAzNdfmU25LWzJaWxsb9zIvi6Rt3VrqPZ0jBw5rqxb1xzQvR3QXot93mXFUUs8qYXdCX
	 h0DQ6s0s3mxQf5C+nKJcp+JfHIOBI3XaDTraRrFjarC8g07TvH+xrqrqMqFfP2isCGPgn
	 kN1jmcu1EdIFOCWztQABhDibye3/zXyicLDevaNBJIZQbRpupm93L2FLJY94txxqP3hxD
	 4/2izWfn5TJIm9czuEPf2C6HV24T0zsGUbb5niLSt1OitCkMdMnxv9VXACeiBRKT57e63
	 AccwoIL2D5bhe3xbcjPC8nPECuH3BO0aRPEIIb6a+E4RjLXbM/ETyQT+f7wHFGAofBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iuZZJPKgpDHSCwauF9jAuv2/qqWRAy8y6DcwyDB2YUA=;
	b=VYELCrA9RSF4EZ9YGTfoBsPrVCKI3jFga2xIIPTXz4O98XlSGjcbfeXt7iDYb19WFr9v
	 zlLPrZr+hu9pnVgZna8ZJEtP7JcR+uX2wZpsje8OuNE4gI5WHA0PuO5XGPlE37OQMVOdk
	 Cr1IPxNl6ZnAFLkjbOVMSfozOZfuo8f2tWoDrelIOVZU96Snf61KpPJDPd7AeHKK7fzSq
	 XyApUjAwHbbeBBsqDCE27+JnQf0VOcVhqc0Xz3pomxCkIUeETR7FdfgKuI6uLbDfM4cOP
	 IFaAF61hVR2MRtaPr3UegIXNl6nXROrD0lNcdadoDmNTN8V2Pjkb4PKd557f2MBvKuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ez4ffxwr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PSyW3dkY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58FAE606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58FAE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ez4ffxwr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PSyW3dkY
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFkD3n2579320
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:53:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iuZZJPKgpDHSCwauF9jAuv2/qqWRAy8y6DcwyDB2YUA=; b=Ez4ffxwr/mGoi7bV
	Da8BtotFZtPinqRXuBhB2q/j7wma137ZNJ75Asw93QcVm2Rj829mZgEvWHI3pHUz
	XuHBYQfrYr2X+1Ji4m+pVr6Lo7h6kw2ti2GumVTOr5VFYTJiiri6bBVNTTowA+a/
	FvpYz1kKpdyF6wDCPEiN/eMOzN6v9xI0DZ2OoGlzJID/zW6dc3cdc4mcIDZfR4Pd
	0L68yCLFqHTxvUKs6mnSdGiJW6YYrfhriFatyXvjX0lZcEYcJZaNiSyiQHl9aPTe
	/ByWPDzp1Omsoe5x9N8tpHmOrnHRbuLpJhtgoyoV9r4yZQ2I9i4gkUnrnWjZ0RTP
	rv8H3g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9wsda-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:53:06 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93cb7f9bb86so1115628385a.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798476785; x=1799081585; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iuZZJPKgpDHSCwauF9jAuv2/qqWRAy8y6DcwyDB2YUA=;
        b=PSyW3dkYVqjdmzgpWDsHxMD6fQi+75FAz7s+WDDgFpofuM4DVHf5lBTNcaPIK+/qDW
         Y4QI8XVwMFWRtb0UhC6tRW1mm0uOFAiKayb2kw0ryYZBAeS4q0WP5eLctNFn8Dnao9iy
         /SQBdc/qhk/s9l809aLoGRzOnvjI3cfDqtiHPFohdBFwel3IfeOS1ix72MtHtSv39JTv
         /2FDiRMv4y/7w2xYtZS0PRr/mq5T5NEwylfAHPkYqbZmUPVl0d6VxmM7v5InEom54Nwk
         grA3ltUKT+qnuJC6RlHDQRLa0IfeoSuohAaae+dPYEMdp5MSXtHOdTIAJkOklGcRNUxr
         dxSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476785; x=1799081585;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iuZZJPKgpDHSCwauF9jAuv2/qqWRAy8y6DcwyDB2YUA=;
        b=YkCtGg18/lPJ71OsnYVQtPItEp3vOlv/LAgFgtEXwH11K8PHdXWEFoA9kChFnqag7c
         ZDZUvk6z0aju3+kE8pujOqBFvYluyXBqHvy1xwfVTGWaaNJjMkZNNME/2/DskdU/5w5J
         Huar+vjWC8y12zQMA8HcE5sDj/5P7uEO+2h28xLE2GCoZD74eYNtwtsH6L59YVRtUNfi
         p8GKlLnrrXt1mkrPmRWuUv2RsBhSTZ5oYSn+mWL4a8pP0ioNt5GIrDrIrHnzdwuAa9fe
         BfiLeRlllSTOV+RonYzZC1IHNQaTug+Q0qwsqoMFNvqcJMXtPGIpjzVxQ4LPGXKvQvw/
         I7uw==
X-Forwarded-Encrypted: i=1; AL+hErF8GvLGSPFC/eRWfhsr2cKFXBjVjNxbNxtta76Wm4HnFyv+kDtXaXUPWnTj0lq9DH3SuD+G2+DAmE5w3+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uExw7YSCWvKHAgE78DJPx1iFvN2bBZVpeG4UusiX7iAfb9sI2lE
	3170cvQ3mqrrAwASAL9LCky/E+0+n4pCkKZMdySum6PCT5ToWQ2HId4KL+fXnC76huq3FyBfoky
	hfCqWY3CVfj4uxpsmAQXV6+fd4CIi5Y6wUoWtTQbW+tQpplpEDxeSK2CH1YN6AmtmR9k=
X-Gm-Gg: AZFdTZeBssPgu0NTOUnuTRZJZ/9+t23dp2/GyH35OGJc0NAsVbOPx5Dw90AbKFgW4cu
	S5+wwFjAQYMCZ2kq/eETVgKRJL3/iCHAdhpyt1ZYbtr8hK6B3fvvlRtcWelxbaSryDSyZnJMaA0
	CjgdaI9C7Rbz7Mq3QSzGwv+4C5SRaRgbAtm9K9Rf/Ov+7hvdnyszdOPSCXSG0UsD5UTZWf5MnKg
	vKRF3Q7eg0a7M33WA4jAFfzJOSoktVSjsv9fvljHMQ+2/jQkOJ6O0tlDgn8DE7RBC2mBhtv22Sq
	PU+8547KdlTRPXQaBXhTmF25R0yA1NQhQKm05QbeZSW3H/E37qQTckSKH58h/JPx4F+cES4v6ty
	4LOkw2DS1XoayulfojlcSxE1X7dsF0BT1kQZl3vb0ty8G66OrylNDplPCLxAmLWtmJvRWFsB3uB
	UtZvKZAFJdFbfNowVK0Yd81KfGlxhG5qYRNaTmbhbA6rHcgU1GU27Zjk4ppBzUEao1Nb7KvTh7g
	BJor14=
X-Received: by 2002:a05:620a:a705:b0:949:73f3:843 with SMTP id af79cd13be357-9562c4db86cmr2770766685a.74.1798476785440;
        Mon, 28 Dec 2026 08:53:05 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:949:73f3:843 with SMTP id af79cd13be357-9562c4db86cmr2770762685a.74.1798476784927;
        Mon, 28 Dec 2026 08:53:04 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm35413626f8f.11.2026.12.28.08.53.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:53:04 -0800 (PST)
Date: Mon, 28 Dec 2026 17:53:02 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Jianping Li <jianping.li@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] misc: fastrpc: add UAPI flags for extended IOVA
 mapping
Message-ID: <azKT7rGR28l-BUPo@tern>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-4-5dca3aa2c2d3@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261007-extended-mapping-v2-4-5dca3aa2c2d3@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b3293f2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=G1Z-9kc-5AjfLdkYsBkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: RIZsk0uVQ4n4YbPJtzccOSz0CEHodyrA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2NiBTYWx0ZWRfXzXd8dQtxaRny
 dRGLDgaHQvJOASSw19eDMs8HJrBRYPFVJ7syF7iaJBMaiLrg5iXbNpSAr70dliamdnwW3m0djsp
 gH3TInma2W3GHKHrlHjKS7h9I13qzYghgm9OhqkB0XhLjy5B/a7BjafhqXngNQZMYuGIlfBHw/q
 p5zxHs6HXaMwLrrsL67FYxYYVlHCcE9JxX1u6K1Ksba+vL1KUnx7x+ehk7kssjohYCYPK8zFiDB
 b5K2Ut36iBRSvQwRjAYjXafTWaHAuAPu4jVGyjKwa6qpXZFRPylZje0g6k9NovRye8oBQfZkzHg
 wslxHq9c7rLW5vVUbhS1zEcHLsarp7D9ODn5/Sqi1eWzEmllU5iz99+7jDTGGHrBqNB1KgvThC/
 7loeNuTQtn2iUJraDBLr5rhqL7WjNcogViEGlfrK5eJ5K+8HfKLOYxl9fal3yXtd67ZO6DYFJJ3
 R3wrW8dJKfplc8pvWUA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2NiBTYWx0ZWRfX8vZvKCKmqHmE
 igrdGQhNTWlOvVLNRrbBbbqZFlYAEwVEjKHsKNjIWiXNUXtS+kZ2Uqs1THZ8nhpCG/GfVmIB5A6
 EbatdvXxkIYJK46Xo5GWS4uz29SIfs4=
X-Proofpoint-GUID: RIZsk0uVQ4n4YbPJtzccOSz0CEHodyrA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280066

Hi Vinayak,

On Wed, Oct 07, 2026 at 05:07:51PM +0530, Vinayak Katoch wrote:
[...]
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
[...]
> @@ -252,6 +257,7 @@ struct fastrpc_map {
>  	u64 len;
>  	u64 raddr;
>  	u32 attr;
> +	u32 flags;
[...]

While rebasing this series on v7.4, I hit a conflict between this patch
and f116b7202308 ("misc: fastrpc: avoid duplicate DMA mappings in
fastrpc_create_maps()"), which was merged after you posted v2.

Both add a "flags" field to struct fastrpc_map, but with different
meanings: v7.4 uses it for the internal FASTRPC_MAP_DMA_HANDLE flag,
while this patch stores the flags from userspace in it and compares
them when looking up an existing map. The two uses need to be kept
apart, otherwise the comparison defeats the fix in f116b7202308, and
userspace could set the internal flag.

For my rebase, I made the lookup only compare whether the maps are
regular or extended, and only stored the two new extended flags from
userspace. This is only build-tested, but I can share the patch if it
helps for v3.

Best,
- Loïc
