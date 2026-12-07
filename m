Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796624790;
	b=HNIF2VeQHI5v0JoC7hYxzigAJ8ngnV5MqWj74CaOmDRlpIBLstJ1qY68DGliWuUzynr5
	 RFel/zM6mgGn6uuP5XqNxa8GY2GgbsIE+Pz8nmcWHFKCxNQQNzhMw+AIpqv3cu1DMqr9b
	 SnFwluC1INhyHtqXImONfYgANnqYm0RGF2sGmApM02IxMLayAhUDLfEl+eNuFKApMQKQ8
	 gkNjQwQCAByLsLzpP1LBY+7h7WB4HviM9qcNKnhhjbiSzPqI8PPMBhWUfMEoKWAArTWZK
	 2fBE3FZY74M0BJaLDBv6QQQwm5KI47yzpwieBrGUW3RvkpN8PEmkd1ze/n1E6C45qgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JjHs5hq6rZO/6nx894LgAupzJs5gxAylakPuqF7RMbk=;
	b=sGWXwTQMcRGzQnw+4jG0FTDE+IKo3CauJCLI5Y8/OIb2A7jEYwSZQ6MU4BTiZmc8Ulc/
	 vN57ha9zmPsgmrVVFG0NoF4DxZBPrFqH+uueG1kcMOvTlRku5hlyWILrJows3AabOn6Uc
	 dW576ol0X5OQtGcXLWAPIRbUdlCvxI8dYuYPFf7+oT9/DPSukxLnquf4zdfxkGgEsHV8G
	 zcuvrDmhT8mwBwVSREub5TCnEizui5LcqIzjqr88yqGhg8HfEhr6085BKL7QyoYBGq6EC
	 J8VuAGA7ZKenvgHEbLdTQVOi8SmRK/Xh2pK+q7jipbshUIoTfDzNHXE32bAdCY/Ha8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="oEBw/E02";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EipLMWHk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE490606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE490606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oEBw/E02;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EipLMWHk
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746IUa2916515
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 06:26:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=JjHs5hq6rZO/6nx894LgAupzJs5gxAylakPuqF7RMbk=; b=oE
	Bw/E02ydq3FMxwe1rOAz+6TLj8GyC+/sUFMp7NRGBqe88XRC2/xqD0lZ4fLc74/L
	qQfCg2eTuaSJ4n+gxqxtNvmcMMGjJh0J0l2+hPf2r4qYEzwHA7EYHf5Vh7kL6DEi
	L2bBuVHQy4Y3cC7HnrRLUOvOwLhYAbQCxkI/TWJmXmMlA03UDKsa24K50NSb0Xuk
	cYwAqWxLVtxeCrn76nBpV5Y/ac32joa9LxWJeBCo6FORHBBZsYtiv4NnTlADOfmI
	aWqUWEL7bjhzO8jTCLI8a6BdarwWwIDleTR4u7lIRWAiTDl+RvQbeeA2k/u6hGcP
	JJh3hlVdHD20PcWzaCDg==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4x3ff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:26:29 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-677c4ca22c5so4809094d50.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 22:26:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796624788; cv=none;
        d=google.com; s=arc-20260327;
        b=L/2sPwMgKIK5hXYVsldc2HnUzUakLnywWBlXgK4OyKnC+1Zt575NA0F9BJy4mOFM1E
         rc+evrtF4hPqM+txpXWcoC97dAm0q0QvyqiJTbLkLI1EJNYkp51cVcAvD3gxjS4v/viz
         /vfa30lOJY027DHXudIqGIuwpRnmIeVGVKi74Go7oTHAqNrCP0m9GIoTSakZlpZe+UXV
         SPdkyhCju5fx7r5iq6c6V397Da1Uv9uNtQZqJMHst+i6PPWaxrHGtoOPZgCisNj+ymmx
         LcnQgZibLlusbVnix0P+WNQ8uHuJJlEhnurKQ5U7eC6ocPIjXySa+ehYEA986E4mgL70
         YroA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=JjHs5hq6rZO/6nx894LgAupzJs5gxAylakPuqF7RMbk=;
        fh=yi1nzWWFw1S/RStPce0kQ2+7Kc6yLRHQ6YU8z1WdOw0=;
        b=fKCDZ3Cb5iEzet4nfhrkevaJZOSjf6yitwsI7TiQC67+8mQaNeLn4V8SvzWo0/nw4b
         7xa544zDlPIVbHKM++y1Qh0WVATlJZ71boG5jKgklyZGppAu0pPsMpwPFVpBaiuomLl1
         EDow6xMGPETBOrL1ocXUNwJAv+yoS+Rh8E1NTP1Mxc3JK0A/qZwF7+3gspKcMs48Buuz
         l+PLsSrQrhgJewMH8/W8yV3oslgCCNyDc5NbkTYd16klqYpVYteWX4GL8HeJfq2iSKeR
         hOkxfEV49OPh84orlvKgkL8/Q1j2P2rZgfFc6FPEUkQ1ZG3pvfLUKes8VyEMErN+fXPu
         afyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796624788; x=1797229588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JjHs5hq6rZO/6nx894LgAupzJs5gxAylakPuqF7RMbk=;
        b=EipLMWHkeL2RlFbQuzN82igGgP++hHy9Nd3gIEEngqgckz9ausXseQR2F5WanaZnLo
         C8ZTpgpq8Y/s+JWuOaJP3ffKR9fiNze3YWFQ18aKLm8Gkjk0JAKKWVAiBdUtr7LKFGC5
         eOrXEes8gxgT1ggHH0/Gs+5k/+/PNngF7yNdceh0Q4JKuYKZDDoCuYJiIKtZTUDErxzv
         OkNzARc0uRN50WTR1UoX9iPsenIDl/Rt/DHBEX9lRxbqqKsTuzEAsgpP3j7NZxwtpgr9
         M2fleJRqqdfyD94o6xmdcw5UOgbgOWGLUlwrNzML58W+sR+fNO73WypFRCmezcvqlnYL
         QndQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796624788; x=1797229588;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JjHs5hq6rZO/6nx894LgAupzJs5gxAylakPuqF7RMbk=;
        b=W6lgsEPjbnZYoQvzqwdcI30LQCdvbP00v4xtU+xlcTwP6ofWW60kNbea1G1Ea+Vfoq
         0SnGmZM6Kz62BNIRK0HhKI3H5LH544CZQJVi6tOMqhvCmnNf97pPBkvX7iPQwnkcK0TB
         DDSnkA9pXQXasCDPl5O1gnWWMn9jwEneu5mJEaIrpqWeORjOrPL/eq9dazJu6khgSEQ6
         57BE9lfgPQ/GYgHEFGvfQ0mRcOjYGAbB1O4r/bdK6J74Y3nwo/q1gghVHAfGrYOLti0l
         mm1tjtHkzHPPPfA2ajLkJtMfNUAwuS1PiWoMOcFsYctTORM5JR4Qp7C44bxyiE4Nzj0D
         8SmA==
X-Forwarded-Encrypted: i=1; AL+hErHKllbXd7yHo6pKUMmHUKIQVhq5uPsE2PPO9WJ6hnh/1r+K/NHxs4iCDANRekOvFW/6Z23PO1fhG998abk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjNFsKf6GyCVQ8F75pQwYW/T4vVQj0ROSfLdnF2GxFy+caV+6r
	21XaJLpqJNBbxkuZhIMx1YJoK8M+jhBGwW6gGXCH03BamcXaaD4da3x5ANqC3DgfHpY3b+fl07l
	l2AAuJXhf7nmHnP4AHxRIjMH3aiCaI7J8WJUsGq3Sqd3vv+jzDgfacEpj3srgFb/euzc3jxrN/y
	9MMJkeDZpRSUkoc3xQG3rURsJk+9TWHz+HmAWDC4CXxA==
X-Gm-Gg: AZFdTZf7zS1fq2zXdCblLCGY0FRXbyMqBOuzGZu6zQfyxh4iqBfYp+KFPDOumRpPmtJ
	tlLPdzKLJbgmc9rHNXGwhPOfPdm7uEHpJAx1rnsfJOeNs1tx4u3xfcVtl0hKoWvuLL/DnKjyRZ4
	Kmir5iRanFQOu3EBEDkLeCrbYyT6qeJO/tHcPRh54ESVBIt6jb+lo8/RSClI0=
X-Received: by 2002:a05:690e:4145:b0:67c:1ebe:3847 with SMTP id 956f58d0204a3-67f6a39971emr4575940d50.2.1796624788015;
        Sun, 06 Dec 2026 22:26:28 -0800 (PST)
X-Received: by 2002:a05:690e:4145:b0:67c:1ebe:3847 with SMTP id
 956f58d0204a3-67f6a39971emr4575924d50.2.1796624787616; Sun, 06 Dec 2026
 22:26:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260813153851.47947-1-pengpeng@iscas.ac.cn> <20260813154432.57786-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20260813154432.57786-1-pengpeng@iscas.ac.cn>
Reply-To: sunilvl@oss.qualcomm.com
From: Sunil V L <sunilvl@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:56:14 +0530
X-Gm-Features: Aa3M54og5xlCzIgEZVpmNriMY1OmXNb9iS4XkFMIT41Qy2LgSgVg-zipeLPlR6E
Message-ID: <CAB19ukF5fEZ=rNjNaPfYxr+YnWag1ZjcUqiVeMZy=uibROJ-0Q@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] ACPI: RIMT: validate mapping references and ID arithmetic
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: Sunil V L <sunilvl@ventanamicro.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        linux-acpi@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org, Gary Beihl <garybeihl@microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: qbGfcbhh85Eou4n1dux2Ja1wyu9cyZMg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNSBTYWx0ZWRfX1MhMbG90YRAR
 EmfpBvyQ5/uMLUcP39YWkPYLRkqANLRjDCMxVswrF/AMEWmr+sf8gUxrvMtda4s9taHJ+bbzW+v
 Ps39cOt9WJxvXFKxS88MWFHaMS+xAhw=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b165195 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=B6i81fCnFyIFOzgqoIMA:9
 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-GUID: qbGfcbhh85Eou4n1dux2Ja1wyu9cyZMg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNSBTYWx0ZWRfX9P0O56N6Tc1B
 vicgvb2YqgLhwjs73OcR3MdB4z8AKXL76vIlGtA++o7By9dw71G2QLWbG/sHqZ+9GbgI4+Tkbe/
 1tdlue4PTKMlNMOsGNPivIbR6siNDiQZ7YRNWVAwM3CV3m50X4s8dB+S+gKF2IZk9j+hfTYeLtE
 ts7TWoGQ7HGdz0KwhRqO9WX8RzIKN+a64sE30I227WCZs0RgSHfac/aDYukGjvzKnRKsXw6/nfM
 Bi0CMHmXj5E+q72OVKeJYWV/YYlayUzPmjVx2Xv3fvsxH67phVkT2zdryJ1ZS0oPO6ehr+cv8pA
 8YxWR2PQprL3DAgqmmp7wa2NhmakZNzyAZHzC3An6aBj/OdI4/yP1HuoFjoWs+v++P62qUONLkw
 vbANG8I9NHy7NR1hyQzPWVhgspreOGTeNSn6BSHmxE0Ey/FF3jThW/O9TWCo82PtyCgRWNrL2pU
 E+u6PxxitP+rr0nJiRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070015

On Thu, Aug 13, 2026 at 9:22=E2=80=AFPM Pengpeng Hou <pengpeng@iscas.ac.cn>=
 wrote:
>
> RIMT ID mappings contain a destination node offset, a source-ID count and
> a translated destination range.  The parser accepts offsets into the
> middle of nodes, can follow cyclic mappings forever, and uses unchecked
> u32 range arithmetic.
>
> Resolve references only at validated node boundaries and limit a walk to
> the table's node count.  Treat num_ids as the number of IDs, use
> subtraction for source-range membership, and reject destination-ID
> addition overflow.  Preserve the existing fallback of returning the input
> ID unchanged.
>
> Fixes: 8f7729552582 ("ACPI: RISC-V: Add support for RIMT")
> Assisted-by: Codex:gpt-5
> Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
> ---
>  drivers/acpi/riscv/rimt.c | 81 ++++++++++++++++++++++++++++++---------
>  1 file changed, 63 insertions(+), 18 deletions(-)
>
LGTM, Thanks!

Reviewed-by: Sunil V L <sunilvl@oss.qualcomm.com>
