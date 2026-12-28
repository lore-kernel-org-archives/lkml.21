Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480232;
	b=tn/a5OChbGTdlikFhYAeDkC60xVEqx1OCKDjBUVRlDPgDg0FCqO35z3sOZonGIn/H+pG
	 ksWq8f6YTLcpED2YQu3xVO3mLOvGq0B3xdpQsNtJCU6MC5E1x6IfbTI75zQ7mDp220gVf
	 +cpH6bGYoxWxXpeO+XmzhZQphBXeiCjV6uuOiGJLAzW1G1jLDRmN3INm9V7n0ONRfP/d4
	 Lbtl3WbtJKXKAvWElvebjLZyEGg2sbnFtDTMJwyXKDTpXZQS/rnGtjMD5onm79LS/JVDU
	 hRKQOw4/2NhUI05E8MNBI7MpAU1c94IOW6DUqcNzBxJZs/M5sEUF5sdcY90QwsK13DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6g7V3istbAgsO6UGOyrqP6UCCoa4iKhSexZf3YQWaqI=;
	b=1mRBKHKXzVVy4txEBSBZdAM4LXhu86bo08Ktvo5/6wpoa4BgH0ejx69GrXvBTV7Yv7Ii
	 r86psy1nHsDGcdRZKREUhUZrmmMd5O71egvceUh1AYvjgFFUu2pnXm2JxTY9GiMrvmGb/
	 /hLEZrpDi32uXSfwdlkjApEwrXC69T9vlQfuVXy5UbVWovLRwqTX2iClXzH7gWg28GefK
	 YygcnpT/6QD7gotDL8Oz/chUWlcWFI8unjkOHMXX2GpShdB6R+wgtFqu017YvsTyi7g7o
	 tA3c4GoStJLSsJR9YAy6VWgmCYBEeVwv+9MHXz6K6PNWTHJKTrli118lIKdic/2MLFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH8umOpC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQq97vTW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FB5606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95FB5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH8umOpC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQq97vTW
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSHCe0E3855174
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:50:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6g7V3istbAgsO6UGOyrqP6UCCoa4iKhSexZf3YQWaqI=; b=DH8umOpChcArBSj5
	koT+vxRiabpi9ymgt8dNsWq7XZn5ESamtQDl2+YRVLyx4eznsm4tnEYI4lvwZ/N1
	a8fQKoW+HfqN3a3WXUe2d4aztB2FZ0wQG7VDTl2+bk0bxtsxSZLibksSBqv+wS7k
	cwHfVccpxiqjOuRLnIe93i8c2TTkIKpyP2J7+rxodZ+ZGQI0B7Ji0Z0hlhs7DzzH
	mmvFsiMJpHFNxr+muEFlzaWf7ptxvwWikHBAZlqYA2xaJM8xQWL2/mYEGXC6Yn6D
	5MvNtbnkuULLdA2NG/AzTFpf6jNf/OeBZ9eJey/GoEsUoPT7l53MRsyBReayk6fi
	hZSOuQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd03g0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:50:30 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95275a70b81so1037062985a.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798480230; x=1799085030; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6g7V3istbAgsO6UGOyrqP6UCCoa4iKhSexZf3YQWaqI=;
        b=kQq97vTWFVfZAMxDhq+37OLog2DZdRLoX4r+E+K4vyRqCJRbZrEiVnUpcjIyqwGO1M
         4P/1ClMMqWO7Ya6kiTf6Bz5V2ZeCC9t9IlrRC6/1Oid0b7GUgQiPLQTUiX7/Oh1JbhNz
         1G4NyBTAn2J8++TrJ6VNHh4Mt0DcFKJlZAnstVDmGGEEyLzmiR/TQuniYZI0yP+dya53
         9dJ/xCMHOcEx3tl5zK1ti4IwfQirnfjLj81ng2CCTwSdeJMT7/a6JccHaO1+e/Lbyl29
         EPe7ud9GpBDA9vpRxo6ICgf43Yin+GRrUg6sKN1gVBBaRDVxsWkVvaN0+yaY0/5UgX5c
         mnmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480230; x=1799085030;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6g7V3istbAgsO6UGOyrqP6UCCoa4iKhSexZf3YQWaqI=;
        b=k8o5FeG36xNBhcLjOaSIF0cGhPi6iomCnEZ6OWBnT9tW91Df8vaZNQ8IF+w2NRNi3F
         ezBTJbYrfbts7ZsfkppNnaIY5ttPZzdSRhubxcPBeAC7CoYiiUFwfNvIS+D8wxWM6QXz
         7Nb4MQz9Ea1FLJbbL1UNuliFsb1iTjcH/bNUajNWN8LF6Fj6RFLWlkhlzOGyTo5RKxgp
         b38nmCK76zFQUa7U3T3V5RhIeKun+USPK3DNDLf0def8Oo7OvDS+SqPL/t1OszphWRAg
         +ZkHb8qfA3PyvzIn/ClEyDfHKvEQbkUwVWHs9OA0QkhDKqEZSn8vSUavRzjW75UIUzbJ
         wJ5g==
X-Forwarded-Encrypted: i=1; AL+hErEj+g/mxV8gZ9+gT7PdU90LEn7re/GgA6lWMduCta8J5s3iADsiStsWGJkKL9l9hS1fprT55XkUuK2SieI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZoTgAbeaEQ689yZUzmfEc2pBtcQiiVjmDBuF3blqQX8VEAvgo
	Lru4cHDUjLAM4IzcowV1++9l5w0sclEBKlTMlwF6DBMe664n2FkRamWTrIjL4QvoRJH2bcTfw6w
	DldswiH9XBpanfho3YPjcTfskke8Jko1AXNFquc7uepx+/SnoM5EUV3yHsr5dK3XVDCY=
X-Gm-Gg: AZFdTZfCvsIt/khA8a0xsoljySSnwfemE0e0PRdog/upeZe0F5Yqf6yNd8X/llqoP91
	Koi6SLj9C/Cb9etGBK2LtNA2a3hqwaYsa9j2cqqrxv4IjF+uxOx1AtYjrnw89UGzD+x+nJoH9rx
	64YlaAvKSEFe9gYEyr4hb0nSRKmvkf1CNmxbvAqDvGER2gUQMAFUo3X+BN5oiQsMSg9QOHb23YZ
	l/joFNzLklI0Llw5Z9mwjHAn28s5+frfUQ92SGRbGFsWkATMWlV/KCKesoKC9WcQ5mFcnusFBjs
	/PFinbNKWrYsDicrS9TALxvuC8TOGWbI1RE3WuQPm/s18hLRsY2wdq/7u4Pndh3vgTVTLCPorEv
	FF3WpuTzwRXDHHxRPy7eR5yY7V3/2FUTsNW5nflSckw19UfVH07tNmyIDu/F/IODDa7HJKYmZxC
	bxcs9iozeZX+zkhSylvjVMNSY0AFkOExVkXPtQF+AQYsGF67EAkPFRKrhHAHgEIKdIbmt0bzoC
X-Received: by 2002:a05:620a:46a1:b0:953:ee28:6ef2 with SMTP id af79cd13be357-955a2924816mr3822359585a.34.1798480229792;
        Mon, 28 Dec 2026 09:50:29 -0800 (PST)
X-Received: by 2002:a05:620a:46a1:b0:953:ee28:6ef2 with SMTP id af79cd13be357-955a2924816mr3822353885a.34.1798480229263;
        Mon, 28 Dec 2026 09:50:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5f8815ae7sm1125532e87.15.2026.12.28.09.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:50:28 -0800 (PST)
Date: Mon, 28 Dec 2026 19:50:26 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
Cc: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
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
Message-ID: <neuqvai7mfapb2pjaq2wlimcoeeautvx54xbjqhcl72fo32krr@rkyfdnxu5dbg>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-4-5dca3aa2c2d3@oss.qualcomm.com>
 <azKT7rGR28l-BUPo@tern>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <azKT7rGR28l-BUPo@tern>
X-Proofpoint-ORIG-GUID: 6HmUh_1fmZBQAtIH04k0OX7J_Nueqjsi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2OSBTYWx0ZWRfX9cEbd0FFNkHn
 jqRKamj1w9lHGhy5kl6auaPMObmFcjtxT5IgCj1256/CjQoxM2syFcDSjRJlAKYHkWf25QYrLOG
 lHr8BmdmYyXg27G+01nqzUIy0ULr1Ro=
X-Proofpoint-GUID: 6HmUh_1fmZBQAtIH04k0OX7J_Nueqjsi
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b32a166 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=4DS3thZWZz4h6HPJQIMA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2OSBTYWx0ZWRfX0H8G6rDbow0W
 9KGdRzHjIJnJe/5uyqnA9t/3AZjmDYL5iycQDiHF+fzLTsU9msFpJjLLyarfbgFZ40d/JqXbv0N
 OTFCQ2fkDXxI8SHmhDrny6Hj2rFGmdGFciRFgv178FxmcZYA0baKwUeykPnqADLfFUtS9LiIkqG
 g7+A6nRbu//JYonauf/51r8NE6xh2NfI7aRAPagjCe7IYm23fAMIasQznCDpAaslZHP8b+tz+JH
 s4iPS66kOnsoS9wmlvZ3M5iIpoWg3/+EwkZd24o3lyCPBaJMg4zdmxudVIQ7uNU9UsHB+2Zfkb8
 evyKQsczE8xKfdwcPiratEcv3ZVfd+1IOIs4l4kIrm9eZPzXf2h+RZMWx9LEEx8zVMJvG7F4C7W
 p6mDoIg9O8uxSer/nFvCTwLFtbGWnKQYxH7mGZhCJyOWJ/Q6dmo2czZUfqlKSANcfPgncXS58He
 uVvsey+jg9ElUqTl6NQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280069

On Mon, Dec 28, 2026 at 05:53:02PM +0100, Loïc Minier wrote:
> Hi Vinayak,
> 
> On Wed, Oct 07, 2026 at 05:07:51PM +0530, Vinayak Katoch wrote:
> [...]
> > --- a/drivers/misc/fastrpc.c
> > +++ b/drivers/misc/fastrpc.c
> [...]
> > @@ -252,6 +257,7 @@ struct fastrpc_map {
> >  	u64 len;
> >  	u64 raddr;
> >  	u32 attr;
> > +	u32 flags;
> [...]
> 
> While rebasing this series on v7.4, I hit a conflict between this patch
> and f116b7202308 ("misc: fastrpc: avoid duplicate DMA mappings in
> fastrpc_create_maps()"), which was merged after you posted v2.
> 
> Both add a "flags" field to struct fastrpc_map, but with different
> meanings: v7.4 uses it for the internal FASTRPC_MAP_DMA_HANDLE flag,
> while this patch stores the flags from userspace in it and compares
> them when looking up an existing map. The two uses need to be kept
> apart, otherwise the comparison defeats the fix in f116b7202308, and
> userspace could set the internal flag.
> 
> For my rebase, I made the lookup only compare whether the maps are
> regular or extended, and only stored the two new extended flags from
> userspace. This is only build-tested, but I can share the patch if it
> helps for v3.

I think the current issue is the DT description. This series invents the
addresses just to fulfill what kernel / schema assumes to be required.

-- 
With best wishes
Dmitry
