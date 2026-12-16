Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426600;
	b=2t6RsDO0KW7T/zukFXjkdHIdmLN6WLRkQ5Bg8MPFnnshtXsWd5OnQAG1k5r8PoOK9Z6A
	 M0/lI6YJhqFR+DYlqIoz+/TO1AAoQemhENV5Df5kdiwE1Cj/clDYGmH2zWNkGn0esEyKL
	 YuBKfOO/yLXuwQ+BIz/8TbIQI4NPsxkIybPJJBWnkMuEBRY/Z1bRHbCvazecCGPXoW18K
	 8Z3VJVAgDYtcxGsIU3QlRmyX2R3WJ/mHqH3oiI0cKZ0dOp/xOhbgR2UVNv+qwlCl6s4M3
	 uUGKl+HKGFHaUYu9qNxSEmeIZIADSPdcdSL4PNkqvcxCBoWtYgEbtTz/6ap12zvS8XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=;
	b=EI5NbP/wPuct77Nkf0B4J77chkPw14RUaTuIIEMlc3lVun109Uk0rr/+eI6amy56/MR5
	 ySE/JCLWKvEd4eBFT3Y3d/rFBn7sgLWK7ODBrGfV0bO659aC3zQI0EA9Zpaq8CB6RM+3L
	 xVHbLzqpFPjqszAmBid3Pi5MK2Io4O5jc9Rv91uqHM50ZZGmK9vVNP5M/y0SYdpj94tzt
	 46wTVz3uWZLFCwi7WHuC9V0hxQ80rMai0vCyh5Eoww/vyBqjOIgPVMts+frAf7BpaqVo2
	 gPpl2UAWLKrPbhW0Bg3GjCzYBSCz1Ift1/kIe/fQfcRJeUA1klOEubk/Dkg+2z+EUTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="o4u9o/yi";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajXtA89U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61055606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61055606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o4u9o/yi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajXtA89U
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb6au3380538
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:09:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=; b=o4
	u9o/yixB3k0wOMoUhNl6+/dzx6avYKwVq837TNodFBzEM8sjGqtvMBX7vDw6Vg8O
	jf+USOvqujFeQe8wZ/8QvE2eJWKAlG6NsuvQhbbScH71C+kiYj7z7OJqbsDjY+Qy
	5E85JSpTtgj2OYY3HuO5Meo6QRlYdyT6ceijuHy1jaaZgdnR5nPWA36YVe6gLbQk
	0RFJ2lYZ5019gfzvgCNvZ0YvkqjkiBWLnULLgJDWL2+XeTNfgTBFSxXC5iioKJTc
	ocFBvqItCC+d0bXTN0kOEyv75QxOqMjffubRT/AUbzax0O9tFSFphOXdo0ttkQnz
	DhIJzK6tvJJ9Us5HiLsQ==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a97fd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:09:59 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71e03f31ff9so988353eaf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:09:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797426598; cv=none;
        d=google.com; s=arc-20260327;
        b=eRxkD+J3kxFSV+VDaBH0E1SQUhgXaGeZEOZcj5mEZhjMADhZA27GN7MmaX/SLOLCRD
         isC0VHZNPG/bO8eW+3UTPzQRPvEtA677Z9sA79LeVDKatK5DxxT3CQ7wphMe/tEH0S1k
         PWmToBo9YKl0IvvZDYBrQnCQvuuWBC/fInb9GKz/9UCOPg3Y68uNIX0usE6Xo0Od+F3w
         7CgSgYLLeRKr7L21AwBuTvyCyF1aOngPSFTYZkC1c86hHynn+cOEdJUtRS6dnOy5sjnH
         tBLlHAdQb8TPY6bM4avIWGKUgjGgRf6cDZBpRRghJk1CW+gQ/jywFegaG2NkGUBpv2L5
         We7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=;
        fh=4A4orSo1B3g92W5FGDch7HU8gae5n8PV0How6HNHaMM=;
        b=A9a+LcT06PrRj1IBS41TOdnAhhsSajLuonVj810E5C1TJgSSPnM3DCZggimMnzmYom
         QB40H1o/p+hhn6pWISq8NauZ3zclUmaCO9bLxq2BBkJ06sV+8YULZq1jAEYBEmAj6nSE
         xEokVCwJqReexytYPas98v4jzV7yrqvCnp8YngpTUeVCeBsaTNrLIzBcfqU+4BSX/9uf
         tPICMP5+dssXdu8RjNHOE2lI5EZNAiWavXOphB4TNs9EYj99Kto6akx2V9ajGxz1MIeB
         91jYAF0XD6Dzgpdor+W3Hs57UXtxG0nZCZbN8vy/DVyiBQ4AR6D2/Ob0jxOIe3Gmr1j0
         xcfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797426598; x=1798031398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=;
        b=ajXtA89U3M+LO5HaKsMGBs0QJhDcpCBnYb8+xjG3PFhgw4gU4GKhMU68UAg4zzL2kO
         kg1J21Xa+UDPKzKPh69omhwvGavLnljoFB6TsTuCjpZFDxW2J/6RGFJx5kFItFCfSCwZ
         9IVxcnyGuIhqiT5fqaR6kMrKqT5ONA6OvkLfRM6hZjdgLxgPlT22R3X0ka8BIjd2tIyF
         Hw6NGoFq+9ePOGqpUG7YWn95DG3mqLhW8wi4ZAotjeRsZI49hQhNylvd/VBrZkqmy1Xj
         ELCwPEdZyBn8k/+47+dBrzdavlGbaGhM75qhuzo0N+cMQS2HhFy9dA1BJ3+Hmsj2Ly2U
         aUDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426598; x=1798031398;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeSE15ktrVtPOCDblDsGMgrvqnewtBQUxm2LDwO3JJA=;
        b=iBfbKq7Zy89SZ+61v6OBX1WS61nSOEzzVAomIhQpoF0sBwPIJ3o2GLF4bVWACSTWHT
         lT2soOBnl0uV53s4JTIboqbpxp+1ZoNHv37ZdGUsEms/yPiWNCXYuWxfWz2LeBC4pJ1C
         ypum1eH8OMRvg+uTSad/X4kkLcvQ69+6kiFQ1Y2asPQJCditdD15ZmPAHO2rarfHlxpc
         4UmjT5206pSKNHTy4wMJHS0FDgqJ4SEl3GOc+ZWFsr2+Sooaq0RwEW0u186JhHzAJJw8
         WeGiN7YYqBAtYctYXts/X9FvPv2s9ysO9cbjz0x24xixENLlmoBSk1MCI6ARNxCx19+B
         LKTQ==
X-Forwarded-Encrypted: i=1; AL+hErGhj1Cqdw3xOcd9p0cu/K7a8yTrHlsMDPFNBfKDGP/e55s+PCLzcFlZ0UVawIODauYStH6GwuQPPqUDuhw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVWF6wE46SYz1wxd8ZiFBa1pCQvR6Rv+FC2NzxxkKQeQLBxUbe
	2XHB3ApTdYQlcjtEsmklGsXcUj1FCg1oL1oOktavIzOa4K5taNYA5OZrsJsh0mrstmDvD0xQn4X
	IvlA4eNoGzNteUihaKwba5RFgwx8VeO8CJJ+NNhbmpQkUPdMlKdi5CFu3R7zl5/qLzfXBjZgu6M
	Lr2kBR/5U4W+/+ygiuOseYrAgm+n5lfnjxauQviMlvSQ==
X-Gm-Gg: AZFdTZcx+7PwU367rKnwTQuvGvJjaXOPJpxBnPJSJwua2p0InFcFZFxqma8gD1Twhvo
	GjRu3RmaXBnvMP8w7mKAYHUWg6c5lHqMywk5qudq/3XGq+a/gIKpU5v16WojmH89ujHGjKJzyl/
	qtYcaIjyFyP1VZdsq15gelYMKpNi+ePyTC4mOEw5zQ82YvQNule8UQsFmVH+Fs8la4PmfbvtFZS
	S3JxDU16jJ9XkQkXQRRdwFWKuvW5ALG
X-Received: by 2002:a05:6820:a299:10b0:71b:7f2f:1691 with SMTP id 006d021491bc7-71f6861cf62mr1584375eaf.40.1797426598320;
        Wed, 16 Dec 2026 05:09:58 -0800 (PST)
X-Received: by 2002:a05:6820:a299:10b0:71b:7f2f:1691 with SMTP id
 006d021491bc7-71f6861cf62mr1584358eaf.40.1797426597895; Wed, 16 Dec 2026
 05:09:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
 <20261215223743.233144-3-robin.clark@oss.qualcomm.com> <0305af8e-cb6c-4c06-93a0-4e63b84e14a6@amd.com>
In-Reply-To: <0305af8e-cb6c-4c06-93a0-4e63b84e14a6@amd.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 05:09:46 -0800
X-Gm-Features: Aa3M54qXOCGGmZ_CSnetSyW6CR9bWd_RcR2q3kNukxZ-pCxMhnYh5rKeX7vaa0k
Message-ID: <CACSVV01K_OLNsTrt1W_yRnUvjMFoUWwF8O=st0yG=dxXefOr8g@mail.gmail.com>
Subject: Re: [PATCH 2/7] dma-buf/sync-file: Allow split allocation/initialization
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org, Jiwoo Kim <arpe1618@gmail.com>,
        Connor Abbott <cwabbott0@gmail.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        "open list:SYNC FILE FRAMEWORK" <linux-media@vger.kernel.org>,
        "moderated list:DMA BUFFER SHARING FRAMEWORK" <linaro-mm-sig@lists.linaro.org>,
        open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b228da7 cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=2X-eFog2aUp_zU-trU4A:9 a=QEXdDO2ut3YA:10 a=-UhsvdU3ccFDOXFxFb4l:22
X-Proofpoint-ORIG-GUID: gtOb8UQbj7Wh9aX0UUAHyvMnKe_nya4-
X-Proofpoint-GUID: gtOb8UQbj7Wh9aX0UUAHyvMnKe_nya4-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX/aroTRH7ydkT
 DN305T227sdfeUv9WJhpTCDzYgrxehQWVn1IXg7RhS20fuokya4bmNT4qz/zdMRIuowbu5a430l
 qo2lzH+hf3Oez07z8+EsAEd7dSyIdRA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX4+RPm1YGCMgp
 QKX/eNyKpKg6j0nDxndOgKUAGIj77anAkY4Gd9p+RqEb6aVZdi/p987kANuOGc7qUVNZ4JBPBuq
 oxkFCN4ryP3Pb25titFXGE+PssBaDl50JWfCas9eiGIScdRjk12WfRkddbLgo8rAeF0TcMXo0OF
 B3V5y3sQR4C0R7IKcTEjasj+JQ3kCLuSZjqqWQe6X7u6IBZa8NeFpVWg/dN+ZgVWHBaJjxOp8IO
 Vk6+dQnvJHHUAePc0WzeOuD4TzWBqbnDNBNb3Pd3n7oIuGMNG47ybPy+nRFVJWh/1jUqZeNT0tf
 r9cyY9NRux4QfCn1cOl7WoU+HUjKc2+EuKtbNACVpNE6F0wp/P2X7R2NtLIlevAz29wGxtOjcPI
 ySEJzgMhJAzV1hN3bc/meK/lgbclgRDm4uiOg2n4efyeA7wEJtxpV5U5MF1+Y4fbR50ZdpakWYP
 RKI/N7hB6Q4xyFSKEiw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052

On Wed, Dec 16, 2026 at 2:25=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/15/26 23:37, Rob Clark wrote:
> > In some cases, such as drivers utilizing drm/sched, we'd like to move
> > all potential failure points ahead of drm_sched_job_arm(), which is
> > supposed to be beyond the last point of failure.
> >
> > Enable this by exposing the existing sync_file_alloc(), which can fail,
> > and adding sync_file_init() which cannot fail.
>
> Yeah that is one of the reasons why pretty much nobody is using sync_file=
s any more, that was not well designed from the beginning.
>
> You need a rather complicated dance in your driver of get_unused_fd_flags=
(), sync_file_alloc(), submission, sync_file_init(), fd_install() plus all =
the necessary cleanup if anything goes wrong.

The fd part is already covered, the only missing part is this
sync_file bit.  Which is trivial enough that I'm a bit surprised no
one has done it yet ;-)

> I strongly suggest to use a drm_syncobj for the command submission and th=
e later calling DRM_IOCTL_SYNCOBJ_HANDLE_TO_FD with DRM_SYNCOBJ_HANDLE_TO_F=
D_FLAGS_EXPORT_SYNC_FILE instead.
>
> If you need to get this working cleanly because of some legacy userspace =
driver stack then I'm ok with it, but I would rather like to avoid the addi=
tional complexity.

It's already in the uabi (both sync_file and syncobj).

BR,
-R

> Regards,
> Christian.
>
> >
> > Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> > ---
> >  drivers/dma-buf/sync_file.c | 30 ++++++++++++++++++++++++++++--
> >  include/linux/sync_file.h   |  2 ++
> >  2 files changed, 30 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
> > index 2166bbdf7e4a..18244bb68914 100644
> > --- a/drivers/dma-buf/sync_file.c
> > +++ b/drivers/dma-buf/sync_file.c
> > @@ -20,7 +20,17 @@
> >
> >  static const struct file_operations sync_file_fops;
> >
> > -static struct sync_file *sync_file_alloc(void)
> > +/**
> > + * sync_file_alloc() - create an uninitialized sync_file
> > + *
> > + * Creates an uninitialized sync_file.  The sync_file must be initiali=
zed
> > + * with sync_file_init() before it is exposed to userspace.
> > + *
> > + * This is useful for drivers that need to move potential failure poin=
ts
> > + * to prior to arming a fence, as the allocation step can fail, but
> > + * sync_file_init() will not.
> > + */
> > +struct sync_file *sync_file_alloc(void)
> >  {
> >       struct sync_file *sync_file;
> >
> > @@ -43,6 +53,22 @@ static struct sync_file *sync_file_alloc(void)
> >       kfree(sync_file);
> >       return NULL;
> >  }
> > +EXPORT_SYMBOL(sync_file_alloc);
> > +
> > +/**
> > + * sync_file_init() - initialize a previous allocated sync_file
> > + * @sync_file:       previously allocated, but unintialized sync_file
> > + * @fence:   fence to add to the sync_fence
> > + *
> > + * An unitialized sync_file created with sync_file_alloc() must be ini=
tialized
> > + * with sync_file_init().
> > + */
> > +void sync_file_init(struct sync_file *sync_file, struct dma_fence *fen=
ce)
> > +{
> > +     WARN_ON(sync_file->fence);
> > +     sync_file->fence =3D dma_fence_get(fence);
> > +}
> > +EXPORT_SYMBOL(sync_file_init);
> >
> >  static void fence_check_cb_func(struct dma_fence *f, struct dma_fence_=
cb *cb)
> >  {
> > @@ -70,7 +96,7 @@ struct sync_file *sync_file_create(struct dma_fence *=
fence)
> >       if (!sync_file)
> >               return NULL;
> >
> > -     sync_file->fence =3D dma_fence_get(fence);
> > +     sync_file_init(sync_file, fence);
> >
> >       return sync_file;
> >  }
> > diff --git a/include/linux/sync_file.h b/include/linux/sync_file.h
> > index 790ca021203a..da0ab3dc1d1b 100644
> > --- a/include/linux/sync_file.h
> > +++ b/include/linux/sync_file.h
> > @@ -55,6 +55,8 @@ struct sync_file {
> >
> >  #define POLL_ENABLED 0
> >
> > +struct sync_file *sync_file_alloc(void);
> > +void sync_file_init(struct sync_file *sync_file, struct dma_fence *fen=
ce);
> >  struct sync_file *sync_file_create(struct dma_fence *fence);
> >  struct dma_fence *sync_file_get_fence(int fd);
> >  char *sync_file_get_name(struct sync_file *sync_file, char *buf, int l=
en);
>
