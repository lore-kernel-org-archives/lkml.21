Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035752;
	b=uMGWICv0hXKKbZs7DdtUBSOYrCaYhiRfPzbixVtIp3R4/v3WY0XWGgo00uA+v9NlO1Mi
	 JJWcRdRzcE9QaTPRCK11xTHa3+3fiHJQlmarB0YMHHve1gWE7e0tWgr7lfDKGQ9AqqBCH
	 v32vl9iL+Fk7l7CD55x0EM8As05sqh5ppnNNlAkNkgzHVZyGOeZPiTO9CBPlOdEnTUEKs
	 2DpBQzAUZ/3dXiH/Np8kWv6LvA3ui4uAPx2bMyvq7xQ5ECM+6YU45MeKSJHdxVXfFaxEh
	 QdYZvMEQipN2g0KBjmFSDeoudkMayZUNjbNLHJd8fjTPvRkNT1UiBf0ypl304cvExDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YOkYzbdwrK3erJxT/8VVeXO2pSguTCaTl6nHasnUixs=;
	b=0mio2+j5+MRxVFuAYGqrZeExw5xNvF6UcR3UK8MBqLtU09ROKMFcpDu35K6mUe5BPKEB
	 xZdqI+LilLWGVy/w9XhubVUo4/DJhUZI5CS8GH/YO78X06x3jj4E7aRFVKAA6h3DzLbFI
	 XJLLmyCgYFs/jCJ7TP0QtAv5+q+y2vgNWPrDoWGSmBZRY3Ku0U7lEMDyz8IMMLpHkP1rw
	 +2KtZzhsHBiIzXTemNEqMNarKGJba9onw0/Wka3RoIPDw8g0suWoR1Oq7U01dsnJat8fY
	 qz3okTOUUpAmt/htoK8U9DW4d4gDkga/HZef7ooL7/FkyPVqKtg2xtfUZdlIvdkwF7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZYEtACW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JOgFwpIC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3A7606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF3A7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZYEtACW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JOgFwpIC
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V94w367245
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:49:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YOkYzbdwrK3erJxT/8VVeXO2pSguTCaTl6nHasnUixs=; b=RZYEtACWN2rNLjGt
	T/1swpcCToB6fCls+Uwc29a0hozseVVIlPTPG+Nb39whDiVWZHFkXDZozo6Z5jlg
	5i4jnBGU52SE6m+kghaScdm0r0DToSofAVYbURYSNdJr7b2g7ZEnfDIH7BsdV08p
	XEr4RlUVGmEPPNLTDzS0m7YhW8+K2vEDqV/EUTxNfCHqceRT3JedJ45u2AEYmVgS
	9GwTb5j+3qhhE34OGbU6EtklCBDXDUWDJF1x/ucEsYh7ESDoZfh8IehCHm4pTvmm
	r/X82qqIDe7Z2NtARX5xC8aTjcaJxIc+rEztSkpZf6I8vloZSjZOzu6Fz/Uucihk
	wFy/Gw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1sq64-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:49:10 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd48746a49so5860906a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:49:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796035749; cv=none;
        d=google.com; s=arc-20260327;
        b=ongA9Dw9dXxevT8gPBr1d3qXj8nGgGSofkkr8vN7k6QNCgVDXMRozcdy6kDZdlB5oD
         By3d6Y9RZWNwEIHilyUYDFlXbhzbFvrX/sKmqQDKorWQLaoZfV5ouWprg7eRoCgyzzDF
         7awd5O1GdQtyDVNd8lU3GS4hg//2A5oqsSo+5Dluxl1PoRPdNhZiZfItJH7W+9s26ahI
         lLJ09gKj7cOoMmg5Hkn8ssjKVV3s37oQJHMJe3yXdl/rM7pzZi74Uma3CQ7AFDoBdJ9K
         mL1hY5iytC6nkKpeVVRTk2qX7Y62AXB4FY0DukyIe+SQeQWflb6ZqpZFvkDHTp43Q7sV
         vR/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YOkYzbdwrK3erJxT/8VVeXO2pSguTCaTl6nHasnUixs=;
        fh=MaFbhJNduPJ4Vpu23kiymZ+XathIi+cMCxkigvRHmcg=;
        b=bA1AgvzSfWJN6X14g8FtclNv+rI/BokFW6c3seEEkDg2KYzPAy1dOW+RLmXhWa30lP
         yGd6Bvzu4xD0DPCPMkGEZi88UYP62z+sccvX/70zI938bolVdtM9Q0ZW5AKHqFktVb84
         ogMaXIfjgGjuGSxJCkFDV/Zm1rtg/dyT/A5/P5nZVk7Da1o8CIjf9tW/27pbuCa785V9
         vqX7EwLYOgxIpvdNmeNG22RrWGLyNUJ7vtSLpcvrAz3ojIe93BLjzSqUwUUJEXLtfn05
         hRkLT92R2as3AurKqf7sOBST3AkcJkcdQIzLL3RUGDpMUadT+/S8CPCvACQY/+epjwZ/
         cq3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035749; x=1796640549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YOkYzbdwrK3erJxT/8VVeXO2pSguTCaTl6nHasnUixs=;
        b=JOgFwpICvXTUcz53FEAyuuoC6F1f8/CYyg2K3npFVxBeW6WE88uFz0i/TbjbQ1OQdQ
         LlXBnUwK6eoY1ejpnD8doWh7zSLjn4vfeP0i3XtsTmClM1okjJX8xlGiZPDimNcSLaG4
         UIEO6RMvhSIjgCTAA0+790ZcikeWZeMl6oBB8ID0zmj2oiNvPYuB8ai2sOYfnXW2HpIJ
         NVrlOJ7awIi+0PZBDk1P02Eneu/1BrErHzJ2CcHHD0MXCDrYoDR9R4H5vCUbjAGZXrow
         tqVGj3Du4gdpbSjfk8YKd0So3Z0UNO0M5w1uFwetIIE9+jS2C7jQYOA6rLlh0n/IywwZ
         O4JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035749; x=1796640549;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YOkYzbdwrK3erJxT/8VVeXO2pSguTCaTl6nHasnUixs=;
        b=1o6WCykq2TB9VPbwRsL3IQbY+f/TENYYIiFi8yKlJ03VeojuVE4jLElje7leXlvS80
         6crJ9ttHXi1XCljvgxMczHOhfaAq2en7PNwvT7rJBVFoeqNUQsXtfmsn38mOybeiY50R
         fsXmPxsqET5F4/Sp/N0ZUel1ohByGTF9y2BUO2x1jbrfcQ2wENqEi27F9Z54pn2aZ/kM
         qo08VYgEq3wLbL4uq6/SfQ6CbRYsjNzEn4ynyumojgw0QixM6a39HKPPw6aKZOO7TizJ
         X1IXqjJcd2PgkQ5vJLSg27ix3DMKqullG73EP+/lCA3MwCZKmMt4RkKovyvWgu5OmmLI
         rGpg==
X-Forwarded-Encrypted: i=1; AL+hErF0tSezD0jtZ0vpdt5ZTXoCNhTM6RdXi7iP2/WiuCKr7BDYJ+1mcwkf8YevXJA1vKrb/tYxlvvD8U834CE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HxbvZ+rcDeAjFHHugzVnJa78gBJlyV9tE1G2S5p8fmnP5KWl+
	AgNgbW7G6uf2G/4cC+JDqhauf9BLaH6srephK8DVswLgqqjSH+TDKeTJlfHxynPaV7/X9AtKuAJ
	GwemrkLKr+Tu85bYsSYGTvSHG9e9oaAd2X5fgTa/0qcXRlXzAKLVydvftIjIRgkPQ+lrxYt1Dom
	x5HznEdpt+NeeYggPF1eqz5C1Dd2+9N5lfUGDLoGheQQ==
X-Gm-Gg: AZFdTZc/Ez5rY80aFV8LBF+ZFBRzyNkV6+7cfPrEqFhK/IR4CzbUGcfNgFtxr4aZYs/
	GFvKtxWHnSAzYDB7VQDZtqorqMFlA3YDjkRS0RqABrBP0tz+MLzKOMEcwYOqmSF2erMISOnFI23
	7P9oWPqG9N2bnONfLFQCQewZ8dg7gwfyxGK7MAr82fk5Z8Q1FcItFoZBUZRg==
X-Received: by 2002:a05:6a00:600a:b0:8b6:594d:7031 with SMTP id d2e1a72fcca58-8c87d51edf1mr32835677b3a.59.1796035749415;
        Mon, 30 Nov 2026 02:49:09 -0800 (PST)
X-Received: by 2002:a05:6a00:600a:b0:8b6:594d:7031 with SMTP id
 d2e1a72fcca58-8c87d51edf1mr32835649b3a.59.1796035748902; Mon, 30 Nov 2026
 02:49:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109153510.7161-1-hjf3108@gmail.com> <20261109153832.7377-4-hjf3108@gmail.com>
In-Reply-To: <20261109153832.7377-4-hjf3108@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:48:57 +0100
X-Gm-Features: Aa3M54oHqZe_5rY-27BxvQKtal6eqqKrAxkLIM1jI6SllkCd4mvCZf6619UufDE
Message-ID: <CAPx+jO__nDQsK8wQecJ1A0q9aBUifptVQb4r0pRdT-vL9KG-Jg@mail.gmail.com>
Subject: Re: [PATCH 4/5] memstick: ms_block: keep the power off during a full msb_reset()
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Maxim Levitsky <maximlevitsky@gmail.com>,
        Alex Dubov <oakad@yahoo.com>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Hemanth Selam <hemanth.selam@gmail.com>,
        Yifei Gao <gyf161023@gmail.com>, Maoyi Xie <maoyixie.tju@gmail.com>,
        Andrew Morton <akpm@linux-foundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d54a6 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=dfHkaX_EcPEH1Bns:21 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=pGLkceISAAAA:8
 a=5orRrqHCM5FEE6yDRBQA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: KNA7DU6PHDrb0zSJHUZOBcV0x5Q2XBlq
X-Proofpoint-GUID: KNA7DU6PHDrb0zSJHUZOBcV0x5Q2XBlq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX7vCCcbu0LMO7
 FO2mV0oMJo9j8R7J8bOlI+vBg1LHFQ+r8mM7mHRFYU0TIPL6ZzFhESQViw5kbWquYZeruQZHfWc
 jyZOq7OSfvvkCFIrjZNsGVYPVpEUyorDgOZllsVRyNx1E8MRg/8Gpv2jWPAfO4j9+aEs3LAy0Kv
 e4++kFqgy0xluL9JbgrETo77ZrPhSao9Al0d2S2uibZuftCr6hiP1Ex4bISKPm++Qd1w8MjDEn4
 0TRRoWL2clVOy/U5WdR5Ezp5Cxi9mpORDAKOmuikcwXwXeS5yxqF2xDGjAbSnwEpWDrGeFE/Acj
 xM/9/UHMfy2iy02+Kf89W65LjqiCUfEQ+kN1W+14JHqkB+0CQN8bRUvL8qLNe4DKGVinMx25/DL
 6tnpL0z8iX87UBoMb5LBhoPJ7NICT/niDMZ7Z+wLlwCZLQ+8OxUBJ7BkDU8Uau0MlvaVB3EF76C
 IwceLGz/K1A4zEzVZGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX+qvE7TBpmsGh
 7UqBSM9amoKhfGo7CaYqQvT8x1oldNe2AW/ieyg3m4ar92NaVOr1C20mKpiwtNZH2+3xwy69uhY
 /C5uSfBZ+LxG25+n08jlZCNzAxKBVHI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

On Mon, Nov 9, 2026 at 4:39=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wrot=
e:
>
> Keep the power off for long enough so that the card properly
> power cycles.
>
> Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  drivers/memstick/core/ms_block.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/memstick/core/ms_block.c b/drivers/memstick/core/ms_=
block.c
> index e373eaf92530f..66672235a4584 100644
> --- a/drivers/memstick/core/ms_block.c
> +++ b/drivers/memstick/core/ms_block.c
> @@ -740,6 +740,9 @@ static int msb_reset(struct msb_data *msb, bool full)
>
>                 msb_invalidate_reg_window(msb);
>
> +               /* Allow enough time for the card to fully power off */
> +               msleep(20);
> +

Why 20ms?

>                 error =3D host->set_param(host,
>                                         MEMSTICK_POWER, MEMSTICK_POWER_ON=
);
>                 if (error)
> --
> 2.56.0
>

Kind regards
Uffe
