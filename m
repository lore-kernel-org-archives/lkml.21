Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055352;
	b=e4wyZKzb6r1C+IXtGS1BDZCQh68n/eGPq8uhgrVrLJm1Vhr4OZhsbsTKt7O2qRXdN7BW
	 S7hpvLXQgIySLeyq3lXdLYQz+REcR7PKWyRziLggvM0OqEdxui7C5oL3CPCrhX9Cnm1h9
	 Am+2zGMfrgQQnHlrssbmTG9YB6nanhyYZojmtxszROK+pXHVXNxg/tXVjpWdsrufXkPSY
	 TMBlCkzSKpuVNPvGt7AXEa8owxI+I8bpKuE9xmc3Y1KF3xiQxk1WXa12tjfLkLMA3Jyz6
	 Wi7aZuODvir8V+heH+1wJiy9IVwOw8qJDqfW83SlOw4OzbFz2O2mejxC4gVzs1lhnaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nppQmqi6xkqJ/qcsT5LLs67d0+PjlRoFUrc7YtmTJ3s=;
	b=aeYB1RntTUcZfNiYHjxkcDYVvz4QcUfVC4S4C4IchufxyvF6DeLlGO561w/hAsLczOB7
	 JDZiLRehXaRNeRfk92GzXtlmCd1ZWAOMmwl19NEX3SSce1MofHWqhW5bvsr/x9lkH+w3w
	 TESD8H59YNt5eopmhSN5ihXfw7ZCU76NOkvFjGFxk4sUg/Q/y0NAsP9cHcLAYGVwqYCZU
	 HC+3IwcaAMC7O9andpxj+LHQ16O/2saAeIkkV3VPLvd7IY5B5P/VLGK0rBmbvZ78iGbG3
	 uN6uu4ucxhUwsDwRgh/SrFzeZhluzfVvNhKCPFm4hdTZI9TYZsapZ8TmFgy2w+DEmpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m0lIOD+Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ME1fzM1E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA403606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA403606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m0lIOD+Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ME1fzM1E
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUG8Dnh1251073
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nppQmqi6xkqJ/qcsT5LLs67d0+PjlRoFUrc7YtmTJ3s=; b=m0lIOD+QLhgVjbYC
	iluH1oqGyj96KsMnMA9giuBWhjAOL8A2VGkmCrt3ero192j6uDJFgy7CV4sDeHys
	taWLfr4VeC9yp4qEqNDdBZnPMRbtkCicrk7yGogtE+tz+L8//mg2tP0Ls8WffS8c
	SI8tMDpsq2/E9ZyeIuuW8NHECuzXRlsM0H7POUfVsV2vdMW/l6xZYzuwLUkRc18V
	SkUzMs5T8aCToTDmhkxblRUwEglxgblePBH8CeNJ4y2nxKdGVhtjrXAd5sGokC4M
	mijygAtlBcrcYLvt/HMnPxiM+XBJSbd0+r2z/pp1abO+ezkjBMW87HwssL95NUZq
	FUqYfg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3g14s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:50 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso245057a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:15:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055349; cv=none;
        d=google.com; s=arc-20260327;
        b=UmuXYXfbnMDDs2TJ3ZPzk28pF3cM6I33nnMAqzcpDOVC9dd37faXP4gXvdvKxThSxJ
         Wswtez4c8WaaMkbYFn4fVTB6+LnP6ftVPgMEgmH1IcXBXkzE4LmO5ucrTUIifRYcBG4R
         Hp1Xs0LDMo7UW245b+nsXEqBj3OVVI9wCz2yTSoL+DwCykcCQLmtiTZD/6K+CG66clQL
         3bCuYJHcanxRIsHXxM2H6YopI+gwyjxuccuk9/KFwf/+tKwtlBaS7MRH9zPlogfzn+0Z
         hHe8U1S9mc4GxqlNb8CWE9hZdrryHL7QoN43VY3drMMcQC54OgSosX+gAGEL9PQ7g/Pj
         HeSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nppQmqi6xkqJ/qcsT5LLs67d0+PjlRoFUrc7YtmTJ3s=;
        fh=HHImPFwGxchm2nZ5V3oDd7qABgeEJBsGYAeTHPFRmX4=;
        b=Zuj1ePqRZIt55WiFf9tx0pMuee1tcn6X8bVOgYFPlY4OmRbpDlVC37qp85tD+2KS+J
         J1kjaOiIU59xrBAE4bl5OR43BeVjWcytoB3bz4u9t5sxqCSyBQEvQEQnTFUkf4c44TvK
         o98LJL0Xuhos+G0tdCemNJxXXbshDErDhnTUuswK94IsbklRJIerDXDAZE/GlKzyM2+M
         HBQvAuaksmg49W8W7LV59F974FJapJnaZG/A/xwd1s0xVphd9/fPnxXWwSDDY9t7N6nR
         rg2aERESKlVC5o/TUGgfScjQn33x6UyX32ZoUzsNiKjYJa8IfM8cntoHZ8HvaYccVFg0
         IJYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055349; x=1796660149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nppQmqi6xkqJ/qcsT5LLs67d0+PjlRoFUrc7YtmTJ3s=;
        b=ME1fzM1EH4AmmG6kGkX3HAGv4exwilwTVaBYtphgWGJ/qMP7kLunHUG4cP08HeTTnI
         IFbadq6YfOaRoogzPF4PS/b+TuPEYunou2zr55AntLBKgBCTX32esTZVFlaFsd3JCfXS
         /ZCLu9bDHf4ucX3la8FBJqPhVVo/+3kK5w2VokPJJ66BB+8JiK5Js5S4zwm0cfq/rtlm
         Mda4yWIyMvU8Su6hqLHkJOXKqU9WCAJJ8gZDB6bbKBQ6v+3fzBRpXLvBrus3f1esSBuj
         jWRgnzThUJvhiqD/PS0pP+yt21/6B43pDFmEMfXvgN0/774Zi8TsCvxLHINnH7dCrrN/
         O1QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055349; x=1796660149;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nppQmqi6xkqJ/qcsT5LLs67d0+PjlRoFUrc7YtmTJ3s=;
        b=20onQmyjVf+xAgeZ07tS2zSW2mNTwntkJYAKFSUvU+3hvz3nlr5Ir6eynXDq/zZW51
         Qm6E/O00G2Chn639/GnJZ5gz5ZfWx23HFLUjPP/cF+SOmMtlkNYIKP5iTrvz7Upoz0ij
         8UGEPKN2puXHHYIueGF+BPy/VjvCsp1K2UifmrPJCNHs6LrY9eY+kRw4Rb0E0cKKIDVC
         6q311yZzWu1AcLlRufWEnckiszlqE+nzpflILnHY3Y+/WFf6CvMkwukJTKNI3vxiwXsL
         8dZnijCbe0nIAgTCQ9GJx3ufzHyVTza+40X1+pnsTjJ9NJJe4EOaBilAmILBXSoekY86
         LF3A==
X-Forwarded-Encrypted: i=1; AL+hErEMO0CYvDjwegEhX2ELaqAhI8YNEZ+oUs+ehgezDagb4BUPQ7BiEn4Q8fpKDLawR6wbEwyXL1z1oQAACGU=@vger.kernel.org
X-Gm-Message-State: APuU4Z87FcvPjpFl57Gaubq2SsMTAJewnryBzB9OR8mxv+Grr7V4Amqa
	1opLEtgio/HtR+H8wq5HL1cQSVBJSmUZ0naYPvmIHRq1QFI3CYd4w88kUmK5IFUcOjMvbL6CJCJ
	D9Rn0aXB+MUyWXCAqa3AUSJHYkcqB8KShtpq9q9ZQxL/3t5Q/KBdTZ/mTuYY08OCE6X0jnqgH5L
	3f5Wq53YFX07xCgseajT0g6z3IHK5+Jqylq2e7pVSg5Q==
X-Gm-Gg: AZFdTZd3voAAlh5MVKzDPvYLvX0u0KwuyE20Rhr+Eu3naZmgpeIConULTHocnxoJonW
	zQi74ilEeFOml8p1JWdkk+dWqOYmzNWaHroUNjtLyc8J5LeXhboDrBswmKrL+ZEGcTvTuaDzk2S
	SEKFOPxeRC55VXdedBOAd2F+s1a9SJfrKtGbzsSK0zAJpBxJmTJuPDMLE+EQ==
X-Received: by 2002:a17:90b:1802:b0:3b4:1359:45e8 with SMTP id 98e67ed59e1d1-3b41c92c55emr32613553a91.44.1796055349301;
        Mon, 30 Nov 2026 08:15:49 -0800 (PST)
X-Received: by 2002:a17:90b:1802:b0:3b4:1359:45e8 with SMTP id
 98e67ed59e1d1-3b41c92c55emr32613509a91.44.1796055348726; Mon, 30 Nov 2026
 08:15:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118033225.1212442-1-wangxiaolei01@kaihong.com>
In-Reply-To: <20261118033225.1212442-1-wangxiaolei01@kaihong.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:36 +0100
X-Gm-Features: Aa3M54rp6DRgt88ElbsPT9WDz8x3X0OVMTo-PBJnQlQnqcRK6v4tPTX8Jwnzhok
Message-ID: <CAPx+jO_JAkJyKf5eYA1qYGP_Dd8-Wq8p_-Mu0kouasYO+0D3UQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: core: use GFP_NOIO for SD cache flush buffers
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: ulfh@kernel.org, cw9316.lee@samsung.com, avri.altman@sandisk.com,
        shawn.lin@linux.dev, linusw@kernel.org, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 5UdVa62BTkmxgqo2ai6TBsK3YQwLizS1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX6dH5J+YvD7rq
 +60CRcCE+rhR+bc9PF7EwzKmmvQR7L+VDiuZHCENUBFxyaIsIIBDXFwSYclWaWsi2C2So5hBhh8
 dJ0Y4K7PpO8PUM12cTKO8/N9O/w5KvXpVx+yrPwvIb0w/HsHkrdfDjxe6uD4EOc4K0lsJEaVvJV
 pdmCmrsdtkFysFx0h7acEru5ZPBjrY9FaEtAj6l0A/wx3RGoWn1/U8XBH2B+EsU8Xr1b4Hn1GOG
 YlUlQzpBnXiso9NpP+gmt8kG0JVvf/ACz8C9dsWm3UtTNbSSxwMYdlToJf0H/r60YXFMTnQztyI
 BXuUuEiriBcbtNIa0Q9R1W3krYX5s+hNLJC+yRAdhOcZG8Ikd76Ip0pGZLQgS5XVLvb64P5VSOY
 aBtI82rpiGigOn/Ge2GwoDA09tVxg3j8YsfFCdHfdotch1ZEluwmUnPI05juYBs0Zw+qF7u+xm7
 ftsuP8CZ/o8N+QTyaWQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX0n8M5WhbyuBP
 bd6npKyBTjR/9DjDY5H+yS9UdFqX2VuDjszehCcJ+TbkQC3oTv3yQzEyk9KIH7VW+1xyR/ErNc8
 yL/K7vE6WZ7FYU+eFj4+feFl2J1ao2o=
X-Proofpoint-GUID: 5UdVa62BTkmxgqo2ai6TBsK3YQwLizS1
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0da136 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=YiRbpWbZAAAA:8 a=VwQbUJbxAAAA:8
 a=y_knijpK1y5OyXUYYo8A:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
 a=2F1wlHnNLZKe5ludB5M8:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Wed, Nov 18, 2026 at 4:32=E2=80=AFAM Xiaolei Wang <wangxiaolei01@kaihong=
.com> wrote:
>
> sd_flush_cache() is called from mmc_blk_mq_issue_rq()'s REQ_OP_FLUSH
> branch, which runs in the block layer dispatch path with the queue usage
> counter held.  Both it and sd_write_ext_reg(), which it calls, allocate
> a 512-byte buffer with GFP_KERNEL.  Under memory pressure that
> allocation enters filesystem reclaim, and reclaim may submit I/O back to
> the same request queue, closing a cycle against queue freeze:
>
>       CPU0                              CPU1
>       ----                              ----
>   lock(&q->q_usage_counter(io));
>                               lock(fs_reclaim);
>                               lock(&q->q_usage_counter(io));
>   lock(&q->elevator_lock);
>
> lockdep reports it on an arm64 Raspberry Pi 5 that boots from an SD
> card, with the flush dispatched by blk_mq_requeue_work and the elevator
> switch in another thread:
>
>   -> #2 (fs_reclaim):
>        fs_reclaim_acquire <- __kmalloc_cache_noprof <- sd_flush_cache
>        <- mmc_blk_mq_issue_rq <- mmc_mq_queue_rq
>        <- blk_mq_dispatch_rq_list
>
> blk_alloc_queue() declares this ordering explicitly and teaches lockdep
> about it:
>
>   /* Teach lockdep about lock ordering (reclaim WRT queue freeze lock). *=
/
>   fs_reclaim_acquire(GFP_KERNEL);
>   rwsem_acquire_read(&q->io_lockdep_map, 0, 0, _RET_IP_);
>   rwsem_release(&q->io_lockdep_map, _RET_IP_);
>   fs_reclaim_release(GFP_KERNEL);
>
> Taking q_usage_counter(io) and then entering reclaim is the reverse of
> that contract.  GFP_NOIO drops __GFP_FS and __GFP_IO, so neither the
> lockdep dependency nor the writeback that could resubmit to this queue
> can happen any more.
>
> sd_write_ext_reg() is also called from sd_enable_cache() (probe) and
> sd_poweroff_notify() (suspend).  NOIO costs nothing on those paths: the
> allocation is order-0 and 512 bytes, and reclaim without writeback is
> still available.  Keeping a single gfp flavour in the helper makes its
> semantics independent of the caller.
>
> Fixes: 130206a615a9 ("mmc: core: Add support for cache ctrl for SD cards"=
)
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/core/sd.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/mmc/core/sd.c b/drivers/mmc/core/sd.c
> index c763efb10f64..88d0ddfe007a 100644
> --- a/drivers/mmc/core/sd.c
> +++ b/drivers/mmc/core/sd.c
> @@ -1041,7 +1041,7 @@ static int sd_write_ext_reg(struct mmc_card *card, =
u8 fno, u8 page, u16 offset,
>         struct scatterlist sg;
>         u8 *reg_buf;
>
> -       reg_buf =3D kzalloc(512, GFP_KERNEL);
> +       reg_buf =3D kzalloc(512, GFP_NOIO);
>         if (!reg_buf)
>                 return -ENOMEM;
>
> @@ -1335,7 +1335,7 @@ static int sd_flush_cache(struct mmc_host *host)
>         if (!sd_cache_enabled(host))
>                 return 0;
>
> -       reg_buf =3D kzalloc(512, GFP_KERNEL);
> +       reg_buf =3D kzalloc(512, GFP_NOIO);
>         if (!reg_buf)
>                 return -ENOMEM;
>
> --
> 2.34.1
>
