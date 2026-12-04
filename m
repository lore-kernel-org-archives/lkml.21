Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362993;
	b=vcCGvdPskGLs/PmhQhTiykUKgIx0AdbRqBB7dNUbK8nTZ8fmHohF2DmDuezzBAyN8b97
	 6WdZxhPCqYzgoGleBPsJNWXGwg7Uwy4ZONxVtKQEWeuhxGi1xapDhlxV6AX6C/kH3R2dE
	 2hyNYvvzuWoXEG8kveN9RofR71f0v4gyx5/3M6mPOJRA5FKf/gx1YxPpNsRHnmFQulQNB
	 catA+mGE3ZEH0qK+yB/fDUQ8l+z1BQxqfKKGlfzro/UdT6kRMD3yQ3O8Dawe6kB5pwDBv
	 P5TbtX2zRb1j4EQK4t0WsFC2PGwI+mg0iiYEXVWcWLIjLYvXC9rtSXY4g8fhPAgoNOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=ig77tza6VKRYLTsiLpG0mZ7yjPkNF2KcelXMr20yL0U=;
	b=Fjw8yIPfHGZhyaa1/fXwe8v2u/A3EqyqPQICixlFtj2ICjvjWjJ6WYlrx3yUPWyoF2L9
	 QWf0+QCzoAKe4E0l8tvLdwYSmeAX5gia+huTcLUB0zioRS8doLUOeZzB6//uwJNhjNMHu
	 rygV+KwbYku6XBBchWIpD82EdSqPogMG/8sryc+nvg18wdV+wiSwdyH7EkzckPjxLyT8P
	 /vWwep5SPaWgt2eJGFCIGIGVwlLLX06XBV3kc35mEhR+bNC3WuKyKipNyaO4sN3KLPP1s
	 5CxsbLfeMgMHtPZm+Spm9Ny/+sw4yhUCq9OqNYSVMNLJjWAjU2v/JnKky+BnqsgREIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4OYOiV8;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501F3606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 501F3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4OYOiV8
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f0f18feff0so2138255ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796362993; x=1796967793; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ig77tza6VKRYLTsiLpG0mZ7yjPkNF2KcelXMr20yL0U=;
        b=z4OYOiV8gLnxIgJ5blyXTcbramagEZS7N+PHW3jr6os9ghenw0LCkPOWNd56YGJfZ3
         bPi/nWe32liw/8nC3JPV47PNZBu/AixgMsAlPKWwXosMW7EvfHuuqhzSqkST9v1qp+1r
         hya0WerDHcHoTaipwKsq1yu39BNkBcHhlaoq5FsIzKZ7pDZxQYGOMai3MByqd361N3II
         /SNVtAZsVFyIsWcPQctqvW0M6lD9NMwJTzEKdBdIOCJ92ER1OwT1cBPHnuw24t28VI6B
         v1QotEJR22+82atGx0KeAvLMzSLAjdxm/gzopcbJaeU/SKWVfPJuz8fdAkJJ1g0tdAL/
         5BdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796362993; x=1796967793;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ig77tza6VKRYLTsiLpG0mZ7yjPkNF2KcelXMr20yL0U=;
        b=DXm2n9XmysbFOwPu6IGgAZmArQQCLGvCFgyd+L7Cmva5mXY0E552rxbE4Lk9h7nagO
         ZWQ9fjK0yKj77BRtSJN9YQYTR85/0Hw1CzW3XKfGKxv1W2CdIFII53g6zbxlz4tdpu54
         y4OHjOXiqzl0MUwP/Sva+151L9xc1Nt1EFr4mPiL0+XSo20ozfnuG/1i+9+DY3ifK6Hz
         5obaY4njPwTN+t98nPotsOIK4iVLuj4X5OpSQojDak69nagpWOA8zDl2ZaViW13lF73T
         0v1CZ9cZNNXpH//IjEiUJJ6oWtJ3jaVpK+TnkfMG9Dhs7us+5v7H/0KnTaB2zTXv5Tty
         oGgQ==
X-Forwarded-Encrypted: i=1; AL+hErGAGVNJ/UOg4r1LG0q1koSu187aGgLp4SQ0nJMpCsVDBM6yeCOmlpWneglYOOFjlDoUZUugH1fq9xFlsFM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Q+5CNB+GTcAhMoIKJkubxbWC43gYdDBOzHmRz660UctSaYqZJ
	tESC9JQLNrekwsYTDPi889WxMw8BRRzPBmW4lMZJlnH/CfLukDLhU5oB
X-Gm-Gg: AZFdTZcF5h6DDyLJf+m46f1YU3kdu25SqsGpUJoO0XsrKfZFqI9e9OGQycac4bd/t0z
	S+sBJ/CB2nhK2ha1AtY2OoKGOjlTJKcq+qdK+/UF6C7dt3x8qfhy13GbiHjVqgsTyn/Bwj1BP82
	9iulrIOnGuAm3ao4VMbpN6mzn3mwBL0LJH2FwgdwhuDgVkLWm0wvAE4W3uAWY32KwqNKYoJLUsc
	xsE9ZHH1rwXCcFGFNwgUvReQFhythvihLIQ4xUbWOvJpJriixr8xrhubr6j63Xhv40PSCtMTOrl
	lXoZGTSc6qIYCm/d3MngrQVQeVWkXGLiTm3anXl0ah6XFnDZQ/T7v6tXFhlWFm4zhXfxSKMK4vi
	C5jHO22S7SwbtfInKITyc7CFQII/t0Me9kLVQPnfNP3PeA1YGutIYRjuubdD3jKUiQeFtO6qewy
	oTUKN3J+0+j0lelii1yffDpjudM9/TzrzE07cw/Q2qft0Vrkr5dwiNbC4d2Eb2UuRc9TcTm/2HW
	z/OloEKhysImiI2A+L2O+d1ZFv41BhT0KdAQoqjNMhd8ob8x8sGlHTlojqPR4I1i8FSY2tu2mLE
	xnvRAH1+pBwJxIcML19ALAhb42IX8vySQDeI9v0aP3aRJd5HJ9eq6JHEizGZY+EyzfDxNtWwWbo
	xMj6OXlWG8bj49S8I/4nvnR+6UJlbRHxZTRtnldjbahT8U1qp5FojXHzT8B8s8g==
X-Received: by 2002:a17:903:b0d:b0:2ef:cf88:25e1 with SMTP id d9443c01a7336-2f1ba009a06mr8407375ad.5.1796362992549;
        Thu, 03 Dec 2026 21:43:12 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fac23sm5103865ad.18.2026.12.03.21.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:43:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 0/3] kunit: add attribute API tests and fix two
 filtering bugs
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 04 Dec 2026 16:39:27 +1100
Message-Id: <179636276775.139641.10306192429857607295.b4-reply@b4>
To: Miao Tianzhong <3514767322@qq.com>
Cc: brendan.higgins@linux.dev, david@davidgow.net, 
 kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, raemoar63@gmail.com
In-Reply-To: <tencent_D32781991C87D53E3D2DEED9C25AFE752509@qq.com>
References: <tencent_D32781991C87D53E3D2DEED9C25AFE752509@qq.com>
X-Mailer: b4 0.16.0

Hi Tianzhong,

On Fri, 04 Dec 2026 10:57:19 +0800 Miao Tianzhong wrote:

> This is my first series for KUnit and I am still new to the kernel
> community, so I would really appreciate any feedback on the approach, on
> how the series is split, or on the way the tests are written.

Welcome! I left some comments on the patches.

One more thing, the patches are not threaded under this cover letter. QQ
Mail replaced the Message-ID, so their In-Reply-To points to an ID that
never reached the list. Sending v2 with the b4 web endpoint should avoid
that:

https://b4.docs.kernel.org/en/latest/contributor/send.html

No worries about it though, and looking forward to more patches from you :)

Thanks,
Aveline Noir
