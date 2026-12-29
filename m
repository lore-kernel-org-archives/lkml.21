Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582381;
	b=DWZrOwfB3iqtgJsZIkpgN+BogvGoIoWOWHbMRWIJIe+EffJI7kThVZIMTrhjof82nLFd
	 GaFrEi31KG24cUP0OKH7MHTWyUHpF1/A0IWYTcRigyoWmnjQ0JjZK1M2FyPR8UbYjgttw
	 1ALQbVL1BMShanUiKt2W10VCzB1f+s0Bys5wZfuqs2XVv0/+xKbeYBiRV5xdUUf+oyHoE
	 sK7ZWceoyj6FYe4NgNumQblA/G0q80S/JZL4Zq55NghCpE9JZDAepPyL2fMNXLvWNItDU
	 KwSV1Z+fCTIKorWgJSzdiDg3YeWOkkyMUd/K4W6IP8Xk6EM5U9TGgsKzjnDpa5G6RDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=xj0ET1Mg750cvgzvbYIB68wtGS8qgDYHVEde8qdO588=;
	b=mallynvebT7x+FP2B+/6yNbEcmVSE3tb42nMDmEiwvq6yyULJDFtD6sJ5e4aVb+5drUh
	 tlcZMhsqbVQOWHcYLnTBuDYEWtEv/nQ6LYzbr5dZFghDJQguSdxzzVihqA2ipYrURbZoc
	 X4Bu6Ym2TvEQ2iApJ9qNL8fZhqXi9Wba0cpMKsteyHe0u0g9n+G1hA/8vxYEL+0988yqv
	 mkeS/EA9eoSL5oOPN6x4RpAyVEh1z/U0fGy9QCzrnNmNJp5J8JtEhx9TR+c4GPMzDeKv2
	 fSrbPoxXaLyZGKWiUgHV5fEtKvFGYoPlyr17GfyUgHoXuR/f6WaX6KuSh/nJly776jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=biABYZxX;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E9B606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E9B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=biABYZxX
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d60183f9so5231716c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798582379; x=1799187179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xj0ET1Mg750cvgzvbYIB68wtGS8qgDYHVEde8qdO588=;
        b=biABYZxXeyFeIA2kJuwnIUG/TipQtHXQ4Hdha4ELNIsK+xStFVaFOqNxgIv52HggbX
         6NBEmAsiS42MjRRrP6KPBFOWM5+pJ9tyBadyZzkVROuxwhBW3Ellr4B9/t/0r6dEGYAX
         GI1tydtt0GP41ao89td40g2ViwaBOZgj58isDN8HPLnNil1dtjYmeZA7gTvaKVMiQavN
         KOTML34hPDtS+Bbu/CBpLtp8+JUCzNUXwK+HN/VqDNPDyQODu76d6P/JHoIVsMBHVpyH
         fWIeGen4inNBdESYvVUedsYKPKVTL8M2KrjKBpmSdw5sxRBmVub1vv4XLDDLmZvpFPyF
         gLmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798582379; x=1799187179;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xj0ET1Mg750cvgzvbYIB68wtGS8qgDYHVEde8qdO588=;
        b=bBSBQPHDcomoTxMsrqqFGq+wH4AmUGQJWL/q6htaWPawTqgWpH68C0HfLvz2C/ax70
         jVLkw2eSkpSvarNQN1rbnJZaNFQlBTwe2k44/uCV4MEucZeiWpWJVoAAheWfpZn2MEsx
         8aAX9KHBJTsTCdNWYEWkV8QgboPhokuN1tSxQ0Vxyij0XpYQMib2Fdd8BhpaF+AZ4YVt
         FpVUYT8hKT4/wrx9vcItWiCtuDXWYgnkmazlC6rIMhxDQt4zO6pxE8SRX4N9etlp0ax/
         9DzZkgIW6osyNGBzKKFIjOXDUBy2vHNapWuD5AAX9+tmSfsL8Mmv8CreQY4azQu1x/ob
         utJQ==
X-Forwarded-Encrypted: i=1; AL+hErG2zdgOWmSpTsmEAZFcChwhFS9t2z4EczQpkajKRa3bcKzUUrE3BdD2NOAWEjE2zMYHOxh+hXXX9HaVI88=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn3rr4RwfM772+0FRHrgl/3EO635hxHBw2hEkA+Z5dTMn7Fw2N
	NoKQJHlGObM3Z80kXyS1wqFblFPVKHgUsMelfqhAGmYZ3VG0fhmJVL1YDHT+zkEpGsSDM3UWnLT
	CdXEeKvw=
X-Gm-Gg: AZFdTZcypnhVC4PSz11CsbAMc+Ay61updgNV/nLFH42nD4uxvCrGFN2blUjtUslTzNf
	D5FFJC8LYzLStL4AJL5X1jREu8MWzAVuVFmdNX+2gCgo322CMHa+9eSQk61DkmTQeUfwem6Vu8V
	6NSuZdjC2D0nMD9JT0w4AsCHtSOenm9cwGiSDzEVPT2RruUawjj7DjGjaWUnp8tNE9UZ3ObTfgQ
	8gF2QyccuE7sLyv+N9g02LxJ0RhbdETRfVFMz69RlH03MK+Lo6XQqmJ+iwzvkLYFMgHOI4qcdju
	/Nluo+VNnNz7muWuJ48hT2OdKRKpxKXtDW1ybXBfnsbgdIIMawHAOHqScVtkyKNm1v0btmIqp1Q
	nuhMHqw/m6fZk9f1yqYy+f5UY6i6Q8HwqaF5CPMQWvsgpNva6XND3W8CY2pHvR1bjkGJmuUFJcL
	pJNviO83bxMoajP/sE9liNqNM8mlBKESSTQJb1nVDKC8+rnIHBIdxS9LLW69dsndhmuwiI1uclv
	xnkjwpM8mVU8dgbuBgWJY86VdBungbzEB1IeQIYScQe/BLFOUjxK8yhdeDzMOimnzkZZasTTgu/
	W09M58BF6cCRCNiA+GkUt6SKv6AHRp3+fU0Jv4ZB2+ifoJ6OzIraxixypOPaq0Y7taU1n0gTC5Z
	MZgWyQLhkaEsluRAbWiYTaapzcI3Pp4PGHsO9IMSbh0EnylgxLb039fqP0wlu/3dWba/nNUQS
X-Received: by 2002:a05:7023:c9d7:20b0:1c2:7fa8:3186 with SMTP id a92af1059eb24-1c9b96cbd2bmr21378133c88.30.1798582379589;
        Tue, 29 Dec 2026 14:12:59 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm92088683c88.13.2026.12.29.14.12.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:12:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Dominik Frisch <dominik.a.frisch@icloud.com>
Cc: Yun Wang <arsenova@a7snv.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261229184643.98541-1-dominik.a.frisch@icloud.com>
References: <20261229184643.98541-1-dominik.a.frisch@icloud.com>
Subject: Re: [PATCH v2] io_uring: start a linked timeout before the first
 attempt in io-wq
Message-Id: <179858237875.82020.1662997058493320895.b4-ty@b4>
Date: Tue, 29 Dec 2026 15:12:58 -0700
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
X-Mailer: b4 0.15.2

On Tue, 29 Dec 2026 19:46:41 +0100, Dominik Frisch wrote:
> A linked timeout never fires if the first attempt of its request is made by
> an io-wq worker and that attempt blocks or only arms poll. Neither the
> request nor the timeout completes. Three kinds of requests are affected:
> 
> - opcodes that always run in io-wq, such as a splice from an empty pipe,
>   and an IOSQE_ASYNC open of a FIFO
> - a request that follows another one in a link, if the worker that finished
>   the first one goes on with it, such as a read from an empty pipe after an
>   fsync
> - an IOSQE_ASYNC multishot accept or recv, for which io_wq_submit_work()
>   arms poll without calling io_issue_sqe()
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring: start a linked timeout before the first attempt in io-wq
      commit: 2604d657a316a4966d12a531133a0dcf69cf87be

Best regards,
-- 
Jens Axboe



