Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798049373;
	b=IvmkniB0CgHzPm7HsLdSyKuXNwWRg4JnNoCzLESP+T0wIRL2mxukjg8YOvDfZjAY+9FF
	 9hvpJdqxg6tR1mWU+1el62MDrRT+ldzd58ulkFMBLiZZZAtLGJDs8UWryU2VrJ+dVyO12
	 H+WPste4v17VeR/vKmRUwxvz5IaiFV6q2r+QY36D1o5q/g9hFU+G74yJL6PXPtG7AyydL
	 XgO5asAr15naPFHMn9O7E5a0Of6yElyUdhf2zoW8cLMHfwXQKjnBFottIQpJKJuFip5U+
	 gTalaHoIRQz5Hp27z3tTg00c0sQZVIPTpV9adTZogBYRUwD6QtVqdi/RJIeoI8VfRNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OEaQCQn+b9vQbdCi20qjY2vakDlH0TABimStwbhYcXQ=;
	b=TsjhLjHVtJPLV8I8MKX1/nK09HtLce8dqXp0rl5hUMCk7xwMWkM3nBk+jB21mUu355jS
	 iqNeQYBUZjR3AwGzJlFQ7Hb5ozenS1Bdjk8KJJxkzmd9WAAxA2mlKo3bJZ2o0YvPXwQ0P
	 Z4frnzfI6AapTgfjYjkI87EwSfjV7arBWx6UNFexnVg7/Uehq/pLbaREiWgn/gLxPYh9N
	 OFwx9r3htE9n2nZlvWkRDP2IAWbSY09dXlRj7ZXE+WP9eFy/izKr6cGlEIYs+kwnoNg5q
	 xdTMur+bQtAfmnCvbpTJykv3+vj78xwLtzHovwjNBV0MHqHXAGy698mieMnZ17RfBOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKx0x1Ve;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00850606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00850606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKx0x1Ve
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b921092397so1428807b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:09:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798049372; cv=none;
        d=google.com; s=arc-20260327;
        b=WreuNaMMf2Bk2o7Axnb8cNRM9W5qCcyuHSv3RQi06MWzo0suGJXdAdc8mWUmKKq/j7
         YrhSTyPtLc+5dpPd4RUWldwidQ+a9jU5YGGFkCyNYAEL7MkFD0Bz49Bobinj/LtzWE9X
         SLM3RTzHEseTAHPwnhnEfmAhMam07iNzEezQorFBJjAw0VtUflDZkr9Rrjd7omlAwGVA
         AwLzoSCsNKHsWKZ6zlOHMwebO0PSDDXCp0pm5+l7VlQfTw8cTzguVBd1NY/C7oMgJLgu
         z7Hc5BYEJ75LdaLaHY/YD7xGBHZmGXfrtedgTUXMbs11SdfNIyFK0MJPRizOOUB1OCxC
         7/aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OEaQCQn+b9vQbdCi20qjY2vakDlH0TABimStwbhYcXQ=;
        fh=dB70s8XvvkJ93fBWlFFCRz2mrDZ31DzDRyuyqJK4nhU=;
        b=HmC1wkUkLMPqKxyD9iFto1gfUs9qZpFkxJNTuPLDa117AbxbMGTRn2cBigFOOWsm30
         dccwU4thci04ZodU7ptPXInv43WIlWsUr9LDu3raOQUYPU+/ZvHuLnu9NOwLbg+Sl9JH
         zWJHim+uAOs/Hsilpzz9smCl4bIturzzQ2AOmRdpBAVuj+vj/yVDyjZEmDIeFc+7hqaL
         sTkk+9ldNubn8OIa/eiLZyA5M9nTAEGN/KLWjfzoNRasT79ZFhw81ecEHEIwsj+yu1y3
         hihdVdSw7i6J5G5DJbdlTYBIZRJXQSGXXYQVEkcAQYyKQS7BPEOxQtCcQt4coDmFIYSU
         lbaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798049372; x=1798654172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OEaQCQn+b9vQbdCi20qjY2vakDlH0TABimStwbhYcXQ=;
        b=aKx0x1Vet52ib3Fig1g5CXHMHf0uaCiwf/ljIe4TTIVivtFqAWJejx/sgc5pMT7YZO
         GYDPOpfdvDk/NfC5IDB3eU758JevLi9xd64biH1viV3dWhK9x1BTzrGiANPIlqwff0vX
         Ara4TW3gXs+cwysZOm5OuCtZrsdjeksldvpsCgSQpo8hYKoDYuZa5n4kLUfUDU1VrcHP
         9iK2+AgQZDEf5Lr66t46uksecVK0eLA7fhbMYqLHVWsguZGouNnLrKXQjrtP2w/Yg5nu
         4BrQ3UfOS3UYd0WbTI78au9WYYJUpP3Nc5BGAuPCB5XcO8tS2gQ/4utghjo+PSq9lLeb
         VX7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798049372; x=1798654172;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OEaQCQn+b9vQbdCi20qjY2vakDlH0TABimStwbhYcXQ=;
        b=XtachmrO3DtZ7lq2xSpQnCKEeIqV3/3MXjURJz12uGxTQ2j66c8ZXMTcn5h+3cLyUB
         kfp8MwmLyhZR7YMxMwQLoyfnVbfiU2LByY4/X2KuRMwKm0z1o02ZYuWkWhfrGav0fDfb
         g1ezh5C33RqmTBFfhPqc6yztejSeYatcnHvLGbVgZj+u5sia6bMvwBirWPp2qtpO8PBj
         1iSI56DdlVGdMrZX1LUoHhsIiMGutvIVZHyZdmtX+JpJ+HcNVaeQzKYSEzorlpRDcSMn
         FqSpMgv3F29B57s1/sR9FYjoMWKQlmUTTZSbuiv7SQK8uBtfwHVLm+pGygSAD2+BVw8G
         pgXQ==
X-Forwarded-Encrypted: i=1; AL+hErHNGgrskzW+zFdkqQ2ZCoPoTCzc64TZcRCf9TkOIrVMfKPDKp4cHTI43k8G29e+HweI17QkFQ37cxsnJ/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIhkhqk2caYXiFGTkBH6CAhu3v2+XAStrdabctVETcOmclmUtk
	htDFYTd2j13X+/fusm8rnU9GmoX4K4WmFD2wj4bHvO+fbr8D25Tk9ppm3ESdENau3o0Ej7JcOv2
	4w/h3jZTChxIWNUJl37kO8JNBh00y1zI=
X-Gm-Gg: AZFdTZdM6jWlTI/htM/Yd5u86HknbIQX3OktvC9bk9lpT2bxY/m7nhBuakhPiC/RtI5
	JElzeaxLlT4Wrx5pKsne2OdEz99FbAjCivTHa5n+wdpzF5aV37Gf+ApdjC5UFOeJzYp/ZD1NmK4
	kxSqgY1p7AVEO0+qpdBXqasyItWlC3K+tZn4e69RXlaShPuG/p+SUDrFiYdYs2xOXNx8S2WTrvc
	5I9KMWBIbZkxTP45g0JP9BpSRPOsAOTGUoXNtt4dtaW3XM6NRE/EVuqzJoDdh9GANIi+HN9UwMT
	aYeCXBbSpf4iFs4Soerp69Uw+liMQFfHQMb8YJUOQSKLE56+6UqM3h3HazV7zuM9HnBh2JUcqzz
	kJUcx46r0AvAUotj4qAC90g0PVf20Oz0OlwScvkpLmN4kfNLJoj937Lq0P76IO+4V9T7j9y7IZM
	GaNeTv5g==
X-Received: by 2002:a05:690c:4cab:b0:8b8:ff78:a8cb with SMTP id
 00721157ae682-8b919388764mr17347587b3.80.1798049371965; Wed, 23 Dec 2026
 10:09:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219081937.720847-1-l1za0.sec@gmail.com> <ayr5VmdfX23zpobN@kernel.org>
 <CAAwbnpfy7H6x0ZSpE6bGr3-fD6KWk+Z5BxiwYSLu4ZmHqzR73A@mail.gmail.com>
 <ayvxZYWqiM_gV4GK@kernel.org> <ayvxpTCxC6f7Onhx@kernel.org>
 <ayvyR6vufmwkMiyb@kernel.org> <CAAwbnpcb5ziEZ1p4ae2wKX_+qxBi=td-sB4xjO-gAWa_1t2SvA@mail.gmail.com>
 <aywKwRC94oKFdpMU@kernel.org>
In-Reply-To: <aywKwRC94oKFdpMU@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Wed, 23 Dec 2026 10:09:20 -0800
X-Gm-Features: Aa3M54p4nW1fuPy7lkCh-Q55KJD3aGqDnXlDCXaY85NxlYPqMyAok70IEEHuRPk
Message-ID: <CAAwbnpcaajhtFMADxt3DA6tFHbm0pz=P=01GWVSFYzrUsEC9fQ@mail.gmail.com>
Subject: Re: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, ae878000@gmail.com, mhun512@gmail.com, 
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks a lot. Going through it by hand really made it click for me.
I'll get our team to be more careful with LLMs.

Yihe

On Wed, Dec 23, 2026 at 9:54=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Wed, Dec 23, 2026 at 08:56:16AM -0800, Li Zao wrote:
> > Hi Jarkko,
> >
> > Got it, sorry about that.
> >
> > I checked your table against myself the code and it is right.
> > The last enable_irq() is from the next wait. It only gets the depth dow=
n
> > to 1, so the IRQ is still off. That wait times out, disable_irq() puts
> > it back to 2, and it just stays stuck like that.
> >
> > With the patch we undo the extra disable right away, so depth is back
> > to 1 before the next wait and enable_irq() really turns the IRQ on.
> > disable_irq() already waits for the handler to finish, so it's safe to
> > check intrs after it. I think the patch is correct.
> >
> > Sorry again and thanks a lot for looking into this, we learned a lot fr=
om it.
> >
> > Yihe
>
> Thank you for the contribution :-) I keep a brickwall what I
> can cope and what I don't. I'd like to also believe that in
> the end of the day, some deamnds also make you by yourself
> appreciate your own work.
>
> We're all learning how this LLM works  for the industry.
> And this is how it the "define" part is executed (i.e.
> necessary friction).
>
> Nothing personal.
>
> Br, Jarkko
