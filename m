Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797916322;
	b=AR9pjSC5sx659hCG5+tM1SCuyKCJO1ZsWtSeQzkEHy5vDZ336ddzz2JxT6NTYvAJhqU5
	 ht6kvZuc1k7wFCO/OzrQ9m4/J+R5yTWYDtxk27T++x8dNJrb6WIGqjV4ftfotsTXBNRPZ
	 Jfho3av7SHMdlwGkzOkle+uChjVUmMJTMu+eO2elcps9cEQzEkkJLh4diX6sjhq+gOvgB
	 6e8Zv1E7WovE2FA1ry+p++H28EFsjabHl7/k87WXPHELjK9GJuZrxo+uol3Hz5lmUMer0
	 gokVHbeyml9Sl8VEtsW2DwtSIxoCCoTlTHyfUGWLs+ua9jM297NfegUBvzdBoBcriuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
	b=yXYwU47GtkbA4iICeX9Pxo6x7NXmPGBtcw/1NBY6uKDSkvHVHXLu40mM2FmX/5RKLpqt
	 LJNs34JcUWBkpLb8yl+ErhFIsSlX7fECBTQ4JopcGDxuUNvq1D+jTNPpQx2Hm7KKzvDUv
	 dRav01kt+Zovg4e/EqubOOsGgEMnaZXYZ827lHmnREmp7hN1i1gPDN2+RvGq9Qv4T8vAs
	 x4zs4s6la5GNUzZgQSkrBbY4KLYF0FaTGAwsXIC5Av06mR8hJovwZEkllTnum2bELTP7d
	 PNZDUSvLIc9Ebx03nsLHVong3x6VpQUDoNJlWzkSr6RX1cMQ4qWngBELG6z9ZdizqWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BywkZl4x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64FB606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C64FB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BywkZl4x
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3c052d47e9aso4011671fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:12:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797916320; cv=none;
        d=google.com; s=arc-20260327;
        b=J/bdkvo3kZ3Z6U5JybrdWwN/MkStXu7NYstVzwOTDeIqQA4G0b5nr1zSjThVDA+vNi
         YIOE23c4aAksnjXqMKMT1NM/OL+OMfCvb/Qijk3924OblFlxmoW2UsIr2kch1zr0bclp
         0Oc29/cTXvd2VJFMw3CP26lcxyWVbDSEe5+TSeW/KjPN0IFvLY7EuXfRsB3okIy1i13Q
         ZwQLinUYRfrQ+/NccqxP4mfum+HRq730sWccg9uW6pCNGMnpImFp0aPTB8IVAkdZ4F7j
         LtT01/+CQ7rfS0dh3WcyA41B8mF1FFY+/8iWmqrjkhdXhId7QOqOclXJyuL+7JnQkJCD
         vEhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
        fh=k7ewu3ZsdeEk7T4JYhSEHAMXNQ03wuw7y/HzA96HCks=;
        b=cgtmAvJp9IkacDAzkKNV1p/1M4SSfcG9BUuD0AGd4Im/G6UOr3F22pZlGNWUDjELsJ
         KZFPJufWDrAWr9847iV5gkWGygZnTL6kHcJAc9EfkMYu8hLjx/T9/8tgxEa90C7u6yfl
         EmoI6uK2Il69GB6iJ6QCq1X8XITnWHb8LEDjopm2H9G7KYPKkDwhRXho4NHi5X9p2TnQ
         TJuJBQoalRwU5OATicbQf5TRny2k05BDRsLI5pVYfXkE4SoXQ0hhcodCDjZkFaTNxBIl
         3AhlAV6P8ZDIue83USKoWZpvDpmTrtXifXMOkMb7gL+O4UCE58gQ7hbI+UgmD5dAh89+
         nPHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797916320; x=1798521120; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
        b=BywkZl4x8+GVUKDqVXwpkEbfJnSxqijA9RGC/RjxzD0qaA3+gevjU17UyDmfb6NTGh
         kb4AqzFMCmXMO+mYqMt37adARXzza2l4PS2cTDXlqpE3nipWv76GtzdJTi+MApcZx9AR
         ArX3ZoKbC5m/CqeFglXuP9n8PYnsn69DJX88qHtftgNIbvv0FuZ8RHC+6r4m7tTnjvaD
         bYdpSk9TY/x9UBn9TzL5vYWPYimNUMsS3/O1zjWkF2I22sj3IGy8T9nW7x5YesRMmCy2
         S5WxPmQNlc+SaEco5277zBX+T3cHMUKLTDZ5hkyS8vxTw4eYFbGdOtatCKfNKxHE3eZ0
         YC3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916320; x=1798521120;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qAEtBeX8P+NuWYTbXnjrOnLHVGj2AFJcavI1H1IPtkQ=;
        b=wE5+VNBIvemkFRl8uCBOKcDqG1dboohM2eq8YV4tL2i1Hbud+1m38zdw46Q/eidrse
         /jGk33YhskSyu946lTEQn3SnJtZph2jGsi8P/ThKnzJy/oy1qMH5/pUVaowubusAuzsI
         e5P/40uhwBlqc1iWpIC9X4EhdUj70Cz0VAfkMsXebFTy8Kw6HqQHB7QjjsE6B2y+6r1E
         tUx+6VcjDtvCU60bxRM1pXTb/kMUYqm8LA4KeTZOuUwm+k/n4HHxV3JoqADWa0J4gV5V
         6le0a3CkuI4ovW54zR/7+P37qUx+U6pUYPkKF7uCP7lhttnZeLuw42muo2w7KTkfh+6i
         gawA==
X-Forwarded-Encrypted: i=1; AL+hErE9lgLywllmcGQSPpFW2OyBRv3I61s+Ogib4n44sJHd4Iw7neFz0mk3vFO0gh+Ats6jaSq7/vfbOLQx+xI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIKlk3EL+0gThPR7Ub+/bgElb8Kz6npkPwabXuL9lqc3L40hit
	4dmDmKhlqV9nhQxcJW/0csVhe1MaLJXeI6YNLEEG2q1KjfuI9GWEmoFWINx3vgZZfln5YQIihkj
	KlblzsNAzRSx/zOh7YLeuDT8472nKW0Q=
X-Gm-Gg: AZFdTZcAVY67EsNSlPRBfuU75X1CqW+F8UBGb5v8RWBz9thxlW1TP/wnEaDqkgZ7ziX
	i/NT8VdDdqV6nRrpwgpFYkwe+tpSa76N0YafpqAJ2jfqntFdFvkCfmtOT//1Y+o2mQHn/GraXp6
	uPHHdDoQ8F+q4hblyvxukouR1jG+P0K0L2tjjmcVXdg19KmvIOIy33GFuaf3B7COEqKebrF1ARa
	zZiWkiji195bmbksFuPSOzjuslc+ceTRs0VVM3w8X7qn685chdKUQ1l8ZLa59AggEVr3IVs4ELk
	UW9449HslHjgUImuAmTYZfK/eSz6aBcHskOhfpC6N9EKZNnOOch579P5Ksv20Oo/jVP0/Y/RA5A
	nxIl2sF44SS4xNXUnuRRlMoi0psOtknDNz1EXuONqogKa15NwSdPYQaw6VPx7bqP5/eW97GYtSm
	x4WwhYOc2iDXsq4BLK
X-Received: by 2002:a05:6512:252c:b0:5c4:fead:5f31 with SMTP id
 2adb3069b0e04-5c5a3cff5a6mr179791e87.28.1797916319606; Mon, 21 Dec 2026
 21:11:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com> <20261221105315-GKA342804@kernel.org>
 <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com> <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
In-Reply-To: <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
From: shun peng <pengshun2007@gmail.com>
Date: Tue, 22 Dec 2026 13:11:20 +0800
X-Gm-Features: Aa3M54r7z4gWA3am8F3TQHOiE9JOBihvwYgmkH3RfRKalNTEYYboG7sO3SA5gMM
Message-ID: <CAAYdFTeMwBXj0Fz23qZNv8kDfGKMGR-tZLa03og=_2WzsVe-KQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP CAN controllers
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Yixun Lan <dlan@kernel.org>, Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>
Content-Type: text/plain; charset="UTF-8"

Hi Marc, hi Changjie,

> Please discuss with Liu Changjie why they chose the fsl,clk-source
> setting.

Changjie, your K1 DTS patch sets fsl,clk-source to 0, while the driver
defaults to 1. Was there a particular reason for choosing 0?

I saw that you tested K1 against a USBCANFD-200U on a real bus. Was
that with fsl,clk-source = 0, and did you also try 1?

> Note: with loopback only testing you'll not find most of the clocking
> problems, as you don't have an external reference to check if your clock
> is correct.

Good point. I also measured the FlexCAN TIMER against ktime on K3
and got essentially the same rates with either CLKSRC setting.
I only have remote access to the K3 board, so I haven't been able
to verify the actual bitrate on an external bus yet.

One more question about K1. I noticed that the K1 manual lists
two CAN interrupts for the AP:

    sys_int_ap[16]    CAN_0_INT
    sys_int_ap[17]    CAN_1_INT

But the address map shows only one AP CAN controller, and your DTS
patch uses only IRQ 16. The RCPU interrupt table has can0_int0 and
can0_int1, so I wonder if IRQ 17 is actually wired to CAN0_INT1.

On K3, each controller has two interrupts. In my tests on CAN0,
normal traffic goes to INT0, while TX warning, bus errors and
bus-off go to INT1. With only INT0 in the DT, the controller went
bus-off while Linux still reported ERROR-ACTIVE.

Do you know what IRQ 17 is used for, or have you had a chance to
test error handling on K1?

Thanks,
Peng Shun
