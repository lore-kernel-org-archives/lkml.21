Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797342055;
	b=OD4UQgAVYcRI9AsB6NE7VOdZ5Gte8EPCyII6fCVk7HpVJKdf4bOzi2LBBkpK1EPEVuVy
	 MarUew6jqwEaBkXAegCKO5hH7jJZ9qi2DYHkDyRfyg4jf+0UGXjezlvaloWTJt9NnwqhK
	 m0xtpPP64k2Z3Jx/WcpYd04xzINI7wT7UxdwFPqy64hZBVwSp5dULT1EPY/47W7YK2XlV
	 8v5y8ngXjJNZ/EbKiArHjLL417YU4GZ/PDgPFvD6PRNJDoc3ggm04L1mDMivADDUKXRMx
	 Y0vCnjjZj8Uef3BMO6g2k4vKVUqa9kTuRFt7QC0Ji3tLmNUZ5lgjPeXwYLeYis1HOWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=;
	b=AaXv5V6zI/TEBkyrGySfgyN7ruOh/SvovDis6EyLjVbbhjOfBgBNrmaAda/by5U8PPDV
	 +0RnlD09/NM6azk859/4zHyS9gidmeCaprNc7WvBGTKX1GG71f5MucdIt1TWfYKyJgLx4
	 FCCr3hv3CsBBJ2nxrXcserJSWvi7Ofd8sPOtBdYb6YtmSBOvOgmsv7kR6lRqz5Xltcf0G
	 VWNjV61wuyf+6pKynVyXsBetoMvb4lCOF5KClrzLjo8Dgoic6lfLR5zrIuRzk17rZt07M
	 qEHq8lF0Cw9T96Knob+GnYxXGdON9w2tx+zrxBYvoRHE4MbS4XQu7x09LRNeEhAl95g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JV2OMeoa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AoYhVP22;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E97F606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E97F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JV2OMeoa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AoYhVP22
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD14B73191560
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:40:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=; b=JV2OMeoaz1ic3q3z
	+G5vD06nAAhIbC25vmyAgqspnZhJxmJL1nRGggATh3GPArzXFaKIYQEuvk1oOp+L
	/p2ziluEmkswuW1I34u74FFB4IBALidA5q2M2IGt7Arn1aLnkILyZjuDxckZsZ+S
	fTJzlZTvljOn0euJslyNB2H4G5txQn0Hq1rUdC5JHjz5janMZT0F+U35yQZTO9+y
	ZbOoU1+svMwaLeQhU2wk9NUZtjZPQyrIO3LDlehhn1uW67G5qrmBrPZuDPMGV0xH
	9aPeR52a2niiOdg8+nnnDkUrmCs/wftaROr3bnuYI7Nlk+O4LUYJ9eBVyaNHBBOc
	KkDa2A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1mmm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:40:53 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so1053061a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:40:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797342053; cv=none;
        d=google.com; s=arc-20260327;
        b=NoSQqCv2NK8UdDG7gy935nZvvTYHYwFR31dwG51h6qhUfwN7q4YBek5MSVcUZxDmTD
         LDFZsI7N8YgjrBYdkAZWLIuReWHvBbNbgkgZZGiJQOI6o/OR0Z1gwXxq+KOH20VIRj/3
         gBMoXjipZSiXzVGj+DQZeR8hmL1E2mWwj7aai6ObS27ciW5XVvxeywq2LRLcYej7KD8W
         aKstCkPfgGV7J/AhnCAJZOI5kYBt/DDHTLHDu2JnXTf/C4In92Lffl4rSdSquuhJc2Dq
         18Gc0kvYdN6qtM6O0PfmCObybkCaDqmJzTU6Hop8n0HW5PjtN/yxCufKS89Ce/IHyNYw
         Cgkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=;
        fh=yWfZOo6rMQGEXQy+6UwYnjazdCFNeAUX6z5mwYRNyWg=;
        b=g6L+AGbLnM5SlMmjs4wT4B8GijnqvBKPpoeDGEzqOvvJDBTpWx1i7FWJDkQWxgc90/
         XvzMgbJv4DmNRzqieDnD7CY1oMgyBLgYOKZ8aUGgOWTYWu23+rhCO35M+xy2AZfc2Owi
         dE8iiQlyU7yUdifadj/TihQ/2mey3honwwfzoRNKE96fuSx9OtcVnZUhjhAM5e4h/7TN
         TOLwx1X1fieVCVmKmj36GFUZzhOpExhcpcBpwiqbrqFswrBXtPTdJ4QJ5JfSUE58ggEo
         yf92nTcZVtwQCEi6EyM+zD/5/6ZQCOveuKil/pcd0tiPXKLQ6TjDDUn1MkHo9AWfJg8Y
         cqWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342053; x=1797946853; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=;
        b=AoYhVP22PzVtL3EhY8VO+3kpfIBrrOhoKMWJ2oe1pzZ4zNmXUIoxRG8c5Oior28Ob5
         SIp+JNXXJGrmHqo8iAGl4RUirWwosKPmbhUTkn6CPKm70y+0+EvZXEDrK2bv2NnMKEyM
         Swr5bnElFFJj+MpIy8hIwdGD7A/BaGO8MKM0TIrWD2tQlrm0c4yQtGluJiQ/r8TauZ4A
         gTs7mi/q001LCaBPJgZF4kYAl+tRlbXi6G20AbqsfYcUb04Z62kUwWv/KwWg1kIoey/Z
         xzTqpSGXVy86SCxGNlXs7/rFUnAJoxz6wQ28vzbgD7z1D7F7OcHzFFgPZxkgf3Zh7Ecz
         mzdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342053; x=1797946853;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KNUrOeadlN0TiHMQQCEorLqnoh04DnTG18CH8gG2844=;
        b=KCg9S9ILlGiIzZt0nJs7kY960rKaoMUN6TdUFeQQ8w1pjyl+1MX98FCn9bkTSF+VJ9
         LW/Np29EWm/Cg7lvY1RbX3IAGyWgX79aTT8zNPMp0wJjA7gIvWP0pjjVTFWBJlyGvLqE
         pr0KLvkdiELj2zL3ZvPx0rFkFU3Lp338z+tm8pkk9b0PssL+8d5tR6XMRQ4JcMJvNd9k
         XZpWUG4egKx3MkCyH33nup+T9pZxQSsvyAN2ArAnB1nRGi+L1h3E8vSar60hfqDZxD+m
         XQVbPZjg95VnbFjPjsSTlcaVc72RA9j90K6U7ZbJNcA8dirJ06Gz0CJwGii1e3fRyM+I
         b7uQ==
X-Forwarded-Encrypted: i=1; AL+hErHoC6+H27mxEjU889nqtualVaUtOJgSrpB5VpO1WXws1Pzc1gTqNssPrgi+L38He380oNAm/9g+LRv0thM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH5t21CnVMT4nuXLkqkl4uTaQKqnY8sQEDVbQYbTtul8Xi/PBD
	xOM3Bp+FNW6TIX2uEQSu1qiboGSdIvaJcGaAhYEIR45LDqsUs1rl644EpLyeS1WLbAw+YsVKdxx
	eRvaYcQ39K3m5qXOKQw4pIO2iXJ4MuYhUBs+6VzTYMZDkOstP9s7gs2JMJFP399fvKFZtwCEfUh
	O1BU0qGL4ZC2EcclE77kNqYvFWkmOo+3hveaXPaAj7oQ==
X-Gm-Gg: AZFdTZeiFkYbxgYQwZT60n4FbXDRDu/x0nOzVqL35iPd4j75szkTnsdT+phduAP6hd/
	HQ+uQbG9jliA03Ym1jIBtNkwD9Wbxp8OeItqcXlKCicLpl7nNaTumlS2zUpe7xSEGdgzHZPlJ82
	gp+zfl7f/jB9AG5fRJAFjxEUrXtmW/0d8jyT6VJAvQitWliRAGCg70cb6wfrEPMfdwkmCK
X-Received: by 2002:a17:90b:5630:b0:3b0:cc6f:1046 with SMTP id 98e67ed59e1d1-3b8ea03101dmr7576450a91.67.1797342053010;
        Tue, 15 Dec 2026 05:40:53 -0800 (PST)
X-Received: by 2002:a17:90b:5630:b0:3b0:cc6f:1046 with SMTP id
 98e67ed59e1d1-3b8ea03101dmr7576415a91.67.1797342052503; Tue, 15 Dec 2026
 05:40:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202103431.3727508-1-arthur@aheymans.xyz> <20261202103431.3727508-13-arthur@aheymans.xyz>
In-Reply-To: <20261202103431.3727508-13-arthur@aheymans.xyz>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:40:41 +0100
X-Gm-Features: Aa3M54qC0AatMh7Ya-OSRVbtw_lFed-rlst0Qmu11sdF_6cuZ7Kvw_fbum8dFR0
Message-ID: <CAPx+jO89M3-2B4pAgMk=_bw-AxMng_wCY0nh+Psh9qd=6T++3w@mail.gmail.com>
Subject: Re: [PATCH wireless-next v3 12/12] MAINTAINERS: add myself for the
 cw1200 driver
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Solomon Peachy <pizza@shaftnet.org>,
        Pablo Mazzini <pmazzini@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX7LyIRiiXb34i
 VzIo2znoWgSL7MIkktbX1DD4j42rhi+7IYZTgVWttpxpN9hOM+9qMvhls3D9GAOgS/2w1tvg1Kx
 /uZshyT6F1Lv8xzLTwYuZPRwkWggBYg=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b214365 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=uilk29dTAAAA:8 a=VwQbUJbxAAAA:8
 a=GV6kHvvFCn8kwrshgGQA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
 a=tNe2SI_PI4W87SiTwJ7E:22
X-Proofpoint-ORIG-GUID: eriRB8d--aKWKkiNeDPhWaGa-Yo3gcOn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX8VnzhUvGS2x3
 fXHk5pgpAHOOfj9sgrz3nbSYm++UCZrLYPleNSzed70Ty7pXxQrI93skwIs5GAtp3RVgT6zQcrK
 c8q7dSnITjH7u/dIKX8dQj2V3+oKBqz4l35cwM4za7n5sMHjznxv+baN9N2WxrZtQ40PZmkUwd2
 PZ1MbBW5aYaWpr1EEVTDoDlve6WyFxIV08mLhIceacIvcALTr2xfYlz3kx6fD827cSitwjEzv1c
 3nhwLWtOI4163rp0i5pfjOzumjL3tAkPGUD8ej/R+Mh8t/vSwEcVwHoiEIdaTvG4VDr2/lPKCLJ
 hzLOCXuX3Y46mubpwngL7+oPCx8qNFaPiVhZJ4rTffNzGI0+NwZQ5tCBHnKtUjK2JjBRwzMu4hQ
 QF3l0qmvErFzqGu1PutXTtmk0S5rGQ==
X-Proofpoint-GUID: eriRB8d--aKWKkiNeDPhWaGa-Yo3gcOn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 malwarescore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150054

On Wed, Dec 2, 2026 at 11:35=E2=80=AFAM Arthur Heymans <arthur@aheymans.xyz=
> wrote:
>
> The driver has been orphaned. I am adding XR819 support to it and can
> look after fixes, so take it over as Odd Fixes.

That's nice to see!

>
> Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>

FWIW:
Acked-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
>  MAINTAINERS | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 6e7b5f6beba4..3ee6e717bfc2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -7209,8 +7209,9 @@ S:        Maintained
>  F:     Documentation/process/cve.rst
>
>  CW1200 WLAN driver
> -S:     Orphan
> +M:     Arthur Heymans <arthur@aheymans.xyz>
>  L:     linux-wireless@vger.kernel.org
> +S:     Odd Fixes
>  F:     Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
>  F:     drivers/net/wireless/st/
>  F:     include/linux/platform_data/net-cw1200.h
> --
> 2.56.1
>
