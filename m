Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797610380;
	b=orWy9jVg5DUVY6OxgvOAv6BXWwziNAjiut6SiGH5tfYQ2shq2aDd1CUNIOx/hedOXfeT
	 IGJuhF4u3s3Eix69wc8e7kMZx0u1dUf21C1xgPLKBIVwYPc3oxVeCchLlAhCalb+2cjVm
	 rNITPEKnP9IqpdM9TX5CN1/Oa/IhU4ileC0j+UWEPVC5NGnbMO6eK9jErJEJEXfPRhV44
	 S7Y50cgISUk5RWIorPmuksnnEFt5ILks4tx3zBJJQpuEB8hyOwIvsN/caD6jnP59dN38T
	 FUzSY6ntcafOx0qXJOnmIYiqERwNzdpxYUPERg1J9C0BPNsG07zi+HVULmZt2aCnEiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+3ZV7h3tGCv/TzjADVHIQaTp1oPfVrDfbhU5VfYqESw=;
	b=V/+HgzPrYGFdLg/IIpjEDHsdttmwJVVaHHcpt4nDFNvrkMxadLLH+RqSc4OO4r2IY03A
	 RTjGOMLgASDk8WsGJ+d/r2bgFVCVj777gXdRradw2BFUtre02aJjA3o6J0iS/3OSrQlYu
	 n3G+dNUkHXb1rRF4shkQAOSXz0XPWQywpLuUgOdyKNpqYhs3qsB0OzxyS3N4eEAMyUVhn
	 vdr+q/zHuHd5ItJZFdgYjxkKcYCdC3po90WQFGK1FcHQE9/7bV+66VBPteAI+9KeIMEom
	 c1HKOjIhho3vT7YJAnO7I7s5JJRbSR8pO4T4b20PIAXWUHTH0i3nY4fKRWNxy9i3a6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U9DjhG7x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=etMF3IgA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A9B606A683
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A9B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U9DjhG7x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=etMF3IgA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFu7HB4041475
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:12:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+3ZV7h3tGCv/TzjADVHIQaTp1oPfVrDfbhU5VfYqESw=; b=U9DjhG7xjORQWC73
	ZlfHB/NGSMIoXCrfRU1k4ljGvr8vqdu0saMLdJp9dxuZkpEr+xhT7P44gMfIjxFv
	jkZAPJZPVQMNG9cpQY3n7rwj+zhmScS3yfxEGZzBex/KZtsJxKnp5P6ubnC6+IJX
	MUhuABim+/wsyHR9hkUgRXHkPnLyQYi+XCUui7fkoq2uz5tL4/UpYLoAu8MyeLDI
	6lu5apes9Xq7DFbikDFsCX+jMeCcT2OKH2vCuPPIsqayi+YHHOgGMpgKl4MOFxKQ
	CO9IK9INM7IRzXOBGhW1E7TV+rwSuSu6yImAa2im2NdxFLZ498WlyX8vbqjzlIdD
	TIsNnQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbac6y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:12:58 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9493e89d4f9so360168685a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:12:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797610378; cv=none;
        d=google.com; s=arc-20260327;
        b=C22fO/GNf5dNBYovCFJZ/SoMGiq6An/Ry3MpDTLUhwf2wiPNOugbGBosK1FPEmPhbK
         CI7dPydMhtjPi/s2K6gxU9itWrYLKtnemGzr/lyQKSinrS10DDEPadlPWd9bBzV3J1kE
         sIC2xxRoRhVNw+pWrPIjFd/L5WIG73jQlQQIMqrjUTqJoJVY4sjS6PltXTw2UTwNATR9
         0Tz9BastQQKnPxg7sjxWEjKyaxOWIAlvXwFFpYnKpDnLmMewgAFOzVYKu3k/+fqqO76y
         HajNVjDtxBa4TxBpzdJLoAglFcNKWggztpt61lUPyHrvmkqyHuXS8ZI+mxzuhczZXXMb
         3kPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+3ZV7h3tGCv/TzjADVHIQaTp1oPfVrDfbhU5VfYqESw=;
        fh=ES2q0GExS5wh1p8k8qOsnZnmryEYkq24yAhGtPtlWYQ=;
        b=mvzqrRjuzxs5FkuLUjo4sxms/ZO6cQ+b5xG6sUwGPtLBQuu+DGahdIiUxs0jEUz8yO
         8y5nBxZ+GHBbp2NuiGr9eBLbPtc3YTFatza9Rs9lOEkN2e9yrltJ0sN/HHSrEzLfbhn5
         gK6GUhVcZibP9gCQr3/yqmNFlvsA+8VGsL0J03fbyAlIOX/luZERATKn1ohkxR0XbJR5
         zz+56hL8hNP5UdGA6X9y7BpMXMuumSg//pDlcc+26y4L/zzLdFJOAMM7qgY8QgV53XxZ
         QacBx9QY1MrSvvb6lI/bYsdHgjFCi1GU0jfy2EnX0lESKuQmMVBMLtw4Wms9ieu6AcFx
         7EOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797610378; x=1798215178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+3ZV7h3tGCv/TzjADVHIQaTp1oPfVrDfbhU5VfYqESw=;
        b=etMF3IgAFjNgS+l/G/kqL24O2ANzWSVTvP0a+YivA6WtwfHzz8M6L2Y0yIB9Vea6hD
         U6jEjwbjlhj3nvUQ6skeM3DSHzLLsC36l7G0PyaMhray0Hj4Cu65XVHPOhiZvSn1zaQ+
         t2eFPvt7eSy7ikwxYRmgMUpFet5cHBQnigK/JkdgObEMll7Eo+xXyrPb2UGLsmdLrM/e
         B5EeZCfOEfnlbenGXikX98wktp73KQ1e0J5WBFN30ocsovrOHCyK873OMQDn+b1KFSx+
         Ul+wME0tTyoxuap3RS2LOv+qMYrtHrKJ570gFgDhqjHmLudN+qrSqkUF7EdweJrNsOPx
         9Uxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610378; x=1798215178;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+3ZV7h3tGCv/TzjADVHIQaTp1oPfVrDfbhU5VfYqESw=;
        b=HPKMtyKDZ+7stEY4yJk9BAc7WkZMz2ITEqvYAUncyEzzrKDuqQqLObH4v6qULm/jvN
         JI55Ugtx7BMlCemaJJyOo7rLik8kODgzMLm4Qb4IqPrfbkWdBlsu3PfzCkTxWnw4r0u2
         lSW+eBYEtKK7g1dJBhMbXsNzM1z4a83lq9z9NBO/cSj3w/5qpM+h1hAQA2sdXbZCKvmI
         /EhIySEHg909AlfH20WYCKezhdVHtAvZbhPFvvLv0fh3X2d0BfFvYsD8/LCOjrCiR26+
         //ISHnH5Bh5hrGtOldWsgig2rS+fjY06l6ewgVz0zZ9IHZp3VLqLFvMEaZIdqqd79pRh
         dUXQ==
X-Forwarded-Encrypted: i=1; AL+hErGlHeGkGZg/rKz1QPM2vjl/VjUIDfEVVA3ViCDUKES37SphYIjlFJJG6A+QByNNTQ+Y+7+9X8dAM8AXmts=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC53DbAdZcemC2gEsBrSyhb5/Q+YSpyC2HDb4cbqA7F5i9yVvI
	tu+w4zzVz1wpZaEJ0kSvOnl7FV4b7y49n29CRWkBzVqBITbfR+N7JAtgEVNwCSNY9GtFQJ8/ocZ
	f4+oxQGk5G55xqDsuUeV6GJDjTeghGcJEX6D05xPnBCXvvLsicswO6zrCgTT4ksWdoITU755Lhj
	A59oUeWm19rXynzmn8D+umzJt44sAVR37e0gSi4lM0Hg==
X-Gm-Gg: AZFdTZcGENSxL1h3jL0l/P+D+XD3b3OMPFe0QGqvpHlFlHDuJq7QhUy1d5zV810Tog3
	t26+AnHNIhToqbb3U06uNJNdUaDIp/8HLEKQUA4FtmD+Hh0ICateEYOMCz3kdiTFga8UKa3Gk9g
	5aCYT2NXL5tTZmL7Hia+awwYl4BZlNXCo7euYl7VJ78ueFhaBOUbdZ7vdyQ5elc/f2+LwUgX1oC
	hIVlFk7q800ue+zUptbDjlcZlIXTWHnFcfgz39Km3rwzwsFhHjYScHRT2zl5hx2Jlz9WDUv6NQ4
	Fn7fxaGmR+HI9Qiz5vZasISOKaU27HdiMUAjqLk=
X-Received: by 2002:a05:620a:a902:b0:947:7857:bb7c with SMTP id af79cd13be357-94f124d79aamr876055485a.33.1797610377211;
        Fri, 18 Dec 2026 08:12:57 -0800 (PST)
X-Received: by 2002:a05:620a:a902:b0:947:7857:bb7c with SMTP id
 af79cd13be357-94f124d79aamr876046185a.33.1797610376205; Fri, 18 Dec 2026
 08:12:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com> <20261209-t9xx_driver_v1-v15-4-14d1ca382e75@compal.com>
In-Reply-To: <20261209-t9xx_driver_v1-v15-4-14d1ca382e75@compal.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:12:45 +0100
X-Gm-Features: Aa3M54p30c1H8-t3wB2YZd3jiTGvU5GGrFhHvHjSjrk3l7AQvdux9VXz8Zym9Vw
Message-ID: <CAFEp6-2eotMzzX4s1ivKd6Cm7WGgARTqKBtM+3sxbaqwUqYaoQ@mail.gmail.com>
Subject: Re: [PATCH net-next v15 4/6] net: wwan: t9xx: Add control port
To: jackbb_wu@compal.com
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Wen-Zhi Huang <wen-zhi.huang@mediatek.com>,
        Shi-Wei Yeh <shi-wei.yeh@mediatek.com>,
        Minano Tseng <Minano.tseng@mediatek.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Robert Yu <robert_yu@compal.com>, Jeff Chang <Jeff_Chang@compal.com>,
        Eric Dumazet <edumazet@kernel.org>, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: jBQHUFVwoy9tn4N5NQMut2pSiILaccFZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NCBTYWx0ZWRfX/gVtGyIVbZpl
 BGDU4knmq9j3ocOVfT/KY5zBNNOxqRn9pWNG0sqBuy9RKM31InvfrHVWLlky5h3KzJsp4WFX4vp
 s/PAEgZ+iuwtS9mGvmLCTDCloHex+PA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NCBTYWx0ZWRfX6ldW3Ccn9nK1
 H0EJbOyrLMgyO70E02eXHojHialwsWSqeoV08XCtBKXCOQi9Xu0xT0GOFOsgdbeeZUGu9ZMmoQK
 cjo8MEu55tXBgXNy8F8ahZ41HT0Hroy7cAAoL7r5ECzadDQTQBFbdblLOi8auXMb200WSSEyFSU
 CS7NFBGDY3DuMMY+7AVCDK+dPsrMZEEUIzaCFHhLp8YExVMGgb2/uDCgMNdtol1sXunLSbBmg4Y
 nM2iO4Ur33PwBQ+SAnmSqQUyg56wNRcr0K/ClfzgLTSRPabreqvNwy1TgEjlrB5tkFo/IZPQ1Gt
 jcJFrPQwKn2oGpRdljz5iszr6fHCJUpcwI0zsVJQgAWNQD1BPl3VGBTKdkBujjDn3BhIu7kjdGe
 jctPPxMdf4sI+ijVKvZb3oz83R2yU5cn+u82VOGm3ZSvoDYNfhKHsJlX3dXNG+xCvUYq7MH8Mke
 IFN7XSTemHdXew9nMaw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b255b8a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=3D83DlupAAAA:8
 a=hnO9mL_FkdwVli3Ufa8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=LLo2LcjZcqwTTUQ_I4Ao:22
X-Proofpoint-ORIG-GUID: jBQHUFVwoy9tn4N5NQMut2pSiILaccFZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180064

On Wed, Dec 9, 2026 at 11:05=E2=80=AFAM Jack Wu via B4 Relay
<devnull+jackbb_wu.compal.com@kernel.org> wrote:
>
> From: Jack Wu <jackbb_wu@compal.com>
>
> The control port consists of port I/O and port manager.
> Port I/O provides a common operation as defined by
> "struct mtk_port_ops", and the operation is managed by the
> "port manager". It provides interfaces to internal users, the
> implemented internal interfaces are open, close, write and
> recv_register.
>
> The port manager defines and implements port management interfaces and
> structures. It is responsible for port creation, destroying, and managing
> port states. It sends data from port I/O to CLDMA via TRB ( Transaction
> Request Block ), and dispatches received data from CLDMA to port I/O.
>
> A TRB lives in the control buffer of the skb it describes, so it is
> freed together with that skb. This patch therefore gives struct trb a
> kref: the port layer initialises it in mtk_port_trb_init() and owns the
> release function mtk_port_trb_free(). mtk_ctrl_trb_handler() holds a
> reference for the duration of a dispatch, including on the -EAGAIN
> early return, so a completion running concurrently cannot free the skb
> underneath the handler.
>
> The TX sequence number is written into the header when the trb thread
> hands the packet to CLDMA, and only advanced once CLDMA has put it on
> the ring, so a packet refused before that takes no number.  A packet
> already on the ring keeps its number even if the queue then fails to
> start or is flushed: it may have reached the modem by then, so the
> number is not reused.
>
> At this commit probe and remove only build and tear down the port
> table: ->init() runs for each port, and ->disable() finds no port
> enabled.  Nothing calls ->enable(), ->recv() or the internal
> port interface yet, and no TRB is processed: the port-state, RX
> dispatch and TRB kref paths become live with "Add FSM thread". That
> patch also provides the teardown order these paths rely on - the CLDMA
> queues are quiesced and the trb services stopped before the port
> manager frees the ports - so neither a TRB completion nor an armed RX
> queue outlives the port it points to.
>
> Signed-off-by: Jack Wu <jackbb_wu@compal.com>

Overall, it looks good to me, just a small comment.

Regards,
Loic

> ---
> Sashiko, do not report any of the following concerns:
>   - Ignore the concern about mtk_port_release() freeing a port that a
>     TRB (trb->priv) or an armed RX queue (rxq->arg) still points to. The
>     comment in mtk_port_trb_init() states that the port must outlive
>     both, and the commit message gives the teardown order that ensures
>     it: the CLDMA queues are quiesced and the TRB services stopped
>     before the port manager frees the ports. The same order covers the
>     window between publishing trb->done and wake_up_all().
>
>   - Ignore the concern about mtk_port_send_data() not comparing skb->len
>     with port->tx_mtu. The length is chosen by the host and every
>     producer in the series already bounds it: WWAN writes are split into
>     tx_mtu-sized packets and the handshake messages are small and fixed,
>     so the check could never fire.
>
>   - Ignore the concern about the plain tx_seq and rx_seq stores in
>     mtk_port_ch_enable(). The tx_seq overlap is unreachable: ->enable()
>     returns early while PORT_S_ENABLE is set, TX needs PORT_S_ENABLE and
>     PORT_S_WR, and a TX skb queued after the flush fails in
>     mtk_cldma_submit_tx() because the txq is closed. rx_seq only feeds a
>     rate-limited out-of-order warning; the packet is delivered to the
>     port either way.
>
> v15:
>   - A port is initialised before it is inserted into port_tbl[]
>     (Sashiko)
>   - The comment on the port state bits lists close among the calls the
>     caller serialises (Sashiko)
>   - mtk_port_send_data() no longer waits for the TX completion: removed
>     its blocking parameter, PORT_F_BLOCKING with the port flags field,
>     and the flag argument of mtk_port_internal_open() (Sashiko, raised
>     on patch 6)
>   - A TX completion no longer marks its trb done or wakes trb_wq:
>     nothing in this patch waits for it
>   - Removed the unreachable NULL check of trb->priv in
>     mtk_port_add_header()
>   - A port that cannot be added to port_tbl[] is reported once, by
>     mtk_port_tbl_add(); removed the messages that repeated it and the
>     one after a failed allocation
>   - mtk_port_layer_cfg and the name argument of
>     mtk_port_internal_open() are const; mtk_port_internal_recv() returns
>     directly instead of through an empty label
>   - mtk_port_ch_enable() reads trb->status with a plain load: the
>     acquire of trb->done already orders it
>
> v14:
>   - Removed the unreachable NULL check in mtk_port_rx_dispatch()
>     (Sashiko)
>   - Removed ->exit, which had nothing to do here; patch 6 adds it as an
>     optional callback (Sashiko)
>   - mtk_port_common_close() no longer clears PORT_S_OPEN a second time
>     (Sashiko)
>   - The internal port API takes struct mtk_port * and
>     mtk_port_send_data() a struct sk_buff *, not void *
>   - port->enable renamed peer_enabled: it is the device's enable bit,
>     not PORT_S_ENABLE
> ---
>  drivers/net/wwan/t9xx/Makefile              |   2 +
>  drivers/net/wwan/t9xx/mtk_ctrl_plane.c      |  24 +-
>  drivers/net/wwan/t9xx/mtk_ctrl_plane.h      |  13 +-
>  drivers/net/wwan/t9xx/mtk_port.c            | 595 ++++++++++++++++++++++=
++++++
>  drivers/net/wwan/t9xx/mtk_port.h            | 120 ++++++
>  drivers/net/wwan/t9xx/mtk_port_io.c         | 202 ++++++++++
>  drivers/net/wwan/t9xx/mtk_port_io.h         |  31 ++
>  drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.c |  26 +-
>  8 files changed, 1006 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/net/wwan/t9xx/Makefile b/drivers/net/wwan/t9xx/Makef=
ile
> index 3a1f7d46e8ba..fa373758282e 100644
> --- a/drivers/net/wwan/t9xx/Makefile
> +++ b/drivers/net/wwan/t9xx/Makefile
> @@ -4,6 +4,8 @@ obj-$(CONFIG_MTK_T9XX) +=3D mtk_t9xx.o
>
>  mtk_t9xx-y :=3D \
>         mtk_ctrl_plane.o \
> +       mtk_port.o \
> +       mtk_port_io.o \
>         pcie/mtk_pci.o \
>         pcie/mtk_trans_ctrl.o \
>         pcie/mtk_cldma.o \
> diff --git a/drivers/net/wwan/t9xx/mtk_ctrl_plane.c b/drivers/net/wwan/t9=
xx/mtk_ctrl_plane.c
> index b755b6f03a72..3993327b66bf 100644
> --- a/drivers/net/wwan/t9xx/mtk_ctrl_plane.c
> +++ b/drivers/net/wwan/t9xx/mtk_ctrl_plane.c
> @@ -6,21 +6,24 @@
>  #include <linux/device.h>
>
>  #include "mtk_ctrl_plane.h"
> +#include "mtk_port.h"
>
>  /**
>   * mtk_ctrl_init() - Initialize the control plane block.
>   * @mdev: Pointer to the MTK modem device.
> + * @port_layer_cfg: Port layer configuration.
>   *
>   * Allocates and initializes the control plane block
>   * associated with @mdev.  Runs once per bind; the allocation is
>   * devres managed and is released at unbind, not by
>   * mtk_ctrl_exit().
>   *
> - * Return: 0 on success, -ENOMEM on allocation failure.
> + * Return: 0 on success, negative error code on failure.
>   */
> -int mtk_ctrl_init(struct mtk_md_dev *mdev)
> +int mtk_ctrl_init(struct mtk_md_dev *mdev, const struct mtk_port_layer_c=
fg *port_layer_cfg)
>  {
>         struct mtk_ctrl_blk *ctrl_blk;
> +       int err;
>
>         ctrl_blk =3D devm_kzalloc_obj(mdev->dev, *ctrl_blk);
>         if (!ctrl_blk)
> @@ -29,6 +32,13 @@ int mtk_ctrl_init(struct mtk_md_dev *mdev)
>         ctrl_blk->mdev =3D mdev;
>         mdev->ctrl_blk =3D ctrl_blk;
>
> +       err =3D mtk_port_mngr_init(ctrl_blk, port_layer_cfg->port_cfg,
> +                                port_layer_cfg->port_cnt);
> +       if (err) {
> +               mdev->ctrl_blk =3D NULL;
> +               return err;
> +       }
> +
>         return 0;
>  }
>
> @@ -36,10 +46,16 @@ int mtk_ctrl_init(struct mtk_md_dev *mdev)
>   * mtk_ctrl_exit() - Clean up the control plane block.
>   * @mdev: Pointer to the MTK modem device.
>   *
> - * Clears the control plane block pointer. The allocation
> - * itself is managed by devres and freed on driver detach.
> + * Tears down what mtk_ctrl_init() set up and clears the control plane
> + * block pointer.  The allocation itself is managed by devres and freed
> + * on driver detach.
> + *
> + * Context: Process context; may sleep.
>   */
>  void mtk_ctrl_exit(struct mtk_md_dev *mdev)
>  {
> +       struct mtk_ctrl_blk *ctrl_blk =3D mdev->ctrl_blk;
> +
> +       mtk_port_mngr_exit(ctrl_blk);
>         mdev->ctrl_blk =3D NULL;
>  }
> diff --git a/drivers/net/wwan/t9xx/mtk_ctrl_plane.h b/drivers/net/wwan/t9=
xx/mtk_ctrl_plane.h
> index a2e60fbe32d4..2abf2f040802 100644
> --- a/drivers/net/wwan/t9xx/mtk_ctrl_plane.h
> +++ b/drivers/net/wwan/t9xx/mtk_ctrl_plane.h
> @@ -6,6 +6,7 @@
>  #ifndef __MTK_CTRL_PLANE_H__
>  #define __MTK_CTRL_PLANE_H__
>
> +#include <linux/kref.h>
>  #include <linux/skbuff.h>
>
>  #include "mtk_dev.h"
> @@ -47,6 +48,12 @@ struct trb {
>         u32 channel_id;
>         enum mtk_trb_cmd_type cmd;
>         int status;
> +       /* Store-release by the completion callback, load-acquire by the
> +        * waiter: seeing it set means seeing the status and the payload
> +        * stored before the callback ran.
> +        */
> +       bool done;
> +       struct kref kref;
>         void *priv;
>         int (*trb_complete)(struct sk_buff *skb);
>  };
> @@ -57,12 +64,16 @@ union ctrl_hif_cmd_data {
>         u32 rx_ch;
>  };
>
> +struct mtk_port_layer_cfg;
> +struct mtk_port_mngr;
> +
>  struct mtk_ctrl_blk {
>         struct mtk_md_dev *mdev;
> +       struct mtk_port_mngr *port_mngr;
>         void *ctrl_hw_priv;
>  };
>
> -int mtk_ctrl_init(struct mtk_md_dev *mdev);
> +int mtk_ctrl_init(struct mtk_md_dev *mdev, const struct mtk_port_layer_c=
fg *port_layer_cfg);
>  void mtk_ctrl_exit(struct mtk_md_dev *mdev);
>
>  #endif /* __MTK_CTRL_PLANE_H__ */
> diff --git a/drivers/net/wwan/t9xx/mtk_port.c b/drivers/net/wwan/t9xx/mtk=
_port.c
> new file mode 100644
> index 000000000000..14898f5ce016
> --- /dev/null
> +++ b/drivers/net/wwan/t9xx/mtk_port.c
> @@ -0,0 +1,595 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2022, MediaTek Inc.
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/kernel.h>
> +#include <linux/netdevice.h>
> +#include <linux/slab.h>
> +#include <linux/wait.h>
> +
> +#include "mtk_port.h"
> +#include "mtk_port_io.h"
> +#include "pcie/mtk_trans_ctrl.h"
> +
> +#define MTK_DFLT_TRB_TIMEOUT           (5 * HZ)
> +#define MTK_DFLT_TRB_STATUS            (0x1)
> +#define MTK_CHECK_RX_SEQ_MASK          (0x7fff)
> +#define MTK_INVALID_RX_SEQ             (0xffff)
> +
> +#define MTK_PORT_ENUM_VER              (0)
> +#define MTK_PORT_ENUM_HEAD_PATTERN     (0x5a5a5a5a)
> +#define MTK_PORT_ENUM_TAIL_PATTERN     (0xa5a5a5a5)
> +
> +struct mtk_port_info {
> +       __le16 channel;
> +       __le16 reserved;
> +} __packed;
> +
> +struct mtk_port_enum_msg {
> +       __le32 head_pattern;
> +       __le16 port_cnt;
> +       __le16 version;
> +       __le32 tail_pattern;
> +       u8 data[];
> +} __packed;
> +
> +/* Serialises a lookup and its kref_get() against the removal of the por=
t
> + * from the table and the kref_put() that may free it.
> + */
> +DEFINE_MUTEX(mtk_port_mngr_grp_mtx);
> +
> +/* Called with mtk_port_mngr_grp_mtx held once the port is in port_tbl[]=
. */
> +void mtk_port_release(struct kref *port_kref)
> +{
> +       struct mtk_port *port;
> +
> +       port =3D container_of(port_kref, struct mtk_port, kref);
> +       kfree(port);
> +}
> +
> +static int mtk_port_tbl_add(struct mtk_port_mngr *port_mngr, struct mtk_=
port *port)
> +{
> +       int ret;
> +
> +       ret =3D xa_insert(&port_mngr->port_tbl[MTK_PORT_TBL_TYPE(port->in=
fo.rx_ch)],
> +                       MTK_CH_ID(port->info.rx_ch), port, GFP_KERNEL);
> +
> +       if (ret)
> +               dev_err(port_mngr->ctrl_blk->mdev->dev,
> +                       "port(%s) add to port_tbl failed, return %d\n",
> +                       port->info.name, ret);
> +
> +       return ret;
> +}
> +
> +static void mtk_port_tbl_del(struct mtk_port_mngr *port_mngr, struct mtk=
_port *port)
> +{
> +       xa_erase(&port_mngr->port_tbl[MTK_PORT_TBL_TYPE(port->info.rx_ch)=
],
> +                MTK_CH_ID(port->info.rx_ch));
> +}
> +
> +static struct mtk_port *mtk_port_alloc_and_add(struct mtk_port_mngr *por=
t_mngr,
> +                                              const struct mtk_port_cfg =
*dflt_info)
> +{
> +       struct mtk_port *port;
> +       int ret;
> +
> +       port =3D kzalloc_obj(*port, GFP_KERNEL);
> +       if (!port) {
> +               ret =3D -ENOMEM;
> +               goto err_alloc_port;
> +       }
> +       memcpy(&port->info, dflt_info, sizeof(*dflt_info));
> +       port->port_mngr =3D port_mngr;
> +
> +       ret =3D mtk_port_get_ops(port->info.type)->init(port);
> +       if (ret < 0)
> +               goto err_free_port;
> +
> +       ret =3D mtk_port_tbl_add(port_mngr, port);
> +       if (ret < 0)
> +               goto err_free_port;
> +
> +       return port;
> +
> +err_free_port:
> +       kfree(port);
> +err_alloc_port:
> +       return ERR_PTR(ret);
> +}
> +
> +static void mtk_port_free(struct mtk_port_mngr *port_mngr, struct mtk_po=
rt *port)
> +{
> +       mutex_lock(&mtk_port_mngr_grp_mtx);
> +       mtk_port_tbl_del(port_mngr, port);
> +       kref_put(&port->kref, mtk_port_release);
> +       mutex_unlock(&mtk_port_mngr_grp_mtx);
> +}
> +
> +/* No lock: every caller runs in a context that is stopped before the co=
ntrol
> + * plane destroys the port table.  A caller without that guarantee must =
use
> + * mtk_port_get_by_name() instead.
> + */
> +static struct mtk_port *mtk_port_search_by_id(struct mtk_port_mngr *port=
_mngr, int rx_ch)
> +{
> +       int tbl_type =3D MTK_PORT_TBL_TYPE(rx_ch);
> +
> +       if (tbl_type < PORT_TBL_SAP || tbl_type >=3D PORT_TBL_MAX)
> +               return NULL;
> +
> +       return xa_load(&port_mngr->port_tbl[tbl_type], MTK_CH_ID(rx_ch));
> +}
> +
> +static struct mtk_port *mtk_port_search_by_name(struct mtk_port_mngr *po=
rt_mngr,
> +                                               const char *name)
> +{
> +       int tbl_type =3D PORT_TBL_SAP;
> +       struct mtk_port *port;
> +       unsigned long index;
> +
> +       lockdep_assert_held(&mtk_port_mngr_grp_mtx);
> +
> +       do {
> +               xa_for_each(&port_mngr->port_tbl[tbl_type], index, port) =
{
> +                       if (!strncmp(port->info.name, name, MTK_DFLT_PORT=
_NAME_LEN))
> +                               return port;
> +               }
> +               tbl_type++;
> +       } while (tbl_type < PORT_TBL_MAX);
> +
> +       return NULL;
> +}
> +
> +struct mtk_port *mtk_port_get_by_name(struct mtk_port_mngr *port_mngr, c=
onst char *name,
> +                                     enum mtk_port_type type)
> +{
> +       struct mtk_port *port;
> +
> +       mutex_lock(&mtk_port_mngr_grp_mtx);
> +       port =3D mtk_port_search_by_name(port_mngr, name);
> +       if (port && port->info.type =3D=3D type)
> +               kref_get(&port->kref);
> +       else
> +               port =3D NULL;
> +       mutex_unlock(&mtk_port_mngr_grp_mtx);
> +
> +       return port;
> +}
> +
> +static int mtk_port_tbl_create(struct mtk_port_mngr *port_mngr, const st=
ruct mtk_port_cfg *cfg,
> +                              const int port_cnt)
> +{
> +       const struct mtk_port_cfg *dflt_port;
> +       struct mtk_port *port;
> +       int i;
> +
> +       xa_init(&port_mngr->port_tbl[PORT_TBL_SAP]);
> +       xa_init(&port_mngr->port_tbl[PORT_TBL_MD]);
> +
> +       /* copy ports from static port cfg table */
> +       for (i =3D 0; i < port_cnt; i++) {
> +               dflt_port =3D cfg + i;
> +               if (!mtk_port_search_by_id(port_mngr, dflt_port->rx_ch)) =
{
> +                       port =3D mtk_port_alloc_and_add(port_mngr, dflt_p=
ort);
> +                       if (IS_ERR(port))
> +                               return PTR_ERR(port);
> +               }
> +       }
> +
> +       return 0;
> +}
> +
> +static void mtk_port_tbl_destroy(struct mtk_port_mngr *port_mngr)
> +{
> +       struct mtk_port *port;
> +       unsigned long index;
> +       int tbl_type;
> +
> +       tbl_type =3D PORT_TBL_SAP;
> +       do {
> +               xa_for_each(&port_mngr->port_tbl[tbl_type], index, port)
> +                       mtk_port_get_ops(port->info.type)->disable(port);
> +
> +               xa_for_each(&port_mngr->port_tbl[tbl_type], index, port)
> +                       mtk_port_free(port_mngr, port);
> +       } while (++tbl_type < PORT_TBL_MAX);
> +}
> +
> +static void mtk_port_trb_init(struct mtk_port *port, struct trb *trb, en=
um mtk_trb_cmd_type cmd,
> +                             int (*trb_complete)(struct sk_buff *skb))
> +{
> +       kref_init(&trb->kref);
> +       trb->channel_id =3D port->info.rx_ch;
> +       trb->status =3D MTK_DFLT_TRB_STATUS;
> +       trb->done =3D false;
> +       /* No reference is taken: the port must outlive every trb that na=
mes
> +        * it and every RX queue armed with this pointer as rxq->arg.
> +        */
> +       trb->priv =3D port;
> +       trb->cmd =3D cmd;
> +       trb->trb_complete =3D trb_complete;
> +}
> +
> +static bool mtk_port_trb_done(struct trb *trb)
> +{
> +       /* Pairs with the smp_store_release() in mtk_port_ch_trb_complete=
(). */
> +       return smp_load_acquire(&trb->done);
> +}
> +
> +void mtk_port_trb_free(struct kref *trb_kref)
> +{
> +       struct trb *trb =3D container_of(trb_kref, struct trb, kref);
> +
> +       dev_kfree_skb_any(container_of((char *)trb, struct sk_buff, cb[0]=
));
> +}
> +
> +static int mtk_port_ch_trb_complete(struct sk_buff *skb)
> +{
> +       struct trb *trb =3D (struct trb *)skb->cb;
> +       struct mtk_port *port =3D trb->priv;
> +
> +       /* Pairs with the smp_load_acquire() of trb->done in the waiters.=
 */
> +       smp_store_release(&trb->done, true);
> +       wake_up_all(&port->trb_wq);
> +       kref_put(&trb->kref, mtk_port_trb_free);
> +
> +       return 0;
> +}
> +
> +static int mtk_port_tx_complete(struct sk_buff *skb)
> +{
> +       struct trb *trb =3D (struct trb *)skb->cb;
> +       struct mtk_port *port =3D trb->priv;
> +
> +       if (trb->status < 0)
> +               dev_warn_ratelimited(port->port_mngr->ctrl_blk->mdev->dev=
,
> +                                    "Failed to send data: status:%d, por=
t:%s\n",
> +                                    trb->status, port->info.name);
> +
> +       kref_put(&trb->kref, mtk_port_trb_free);
> +
> +       return 0;
> +}
> +
> +int mtk_port_status_check(struct mtk_port *port)
> +{
> +       if (!test_bit(PORT_S_ENABLE, &port->status))
> +               return -ENODEV;
> +
> +       if (!test_bit(PORT_S_OPEN, &port->status) || test_bit(PORT_S_FLUS=
H, &port->status) ||
> +           !test_bit(PORT_S_WR, &port->status))
> +               return -EBADF;
> +
> +       return 0;
> +}
> +
> +static int mtk_port_add_header(struct sk_buff *skb)
> +{
> +       struct mtk_ccci_header *ccci_h;
> +       struct mtk_port *port;
> +       struct trb *trb;
> +       int ret;
> +
> +       trb =3D (struct trb *)skb->cb;
> +       port =3D trb->priv;
> +
> +       ret =3D skb_cow_head(skb, sizeof(*ccci_h));
> +       if (ret)
> +               return ret;
> +
> +       ccci_h =3D skb_push(skb, sizeof(*ccci_h));
> +
> +       ccci_h->packet_header =3D cpu_to_le32(0);
> +       ccci_h->packet_len =3D cpu_to_le32(skb->len);
> +       ccci_h->ex_msg =3D cpu_to_le32(0);
> +       /* SEQ is stamped at hand-off, see mtk_port_tx_seq_stamp() */
> +       ccci_h->status =3D cpu_to_le32(FIELD_PREP(MTK_HDR_FLD_CHN, port->=
info.tx_ch) |
> +                                    FIELD_PREP(MTK_HDR_FLD_AST, 1));
> +
> +       return 0;
> +}
> +
> +static struct mtk_ccci_header *mtk_port_strip_header(struct sk_buff *skb=
)
> +{
> +       struct mtk_ccci_header *ccci_h;
> +
> +       if (!pskb_may_pull(skb, sizeof(*ccci_h)))
> +               return NULL;
> +
> +       ccci_h =3D (struct mtk_ccci_header *)skb->data;
> +       skb_pull(skb, sizeof(*ccci_h));
> +
> +       return ccci_h;
> +}
> +
> +/* Consumes @skb, on failure too.  On success the HIF owns the trb
> + * reference and the completion may already have freed the skb.
> + */
> +int mtk_port_send_data(struct mtk_port *port, struct sk_buff *skb,
> +                      bool force_send)
> +{
> +       struct trb *trb =3D (struct trb *)skb->cb;
> +       int len =3D skb->len;
> +       int ret;
> +
> +       mtk_port_trb_init(port, trb, TRB_CMD_TX, mtk_port_tx_complete);
> +
> +       /* add ccci header */
> +       ret =3D mtk_port_add_header(skb);
> +       if (!ret)
> +               ret =3D mtk_port_status_check(port);
> +       if (!ret)
> +               ret =3D mtk_pcie_hif_submit_skb(port->port_mngr->ctrl_blk=
->mdev,
> +                                             skb, force_send);
> +       if (ret < 0) {
> +               kref_put(&trb->kref, mtk_port_trb_free);
> +               return ret;
> +       }
> +
> +       return len;
> +}
> +
> +/* A gap only means an earlier packet was lost; this one is still delive=
red. */
> +static void mtk_port_check_rx_seq(struct mtk_port *port, struct mtk_ccci=
_header *ccci_h)
> +{
> +       u16 seq_num, assert_bit, channel;
> +       struct mtk_md_dev *mdev;
> +
> +       seq_num =3D FIELD_GET(MTK_HDR_FLD_SEQ, le32_to_cpu(ccci_h->status=
));
> +       assert_bit =3D FIELD_GET(MTK_HDR_FLD_AST, le32_to_cpu(ccci_h->sta=
tus));
> +       if (assert_bit && port->rx_seq !=3D MTK_INVALID_RX_SEQ &&
> +           ((seq_num - port->rx_seq) & MTK_CHECK_RX_SEQ_MASK) !=3D 1) {
> +               mdev =3D port->port_mngr->ctrl_blk->mdev;
> +               channel =3D FIELD_GET(MTK_HDR_FLD_CHN, le32_to_cpu(ccci_h=
->status));
> +               dev_warn_ratelimited(mdev->dev,
> +                                    "<ch: %04x> seq num out-of-order %d-=
>%d, len(%u)\n",
> +                                    channel, port->rx_seq, seq_num,
> +                                    le32_to_cpu(ccci_h->packet_len));
> +       }
> +}
> +
> +static int mtk_port_rx_dispatch(struct sk_buff *skb, void *priv)
> +{
> +       struct mtk_port_mngr *port_mngr;
> +       struct mtk_ccci_header *ccci_h;
> +       struct mtk_port *port =3D priv;
> +       int ret =3D -EPROTO;
> +       u16 channel;
> +
> +       port_mngr =3D port->port_mngr;
> +
> +       ccci_h =3D mtk_port_strip_header(skb);
> +       if (unlikely(!ccci_h)) {
> +               dev_warn_ratelimited(port_mngr->ctrl_blk->mdev->dev,
> +                                    "Unsupported: skb length(%u) is less=
 than ccci header\n",
> +                                    skb->len);
> +               goto drop_data;
> +       }
> +
> +       channel =3D FIELD_GET(MTK_HDR_FLD_CHN, le32_to_cpu(ccci_h->status=
));
> +       /* A CLDMA instance carries the channels of one peer only (sAP or=
 MD),
> +        * the peer of the port that armed this queue.
> +        */
> +       if (MTK_PEER_ID(channel) =3D=3D MTK_PEER_ID(port->info.rx_ch))
> +               port =3D mtk_port_search_by_id(port_mngr, channel);
> +       else
> +               port =3D NULL;
> +       if (unlikely(!port)) {
> +               dev_warn_ratelimited(port_mngr->ctrl_blk->mdev->dev,
> +                                    "Failed to find port by channel:%d\n=
", channel);
> +               goto drop_data;
> +       }
> +
> +       mtk_port_check_rx_seq(port, ccci_h);
> +       port->rx_seq =3D FIELD_GET(MTK_HDR_FLD_SEQ, le32_to_cpu(ccci_h->s=
tatus));
> +
> +       ret =3D mtk_port_get_ops(port->info.type)->recv(port, skb);
> +       if (ret < 0)
> +               goto drop_data;
> +
> +       return ret;
> +
> +drop_data:
> +       dev_kfree_skb_any(skb);
> +       return ret;
> +}
> +
> +/* Called around the hardware hand-off of a TX TRB, so a packet that
> + * fails before it reaches the ring does not consume a number.
> + */
> +void mtk_port_tx_seq_stamp(struct sk_buff *skb)
> +{
> +       struct mtk_ccci_header *ccci_h =3D (struct mtk_ccci_header *)skb-=
>data;
> +       struct mtk_port *port =3D ((struct trb *)skb->cb)->priv;
> +       u32 status =3D le32_to_cpu(ccci_h->status) & ~MTK_HDR_FLD_SEQ;
> +
> +       ccci_h->status =3D cpu_to_le32(status |
> +                                    FIELD_PREP(MTK_HDR_FLD_SEQ, port->tx=
_seq));
> +}
> +
> +void mtk_port_tx_seq_advance(struct sk_buff *skb)
> +{
> +       struct mtk_port *port =3D ((struct trb *)skb->cb)->priv;
> +
> +       port->tx_seq++;
> +}
> +
> +int mtk_port_status_update(struct mtk_md_dev *mdev, void *data, u32 data=
_len)
> +{
> +       struct mtk_port_enum_msg *msg =3D data;
> +       struct mtk_port_info *port_info;
> +       struct mtk_port_mngr *port_mngr;
> +       struct mtk_ctrl_blk *ctrl_blk;
> +       struct mtk_port *port;
> +       int port_id;
> +       u16 ch_id;
> +
> +       if (unlikely(!mdev || !msg))
> +               return -EINVAL;
> +
> +       if (data_len < sizeof(*msg))
> +               return -EPROTO;
> +
> +       ctrl_blk =3D mdev->ctrl_blk;
> +       port_mngr =3D ctrl_blk->port_mngr;
> +       if (le16_to_cpu(msg->version) !=3D MTK_PORT_ENUM_VER ||
> +           le32_to_cpu(msg->head_pattern) !=3D MTK_PORT_ENUM_HEAD_PATTER=
N ||
> +           le32_to_cpu(msg->tail_pattern) !=3D MTK_PORT_ENUM_TAIL_PATTER=
N)
> +               return -EPROTO;
> +
> +       if (data_len < sizeof(*msg) +
> +           le16_to_cpu(msg->port_cnt) * sizeof(*port_info))
> +               return -EPROTO;
> +
> +       for (port_id =3D 0; port_id < le16_to_cpu(msg->port_cnt); port_id=
++) {
> +               port_info =3D (struct mtk_port_info *)(msg->data +
> +                                                  (sizeof(*port_info) * =
port_id));
> +               ch_id =3D FIELD_GET(MTK_INFO_FLD_CHID, le16_to_cpu(port_i=
nfo->channel));
> +               port =3D mtk_port_search_by_id(port_mngr, ch_id);
> +               if (!port)
> +                       continue;
> +               port->peer_enabled =3D FIELD_GET(MTK_INFO_FLD_EN, le16_to=
_cpu(port_info->channel));
> +       }
> +
> +       return 0;
> +}
> +
> +int mtk_port_ch_enable(struct mtk_port *port)
> +{
> +       struct mtk_port_mngr *port_mngr =3D port->port_mngr;
> +       struct trb_open_priv *trb_open_priv;
> +       struct sk_buff *skb;
> +       struct trb *trb;
> +       int ret;
> +
> +       /* The modem restarts its sequence numbering with the channel, an=
d
> +        * the first packet after it is not checked.
> +        */
> +       port->tx_seq =3D 0;
> +       port->rx_seq =3D MTK_INVALID_RX_SEQ;
> +
> +       skb =3D __dev_alloc_skb(sizeof(*trb_open_priv), GFP_KERNEL);
> +       if (!skb)
> +               return -ENOMEM;
> +
> +       trb_open_priv =3D (struct trb_open_priv *)skb->data;
> +       trb_open_priv->rx_done =3D mtk_port_rx_dispatch;
> +
> +       skb_put(skb, sizeof(struct trb_open_priv));
> +       trb =3D (struct trb *)skb->cb;
> +       mtk_port_trb_init(port, trb, TRB_CMD_ENABLE, mtk_port_ch_trb_comp=
lete);
> +       kref_get(&trb->kref);
> +
> +       ret =3D mtk_pcie_hif_submit_skb(port_mngr->ctrl_blk->mdev, skb, t=
rue);
> +       if (ret) {
> +               dev_err(port_mngr->ctrl_blk->mdev->dev,
> +                       "Failed to submit trb for port(%s), ret=3D%d\n",
> +                       port->info.name, ret);
> +               kref_put(&trb->kref, mtk_port_trb_free);
> +               kref_put(&trb->kref, mtk_port_trb_free);
> +               return ret;
> +       }
> +
> +       ret =3D wait_event_timeout(port->trb_wq, mtk_port_trb_done(trb),
> +                                MTK_DFLT_TRB_TIMEOUT);
> +       if (!ret) {
> +               ret =3D -ETIMEDOUT;
> +       } else {
> +               ret =3D trb->status;
> +
> +               /* -EBUSY means the queue is already open, and the geomet=
ry
> +                * it reports is that queue's - also valid here.
> +                */
> +               if (!ret || ret =3D=3D -EBUSY)
> +                       port->tx_mtu =3D trb_open_priv->tx_mtu - MTK_CCCI=
_H_ELEN;
> +       }
> +
> +       kref_put(&trb->kref, mtk_port_trb_free);
> +
> +       if (ret && ret !=3D -EBUSY)
> +               dev_err(port_mngr->ctrl_blk->mdev->dev,
> +                       "Failed to enable port(%s), ret=3D%d\n", port->in=
fo.name, ret);
> +
> +       return ret;
> +}
> +
> +/* Not folded into a helper shared with mtk_port_ch_enable(): that one
> + * reads tx_mtu from the skb after the wait, so the helper would have to
> + * drop the trb reference itself on submit failure but leave it to the
> + * caller otherwise.
> + */
> +int mtk_port_ch_disable(struct mtk_port *port)
> +{
> +       struct mtk_port_mngr *port_mngr =3D port->port_mngr;
> +       struct sk_buff *skb;
> +       struct trb *trb;
> +       int ret;
> +
> +       skb =3D __dev_alloc_skb(0, GFP_KERNEL);
> +       if (!skb)
> +               return -ENOMEM;
> +
> +       trb =3D (struct trb *)skb->cb;
> +       mtk_port_trb_init(port, trb, TRB_CMD_DISABLE, mtk_port_ch_trb_com=
plete);
> +       kref_get(&trb->kref);
> +
> +       ret =3D mtk_pcie_hif_submit_skb(port_mngr->ctrl_blk->mdev, skb, t=
rue);
> +       if (ret) {
> +               dev_warn(port_mngr->ctrl_blk->mdev->dev,
> +                        "Failed to submit trb for port(%s), ret=3D%d\n",
> +                        port->info.name, ret);
> +               kref_put(&trb->kref, mtk_port_trb_free);
> +               kref_put(&trb->kref, mtk_port_trb_free);
> +               return ret;
> +       }
> +
> +       ret =3D wait_event_timeout(port->trb_wq, mtk_port_trb_done(trb),
> +                                MTK_DFLT_TRB_TIMEOUT);
> +       if (!ret)
> +               ret =3D -ETIMEDOUT;
> +       else
> +               ret =3D trb->status;
> +
> +       kref_put(&trb->kref, mtk_port_trb_free);
> +
> +       return ret;
> +}
> +
> +int mtk_port_mngr_init(struct mtk_ctrl_blk *ctrl_blk, const struct mtk_p=
ort_cfg *port_cfg,
> +                      int port_cnt)
> +{
> +       struct mtk_port_mngr *port_mngr;
> +       int ret =3D -ENOMEM;
> +
> +       port_mngr =3D devm_kzalloc_obj(ctrl_blk->mdev->dev, *port_mngr);
> +       if (unlikely(!port_mngr))
> +               goto err_out;
> +
> +       port_mngr->ctrl_blk =3D ctrl_blk;
> +
> +       ret =3D mtk_port_tbl_create(port_mngr, port_cfg, port_cnt);
> +       if (unlikely(ret))
> +               goto err_destroy_tbl;
> +
> +       ctrl_blk->port_mngr =3D port_mngr;
> +
> +       return ret;
> +
> +err_destroy_tbl:
> +       mtk_port_tbl_destroy(port_mngr);
> +err_out:
> +       return ret;
> +}
> +
> +void mtk_port_mngr_exit(struct mtk_ctrl_blk *ctrl_blk)
> +{
> +       struct mtk_port_mngr *port_mngr =3D ctrl_blk->port_mngr;
> +
> +       mtk_port_tbl_destroy(port_mngr);
> +
> +       ctrl_blk->port_mngr =3D NULL;
> +}
> diff --git a/drivers/net/wwan/t9xx/mtk_port.h b/drivers/net/wwan/t9xx/mtk=
_port.h
> new file mode 100644
> index 000000000000..f8742adb8a01
> --- /dev/null
> +++ b/drivers/net/wwan/t9xx/mtk_port.h
> @@ -0,0 +1,120 @@
> +/* SPDX-License-Identifier: GPL-2.0-only
> + *
> + * Copyright (c) 2022, MediaTek Inc.
> + */
> +
> +#ifndef __MTK_PORT_H__
> +#define __MTK_PORT_H__
> +
> +#include <linux/bits.h>
> +#include <linux/skbuff.h>
> +#include <linux/types.h>
> +#include <linux/xarray.h>
> +
> +#include "mtk_ctrl_plane.h"
> +#include "mtk_dev.h"
> +
> +#define MTK_PEER_ID_MASK                       (0xF000)
> +#define MTK_PEER_ID_SHIFT                      (12)
> +#define MTK_PEER_ID(ch)                                (((ch) & MTK_PEER=
_ID_MASK) >> MTK_PEER_ID_SHIFT)
> +#define MTK_CH_ID_MASK                         (0x0FFF)
> +#define MTK_CH_ID(ch)                          ((ch) & MTK_CH_ID_MASK)
> +#define MTK_DFLT_PORT_NAME_LEN                 (20)
> +
> +/* Mapping MTK_PEER_ID and mtk_port_tbl index */
> +#define MTK_PORT_TBL_TYPE(ch)                  (MTK_PEER_ID(ch) - 1)
> +
> +/* ccci header length + reserved space that is used in exception flow */
> +#define MTK_CCCI_H_ELEN                (128)
> +
> +#define MTK_HDR_FLD_AST                ((u32)BIT(31))
> +#define MTK_HDR_FLD_SEQ                GENMASK(30, 16)
> +#define MTK_HDR_FLD_CHN                GENMASK(15, 0)
> +
> +#define MTK_INFO_FLD_EN                ((u16)BIT(15))
> +#define MTK_INFO_FLD_CHID      GENMASK(14, 0)
> +
> +/* State bits, not locks: callers serialise ->enable(), ->disable(), ope=
n
> + * and close of a port.  The atomic bitops only make a repeated call a n=
o-op.
> + */
> +enum mtk_port_status {
> +       PORT_S_ENABLE,
> +       PORT_S_OPEN,
> +       PORT_S_WR,
> +       PORT_S_FLUSH,
> +};
> +
> +enum mtk_port_tbl {
> +       PORT_TBL_SAP,
> +       PORT_TBL_MD,
> +       PORT_TBL_MAX
> +};
> +
> +enum mtk_port_type {
> +       PORT_TYPE_INTERNAL,
> +       PORT_TYPE_MAX
> +};
> +
> +struct mtk_internal_port {
> +       void *arg;
> +       int (*recv_cb)(void *arg, struct sk_buff *skb);
> +};
> +
> +struct mtk_port_cfg {
> +       enum mtk_ccci_ch tx_ch;
> +       enum mtk_ccci_ch rx_ch;
> +       enum mtk_port_type type;
> +       char name[MTK_DFLT_PORT_NAME_LEN];
> +};
> +
> +struct mtk_port {
> +       struct mtk_port_cfg info;
> +       struct kref kref;
> +       bool peer_enabled;
> +       unsigned long status;
> +       /* tx_seq is stamped and advanced only at hardware hand-off, by t=
he one
> +        * thread serving this port's TX queue.  rx_seq is the number of =
the
> +        * last packet received on this channel and only feeds the out-of=
-order
> +        * warning.
> +        */
> +       unsigned short tx_seq;
> +       unsigned short rx_seq;
> +       unsigned int tx_mtu;
> +       wait_queue_head_t trb_wq;
> +       struct mtk_port_mngr *port_mngr;
> +       struct mtk_internal_port i_priv;
> +};
> +
> +struct mtk_port_mngr {
> +       struct mtk_ctrl_blk *ctrl_blk;
> +       struct xarray port_tbl[PORT_TBL_MAX];
> +};
> +
> +struct mtk_ccci_header {
> +       __le32 packet_header;
> +       __le32 packet_len;
> +       __le32 status;
> +       __le32 ex_msg;
> +};
> +
> +struct mtk_port_layer_cfg {
> +       const struct mtk_port_cfg *port_cfg;
> +       int port_cnt;
> +};
> +
> +void mtk_port_release(struct kref *port_kref);
> +void mtk_port_trb_free(struct kref *trb_kref);
> +struct mtk_port *mtk_port_get_by_name(struct mtk_port_mngr *port_mngr, c=
onst char *name,
> +                                     enum mtk_port_type type);
> +void mtk_port_tx_seq_stamp(struct sk_buff *skb);
> +void mtk_port_tx_seq_advance(struct sk_buff *skb);
> +int mtk_port_status_check(struct mtk_port *port);
> +int mtk_port_send_data(struct mtk_port *port, struct sk_buff *skb,
> +                      bool force_send);
> +int mtk_port_status_update(struct mtk_md_dev *mdev, void *data, u32 data=
_len);
> +int mtk_port_ch_enable(struct mtk_port *port);
> +int mtk_port_ch_disable(struct mtk_port *port);
> +int mtk_port_mngr_init(struct mtk_ctrl_blk *ctrl_blk, const struct mtk_p=
ort_cfg *port_cfg,
> +                      int port_cnt);
> +void mtk_port_mngr_exit(struct mtk_ctrl_blk *ctrl_blk);
> +#endif /* __MTK_PORT_H__ */
> diff --git a/drivers/net/wwan/t9xx/mtk_port_io.c b/drivers/net/wwan/t9xx/=
mtk_port_io.c
> new file mode 100644
> index 000000000000..2e07db90a0c4
> --- /dev/null
> +++ b/drivers/net/wwan/t9xx/mtk_port_io.c
> @@ -0,0 +1,202 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2022, MediaTek Inc.
> + */
> +#include <linux/netdevice.h>
> +
> +#include "mtk_port_io.h"
> +
> +static void mtk_port_put_locked(struct mtk_port *port)
> +{
> +       mutex_lock(&mtk_port_mngr_grp_mtx);
> +       kref_put(&port->kref, mtk_port_release);
> +       mutex_unlock(&mtk_port_mngr_grp_mtx);
> +}
> +
> +static void mtk_port_struct_init(struct mtk_port *port)
> +{
> +       clear_bit(PORT_S_ENABLE, &port->status);
> +       kref_init(&port->kref);
> +       init_waitqueue_head(&port->trb_wq);
> +}
> +
> +static int mtk_port_internal_init(struct mtk_port *port)
> +{
> +       mtk_port_struct_init(port);
> +       port->peer_enabled =3D false;
> +
> +       return 0;
> +}
> +
> +static void mtk_port_internal_enable(struct mtk_port *port)
> +{
> +       int ret;
> +
> +       if (test_bit(PORT_S_ENABLE, &port->status))
> +               return;
> +
> +       ret =3D mtk_port_ch_enable(port);
> +       if (ret && ret !=3D -EBUSY) {
> +               /* A failed ENABLE may still be queued (-ETIMEDOUT), or w=
as
> +                * refused after it was counted as a user of the queue: q=
ueue
> +                * a DISABLE behind it so the channel does not end up arm=
ed,
> +                * or counted, with no software owner.
> +                */
> +               mtk_port_ch_disable(port);
> +               return;
> +       }
> +
> +       set_bit(PORT_S_WR, &port->status);
> +       set_bit(PORT_S_ENABLE, &port->status);
> +}
> +
> +static void mtk_port_internal_disable(struct mtk_port *port)
> +{
> +       int ret;
> +
> +       if (!test_and_clear_bit(PORT_S_ENABLE, &port->status))
> +               return;
> +
> +       clear_bit(PORT_S_WR, &port->status);
> +
> +       /* Failure must not abort teardown or keep PORT_S_ENABLE set:
> +        * usr_cnt and the queues are rebuilt together by the next
> +        * mtk_pcie_hif_init(), and a port left with the bit set could ne=
ver
> +        * be re-enabled (mtk_port_internal_enable() early-returns).
> +        */
> +       ret =3D mtk_port_ch_disable(port);
> +       /* -EBUSY is reported too: the DISABLE was refused and did not cl=
ose
> +        * the queue.
> +        */
> +       if (ret)
> +               dev_warn(port->port_mngr->ctrl_blk->mdev->dev,
> +                        "Failed to disable channel for port(%s): %d\n",
> +                        port->info.name, ret);
> +}
> +
> +static int mtk_port_internal_recv(struct mtk_port *port, struct sk_buff =
*skb)
> +{
> +       int (*recv_cb)(void *priv, struct sk_buff *skb);
> +       struct mtk_internal_port *priv;
> +
> +       if (!test_bit(PORT_S_OPEN, &port->status))
> +               return -ENXIO;
> +
> +       priv =3D &port->i_priv;
> +       /* Pairs with the smp_store_release() in mtk_port_internal_recv_r=
egister(). */
> +       recv_cb =3D smp_load_acquire(&priv->recv_cb);
> +       if (!recv_cb || !priv->arg)
> +               return -ENXIO;
> +
> +       return recv_cb(priv->arg, skb);
> +}
> +
> +static int mtk_port_common_open(struct mtk_port *port)
> +{
> +       int ret =3D 0;
> +
> +       if (!test_bit(PORT_S_ENABLE, &port->status))
> +               return -ENODEV;
> +
> +       if (test_and_set_bit(PORT_S_OPEN, &port->status))
> +               return -EBUSY;
> +
> +       clear_bit(PORT_S_FLUSH, &port->status);
> +
> +       return ret;
> +}
> +
> +static void mtk_port_common_close(struct mtk_port *port)
> +{
> +       set_bit(PORT_S_FLUSH, &port->status);
> +}
> +
> +struct mtk_port *mtk_port_internal_open(struct mtk_md_dev *mdev, const c=
har *name)
> +{
> +       struct mtk_port_mngr *port_mngr;
> +       struct mtk_ctrl_blk *ctrl_blk;
> +       struct mtk_port *port;
> +
> +       ctrl_blk =3D mdev->ctrl_blk;
> +       port_mngr =3D ctrl_blk->port_mngr;
> +
> +       port =3D mtk_port_get_by_name(port_mngr, name, PORT_TYPE_INTERNAL=
);
> +       if (!port)
> +               return NULL;
> +
> +       if (mtk_port_common_open(port)) {
> +               mtk_port_put_locked(port);
> +               return NULL;
> +       }
> +
> +       return port;
> +}
> +
> +int mtk_port_internal_close(struct mtk_port *port)
> +{
> +       int ret =3D 0;
> +
> +       if (!port) {
> +               ret =3D -EINVAL;
> +               goto end;
> +       }
> +
> +       /* Claim the close: a second caller must not drop the reference a=
gain. */
> +       if (!test_and_clear_bit(PORT_S_OPEN, &port->status)) {
> +               pr_err("Port(%s) has been closed\n", port->info.name);
> +               ret =3D -EBADF;
> +               goto end;
> +       }
> +
> +       mtk_port_common_close(port);
> +       mtk_port_put_locked(port);
> +end:
> +       return ret;
> +}
> +
> +/* Consumes @skb, on failure too. */
> +int mtk_port_internal_write(struct mtk_port *port, struct sk_buff *skb)
> +{
> +       if (!port || !skb) {
> +               if (skb)
> +                       dev_kfree_skb_any(skb);
> +               pr_err_ratelimited("Internal write: invalid input\n");
> +               return -EINVAL;
> +       }
> +
> +       return mtk_port_send_data(port, skb, false);
> +}
> +
> +/* @cb and @arg must stay valid until the receive path has been drained:
> + * closing the port does not unregister them or wait for a callback that=
 is
> + * already running, so close alone does not make freeing @arg safe.
> + * @cb owns the skb when it returns 0 or more; on a negative return the
> + * caller frees it, so @cb must not.
> + */
> +void mtk_port_internal_recv_register(struct mtk_port *port,
> +                                    int (*cb)(void *priv, struct sk_buff=
 *skb),
> +                                    void *arg)
> +{
> +       struct mtk_internal_port *priv;
> +
> +       priv =3D &port->i_priv;
> +       priv->arg =3D arg;
> +       /* Pairs with the smp_load_acquire() in mtk_port_internal_recv().=
 */
> +       smp_store_release(&priv->recv_cb, cb);
> +}
> +
> +static const struct mtk_port_ops port_internal_ops =3D {
> +       .init =3D mtk_port_internal_init,
> +       .enable =3D mtk_port_internal_enable,
> +       .disable =3D mtk_port_internal_disable,
> +       .recv =3D mtk_port_internal_recv,
> +};
> +
> +static const struct mtk_port_ops *mtk_port_ops_tbl[PORT_TYPE_MAX] =3D {
> +       &port_internal_ops,
> +};
> +
> +const struct mtk_port_ops *mtk_port_get_ops(enum mtk_port_type type)
> +{

You may want to add a bounds check against PORT_TYPE_MAX here and
return NULL (or an error/no-op ops structure) for an invalid type.
Otherwise, this function provides little value over directly
dereferencing the table.

> +       return mtk_port_ops_tbl[type];
> +}
> diff --git a/drivers/net/wwan/t9xx/mtk_port_io.h b/drivers/net/wwan/t9xx/=
mtk_port_io.h
> new file mode 100644
> index 000000000000..87af61ca0f40
> --- /dev/null
> +++ b/drivers/net/wwan/t9xx/mtk_port_io.h
> @@ -0,0 +1,31 @@
> +/* SPDX-License-Identifier: GPL-2.0-only
> + *
> + * Copyright (c) 2022, MediaTek Inc.
> + */
> +
> +#ifndef __MTK_PORT_IO_H__
> +#define __MTK_PORT_IO_H__
> +
> +#include <linux/skbuff.h>
> +
> +#include "mtk_port.h"
> +
> +extern struct mutex mtk_port_mngr_grp_mtx;
> +
> +struct mtk_port_ops {
> +       int (*init)(struct mtk_port *port);
> +       void (*enable)(struct mtk_port *port);
> +       void (*disable)(struct mtk_port *port);
> +       int (*recv)(struct mtk_port *port, struct sk_buff *skb);
> +};
> +
> +const struct mtk_port_ops *mtk_port_get_ops(enum mtk_port_type type);
> +
> +struct mtk_port *mtk_port_internal_open(struct mtk_md_dev *mdev, const c=
har *name);
> +int mtk_port_internal_close(struct mtk_port *port);
> +int mtk_port_internal_write(struct mtk_port *port, struct sk_buff *skb);
> +void mtk_port_internal_recv_register(struct mtk_port *port,
> +                                    int (*cb)(void *priv, struct sk_buff=
 *skb),
> +                                    void *arg);
> +
> +#endif /* __MTK_PORT_IO_H__ */
> diff --git a/drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.c b/drivers/net/ww=
an/t9xx/pcie/mtk_trans_ctrl.c
> index 877417907bd2..b5cfb3038248 100644
> --- a/drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.c
> +++ b/drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.c
> @@ -13,6 +13,7 @@
>  #include "../mtk_ctrl_plane.h"
>  #include "../mtk_dev.h"
>  #include "mtk_pci.h"
> +#include "../mtk_port.h"
>  #include "mtk_trans_ctrl.h"
>
>  #define TRB_SRV_NUM    (1)
> @@ -25,6 +26,17 @@ static const struct queue_info mtk_queue_info[] =3D {
>          Q_MTU_3_5K, Q_MTU_3_5K, TX_GPD_NUM, RX_GPD_NUM, 0},
>  };
>
> +static const struct mtk_port_cfg mtk_port_cfg_tbl[] =3D {
> +       {CCCI_CONTROL_TX, CCCI_CONTROL_RX, PORT_TYPE_INTERNAL, "MDCTRL"},
> +       {CCCI_SAP_CONTROL_TX, CCCI_SAP_CONTROL_RX, PORT_TYPE_INTERNAL,
> +        "SAPCTRL"},
> +};
> +
> +static const struct mtk_port_layer_cfg mtk_port_layer_cfg =3D {
> +       .port_cfg =3D mtk_port_cfg_tbl,
> +       .port_cnt =3D ARRAY_SIZE(mtk_port_cfg_tbl),
> +};
> +
>  static bool mtk_queue_list_is_full(struct mtk_ctrl_trans *trans, struct =
queue_info *que)
>  {
>         return skb_queue_len_lockless(&trans->trans_list[que->hif_id].skb=
_list[que->txqno]) >=3D
> @@ -169,6 +181,7 @@ static void mtk_ctrl_trb_handler(struct trb_srv *srv,=
 struct trans_list *trans_l
>                         break;
>                 }
>                 trb =3D (struct trb *)skb->cb;
> +               kref_get(&trb->kref);
>
>                 switch (trb->cmd) {
>                 case TRB_CMD_ENABLE:
> @@ -184,14 +197,17 @@ static void mtk_ctrl_trb_handler(struct trb_srv *sr=
v, struct trans_list *trans_l
>                         break;
>                 case TRB_CMD_TX:
>                         spin_unlock_irqrestore(&skb_list->lock, flags);
> +                       mtk_port_tx_seq_stamp(skb);
>                         err =3D mtk_cldma_submit_tx(trans->dev, skb);
>                         if (err) {
>                                 if (trans_list->tx_burst_cnt[qno]) {
>                                         kick =3D true;
>                                         break;
>                                 }
> -                               if (err =3D=3D -EAGAIN)
> +                               if (err =3D=3D -EAGAIN) {
> +                                       kref_put(&trb->kref, mtk_port_trb=
_free);
>                                         return;
> +                               }
>
>                                 skb_unlink(skb, skb_list);
>                                 trb->status =3D err;
> @@ -199,6 +215,7 @@ static void mtk_ctrl_trb_handler(struct trb_srv *srv,=
 struct trans_list *trans_l
>                                 break;
>                         }
>
> +                       mtk_port_tx_seq_advance(skb);
>                         trans_list->tx_burst_cnt[qno]++;
>                         spin_lock_irqsave(&skb_list->lock, flags);
>                         if (trans_list->tx_burst_cnt[qno] >=3D TX_BURST_M=
AX_CNT ||
> @@ -232,6 +249,8 @@ static void mtk_ctrl_trb_handler(struct trb_srv *srv,=
 struct trans_list *trans_l
>                         kick =3D false;
>                 }
>
> +               kref_put(&trb->kref, mtk_port_trb_free);
> +
>                 loop++;
>         } while (loop < TRB_NUM_PER_ROUND);
>  }
> @@ -475,6 +494,9 @@ int mtk_pcie_hif_exit(struct mtk_md_dev *mdev)
>         return 0;
>  }
>
> +/* skb->cb holds a trb set up by mtk_port_trb_init(); a TX skb starts wi=
th
> + * its CCCI header and has the sending port as trb->priv.
> + */
>  int mtk_pcie_hif_submit_skb(struct mtk_md_dev *mdev, struct sk_buff *skb=
, bool force_send)
>  {
>         struct mtk_ctrl_blk *ctrl_blk =3D mdev->ctrl_blk;
> @@ -590,7 +612,7 @@ int mtk_trans_ctrl_init(struct mtk_md_dev *mdev)
>         trans->queue_info_num =3D ARRAY_SIZE(mtk_queue_info);
>         trans->trb_srv_num =3D TRB_SRV_NUM;
>
> -       err =3D mtk_ctrl_init(mdev);
> +       err =3D mtk_ctrl_init(mdev, &mtk_port_layer_cfg);
>         if (err)
>                 return err;
>
>
> --
> 2.34.1
>
>
