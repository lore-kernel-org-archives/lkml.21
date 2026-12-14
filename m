Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265077;
	b=Z+GVCj2YSxTxc4YUIEtilYKkWgXY2ZzrTOZ4TUEN8K2NereYH+sgFJUoWylh+9YrM/ln
	 8CjhSy9UXOBiLrU4QTkQHVS+o0pznyYFJLGvACT5TeQ8VLIz498ptcaiOJOEbFYPEJsWS
	 AELb2ovLIK9420rUfkih5ciBy2FEctLHo9ASENwlUU35iKHbzQvZYCu+ul4kJ+TAk7KCJ
	 ET/pwQYalUV8v/+s9yLK1e4tlgRPYQmx+qlEV7Fq2c5hAwcHvVnmedq/WBSkgZQj8fgM+
	 RrGRtUtn1mmZ9vWiL1MDLsNZDK6oou//b3le2R+zP61HRknviK6ScJy5H96iJRSQNYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265077;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=;
	b=DL0CGqVJ8UcVST37pIlgQ421+Mkf0YeP4M/OZ1yceydC5hSOwqkHtsefouMftxeJtbMz
	 ady27jHNiZTJVm23okIjETsiMymmb1Umez/1AsFsUVYW9ziO62d1bpCsLdqdP24CdaLFb
	 rtOA8M9jJVaD47A8YYknkqv+3shZPpVgtby+4oKLD2MWDXYtFg3J2Pj+zrdzhfihHgiq5
	 Jz7toYc8YXBA9Kx0niokcqeiUVfVaJ/P515N5cJS1LZwSh7jLiDGhjQl6cMo8fErzVQCJ
	 W8fUaCCGOwcmS1mJQI8A6XDlJZjjCDO4e+dkpa5zv2/8JE1WcPIg4bsJ0daVAoZAjZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUw1wBfs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VdhVovIw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583BD606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 583BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUw1wBfs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VdhVovIw
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAu3S2253921
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:17:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=; b=QUw1wBfsD7c05Zgy
	sHE7U9OV0YelO67Ref9PiveBwAURZw7Y7Oc4dwKE7DjLJQJMvlNnwb3Hy8yVN1y7
	4N/pKTuIUuhkQTiQoC8VAwqgSUP0Bz/OuKgcAGwdWwP0OZVM1lrs4mEwIH/lxnja
	Q+13IHXt9nHX/Vs1eLadGaws0acZkNMKzySyBESEOc88df5hEB02BgC90Ev/rDxz
	kJSe96JVxWlY0IyECxvRr1Kuom0REiaVzlLmfvts2fQCyAWiFAIHGgOdfasZI3pc
	pUQuygXB6cXUo6JBexXD7wIdyC9/5O1itzknmp3W6WeGph54pekilUIlBU5Jx1Kf
	6hIKiw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje989gc4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:17:56 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f02c63901aso29248745ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:17:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265076; cv=none;
        d=google.com; s=arc-20260327;
        b=N9XazyVef+fDbRwxU36MwQBJ7NdZj7ZqqqbojePnusuOUzwZkeM2iiBei4jchTueYC
         wgw1kPK7KVKHJYsFBNZPi06+5PBcE+Yax8eNy7QmP5Zlcu9bcvlYckJgWT+XsN4MgkTM
         J9F8bdLZ8tww+YT9l/rdHvHBhDipSBbvIU/9rNSzq4Qm9zyvOoq6rk85bhIUXXEk6mnx
         36pntouExRG0PabpCdkLZvzpb3d7J/q0DZ1AApl3mv1nB4IciFYbyQY6aZmY/RlLeGKS
         tyx8R6tD9HFrGMnSGcwnoFVbIGkOeGsfaHlyfMkHszCALPNrKAUNc2X/yabjkaBGvpnt
         7ewA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=;
        fh=s7+yCxPiWhBiU5LSOT14q7roxM5n6MCtVknqK7NdEJc=;
        b=Iknn/9dS1Wc6tPnySkywb79VCYrCn5n4T+7Agh5h0eWPa/WZCPJS2zywfm9b0joat4
         X7/0i44e7a5RFGkcYe/FQ3E3qE8kXeF7jDaABHUWz0ua2sEOaouuGjUuvfA3zf1izcH4
         5GlKGsB8yBbXoBaDb+ii9G+tziou50xELwJNquPT5ArF1tOICtzgUtaP3j8GVaC+5u36
         7HB3RapXF0NbGZWB69rsgHKxZTrOJAFTlRhn4k3norwA5KlekOyA1mZjz0V9Dmz308Uu
         FppndZ4Zx2NiBJK/1DweGd8gy8mcem9LFkoYUUj9VXSLqzs3GrHUPpp6193fwyW4e9gg
         Ik4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265076; x=1797869876; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=;
        b=VdhVovIwIvn2RjoWHHcKU+STjweGjmfv/XhYAoRPY8cp1qITwU/PX5Boo0Zi86Rp6u
         0NpNMimz9xh+INi3vqq5z+L+fbPgF509nLdQdubJW2KyS1mTQGQCYSXh1ynTUkueejeq
         ELqA+FWGGpizORDeMKEgzGT1Y/zapWVBbEB0MeqVOwPQu1higIz9SzSlrJ5Q+zuxyIKJ
         ke+F5tyC5mhJXLQjFB28xagBdkEXjGI98ZiVQcAKXI5ItviBMdMeJIyrNjhumyw1bT4N
         LemrgUoGXXZ8/UxnGaM0eGfmD8fhZqb5I76Xy2DCZhcZ0qz1jkGTM6MR0QiX8WxBS8Wn
         fGZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265076; x=1797869876;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rrFWisSwV6/jOsCJKgsyaNYgOwmNdIYlszao8j5qlI=;
        b=ZjrklN3BnMFZK26uSkPPhPpp9b5Gd3r9BDG0eQo61wHkix9bElxa1T5O2z08UBfqYo
         qTSvr4t+mz+/LqD4fPxa4Xky4TI8M9vVrgCQF7kb8cm1DFbUP4HeZSMO1qTf6hwIuQOW
         KKspU2M2NV4x6QFpHr+r37bZTWb2p/m1lyXv13mi245zSTT06EUmd2bBUMKwDxYGyjy4
         7vdYbj2y9g7y0/zOBZ0ZZRbla+7wh/L9FZJcz9VAqHS0SwrhQU78opAC8XZtfkw1chWW
         3CAXDX4U/Fyr3Tv/MzX9G8JlkGnCqEd7X7hTT8ziTime6v4ifxE0GI7cU3UdNbWRA+TP
         iTSA==
X-Forwarded-Encrypted: i=1; AL+hErFRYnBIbgRtUAZMh7JrxqKHbN2k5BUIJOYV/w/eJSR4wtF+E4u0oIKNOn19XKvJRi6LY5AiGft6UoPgRQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrm3JLw15hdN6xdxh0DeyUxkDPOv4OmocZNqstcqBeWcrND30z
	vVlQAZ5lobRVH1ty92Gzl3iPomwrNc8wlfcZPE/KtagsUCz3UcNgt7B1Xjmjq09SSKM0IEq1bWb
	2iF+ZUBVeZNUMAOYbEm40RBriW8Z9eKOu55VaEvoGiCT1SHmMrnuMRpoz3c3QfJq+vIF3SVYDcV
	qsznXa6sOYrw4AQ+KnIKoAR7wnWbF7Kfoes6FOlL/jTQ==
X-Gm-Gg: AZFdTZejtjXJGjvKDMQFesC0rKDcgtUifCG4Z5iwyhb7SDrg/f/DkH+PWhwO50Qg8IC
	dpUBK61Az1aXSpUhtE0+F0TWMWrICFLGjsSdV2kOr+QS5vbiEFhUQHmCJEMR9J4N5pURpf5ih2D
	zagWX6QvHWHHjUOy9PaQQAx3kX1ANKUjel8epRNuhXOhPvEkjxA+Ia7Z0TVlaiKVmS7dDJ
X-Received: by 2002:a17:90b:3f4c:b0:3a7:b260:9ced with SMTP id 98e67ed59e1d1-3b8ea012902mr5097165a91.58.1797265075688;
        Mon, 14 Dec 2026 08:17:55 -0800 (PST)
X-Received: by 2002:a17:90b:3f4c:b0:3a7:b260:9ced with SMTP id
 98e67ed59e1d1-3b8ea012902mr5097141a91.58.1797265075143; Mon, 14 Dec 2026
 08:17:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126182944.3136900-1-jernej.skrabec@gmail.com>
In-Reply-To: <20261126182944.3136900-1-jernej.skrabec@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:41 +0100
X-Gm-Features: Aa3M54qVp9gz1ahecVg6fWqqlKYUC77iZwxPItqyMAnXRz9QdGQlSi4-O8-v2lU
Message-ID: <CAPx+jO8F3Xb2uK_R-DGaZWtPXTxdsNwjepXoeEzn8r5fmZB3=A@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] mmc: sunxi: preparation for A523 UHS support
To: Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
        Samuel Holland <samuel@sholland.org>,
        Andre Przywara <andre.przywara@arm.com>,
        Anfernee Cao <anferneemelokc5@gmail.com>, linux-mmc@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b2016b4 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=V8I_DPxh-XBV8yLgCisA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: qMxTautlyhMF0F4RjNR8-qimE8u7LS8g
X-Proofpoint-ORIG-GUID: qMxTautlyhMF0F4RjNR8-qimE8u7LS8g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX3VAVSzk4z1qG
 P4ETLKnzCnkrZUyqHGcVjHs1qx6bgyutwl6ZnfaT2VKw1infNVyNiDefhR51RPplFErSZwFdUws
 StwE0zVX9rdtv8WvdYEU0+OWYjvoH04/HcGwTKWkrmW1FJ4fIbfmiiDoVh3kw1JX3uEM6Y3nqwk
 w1aY+2UHxp2tQcnALs0Awj9u5jjuEhT64g74ndt3BwX0brbrai9uOeZK/3ICvOVlaqsNmvN2PXK
 HXY5fQ78Lbxy9i7vKJ7NxjkmaVEB/4iK/Ka0VOJ45CkNsUIw/2VNVSX+4I0b8ZBC1dUm+B/nqgV
 BWYQLpFkM8SIhG7DTL53Y5Wlk1oag4w1MsAuq5ecPQ3xLPsUddI3btWnEp4GCVu7QBd5l0r0xBb
 piEWp1mNgZppqfrBS/nnhpkv91JQCH/BN+GfjSsVpn0gNoilOyu3VuKvhIi6GyQHAnsI5PDU9U4
 T+gh7bVrk0kBHDUgUjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXzwpyRLjX8Eot
 1QgAESFKpd4MG7a7Mdupv669tEWz+XqQTrVbJaLmhD6nx1XkReWrmEThOF5fAXYbens+WpuWisb
 ZyaOgSFCp8BrYH4YN4CKUVCMyetk/uM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140064

On Thu, Nov 26, 2026 at 7:30=E2=80=AFPM Jernej Skrabec <jernej.skrabec@gmai=
l.com> wrote:
>
> This series paves the way for SD card UHS-I support on the A523, which
> will follow in a later series together with the A523 clock phases,
> delay-chain tuning and the PF bank supply switch.
>
> It improves the DMA setup and error reporting, which the UHS-I work
> builds upon: a DMA mask matching the shifted IDMA addresses, IDMA
> descriptors built from the mapped DMA segments as the DMA API requires,
> and CRC errors reported as -EILSEQ instead of -ETIMEDOUT, so the MMC
> core can request retuning.
>
> Tested on H3, H6 and H616 SoCs, on multiple boards, including Tanix TX6
> and OrangePi Plus2E.
>
> Changes in v2:
> - dropped patch 1, applied to mmc fixes
> - rebased on mmc next, which now contains the probe error path fix
>   the DMA mask patch depended on
> - Link to v1: https://lore.kernel.org/r/20261103183030.81078-1-jernej.skr=
abec@gmail.com
>
> Best regards,
> Jernej
>
> Jernej Skrabec (3):
>   mmc: sunxi: Set the IDMA DMA mask
>   mmc: sunxi: Build IDMA descriptors from mapped SG list
>   mmc: sunxi: Distinguish CRC and timeout errors
>
>  drivers/mmc/host/sunxi-mmc.c | 116 +++++++++++++++++++++++------------
>  1 file changed, 77 insertions(+), 39 deletions(-)
>
>
> base-commit: 299ac25f5af7cbba27d80e4eaa8f9c703c96b2dc
> --
> 2.43.0
>

The series applied for next, thanks!

Kind regards
Uffe
