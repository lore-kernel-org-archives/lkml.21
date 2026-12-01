Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114463;
	b=mjvtoTw10iBMWFT99O+eMN1bRaJ74Mlm1LCTsrpIs8DCFXgGJqO5pxggDxUYixdbE0es
	 faLvBL5YBpHyFk2FWg///Hj1l81ebCohhnvPdQaOaifyXCRbXJ+h684RKwZHYCqGf4Yel
	 5PQtL1oNhVWt5tTOZ/OmzxBcM7ASd0kx6zgcvdg8rE3m1RnDzfWVGH/6qjTlxhxH3IljS
	 r+gpxFGkIbfv4xtjODI69Qru0iG8twWUEXrAQFTBQc7i1EVhC9Ctz3A0liW6Nz+g/9iST
	 TjxlGZz+ltNzJ11MU2ArV4TTKj6bqeWURjV8k/62tiX13MMOOhvlZwRrCj5oVC4ro3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VqZ6Eo6nkmEWd0JGw6z9+IbsxqruTDkvf8emT9cKaFE=;
	b=QG7Sok4TO0Tv1eZoqmyPmlTgDA27yExRiG9hYU3k+t1gQjGsL8ARniXKU3FtqsmuPLmJ
	 gOft8mjmjfRc/63XPmX5sdpAd+Wi6FGFtFrA6rESTx98AaNO1ma6fPzG6oJiuk5LsXfJ8
	 cJLk7glcPTFI3Byi0vaj8y5VkZk9CqFXBk1KOZHxnH7cIbnm5GNRdSitEuQ0bnsbOfZuS
	 GPlpD+L2fCfAeKDYSzGRIhkEya+5ShsH/UwiSg1vN+4Mdv1wewWh2knyOUZrZtLgy5e11
	 +cR5L+Jc3ky/SRbX5woPluJx8Ls28FIdTlCSfoSLa4BC2HZ5cv0PE0A/VF1bv+n8DZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LjqLrcxZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCiXLk47;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C030F606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C030F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LjqLrcxZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCiXLk47
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18In9t2580312
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 08:41:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VqZ6Eo6nkmEWd0JGw6z9+IbsxqruTDkvf8emT9cKaFE=; b=LjqLrcxZHmkMYu2B
	89C2ASTYwhO3QYxbVXz5YT7cFHa3VuPXeo3aoEYCkZ/dIu0ffX03RpwFuOPpuTKG
	NfoVoCzVznWspYPp1ysI3H9nvYtAMuoXEYNmoDtzemTDiuHRR+ijtJXaJ6OzpEF2
	i/ZwO8SPrKZkymtK8wzT4Rx0ogDIMbWQnk+rxXb9rX9kmH90EHCClQb5BHLrqEsx
	1vOldwDjRrZmi6LH8EkDZzfazPU69jkGHTq3JglKWPdT0wLoV7m/7UBaO1gGKSob
	4H8kuPwT6VdMgtRMLy6eCXDJeQ35VGtH7caqY2CD2+XXomEaVeaLxtRO2bAd+6K6
	Sn8ynw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3kfvx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:41:01 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b574438300so2662166a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:41:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114460; cv=none;
        d=google.com; s=arc-20260327;
        b=C9txKB4UUCnUCF/BhtAAPxzMYowr0THLDdsM5OjO1ZvjwjnC79jzDmqi8NsWCMo0v3
         7BhhqIPzIb9bvKA8w8j++KBP68PBVgLZR4p7c3BUOPk4xrGA/IZ3v7LWnAbqrHLEE5e7
         IiLqDCvH+BG03x4E13f3g3HWCaIqD2zN/kswl+//WKAEIZsker5Owz6YyVmt8HbSR38k
         tiXM1KywpiGzRjVs10SCjJzs2K767G2JzKDUnxexUyxfWaxlsuNiQUf4AM3Uz5rXegVe
         mVQryaORlrjw9r6054VyvmbTw2cHsYGJA2kJJZ8GefctL+KJz6LAUaw+kSnFJ8EKTyAL
         jK0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VqZ6Eo6nkmEWd0JGw6z9+IbsxqruTDkvf8emT9cKaFE=;
        fh=dGmPSVvHo+iBsraCmItUIALgEFhEh+ZqQdXNN8LR7I8=;
        b=LkEbl+AYwxwPr0IE0oRgUB61dEFUFmeKfiuz/GQg6CyyANwElWIoLr5XE4TPir/+9q
         szAiTjhdg5JNTE4jf1z2QwIQtjQUrSS7fH/8hpMJpT2bQWtXWqQJlDvzcgX2A9scltCB
         dxe+/j+DOdfTcGhsPoRmDIFf2EK+tnsG/zefbo9Nbbh8ZLQXod3ipL5UJfaCAo2rxqO1
         fYS+R35PmaGrpOgCy7L9/RFJG1AFNhxZP9o/2yfq39aXtiXaGN10UlFuIro1kVPvJunJ
         c53HJbrBicMr7uBtF/pYG+t4QLNyeoUzXlAdx9VcFs8NeF1BwdU28PFzy1ogEEb5TEuJ
         5vsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114460; x=1796719260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VqZ6Eo6nkmEWd0JGw6z9+IbsxqruTDkvf8emT9cKaFE=;
        b=YCiXLk47LwU7AZk9dHepXaqGuqEp1tfLdHdGj56aToGWaFoLJNd6WHz27eaxrpAI38
         qQO/osZwYNYf1G6Y4Nmyp9qWEK31zSZFeKLCvO3XVD/4XuM/O46hYPE+B34x9dGqRND3
         rXHT56SaR6qQUmYoMyEYr5ZyXtda7iE9+y1rMI/2e9SyZ4++YYYN9qA5lvNsxySpaztO
         oae8VLjJ4DcoBABOq/l1nUjTxmf2dPX+YDAW/Bw96hGoNEb4+Ne2yhjrOIJjWS+XawvF
         yPjJrG7S79SSobRTGOjEJqyNrhKHr+ic1i9T+lqlF3HpxM+YjeodIHlXUz0kWOvDi5GY
         8zeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114460; x=1796719260;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VqZ6Eo6nkmEWd0JGw6z9+IbsxqruTDkvf8emT9cKaFE=;
        b=QlkrOcY2vLcpZ9QxqgebU3C9R9fDI7g+UDLQsFcei+Whwi+TI1t6IKoxSrjOBUzxGp
         7Ow9JOjNbaAqo4aQF6I9kRjscD7c1WJ20Yx09g7/1yaN5UGo3NtbU1x/EVeG0Qh+WiZV
         Y0nPc+ixPaYNhO5iM47xtB7NnBDL3Q6exltNU4hoKookjBrDDK3Cdozwb+ce91oWnFkp
         hy5EDRBEmt0+VNL0WOA/UBLZgaEHX+sIWoNx8Q32lA7rN52L40PyG9TpoDqqeFijpGJq
         NQvfn5Ei3AgC9akgHXCoWNtwTUy0QBErA73VdyW/mrQLDBy4akCmnuA+9WZJiBG0cVm0
         eZUg==
X-Forwarded-Encrypted: i=1; AL+hErGDd+tn/oAXENqTEkP7XQRDnQclD8St5TKRbQdABvx+r6b/1YXQWKPkesnGg2qTHBVghW6+D/ZYhyY7/Z0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9u77/xeZTfhF/j85a1vl8q9IVI8Hciq1KLLMF/4IPD3b5ViyA2
	InmURRJ4IoRzGXj4y7AG3ZO32GeeTL8BX3FWDsD2BDXNKR8H3+Xf7h/9f55ar3pHpJdg8LAAJUQ
	zS+3Z5e2Lp/6+65m79bsE3BJA9bGPVVR8Amc+dCezlztpWiBWBQxj7zXk6OYtgsXwhMAaKk0Mi8
	DFGKfJxhL1Q5rCFJMz5MtYAAUj5WfFxC5eddgxn3MlMAWPl5je5g==
X-Gm-Gg: AZFdTZcrMVgmZfTxd8vRMIuf5okxoS8crDiALt+nLz4w9bicu/SUQfE4wWQFqhKAZNU
	BodC1b7e2Ur0aDwwOY4vPKQPTSTmN2UOxfZ4vo7R4n3E+0GFrvH2KBJ4gvbqC3uTka2Qf6wh5t0
	tzjxEJsaPOK1X+WFbzUqI3LlPn0AGyr3RoGfVAye5x9aMQUQT3RyHb8ehfxg==
X-Received: by 2002:a17:90b:3891:b0:3b4:127a:2bc2 with SMTP id 98e67ed59e1d1-3b41c8d9bfamr36103786a91.14.1796114460433;
        Tue, 01 Dec 2026 00:41:00 -0800 (PST)
X-Received: by 2002:a17:90b:3891:b0:3b4:127a:2bc2 with SMTP id
 98e67ed59e1d1-3b41c8d9bfamr36103757a91.14.1796114459876; Tue, 01 Dec 2026
 00:40:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <1789975099-157594-1-git-send-email-shawn.lin@rock-chips.com>
 <CAPx+jO8UC-6be9-24eXgWdrFnm047niARcNR2CaOjm0jP_CEHQ@mail.gmail.com> <dcbf502a-6e2d-4ce3-83b2-67bc87e9a65f@linux.dev>
In-Reply-To: <dcbf502a-6e2d-4ce3-83b2-67bc87e9a65f@linux.dev>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:40:48 +0100
X-Gm-Features: Aa3M54pYmZ6Jt1P_UyqG1MwKNL18aqc4gd7FeuyMdzXLZ6a5c1qluxTscyIP5wA
Message-ID: <CAPx+jO_Q_T2pZfA71AySiNExvzi8XDvP+6ocioRA4=E7fdOx7w@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] Add SDIO userspace passthrough support
To: Shawn Lin <shawn.lin@linux.dev>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: bog8ARp3UeoFKhZfVU-kjga77pNjHC77
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX2MrtrW6a+SxW
 kW6ANkDB6o8xbaGVQ+E9Tz0NkcGACaBSzKuUjbuXH7cGdP7V/2uhMIv4GYqWbCMgl9H4sGBga8m
 DAoCW9lWDBxF7I3B3ALt1jB0S5mxzJlGa6WE1zSYrcUtFU54Wf4NtiTtDouV4/z9m+i1kxjmDR7
 nNV6ycvwCJPUWTs/LRLtDuNBRgfx23Lo6va0OPg7FeeJ64J3VKbD0VLgsCOEr4TeKp00Y4midd+
 VTPgZ+mJyJkYnnGqWhPfTkssUqCoJtfxk5sdK7Lm0JU8tohLBRzpIExud6Li1QZC13ltWAeUIo+
 7WjUCgXX+x6dGAN3ponxTgPPkQd4S7bQnfU3FIXrKspxSwz1QDFUXYBwnLzRevWn5rxEMXikgCy
 tC/UWnlpZ3J+15ehx+9gDyLqmdLaLnGz6/wn0daSqwTEah8BN/D2cDWRD1wQQkDfRCHdberbP82
 CjWMiKrTqB0bF6G8kHw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfXx2QSP+z33b9j
 Gw4JOQOHLQT9BUp4TRbCYKTihUOIS9l7YbY7/bEFyTzMcNDfBNJnQFP1vTU+mu7O982cFcob97J
 af/rxL4z4jRDf8miUmvJ3IyHNaPCMWc=
X-Proofpoint-GUID: bog8ARp3UeoFKhZfVU-kjga77pNjHC77
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e881d cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=s8YR1HE3AAAA:8 a=laXslqa8I_zIrI-jFoQA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=jGH_LyMDp9YhSvY-UuyI:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034

On Tue, Dec 1, 2026 at 7:36=E2=80=AFAM Shawn Lin <shawn.lin@linux.dev> wrot=
e:
>
> =E5=9C=A8 2026/11/26 =E6=98=9F=E6=9C=9F=E5=9B=9B 23:50, Ulf Hansson =E5=
=86=99=E9=81=93:
> > On Mon, Sep 21, 2026 at 9:18=E2=80=AFAM Shawn Lin <shawn.lin@rock-chips=
.com> wrote:
> >>
> >>
> >> SDIO cards are normally driven by function drivers (brcmfmac,
> >> mwifiex, rtw88_8723bs, ...), but bring-up, debugging and factory
> >> test frequently need to poke the SDIO register space directly:
> >> CCCR/FBR in function 0, or vendor registers before any function
> >> driver is bound, and some deployments, notably lightweight IoT
> >> boards, want to handle the SDIO function entirely from userspace.
> >> Today the only way is to write a tiny kernel driver per device.
> >
> > My sincere apologies for the huge delay in reviewing this.
> >
> > I am simply not convinced that it's a good idea to allow SDIO function
> > drivers to be implemented in user space. My concern doesn't only cover
> > various new use cases this would introduce, but also about bringing
> > another ABI to the MMC/SD/SDIO subsystem. And to me, it looks like for
> > no good reason.
> >
> > However, in regards to debugging, bringup and similar, yes, we may
> > have some pieces missing. To address these problems, I would rather
> > suggest that we look for in-kernel solutions and if it turns out that
> > we need some new SDIO helpers, I am certainly open to discuss them.
> >
>
> No worries at all, and thanks for taking the time to look at this.
> I understand your concern, let me go through the series again and see if
> any of the debugging /bringup helpers can be extracted as small in-
> kernel improvements.

Sounds great, thanks!

>
> BTW, I'd also appreciate it if you could take a look at patch 3.
> I think it stands on its own and could be separated from the rest of
> the series. If you'd rather I resend it as a standalone patch, just
> let me know.

Please re-submit it separately, it will potentially allow more people
to join the discussion/review of it.

Kind regards
Uffe
