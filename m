Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760436;
	b=sEm6+F6ebe896tnhEYrbsoxgXagNvZgKWI90QVvjjlllfJniXTvdfFYhnQqYqFQOb58V
	 G5T10Xeg7KN4VGt2J6aike1BYvqT+cnjPmkAmDYMMpQCHhVWdgv5uC+mPUaYhx4jBRh4p
	 cX5Y7oPEAgmWdrosq2kecdEpM5HeFtSrtntC0V35k/3EKAywFWkmg3rTv8JVKzKu/5Hjg
	 5fwsm+Z2P9OFs7OpTIcEwpWGG5hdAHkUo74BoqxigoptQuzDpsDUo5QUa7jnZkJZKYTFH
	 g6w06mXJnJQDrvA9hHHjoPPll8UDjibS69E/QBWX8RyuGA0RRQkSby6+2VbpL3spKwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=X/WflY1ThvngDBPKvHJ14qnYGo1eEGVs6dAB4747IzI=;
	b=glAd+Iw9sP3Tl+0rd7eAWS9W4D23oZWm1ePupiScWglawPsQwS5dxAsoCHRmIHercCiQ
	 EL6ByZDRQwPaD3kByNwGPSHBYML0KCAdE4512wEtClJrVs0H3YERGTH8xfunlOChCwkmu
	 STvKjdveeBAZVuj6BBoXwAEudTd8rlI4lAHl0wLZLQUYo4QVvIzAHB6OJVUg8S2OEcE2c
	 w7ZIatjgmxhOE7N0q49xsT6hGe95wRWevP+q0IvULl3ACtcSEzn5C//u1QsuplOkk/5JX
	 QvYOLGzKBNCEQq3bPHcCRtvBoKA6jly/ltdDmQNygjqvu+D8HNpmd9BqS69oND8Mx0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=KSx1ievO;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F43606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F43606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=KSx1ievO
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5a84b9acfaso354120266b.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798760434; x=1799365234; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X/WflY1ThvngDBPKvHJ14qnYGo1eEGVs6dAB4747IzI=;
        b=KSx1ievOgSaUagLLKZj/eWzi7bA9KFCeTEWqY6IcEscNblvR/XuiXoznW/uyYUY3/4
         CSYudIw6d/Tdz34OF5FymSY9f+wiFLrJ8Mymd2LVkIbXz3UTiS2u69J2a2VvIeLhN8pG
         u+3Dg8JKwv/pe/la6KscQfrs3c7JbxxZ9JSH4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760434; x=1799365234;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X/WflY1ThvngDBPKvHJ14qnYGo1eEGVs6dAB4747IzI=;
        b=US7/Hr/Fn+nzCO1Yp/HrosYzkLs5V9eQ7F8oRxrU9Od+IAUDgMjJmEXjfBvcFtrof5
         hN8S7er907VyMlbpMJ2dLZ66sRUsIWBN3dRj7BInxarj/JbH3KwKot1bt3MSMT98aNGk
         4pM7bRQhxTuY2pSIID20NKewgzjOZl4r9D7ZsgR/3lt6fpOvOZEoCP+EV+CTVooVfObq
         jZq93SLdcxrJq7FD4zGZkfBMBbYgo5Aw2gWBkuxLbjjG5qZEXl8KuBj1KNrFeW/fZZCM
         fjGPl0iekEHWZZJHbiMY7tfOCXUSi0FgJpggLRpT/VXEVgCgM0pQvFKaIXIDQZLDa4OF
         MIvw==
X-Forwarded-Encrypted: i=1; AL+hErGRjWcez+lHtFpnM0LfLwOmi5TlofVV9djQePy963JrjvMEfPailIXzjW/3B6DCGkXlMUU/K3WCevfSXUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAel0UiEo4Wz5xDp3ksXRzLLlXPcqR8Qo/QTrlQ/JxTE1Q9Sa1
	3R8xpNgXX7ZN1eDW6dLKgQ5i3hi/3f0YcPudlDS8o3vMn/eDPALSd+C9LX77ghPslbwHeM1+rV1
	adeEJ1Js=
X-Gm-Gg: AZFdTZeFvdhi3wxwz8/F4OkNXG2PR+1JpqyxU+bfdlSe65zNG8ePZkfuMc7a0j3L3rM
	QCvl0yHB7PuVZ0x1ozliL9g6kjYTVZPoC2qH5LZdJ4BN5Pnh4qJdTP3TIzO9K0rCO5ldg0rwHYz
	Wg//JsfW5vzeO3arUgLoHSaQ+suK+EQvyZUsHvD+z+QHYsqJ8nL7l5qZ+OSabHsfZ54Ta6WFNcR
	7e+CBn2Jzuhl64yEG00w7irzHOWjEdWzEFGztgci+9rCTiduCs5xXXDhy+Q/TaXLfjtiOwI5tqI
	Rbv0F9QhRYh1DdAvuCHrBiSoDSIvM8GmW+6FXHpV3rHP+x8ixkrs+dZ4EUApBCMguUlsSd7Na2d
	Qcfp0CVVd/zv7G/cE/6gcj40f8mvO/fMmQ1s1gquxV0H3tIKKPgXHerqpPj3UuwctrU9GNd8Lig
	ruBh9832W7zuQZWSMr6MO9XPCq2Indi5xoEeU4HTU1uI1ZxnLJyXvR2x87RcqrGCuVxH81YVY74
	eBb4yxKmiFrYnSwuh1T3E/ayJIlPTpLsJlmnmIPN9IpCLvnOf68fhjpn6y5FvA+OFIogqb50Tym
	A+6NvTfhIr0i3F/JKmWgOdOYADoiF98DFd8lsZFgI5lK1sYHn9sZTNLa4hmW+ROWnpsjhe3UUjl
	ujOCkGy5iHktFctSZ1FDHbpff1Q==
X-Received: by 2002:a17:907:3f09:b0:c55:8a3a:6410 with SMTP id a640c23a62f3a-c59ea804366mr1528123866b.12.1798760433985;
        Thu, 31 Dec 2026 15:40:33 -0800 (PST)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com. [209.85.218.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374fdsm1116909466b.62.2026.12.31.15.40.33
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 15:40:33 -0800 (PST)
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55abbe80d3so1173575466b.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:40:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG5plpnwFCIwbgZv7A9Ds/LBLeYFNvBPk+nHcuZe16ZIZg3E9yMlUvmRrOPpSkAxSrU7aOb6xvRAmMK+Us=@vger.kernel.org
X-Received: by 2002:a17:907:d40e:b0:c46:7645:861 with SMTP id
 a640c23a62f3a-c59ea5ff553mr1794367166b.7.1798760433302; Thu, 31 Dec 2026
 15:40:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAPM=9tyRpr=T7hbpmSwK_6xF3TmPoP1Do2jddb7pp4=rRTxdtQ@mail.gmail.com>
In-Reply-To: <CAPM=9tyRpr=T7hbpmSwK_6xF3TmPoP1Do2jddb7pp4=rRTxdtQ@mail.gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 31 Dec 2026 15:40:15 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjcGi4jkxY-SULHnBCLOH3ZJaATnwJ53VuwVPzqys1iAg@mail.gmail.com>
X-Gm-Features: Aa3M54q40KtVMvmsm9oN5zZyotnwLPIpKC1S1-ySgiUBnjladiW5BzJgXw-Tz_M
Message-ID: <CAHk-=wjcGi4jkxY-SULHnBCLOH3ZJaATnwJ53VuwVPzqys1iAg@mail.gmail.com>
Subject: Re: [git pull] drm next fixes for 7.5-rc1
To: Dave Airlie <airlied@gmail.com>
Cc: Sima Vetter <sima@ffwll.ch>, dri-devel <dri-devel@lists.freedesktop.org>, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 31 Dec 2026 at 14:47, Dave Airlie <airlied@gmail.com> wrote:
>
> This is the I've no idea what day it is pull request for whatever
> was sitting in the queue.

Should I be worried?

But it's pulled and pushed out.

              Linus
