Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797869735;
	b=4KHNxp5oRbdYnKhtoUI3ObuD/qllKpkPqHieJRBVQlyHfK+YuLxFevSty6Wnb+cz+9mt
	 qWSx1juZbDCoQrQzHPuTyCMS6poNC2nV9CJ0+HphDgE6o/Idg3KDOwUWfbIqkCczssQKS
	 vo6QvQ84/e4M7wTESMTKk6BVFdy8RhytO1AvpazKXyYQb5wCeddyta6NoAqUTpqSQkjHQ
	 YJn1dnsQuOBlU/U4T0KdvetiS1UvMxeIZ3hshQ1of7dnOzHPXILfuIvKpNBPF3kDBgxO6
	 nqZ9czdOBFvRn98HCDwF/7oUdtq6NKAld1fX/To+GAJ5nfWZb6u/vdtYPbD//N47Y2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869735;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iVHLtW1ghRPDoQFOTemMOGLv/eQlNQeIp56EcXQQh5Y=;
	b=ydwoWNF1alblS2V2DDuDDg/+gyu9lHCNi25ofmLm/eD5WVhWDPKvfeC1qHloMbjZOlJY
	 oS3UyzPlJNfxBVFgBxOOk6QTr7gOYImcUCwjUrPRs6slDTBImbkOeJhNBl+QDeCt5H8of
	 yE44Cn6XAtZay3pjGnwGlAP5/XQMj3doGTIlyLnwujPUkSXNoDwWaGCK/9DjC7NDNsVPW
	 vn06SHn3y7xOHNNgvQ9nqECzaeEgzQJRFRJY0J/IFBJJkNuxjG53BbcXV5xVwobA1Sv1u
	 KhfNNEIAQM0aTNJiZVEVTZkCUnYIAJadTJB7zDYVCaXcWi5OTpqjgY7O5QqRyOravkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSMQwJEk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YQc2Xm1e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1055C606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1055C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TSMQwJEk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YQc2Xm1e
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQn042418848
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:15:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iVHLtW1ghRPDoQFOTemMOGLv/eQlNQeIp56EcXQQh5Y=; b=TSMQwJEkU/DtL5ow
	nwwBtdMKQZkDhhpzKrnOu/6gnv6yHoNBT8SAc9idAtWIpngN3bOXWqQ+H42m+jl9
	9L7JhJsdYQSF0fXWLKbhXRXoFvELlzcr7ytTFZQdPvVxzQInIu+u/aJf+mrTPXrh
	aK/1q8+xIT2zGrnrgYthDrE8jJdGAarCnB4zfrNJ/88Jvfg7RB+5Zl1/kB5XiT2q
	2iy9Aufe/IKXDJ3nIYEnl+zpz+lG0cMtYeY+aZ0GnhHlBdDeb5lBaco7OGPNjRyM
	zx+IX5Ts2C6swLNwfOOt9boRr7Ozyj2NAxwOHOKhhv3AwKUSrJG3nc002D+vYJJv
	gn/BfA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xhf0y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:15:33 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f37c94ceeso42413385a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:15:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797869733; cv=none;
        d=google.com; s=arc-20260327;
        b=BbcAuZjTQ8nVkex786PLQcog09RGJIOPXCAGxe1H9HFXxA/A/PjwtquTUy6DBJVjhH
         qqEqZ98otY5Rp9LcIAgsTXusxYAR5s/OAZB5t/QO/Ll4ayoNI6aGQJaMSoPQm/zcbnk/
         EMEKMowTnKWKkwc5Zm8ebrMd7PKtiQK+WL9C+NXkixnBYalFqOqwgFWPSoYJwAW5hJXC
         gaZS7RlwUE5eMBkI7juiu9homfmY6tyya0HJq6Yc+D+xJhYTe8SQwqooDg4vVlNHGqP8
         H2r4oUlbTCL74px9n6ztsRgW/c1kytTIhKDsmiJCrfHsCEROflAajszQ4Eg0dkACYg96
         3iLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iVHLtW1ghRPDoQFOTemMOGLv/eQlNQeIp56EcXQQh5Y=;
        fh=BUrZBQAqch15pgb0h1HDzQVcEEgn62K0Xp1YHmPSHtU=;
        b=dqNhqVjoOr4JiW3ts/UKbogtieLGGpzCFna8be1axb9tRGdtrQNKXOSL8nMZl1yyJn
         cRIZvLMG4jHE04kzIFaV8qz9ysYkBziwaqQVhATQuBmBe/MdfBCptANDhYMkTTlPtPUA
         kNC3sb36iHDxsuKWwEUfPaHmnp3GwUnYlIc7kH1zFkLuqLNaaYIPeMHYFTM3iuuzC/hQ
         8Xk1GrY/sC6+ww8LKwj8JR8tro9iHcry16d0mzSyqSksd8+i+1FuzRRsi1lrgP8sre7E
         Sg57IM5R+0rEsJ/DlSe2AflRxeSBg0JP3V1fETvhask2jLYVfOA8vwMDagLae1OEP/7W
         FkzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797869733; x=1798474533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iVHLtW1ghRPDoQFOTemMOGLv/eQlNQeIp56EcXQQh5Y=;
        b=YQc2Xm1eUujE1mhDQ3swPcchl3E6A1JQC9GImQRREkusaIoRR2ef+UUwdpPL3QuOZ6
         YRdSjeWMHCYiEjWJ0NCkaKfgc3qAzcuhvOnYgrcMIUNSDbXbEBi+yRmC6wLq2nTZJ+5R
         luDz9wdq5wbjOmjlxigw7GXTvoHmKniDtWIttGxv/euwdH3lOK6y2loxkG58n8hG3OaL
         iRwMls2SWfGd8o0pWIZUNShdxXwkzjepQsVHwbGRKJ5chnK7IUUh96yk0PUU+NWs9rQS
         P2Yydl07yKHd6VCR6K30UErrGgRJoUIJTZs8K7K8dUyuvnxcsV7VVwbuz6qkQZyRIayQ
         eGRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869733; x=1798474533;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVHLtW1ghRPDoQFOTemMOGLv/eQlNQeIp56EcXQQh5Y=;
        b=UuCQr4VMBmPovfd2sz1ow3Wco+w07VwkaGWaDn+jl+jaKEOIZiP5G74NtFtXMzxJmA
         Ya8NAAO823eYYJLdDMqLJ+b/iEtDB8a0Alvv9MMIWmMoOa7Ejbzp3T8DZE37+x7AkZSV
         t73Pvqq9+fju+bo8S8TAeTsZ882+zORSBonDVhal4v4/RsdjSaem8RlTMxtDqQ2hAldU
         czW8xoYVG1xEaXUvBj3TzwAxj0nABz6wdhOzjK473fzxTz10Pmqban4kv6yN45UHLiZa
         tC+rMhVP3WOoByevzKSGvE+xGcXSHNkEsDC3U0Uuwf82dnB43SlMH2sCtwwrRFUaQQym
         ZNAA==
X-Forwarded-Encrypted: i=1; AL+hErFnQK26FT1/8omRZyhJ4L1Z1KPRmKrpVdKPZCQGRZU2plHqv0+HHUsAUNmreGnKEsD6x2eEFcBZ6JovY1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uELO8AYnvIrBvcVJzBYRmU+qNPYe9AwFIq1gW4eoFBRj+uWvFSx
	Hznkn2zEwGC0UWnREjTt4i5p1CawTC1RMRRA0gojwXXnSDrApX84Bsi7Pzqm7RRQsaAgjtAUCwb
	rl4iMis1jTHhXXyppltIxrfccgNYqdTQzaAVYwSsdHcNvWtzEqbtKeWPKswY06Kn4cKuPJsGBrj
	eJYiMFkwFRYd2nEEpXpyyQBcltdLA5JCTpqBG2bpdr3TrN7LKCEQ==
X-Gm-Gg: AZFdTZd07wMQrR6ltB3TmF5R66AAX9GIaa4PDzaCdigmlsgS9KAdhEg6/yQk3Qif9Zh
	zZlPPQcjItnXmZUu7zup9jZWJtyVTDEYaedoppX5zvqsg6nbho102weOTCawlo8rdiX2e4N8Z/j
	RVo3MEFWrPap9TkfkwIKWEYCuPm9G8Sd/eVwZU14cM31alafp833q2KUX/aGb26cXVn2w0m6fuv
	sM+XVo7KaoiitMl2264UqxoUtXnTSGcUc5AQhWW2iTnJGY0poI6LGmI05SweJghhtvKV+e0LiQg
	g5cq4gkKHVBmnRpr6sZX9HA5HcFl7HVTTpJomzE=
X-Received: by 2002:a05:620a:3193:b0:94c:9bd5:fbb6 with SMTP id af79cd13be357-9559f3b887fmr112888485a.21.1797869733145;
        Mon, 21 Dec 2026 08:15:33 -0800 (PST)
X-Received: by 2002:a05:620a:3193:b0:94c:9bd5:fbb6 with SMTP id
 af79cd13be357-9559f3b887fmr112880085a.21.1797869732568; Mon, 21 Dec 2026
 08:15:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179474327647.103840.9539614513141118915@seu.edu.cn> <179474327837.103840.1575327107966587170@seu.edu.cn>
In-Reply-To: <179474327837.103840.1575327107966587170@seu.edu.cn>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 17:15:21 +0100
X-Gm-Features: Aa3M54rezH5KqhOhcKxxP-d4GOtF68gMmONCtvrxv8_7PnsfAKM9zwjQTDy9WM0
Message-ID: <CAFEp6-2RDVPjjsOfbgL2aC-bSMVqGiM8DzJKKpUZDGiyt0W8Lg@mail.gmail.com>
Subject: Re: [PATCH net v6 1/3] dmaengine: qcom: bam_dma: synchronize
 outstanding callbacks
To: Hongyan Xu <getshell@seu.edu.cn>
Cc: Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Johannes Berg <johannes@sipsolutions.net>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b2950a5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=Qh6-byM6EaVBkt_gezkA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: zZkr0xvE4TbjvZkArqCAWzfVHA_pImkD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfX4xhu5Qp2c4ne
 QxxJbjpuGWKlU0IwbR7BBdYOr3Az17P6oeksRlFNtzXI1Grm5ZM6JJMgJ6Uy7Hoo15tnbHCTQvm
 NblbnERHmwjPp7dSjDgFnzwN6tVf8E9L1dTz4DkGwZ1UzMg+Ld+l0q+aklcw64XFNC0DqqUsWv3
 qEtYV7n7KkjU2y4dfPFYVdY5VVRD1w0utv5ihMApeUh8zSGATaRMI/LMzu1lJXKJ9rWyKZOKSb7
 d+iv+hEbucpWb6u6mp6bqr+ZgQBoTp2BAxxwcpGGaHSaSIh5a0DQsvEywKjwn6eGo8qSDa59q/e
 SAiy5wi3nSR42ejzUL+w+Zxys5GWJ0EsyRdZ/maIjZhlTC6HRXeU4os4ApTI9MgBswf2qQkBS37
 PuUP0Rd2FeHgtisyMGKDQ5rq6oIiHR+oRUcMrXox8tKxL1NtjFNv+dMNH17BwWecGAJGkrd4RAt
 mABg5Hhf7dKqBOzlFLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfX4fBVQIPqhxC5
 67w3spr3qrbGjV6gHMBVGKcWzuz+Qn8YylD0Js40c4F2SU3FM7RtSz/YxQkq5zFEA4U2sxcMWU8
 PPtLDMtueNradieKAWGPEvQWZUWi+DU=
X-Proofpoint-GUID: zZkr0xvE4TbjvZkArqCAWzfVHA_pImkD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210039

On Sun, Nov 15, 2026 at 12:48=E2=80=AFPM Hongyan Xu <getshell@seu.edu.cn> w=
rote:
>
> BAM uses virt-dma to invoke client callbacks from a tasklet, but
> provides no device_synchronize callback. Its terminate callback removes
> descriptors from the channel lists; it cannot wait for a callback
> already spliced into the tasklet's local list. Likewise
> vchan_free_chan_resources does not wait for that tasklet. A client using
> dmaengine_terminate_sync can therefore release callback-owned data
> before the callback returns.
>
> Implement device_synchronize with vchan_synchronize. Clients must stop
> publishing new descriptors before calling synchronous termination, as
> the DMAEngine API requires. The BAM-DMUX client-side publication
> boundary is handled separately in this series.
>
> Found by the author's in-house static analysis tool.
>
> Fixes: e7c0fe2a5c84 ("dmaengine: add Qualcomm BAM dma driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hongyan Xu <getshell@seu.edu.cn>
> Signed-off-by: Zehao Gao <gaozehao@iie.ac.cn>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>
> Discovery: found by the author's in-house static analysis tool.
>
>  drivers/dma/qcom/bam_dma.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index e62e411..8cee883 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c
> @@ -784,6 +784,11 @@ static int bam_dma_terminate_all(struct dma_chan *ch=
an)
>         return 0;
>  }
>
> +static void bam_dma_synchronize(struct dma_chan *chan)
> +{
> +       vchan_synchronize(&to_bam_chan(chan)->vc);
> +}
> +
>  /**
>   * bam_pause - Pause DMA channel
>   * @chan: dma channel
> @@ -1359,6 +1364,7 @@ static int bam_dma_probe(struct platform_device *pd=
ev)
>         bdev->common.device_pause =3D bam_pause;
>         bdev->common.device_resume =3D bam_resume;
>         bdev->common.device_terminate_all =3D bam_dma_terminate_all;
> +       bdev->common.device_synchronize =3D bam_dma_synchronize;
>         bdev->common.device_issue_pending =3D bam_issue_pending;
>         bdev->common.device_tx_status =3D bam_tx_status;
>         bdev->common.dev =3D bdev->dev;
> --
> 2.50.1.windows.1
