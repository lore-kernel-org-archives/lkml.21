Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055326;
	b=WoPH5Chwq2FXY/v6fIzP6EXLag4+3l/gRhtFM9MCPKOhHV+d/BtG1+uJXL6oLLxntcvh
	 DBVK5q1DOoHv7IY3mvIroyuaScR/6gnXfXs2mbCevIEgUcwOhu3Pm7fuocNFTSqTvSELX
	 lBFml8mH9EDujKxS5eAebs8Uyo9aNy0gF/v0vCyqrP8kN9051ilr4F541Epa4vq1u1Cdw
	 eAeCpBq8+/RAslakMCwKTmY4drfaN26EEJjOM5E0WbO/EgsFz77cygpsT/+qEqmZ0kLgl
	 TGQFCiR/dVzTLP2LVXCLPrca3CmPXKB+zP8+dtMcOk9CqQx7zPQoflOLHBb7OjUew8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055326;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MtF6w0Nh0fGMz/k9wu/1ytDhqqyDQPQMW2KmGe1jMwE=;
	b=YLxRfErcM5ZgVL5jnl5EbP/1V7Zl5LlkgtuSUZI0KNWcplYfMK0sEUmFKfqXR7h0Tg6Z
	 5bQLt8RkHB9ASgspoeGKUneF237Yfz0TDo50bxcwWtX4XT2PcbOLyV2OVKxgoCuDPk7AN
	 H+cKzsya1LRD5IcCa0smI9a0nfrEN1Wk1Zo2h2BvRllErGC6tYHUP842Tc582KfY/b7nx
	 EuMMKLdWPieboX0rcocGrP9PePCN1dxQbulieudt/Y3KE3wFHJ1bLN6ze77C7MVwnKCUI
	 glxw1zKIV8BzXdYZSq43Dzj0SJSQHrcUPo1k1M481/S6OAQ5wZH77Fjzg+JmhxtOYQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNhMH9F1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LT3wCrcm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AA1606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15AA1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNhMH9F1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LT3wCrcm
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjrOH4051604
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MtF6w0Nh0fGMz/k9wu/1ytDhqqyDQPQMW2KmGe1jMwE=; b=VNhMH9F1U0FCXf+r
	hdz1beLxZbIhnmAeqbyU964WLiQgomgYmeNzv1KRMQZEjfO/KQYvAPaCdrwSX7or
	C9Dgoh+CXM0bL8OTDt+zKqr5cO67qAsNozuXdPcHRPci3Kz4wunT1UEIL5nJW7Br
	Gt5HGwAttXlB2QWP8L1/6wtgLcXuxfVMPJFVZfB0OiCiA/ReiYlaPLqgpd4sHNMe
	wTJC37GVxZBz5fxnZyQsJWqV4oS9mOiXdSf59CdFAw/EJot14t37BpwBCuvXnR90
	48pp5MtSA/wUjguobB7ZcolZ6bq67MDe7/4OGeEp9FnJ7lEa60OJsKCXjGvLQ1Qf
	v09wbw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyh7ma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:25 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0f5721453so33867935ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:15:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055324; cv=none;
        d=google.com; s=arc-20260327;
        b=GoV94/mwVcVjZh80aslucStDYts0MjhCoWn5bhGbEOxMpITYKx2++MtJv9sFcvcS3X
         c4pHH0vV/at/yPhD1jBZc4ITP8f+qhf210QXJfTnOci5pIUCSLwlhV3pLG3zhy205bf2
         vl7sxFMa2ng8GsFRltNdvd7g60ThM0Gmss0nYqullQj/D0SYPwe8UuVlUMXf3Oam6WVZ
         g2RT/kVFb6CqM9kKeM1KtLT0yYEBFubtNjH2+ttSeyXPqqJGoTjt2sbV+ubC4d3Z+mI/
         Ty2DAocQcvCxjXajEXTwSXu2ndZJdaeum4W95Q0EPKjVL/av0SajLL/zafObyoNPXV3C
         TW/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MtF6w0Nh0fGMz/k9wu/1ytDhqqyDQPQMW2KmGe1jMwE=;
        fh=d3qq2m2rim+0up/lO1r21qie4n0WD4xRaXirYOa+PN4=;
        b=XVgEDZ8btK2UjXXg2+VDFS5mOUTG4ifZ3K3XOJFL+3JTrk21sdWpzl1Z/1blxKkaQz
         VLJxpQujZncoNwlOxN82+GqNypQPNJd8oiVyKiVoNS95QS1c4yESxXkG9i+GLYHygVQu
         f/9eVxLcs17OMfAf4pWI0D6pnp2LIfYqb24wFPjA4zVszvTszvsMKdC66naFi6OZlh48
         ewVHEkZ9fOHDRautG3iUg1UXJo7tAlvPurg8IA3DoA2YPFFWbWn8J1jZMt4v6VJoErbf
         x/IFxTj4souEasO40eaafH42Pv8lgsnxFmV/WriLSn056p8qlo12oYXWVg8pqqWHUAJL
         fM8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055324; x=1796660124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MtF6w0Nh0fGMz/k9wu/1ytDhqqyDQPQMW2KmGe1jMwE=;
        b=LT3wCrcmECzxRyyJGJZbOPuXtAzGLYO+DrlntNGf2zvZ7pFLDvLY00dV/cheL4xksr
         wLuhu/c8Ocl2TT+sg2SWj9u6bIWGbFwWsO5c7Bi/oln4PtGnj5ka33X2pZ/7nzhCs/p9
         rQ8A+/X9lmlBH23FaO40IJqEvoQ/B3Y9cz/1ScqVuWt4QROWzUxnl0hEwZ1YEUHsAzDZ
         xbSJULiznizwepVMnYIrRHS5y6KuobR9HnVgFXEKh7Nb8rEwor2PXjZ4TcGWeDoChLo8
         WTT+LbBD17341dJtgqr8yoWJ0yFpqO5NTC5swfsmoCx7ZLCItOwmnWzQ4ra3MM4URP2p
         ZcJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055324; x=1796660124;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MtF6w0Nh0fGMz/k9wu/1ytDhqqyDQPQMW2KmGe1jMwE=;
        b=iuPNtEbdeqKNX/hNo+ppFM29LLMYOg8GoNm/liCuZl5D3jDeVzP2w6XVN+p1zXMnBq
         jI8el/56CpGfCEfLttzt5jk0zv4g73FDXGxOUgXSeXJ12IHT+wIz3oBTyALGHbQYOhwh
         QXTd+qndeewbtpHofKbsG/49TbKkX3UOMld4y0j444dB0H57XL7puuABZ5uBe3XS/KJ9
         SbvVxjX4+hfN+R5RNO58fu5qNniE7Zb+0AvQGVfwL4L4rWemdiiPmsjGa0t9CQ22UUdC
         G0Nc+YRjTS0USFQXHfS2cEvUb/q8YfJULN0Rjck2jbSLF2JjM2xWIrny2xclJkIC+UZ5
         xCLw==
X-Forwarded-Encrypted: i=1; AL+hErHES1Z8xKtHtWJ95wDZGk7S5VLBmsJT7AmaLj7aFkYitNxIvsz8TAGLQSJUDJlzvaXMdxU/f0mSCXHQxr8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oEbuGGqh4uV49vljm9se/6n2ZJa8j3PzTCA5RM1+FsQ+Go7K0
	EMkspTAp780hDJ9ge3FHPRimbZ2/MQvI89UMZFo/kuUGDrVauCsFkHf273Qxw7NCTtbL0MCVdHv
	bqN71U/xwLA5yTDQiBZB7/iOuuPGVZzztf0WgxOpZp2Xb9ZU+i2zqYMRBp75JWyzc8fKMftcTuf
	2o0k3INJAn2GH5QtAo7DwM/yzt5JdNGSNfihXyBtI3Yg==
X-Gm-Gg: AZFdTZdIdi3XFQLkrqNUhNfsMy7jdYJi91Vm8dWAYoinYUG2bGnr7EuMVdeLeGtZf5o
	H3Xb3ectEBn7vK4susGb57daFwOPxA3ZS3h164Gi2qnL+tcBqPVZNAVL3jkUkuyorTN+5rkJXEa
	arKF6qdlZ4wZ8wZpERD0kjUKujd1N4gMOcud9XBL0W0tZZUB7cG4RHrzDpxA==
X-Received: by 2002:a17:903:298c:b0:2ed:3f47:9699 with SMTP id d9443c01a7336-2f03f14a43emr358132325ad.38.1796055324228;
        Mon, 30 Nov 2026 08:15:24 -0800 (PST)
X-Received: by 2002:a17:903:298c:b0:2ed:3f47:9699 with SMTP id
 d9443c01a7336-2f03f14a43emr358131715ad.38.1796055323654; Mon, 30 Nov 2026
 08:15:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2c5f6a551f5375a5f92728b1aee036d05eebad7f.camel@lenze.com>
In-Reply-To: <2c5f6a551f5375a5f92728b1aee036d05eebad7f.camel@lenze.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:12 +0100
X-Gm-Features: Aa3M54ogyKBJ8TaCCu5ZZWoM1IQujl3rrLPri_HfCSIA2wPG6Iy7kyzRT0xXwsM
Message-ID: <CAPx+jO-FvLtnHiK3wb3YujU90LCvQS7=frHBT7n_zv7_E+2ErQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: dw_mmc: Read clk-phase DT settings earlier
To: "Brandt, Oliver - Lenze" <Oliver.Brandt@lenze.com>
Cc: "linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
        "ulfh@kernel.org" <ulfh@kernel.org>,
        "jh80.chung@samsung.com" <jh80.chung@samsung.com>,
        "shawn.lin@rock-chips.com" <shawn.lin@rock-chips.com>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX77ZACfJmayxp
 H+rK9qzwabFgdX9BAsDOb/IZrfz25UX31j/cQP46e4IqjbgTqCxmmeFvU5y1NbHdBe/lvp9dKyb
 7/gGn/EC68IGJafN+9n34Tf+SeWbbJQ3H26EvM9ZocebcF4ZhGPZmCUImMP5vEFK/Ep3n1EkljV
 dAhE0HBFoABEvn4FhZa7R8anWn+dKjfaVzUZjI23o3A0bJCbho1nJ5mO7YZcMIleKJAkkY4JIg5
 GFuLC1tAa0xOEpajfLlwaVoh6nB8ErlXPFYRKz3W8Z8E+OCoNLAcfEFf5CXzSWefhykno/wm0Vl
 rx644KvECYaIEMfHqo6QmtjEsMnMLMhvWyahMM1X/Bsu/P/3cTYJ3oa0yOR086wkiOKnRm0iCBy
 AWqNrELIVq9lBjWFk4A2v1nLrG1pdKAw0ggrGppbJiHq+mwsayzoV49Z3apMbRd/VQWx7pmLgnh
 1LwJBEmXf9kNyV6M/Xg==
X-Proofpoint-ORIG-GUID: kJ1-yKaEXSLQpKZ951zKA5Rm4OeOroBi
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0da11d cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=A8VV0cNcAAAA:8
 a=OxPw_i3B9sxgG9_KDlsA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
 a=RX_eLG2xevC2nMPHdL1N:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX2TJUVxrs/dQK
 g1HNweH5bSPMBU0OqUZbaIQROqDYN2Ss0z6Z/70l9zfArCfLJkTT5BPNmeE+2eZJNvABSkGcYff
 J8M/DbTZUvtkZIffvTL6xoj5RnyQTQE=
X-Proofpoint-GUID: kJ1-yKaEXSLQpKZ951zKA5Rm4OeOroBi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064

On Thu, Nov 12, 2026 at 5:16=E2=80=AFPM Brandt, Oliver - Lenze
<Oliver.Brandt@lenze.com> wrote:
>
> With a kernel 7.3.3 we saw the following on a SoCFPGA (Cyclone 5) based
> board during initialization when using a high-speed SD-card:
>
>   dw_mmc ff704000.mmc: DW MMC controller at irq 53,32 bit host data width=
,1024 deep fifo
>   dw_mmc ff704000.mmc: Got CD GPIO
>   dw_mmc ff704000.mmc: Got WP GPIO
>   mmc_host mmc0: Bus speed =3D 50000000Hz (req 400000Hz, actual 396825HZ =
div =3D 63)
>   mmc_host mmc0: Bus speed =3D 50000000Hz (req 50000000Hz, actual 5000000=
0HZ div =3D 0)
>   mmc0: error -110 whilst initialising SD card
>   mmc_host mmc0: Bus speed =3D 50000000Hz (req 300000Hz, actual 297619HZ =
div =3D 84)
>   mmc_host mmc0: Bus speed =3D 50000000Hz (req 50000000Hz, actual 5000000=
0HZ div =3D 0)
>   mmc0: error -110 whilst initialising SD card
>   mmc_host mmc0: Bus speed =3D 50000000Hz (req 200000Hz, actual 200000HZ =
div =3D 125)
>   mmc_host mmc0: Bus speed =3D 50000000Hz (req 50000000Hz, actual 5000000=
0HZ div =3D 0)
>   mmc0: error -110 whilst initialising SD card
>   mmc_host mmc0: Bus speed =3D 50000000Hz (req 100000Hz, actual 100000HZ =
div =3D 250)
>   mmc_host mmc0: Bus speed =3D 50000000Hz (req 50000000Hz, actual 5000000=
0HZ div =3D 0)
>   mmc0: error -110 whilst initialising SD card
>
> The SD-card was not usable in the following.
>
> Reason: Since commit 3f1628baa51e ("mmc: dw_mmc-pltfm: Use phase_map for
> SoCFPGA clock phase configuration") host->phase_map is used in order to
> get the phase settings for MMC_TIMING_SD_HS. This is done in drv_data->in=
it
> (dw_mci_socfpga_priv_init()) which is called before dw_mci_init_host(). A=
s
> host->phase_map will be initialized only during dw_mci_init_host(), we'll
> call dw_mci_socfpga_priv_init() without the needed data.
>
> Calling mmc_of_parse_clk_phase() from dw_mci_parse_dt() instead of
> dw_mci_init_host() ensures that we have valid data when calling
> dw_mci_socfpga_priv_init()
>
> Fixes: 3f1628baa51e ("mmc: dw_mmc-pltfm: Use phase_map for SoCFPGA clock =
phase configuration")
> Fixes: 0d944576c99e ("mmc: dw_mmc: Add parsing mmc_clk_phase_map support"=
)
> Cc: stable@vger.kernel.org
> Signed-off-by: Oliver Brandt <oliver.brandt@lenze.com>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
> - Replacement for obsolete patch; Sashiko has found a much simpler and
>   cleaner solution.
> - Link to obsolete patch: https://lore.kernel.org/linux-mmc/140317dff0feb=
9d62b580b1e3170ccb10b8af181.camel@lenze.com/
>
>  drivers/mmc/host/dw_mmc.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/mmc/host/dw_mmc.c b/drivers/mmc/host/dw_mmc.c
> index cf5cecc5491d5..cd44898d44f3c 100644
> --- a/drivers/mmc/host/dw_mmc.c
> +++ b/drivers/mmc/host/dw_mmc.c
> @@ -2850,8 +2850,6 @@ static int dw_mci_init_host(struct dw_mci *host)
>         if (ret)
>                 return ret;
>
> -       mmc_of_parse_clk_phase(host->dev, &host->phase_map);
> -
>         ret =3D dw_mci_init_host_caps(host);
>         if (ret)
>                 return ret;
> @@ -3143,6 +3141,8 @@ static int dw_mci_parse_dt(struct dw_mci *host)
>         if (!host->bus_hz && !device_property_read_u32(dev, "clock-freque=
ncy", &clock_frequency))
>                 host->bus_hz =3D clock_frequency;
>
> +       mmc_of_parse_clk_phase(host->dev, &host->phase_map);
> +
>         if (drv_data && drv_data->parse_dt) {
>                 ret =3D drv_data->parse_dt(host);
>                 if (ret)
> --
> 2.47.3
>
