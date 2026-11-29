Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795947188;
	b=s4neHfWDvqNduzzMBE/xt3ZjoWV5R/YiGBx3tTQVrCs3ss0tVbdW0BVGFlUv35Hn6nWt
	 gJbVHu+k8xJ0wSuG+OQsGfjcx4IfBvhQPCHsIpwINJlgMT9lOX21bZvUGDCOBCYnb+Bjs
	 EFhOMSyF4ERaD2ynRuso/vkU4qqLcWNfKyT/xXX+TnAuRnRPkPWp2vYZHRQzgRN0LbmkU
	 ari7h6jneIZbor7ZUwLCAyqQXO98gE8nktcxEBvVjyyOJd/qh9q3LSz4/Ic6GQtUIog1Q
	 DVzkUVSIT/Jq1iCDmtKIU5t1e6Ujfk4QZdQNu3d89SPKbEBiGbcG/b1qWgrjdAZ3a/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947188;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ckjr+xSwx1mqdAvlZzc8ZicIgPY4YVhhj9qhIu3h3y4=;
	b=EswvQP61KrBxIxsYEf4acinLj45M2QD1aPb11VhGet/WK8x4jzuhCXF8mVX64zkaHFCJ
	 7dQqI1dILzXozPUn4OhxIVFc2W4zZzjm3Bw+aXJ6/DzRYaThP87X1I3WHqkDy1r4wdYxY
	 KlgYsMS2W+UjcgnDmPWk1C7ad2R6R4nyemo8XSqKORRKXk1Kvyn1NwMYNeEVPiRmaJQkT
	 m9U6mWMAnSwxbbqYFTq/do3XY7rUBsBE2w2/J4ADhWTeWzg3qG9QuTh40UBg9YGZFzHMW
	 Plj+JVHRfxqimV8F2uchgaZGMNqSPmN0fUUE+WmYZj290GQVirTfxXTSFNNZFtNSMsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V7XYQjhQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XwUWHNIk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B563606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B563606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V7XYQjhQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XwUWHNIk
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT4I99E3797318
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:13:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ckjr+xSwx1mqdAvlZzc8ZicIgPY4YVhhj9qhIu3h3y4=; b=V7XYQjhQ70KXEiAN
	pIu1ixs8kHwXNBPGRioQ6xoUUiG9jirXJ0cn43Ra06ZmfwxfqisBPD1h6fSMQ/u8
	n3zqtjIj2lQ34ebX23qZ00hvmGbUWQX13/8qUsyHpNyYUz3iGqUQ+4HyYlaxpOQ2
	YySWeW3yqXonate8AUnUAGw5rgY8k45Qf0Gim0MXEDF8aLtaWMAUMHA1zuEX4lta
	yWejutWqp7s9Ye5UezA1QY8JxXO5Ilh5AFRHRamT3ltDju13VAjMJcY6/8Kle+sv
	zuXgqTtMVhhIwH3qMqQ2eW1Rl5Sb+0Y1z5yf2sbJAPRaAZsB8FJZV84RH3LmEbh1
	tM+1jw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnek0e0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:13:06 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9213659143bso113290156d6.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:13:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795947185; cv=none;
        d=google.com; s=arc-20260327;
        b=VJOdzBTQWXF4vQyog4kBqidHTFg08hAt/ya7KSN/gcAHIXfYEFKY9zoavCjBy3ZZBm
         jPdnQYoAcP8oFYFWX12mQoUNab+VavIjv1+am4hMSpvjjBTw8HT+gZJ/wrqk1yhSTshm
         ZqylvV+xWuCUMiBL8xgCi89MWK+ShO2EZInApManOs/dHWjKx6TCarFomt+qqsomFHE6
         hZmrbY1I6zsAFv8+3Nx1nAJlTjBt75WNAMZmOOd5wqZ4SR2kV87Q8c4P1C5PSvR0otNG
         g4DW2uMUn+VyrvgLnEd/MRxqpkjSRfwOsgiWgO+8N7EHuALiPkkKZiNB/T6uTIvX74uw
         Yfiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ckjr+xSwx1mqdAvlZzc8ZicIgPY4YVhhj9qhIu3h3y4=;
        fh=7/yAhjuvUStRyl/728zyr/SxdczIZiB7ouMe40y41T8=;
        b=ANWvhMPtwb+YEl39ycEtA7EAs6+GjhtHaJJt/m1GxWVN/H0EyKAP9sDBZK4wJBLDJw
         IfN47SyuLMXLWVM3Qdh5x3rAoHprOTec8ZJSTWsxPBCc8JQCmT0edeA3v3RODDcrDzII
         Btv4VQD1uNzVLMDO5oTt+B+j24fmgjgmCnyZI1bu8W6NiTtTjkpmJx5fvTBRL86rIvI1
         64fGyCNrFbqIg8w5b99fEGOJ5XCSNsvM1f0RQPlYl3X//nmwYgBokfbU4kyvUtNR3C8N
         y7ZSw2iqmRyyHAUJvEif3kEXgXGs/h5httJYWw2lJJWXyizz1HvrQEpHw1KnhwliBRL7
         o87A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795947185; x=1796551985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ckjr+xSwx1mqdAvlZzc8ZicIgPY4YVhhj9qhIu3h3y4=;
        b=XwUWHNIkXch7w19/GNf3oUyZTtZjBoeEia+E7msnqKGDJcfSV1fiApBiYYTKPwNT3A
         D3ZsXowSTaGuIIW3/8asmGFf1i0xjHhg4jnvB+emjdE93pzadboaOI2SNnRtnMz2O3fL
         U9aUiOQuR+fkLOO7JV/o9FqqMsHAlMDbdr//6LCJVYh6FknW0NS3o0ztxjU2GYTa+Of7
         uBP538FuCfGC8v6of26ihgJh7umQa7EpXOWFldZPAfsbb1i8/5mL8Qan7/y3i58th0Mj
         lIRagHCHBSK+qkXgEinzX78pedPZ4uNtUCiybmCJysVZjXYETuW11Qz8V8Vw/twVdJRd
         Tpvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795947185; x=1796551985;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ckjr+xSwx1mqdAvlZzc8ZicIgPY4YVhhj9qhIu3h3y4=;
        b=kQK30o3/wtJJFxRXdNaqid4ivdmHHCfEjKiZXrESzG9LNJFhvBvStYOY0/4KxwP6T3
         cU6rZ3BTdSfK9gNYVuaQl0CwvzAeikHN2sx0l8RaXE84wLuEiW8Qc18ANUlK5RJF5DiL
         EUykVvRcu4pmjHUfT027YwRFjBIfQ2HWbrF/yggAmFTg5zpofXrE4g/gTJ5AnTBQGiiE
         0BXlJCI1MNo/MF2SGBFiruZztl10Be6rHFRQ+QxFkaGyVzMGnptuE2PAM9i2dz8DAMHt
         cZC/9Nc/22GuMDBJpmT4h3yzfCmp2xd4uHaf4V0CHNbu/DJBFzRrChhmVwdUYafokayZ
         DYfg==
X-Forwarded-Encrypted: i=1; AL+hErHieEpCH/LsCA6py7Af861zbpde5ge4m9lt+aR9eYURxlgchmER+KW3mVFiFTx6mMcu2nhHtv4IsDy4h5E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9niquts/k8qLW8O8BC96ESbhzxneN/lT1Aw2mkVAgoEDRM/BQH
	0OyiGn4aCKKB6435xe2k5sT+PwMAiKxh6yCZe2Ze2Lc5MiJZdM6Xsqrvia4NAOoO1iovfRhGtBk
	nToATtwKcQUqUu5/GOcZVS9dA/KBAcluyu90HIYV9t9YrgFip7ePkwJvPy2cKevkCovLMEVMXNU
	UC/HdvuIj50jkE1/DWO3g8nBULR4E8ytyYBUb5doBldA==
X-Gm-Gg: AZFdTZeppanNh3u6mn0AEp8CqycCgHnGjDtcr/fHqd6xaaDSS+eQ9jqSKV6hjqt7aY6
	GiaA7NVB0LUazrBPWrlvj/gup94eqIZA1/pleUeWD+25gZcXyWQxZx1FxlLvgqeUAyeIR881mQb
	uL2eq16qUkrf26okY3VxOkb8V2uhC+ZSIh562FHF+qyfVUnE88ydBUTLemf4IdHMYcYXBS0Jwq+
	EjZa/s6GP9fEtMTvg==
X-Received: by 2002:a05:6214:2522:b0:91e:8160:55b3 with SMTP id 6a1803df08f44-92134af59a7mr550414236d6.53.1795947185343;
        Sun, 29 Nov 2026 02:13:05 -0800 (PST)
X-Received: by 2002:a05:6214:2522:b0:91e:8160:55b3 with SMTP id
 6a1803df08f44-92134af59a7mr550414046d6.53.1795947184963; Sun, 29 Nov 2026
 02:13:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com> <20261116040049.1795610-3-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261116040049.1795610-3-anup.patel@oss.qualcomm.com>
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 15:42:53 +0530
X-Gm-Features: Aa3M54rYmkgP33p-g3sW3ep-Ljd89SwQQF5X19rMmVy850O2-0FVcbIV__0umtY
Message-ID: <CAFR3w36=8HTCYV6jeX2xqf8nKHC42mQpoFV4sJVa=nXJeF_ncg@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] RISC-V: Use irqsave to prevent interrupt when
 accessing MPXY shared memory
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Sunil V L <sunilvl@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
        Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: JgshYRT2SNFHq5Z2Wcdxxrp74e0gm6fk
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0bfab2 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=fttU59HMXKoIahiz73IA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA0MCBTYWx0ZWRfX5ba+/rdT1+Wn
 Bc4pLP6Wld/TKDYFPfu79+szK26fce+LP6dyPeJfWt+r2ZxxMY/LEnCHnxtglC+qwf+Ofr2n83z
 mq9gtNRMxgoSwUdpKkWZBqxCEGb5TkYMClxsawcdHX7yBNMKi/S0ZdE9HNK8P2KwoGmE5zWjI5E
 Yw0ZTujtyglTvN8xwsAtXSMNFlKuLFAk5YxhENgBqP9dLcI3y8WCDGVhWnhczgdPpT4O/LZCIEh
 c6KxHpui1jLqMMVEzx8Q2sipEmcrwWUg+qjAVeAfMLUYPai2Ury/YkDatJuMwsTYs1WQyMkNqkB
 +Ry7evXqUlZX+G4Hw1Gxa97tMcoLPhQhaGK6lBI1vItHaIL8V46A6TmwuayrGuekWpxLe6Ex0zF
 dubQegAZSVG/kOSh5w3xYMwcEgqOdmz8SfdwHazf6xa/Baa0LOE4eOdUC6NHfCpkTF9cTLx+Rbo
 A7aam60ucEwZXf9rRkQ==
X-Proofpoint-GUID: JgshYRT2SNFHq5Z2Wcdxxrp74e0gm6fk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA0MCBTYWx0ZWRfX6Piil8BBXSEE
 PGGR8g2PcUWtUNSlMaz1WmX2H7DhSMsQc2YHYsS5yOgWLzAp4EYE5G3hxBK2mYH0r+zHs1unDza
 M3ZYAiZQ/bhgfsCIL4DS/JnHrMDSdos=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290040

On Mon, Nov 16, 2026 at 10:10=E2=80=AFAM Anup Patel <anup.patel@oss.qualcom=
m.com> wrote:
>
> Currently, get_cpu()/put_cpu() is used to prevent getting preempted when
> accessing shared memory but an external interrupt can still be taken whic=
h
> may invoke RPMI system IRQ driver potentially corrupting MPXY shared memo=
ry.
>
> To prevent the above, replace get_cpu()/put_cpu() with irq save/restore
> which ensures external interrupt can't corrupt MPXY shared memory.
>
> Co-developed-by: Jassi Brar <jassisinghbrar@gmail.com>
> Signed-off-by: Jassi Brar <jassisinghbrar@gmail.com>
> Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>
> ---
>  arch/riscv/kernel/sbi_mpxy.c | 114 +++++++++++++++++------------------
>  1 file changed, 57 insertions(+), 57 deletions(-)
>
> diff --git a/arch/riscv/kernel/sbi_mpxy.c b/arch/riscv/kernel/sbi_mpxy.c
> index 17a2cee21311..99ab3e552da3 100644
> --- a/arch/riscv/kernel/sbi_mpxy.c
> +++ b/arch/riscv/kernel/sbi_mpxy.c
> @@ -6,8 +6,10 @@
>   */
>

LGTM

Reviewed-by: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
