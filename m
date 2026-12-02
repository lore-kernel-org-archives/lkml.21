Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796224220;
	b=o4u7d1sqwf2urPvJZ8jxhmpDNKJ50gwOOgzOqETxlIAUB1zHGyexYyII5nw7n0VBYUrl
	 3OGqUDMEX3hz7xQzF+8hE+RApcHnKhpi2BgRVtqoJznRzcotDPkrMG1ZEsIpocxD38N8L
	 ibswcjzq941xNds+teb226LFMe93IrDK2dmFy7xJuYN8EB8brR73aAI1Ff2esgwlzDL96
	 ntXm3VA4R2Y/0TCc9f3pthNc+VCNjXriTXb1U1eXWDiJ8mcoF+4OhH3Dpya7llcC28bPB
	 5+YeJFkwV/FTqlOChGEL0c5o+RexVntIxfPh/8VNkzrNSjDFHtKKoKrIdXo59YWMIzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aKqqjgODRrDU4cCNOB15T6a4MCphiWzHer9gL1lHiOs=;
	b=EmVHyI054bvpujIIYOFsd4M4sIbFY8C+1cfULvJRPGixXtwGAttcdDSub/MLChoqc14y
	 8gMJhCblscvuSNL+te9MXZYoXX70hn0S0aDf2Tfc7FdE6gD5kElMNCswo5yvfHrOZ/MGx
	 TyKTM5DRIGDUHo9CTn4eHozWWOr+ZOIrn2pdx502aWFKuj2lCc4jFDEdZ1TGAmAQKC2t4
	 l1QCTNh7syML5C+hKVFT102WXiY/x092Z5/cYal+T0qZ6Le8nBqjqCIQfIsaXEULlAK3j
	 5cUri07tfI1UTdXz1O7fhvIDqUifFah+kIMtR7/KpRkXNldp0JKHSCaBrvcYtLkKqWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQgNmepA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6004F606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6004F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQgNmepA
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-84a248254f4so7615572a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:10:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796224219; cv=none;
        d=google.com; s=arc-20260327;
        b=hJJsdpufk21fTDH/NT6S5V6nknb3kcS505yh8b+LlALS8XJFthpMuVUAH9JgztoS9B
         +mAa4ZyXiV1rs5IfsU02lewQNsNQ2wWBN9Cl5mgEinWl6oa63TvQS9bEyDnArKwv3Urm
         V4A7NuV7SQF0UwOabMluH6+ISu/3TYdlNEAXLheMg8wiK6bc/JTr+7q5fWpTsbRI8oUi
         361JnCDVHyyUOBI0BI/7z1W/ckXNZBRf9EM9IFS8MYl/8HRrpz54GpxuitqBmIO3vegO
         CpXaN8UoB7abgAXJn9ReR15q5RRD/NIrjw+dOL/+nTIQd9vcijiDu0RnGrVS45V5ur3N
         8HIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aKqqjgODRrDU4cCNOB15T6a4MCphiWzHer9gL1lHiOs=;
        fh=CyDG/oU32K0XCsQZillc1Cs826T86Q5KHiPRKNFRDAw=;
        b=bFb25PtTSrtUN/oQ16+QtJc7k8usWEn+GJ8zOFVO7tTVDiI9eBVzj4i901Sou7+Fxz
         fdlhknEpIi8h4f1GCQ8KGITq7+nZlTNl/RF8JUG8M/uevRrrLhay6lKKH8Lqk6BmQAJM
         yiPpmkArvPig7ZqiqUPXdB9U66rFd+jllxVU8frCqlpPnlC4HujIUsD4IjDUDpS8FwQZ
         fDIcK/p72Gs5rH+8QA0IFg6UOSpCPnmfJ/LrAS2Tk98r/jKHWJsgpbqUQPDQEk02JPW2
         MXWNJQZ1zC4MdXBEKQkTRpTlhPHakIHzOMEgva9jn5TcPO6SH3MAPRC8L8+gw7e/D4jP
         OW7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224219; x=1796829019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aKqqjgODRrDU4cCNOB15T6a4MCphiWzHer9gL1lHiOs=;
        b=SQgNmepA5NslO9zmmn3BIPvgRbeJnJayfk6UCmsVt2pOjxUibf9JatyUbRB7hnCJl/
         cD2p195yYc76DB8ltu/+FdUwY8v7s7bXxM/8YDo8rqufFkBJYH6H0kP5pW0vma6lWl1D
         C746jL4yrURHz7WHmIwX/wO21t5xcLeSgWaqMQOGlUY/7nMvJvzGTgzRHg0MAgCnn3Dr
         d+wrP6caKeENFQvmuPCs5ApeVCemGHmoJGbVSPq99MVlwVxvRd+jWu/yzdmAUhugQKhk
         Si7IVI9nQ01bQ/M2jgUjccKW6qLMBkDxyKciK9d2Y/FL+ZZy5s5twoJTfH/u6IER8m2r
         Q1ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224219; x=1796829019;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKqqjgODRrDU4cCNOB15T6a4MCphiWzHer9gL1lHiOs=;
        b=GOD2Kthi+JF4HKfney7E1HRaWuxDqOkddGC4dkiy1ICH0k0pGUTNgfvwj7y59LEFLp
         HTLAyp2RMz21zW4n2T4obiOQQoip73NIebRYalQmOIS47cCYwYT/UaZlmnCqDJwz8grF
         6CSGeSnaQ6hB7iogZUE4hjS7iw6KSrEg22Y8OilipgCl7w6tVUU6IMa3bWaGqZLBXX78
         ABdQavXGI7m5OAgtCqNhan3SznSALpzyg9o0MUh91VzI+VAwKFNzlR733MDTNxUopv1U
         sMuwv7HBJtsnePyCIghIhVeX59Go0DW3zJOJZZo+HVwrJ7jQbjb2MXHPQ/J1OuUPgnC3
         fcFQ==
X-Forwarded-Encrypted: i=1; AL+hErGyGK7lt/gV3pkOrfe2K9m4hbf46a7/YMd3O1cQ9CMxN2ZhNYgRY73qk827kTBtAZ9+yQqlPr9jsH7f20c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4vFULBJryf4CD7ynBsHqxagD5qNSP4P1LfxpXI5HFoAnuIZ2s
	2RnWhZpsZRJ5X4eyvUk0wjum25xE6ysvfrptGzTt6c/dV7Feld7tYCqzQRLQ9S/2iFkQ4iqFqsB
	Dix1NiHC96s1qzpNWqVPo2Vlf+WFNfDlt+/EpYPE=
X-Gm-Gg: AZFdTZcxT/ntw9GgzHbLx89g6FHeV1sVXLU6CwzaepullaYr1t3teeGRO0oG2lhSGZL
	3EMquXmsE5VolicTEWCZ1UiSKZDdSjJSmoupCOFFbwwXIE0c6xN88YXNfXaU6N0r3TtKcwTdhZc
	gpnA2Dq98R4dDTz/lz8+0uziiOs0BoAeFSlw9fW3OquKbgVRYx7exvNl0q4klGbp2nqvb3vJWzW
	c8I525YI1rGLItfgE0aGf6kg6n6KRo8yYXoJkusjZZMcIiYB5Df/pS/CmlL70Jcd0SKmQUKvxJf
	cNJqRFRa3MZNUfzPlyYM/pkzeLwuZ0kgdD5kHtO/LdCjjlyMl3gD9UXQEZV1qSdhEVx4Cfm4Bi4
	4QfrFsX6OqeChtWB3+0DehJEVe5lmS8EWSdEyknc=
X-Received: by 2002:a05:6830:2705:b0:844:ec25:c7f2 with SMTP id
 46e09a7af769-863159323dfmr44442872a34.13.1796224219212; Wed, 02 Dec 2026
 07:10:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202145543.121935-1-himanshu.bakshi478@gmail.com> <axAzp_ANsU0bbCqv@stanley.mountain>
In-Reply-To: <axAzp_ANsU0bbCqv@stanley.mountain>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Wed, 2 Dec 2026 20:40:06 +0530
X-Gm-Features: Aa3M54rw-ZRGKJrOSwAEktZDuoC_zYGSAvGQ_rSTCAcQ0ISGFRQzrx_Y-oOhq_8
Message-ID: <CAGLmz9L4JCvb5chc2kyO2ZWRHQARYRZc7AnyL_mUzHMiw83zyg@mail.gmail.com>
Subject: Re: [PATCH v1] staging: sm750fb: add hardware-accelerated color
 imageblit support
To: Dan Carpenter <error27@gmail.com>
Cc: sudip.mukherjee@gmail.com, teddy.wang@siliconmotion.com, 
	gregkh@linuxfoundation.org, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dan,

You are really mistaken. I developed this entire code all on my own.
For reference, I took inspiration from aty video driver and I studied
Sm750 SiliconMotion documentation.
If there is any way that will clarify that I did not take any help
from an LLM, please let me know.

Thanks and Regards,
Himanshu Bakshi

On Wed, Dec 2, 2026 at 8:35=E2=80=AFPM Dan Carpenter <error27@gmail.com> wr=
ote:
>
> On Wed, Dec 02, 2026 at 08:25:43PM +0530, himanshu bakshi wrote:
> > From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> >
> > Add a hardware-accelerated function for color imageblit and dispatch
> > imageblit operations to the monochrome or color implementation based
> > on the source image depth.
> >
> > Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> > ---
>
> This feels like an AI fix where the prompt is find a TODO and implement
> the code...  We're not accepting AI code in staging.
>
> regards,
> dan carpenter
>
