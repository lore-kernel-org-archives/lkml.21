Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347823;
	b=QfJ5Qbg/hzG51VAuQjVpFaCGw90CcGs1Egw6FZXzBhuuybIsl3yy+EAs+9VY5kzdgBHi
	 21IlsQR7HkeOzjvpl/sD8+d3/ez1EVj2+ULQkb1C0AL4qWn7KDPn8y2HekLIewIRa/aq3
	 nn36wHIe/98ucuusjG+aRryz/+U/vStRr1tM5rHZtLYjtKVZ3XweLzgS4Pxxgj05ZVClg
	 s76/J65K74ZZjZssW2ATFk93cpcXXFlpS35SeCO1apayEj0MjG+KOxn9H8jT35ukpkHOf
	 imi+9on1+8v/6pZ2Ams4+E3qpO6fafO/jNBe4ZrNxS+S9tf0D3tQsq3IsH2TbOgxyYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IqSJ3ij3Keco1/IxloxxMPL9bEJgCkTewOSVcmcwerA=;
	b=FJmm6uR9fUbEUy9SAhmx7HOCbRfmoeoZKGr6ST2jjHseMvDn1BW/FuUcCBgfrw9kOQuX
	 z7T/MXdx8GNWhCoOpFdeRYQZRvkb38fb2LPnaRcbcwx7RSKkUUt8ejbY7eddCKHmMEl2j
	 NsVtDOFk89bnjclt+6+lZfihSKlvlqDzgT5k7lPjJKhhjj7CLTo4kSjA0HjwQx2HIC4dH
	 20Li2Wyxnr9VNNBmvZMveWJHuVOHrS5IUR0RA68hwj2mlAIx5Lu5jr1hgyCfN1xxnPxCR
	 9EDpZidMMxWNIqyDy0S4PMYDiczRoeOYlnoVulbe9LpfRyAFoyNl41AvCJ7SgVXOUbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z7AQnyvk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J2Zp9WHj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A939F606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A939F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z7AQnyvk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J2Zp9WHj
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1WSf065301
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IqSJ3ij3Keco1/IxloxxMPL9bEJgCkTewOSVcmcwerA=; b=Z7AQnyvkNhFed3dK
	TjfrlDaDhOUg51aK1brljQqIADpbXPQKw6dvmwoplN/ESj4cnuFk9nSI2DvlwtBw
	minv1fTdssrkJnZyeyr7Lw3l+g6QPpYvnrjTCdxZQ3qDVXm6dUsAzLvhKqK0TuVz
	sJxoZyfJtblKT0NOBgqV2zUnmAnhxE/h+Q+ZRrAelu2uefO8Jd1thmfcabqryCuS
	BX/zo0W+3GZCOTgayzTCxxYomzvD7P+iYEX18v3F+qbLFYTMZq5TBNrxb6Yl+EIy
	t69NaY9FSnFo5oLR7kNjG79l6yEkB3rpfZPn4lo8AyfpuLcCgVrY8EWeNGAyyrkA
	whQvgg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52ya0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:01 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b85db0745eso916767a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:17:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347821; cv=none;
        d=google.com; s=arc-20260327;
        b=XTlFOeqF2yhJkoL1Eioq9S3KRuS2KUtU6JtI8+GMNt+VHaq9sanHFl8hRozZ8ZySbH
         DyE3zyRk/jiEtqnoxuR0Y7AQ22iDObVloliSaWe8pz3GGK0u5B+vTNlNasQJiQTGN/Uz
         AqO3MJicqrRapiudFo3Eaf+kvLuznWz1ZQ948rNWO5WZEpLq5SxoVnNDv87c44YvKicd
         umoaFV5UpUlpsdIFBvmpK+Kt/Ebs9KNbxyYgnMhPJZ3GkDcc7Qg+s+pDvClFMCwHFORe
         N3gD2iMB2QtKXInsKqtNn+Fhpx0IUTxWId8jB99byRnRc+mFqbkSHSbiOYx6c+60tdU/
         G2jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IqSJ3ij3Keco1/IxloxxMPL9bEJgCkTewOSVcmcwerA=;
        fh=httvJh3SLr0wXyxEj3es3ObkMzlXmm537q2dr3tr+is=;
        b=HyN9waMu93t8M17eWTOvw3VrQ//ngpI9W0UBGHubhfTCaquKHZxOKQh4PAPnlMNFKQ
         K6oPFDOQl3aXuLn4qhuF8uzkprXWHlDO/GdrXiPBXCBp/a+YJAvvGM2AZGNbA7agN8Ht
         S/MG2IkgSHjXEMNStpXNeUxNHV7B31SHLL1C5mxfzo2L0QoJqCwgD0ziyVQrf6XIyTJs
         L+h7YQWMYc02kYGoq2n3HTOip8cGXBTjvNs6D9oV9YLb96C5RQj65r6uE2MmR+TXev70
         fFVijneOS3h0vQ21LfqNCZTpjCyNZramQAhAbjF/Gd9Dld4JqORYa4jTL/m5xwVmfmiI
         N2gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347821; x=1797952621; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IqSJ3ij3Keco1/IxloxxMPL9bEJgCkTewOSVcmcwerA=;
        b=J2Zp9WHjkynafdcySkGBERupFcWArzmgTSv3gyVnv6sReHTPwwTTPp/MqSHPD8gF6W
         ePqGZWXvIb+fPxZDh4Hy54xhL6TZakpZ11PZIixkZHiUhdlBG+VuplYBNcMxlNqbLg10
         6m+J18U/qHN+cFWrsy6c5YD30m6AE+cqLNNHb78y1Sha76VoLrEki8sKByYRIsKA97bi
         uRI1hMPW0aC50n+mBqqta0MFlFpD/ngpR99aJf2WT9GUf5Jmi1FlA5NnuNgbJQM9uIa0
         mQlHioeQ9WXfi0DLNh7N/Q+aIZHDbYf8HbiqLbvYtcHaQN3QoOewn/lopKWgR6zJvv2S
         LU4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347821; x=1797952621;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqSJ3ij3Keco1/IxloxxMPL9bEJgCkTewOSVcmcwerA=;
        b=S48oKy114lZYPwDk98k2nxgDnTIUupIxVsFTl5yVACOlt+VqpoVG0XiZIy2vsCJnUV
         6s0NI7BqKtXbttQLEMtvtvNgI83sVZdXfBj91FAM0ZFzID5FfLdx23xO6woIdLPVyv9y
         G3lWMItFXqwKln+fjwx2D5rJ7+Bb7rdlz62BFlEO+uMXfTW+9LWQFIEYVMYHdYsGBkhl
         kDEANIQZGlA7onGMsGbb/Z2PEblLnVXBAMRJDesaa37GRe0xoNGu0RYzEdqw2VEaTfx/
         ASAkd029wM4OL6/E3inl0AQtestRwzO+BBr0CfRgITn3nebBDLU1wCvUEvE/dD4jGKzX
         VceQ==
X-Gm-Message-State: AB4q+uFNHO72+J7VwUGy8dHcPJkxkF6QpCMlhqGg9WJkWMJSh2OPP4zL
	4YKVIWyO++9kr+LHH6mQjXaRJ4I1WZvz70uVF5pMLgPReGLzFcSfIpEuCEqkeb/GrqtxZitAKlq
	b9MgpEjKcciB/jRn23EdxMHd0CngS558A9OdCuB6eRbdqI8vzmKoEprx80mkW3EY3HeWjp4O+EM
	jV4rNzMHyX2umDO2P6wzLeNTbPc3djVma8CFb1aQYZkA==
X-Gm-Gg: AZFdTZfBee1t6l/AZLcIVSfITuYk58RNqAPrYBcfVmj969Y6GY2/x3jBKlc4hLOM3Sf
	HyEKgQwlGvC83In9ndL9N2a2JiBPWe6+d+z8+77mpyZFK7piSHszMno2V8jScE546HFri0pbsAY
	39DQFoO+KoiWNP4lSEr/Shvrm+HW029D9t9z7/vTjvToPen3n0SUatFgr0WSKADgbodPcu
X-Received: by 2002:a17:90b:5586:b0:3b3:c6b1:2277 with SMTP id 98e67ed59e1d1-3b931d1437dmr1587940a91.32.1797347820500;
        Tue, 15 Dec 2026 07:17:00 -0800 (PST)
X-Received: by 2002:a17:90b:5586:b0:3b3:c6b1:2277 with SMTP id
 98e67ed59e1d1-3b931d1437dmr1587903a91.32.1797347820003; Tue, 15 Dec 2026
 07:17:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202031647.1690622-1-ericcurtin17@gmail.com> <20261202031647.1690622-4-ericcurtin17@gmail.com>
In-Reply-To: <20261202031647.1690622-4-ericcurtin17@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:16:48 +0100
X-Gm-Features: Aa3M54qdV-VYaLh_025EqbLqCuA88bb1vpn2IjE9Xiv0AidTOXFdqQwVo5dAuT0
Message-ID: <CAPx+jO8cEwfnOmqqrhrsKJAQewNUm_v6oCWUAcLxt5enMi9ypA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 03/13] mmc: mmc_test: Allocate the scratch buffer
 with the test buffer
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-kernel@vger.kernel.org, Eric Curtin <eric.curtin@docker.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2159ed cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=pGLkceISAAAA:8 a=n6MYwUk4AAAA:8
 a=LuhRuMAktrtqhxw71J4A:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX+AxxxD5WqhnD
 wILHEIWScDas8RepcJv4Lyf0i+CCJFRHWZhI7DD/xNxgUY1/8kV9r2w0xVBTRCkCWLMbuipX2HP
 NeTFZd/AGhJ7hKtR+A3nLrdz+dO6cQo9QCuqTI9QXf4WR+Z0A673ZKVwLrX/+59iNs/aUe0ELkR
 PJhZD6pjblT305TSLuM93NxFtE59LwnXZ6XPqW1bXSK62IkjSjbnDeo1IBgXIK17IFOUPVC7Fap
 phldzzCSWFx3BS5bnoVRtFnlc9BE22ii5jOrzTQCEAxH4+AWkuc4Fs5VVMEK7VcorCPuBnPiWM6
 OvQcvpYiIpLrXhBAJ1uGXEPn+mGnuooRpYEUIfF1mauOXPLL5Rg55i+DPP4Jutn4of9QzcSw2e6
 t/hp/yBBeM/Wy5DMMJHGqEMyqel49Xe1a1X7T3NVjVhqO1Q0A2eWjUChXTAQHndWeSmI5bUMonC
 NA8lnR4mE4I3x/D3zNw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXzUIBzlC5iBU2
 C462KiSPGfkGz5b5HAbOUT1m/pbGSK9E1fknNE+hmUECyK3FwFV3gXBlZNLOCMnkAEPnNiQuGEn
 v0ohSi3soB382O2/AnA3vlmJhr1as+g=
X-Proofpoint-ORIG-GUID: Ycx0_GyEx1m_OjrGWTh-3bqRjfiU_ljB
X-Proofpoint-GUID: Ycx0_GyEx1m_OjrGWTh-3bqRjfiU_ljB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Wed, Dec 2, 2026 at 4:17=E2=80=AFAM Eric Curtin <ericcurtin17@gmail.com>=
 wrote:
>
> From: Eric Curtin <eric.curtin@docker.com>
>
> With arm64 boot-time page size selection PAGE_SIZE is not a
> compile-time constant. BUFFER_SIZE is derived from it, so struct
> mmc_test_card can no longer embed a scratch[BUFFER_SIZE] array.
>
> Make scratch a pointer into the same allocation as the flexible buffer
> member: allocate 2 * BUFFER_SIZE in mtf_test_write() and point scratch
> at the second half.
>
> No functional change for compile-time page sizes.
>
> Signed-off-by: Eric Curtin <eric.curtin@docker.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/core/mmc_test.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/mmc/core/mmc_test.c b/drivers/mmc/core/mmc_test.c
> index 4dc16649e61d..686e91b36ab6 100644
> --- a/drivers/mmc/core/mmc_test.c
> +++ b/drivers/mmc/core/mmc_test.c
> @@ -138,12 +138,12 @@ struct mmc_test_dbgfs_file {
>   * @highmem: buffer for highmem tests
>   * @area: information for performance tests
>   * @gr: pointer to results of current testcase
> - * @buffer: transfer buffer
> + * @buffer: transfer buffer, followed by the scratch buffer
>   */
>  struct mmc_test_card {
>         struct mmc_card *card;
>
> -       u8              scratch[BUFFER_SIZE];
> +       u8              *scratch;
>  #ifdef CONFIG_HIGHMEM
>         struct page     *highmem;
>  #endif
> @@ -3088,7 +3088,7 @@ static ssize_t mtf_test_write(struct file *file, co=
nst char __user *buf,
>         if (ret)
>                 return ret;
>
> -       test =3D kzalloc_flex(*test, buffer, BUFFER_SIZE);
> +       test =3D kzalloc_flex(*test, buffer, 2 * BUFFER_SIZE);
>         if (!test)
>                 return -ENOMEM;
>
> @@ -3099,6 +3099,7 @@ static ssize_t mtf_test_write(struct file *file, co=
nst char __user *buf,
>         mmc_test_free_result(card);
>
>         test->card =3D card;
> +       test->scratch =3D test->buffer + BUFFER_SIZE;
>
>  #ifdef CONFIG_HIGHMEM
>         test->highmem =3D alloc_pages(GFP_KERNEL | __GFP_HIGHMEM, BUFFER_=
ORDER);
