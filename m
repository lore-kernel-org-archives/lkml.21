Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529038;
	b=dXtF00nFBPlS8wNFbjrjmdRcnQvHkEzp9C3tkfC4bW69Ra5/30G1X0R0gLTKvjIOc9vF
	 eDbAwc3j3Ht/J1XSmvJUciJA02qZIIrGwXCQ+fSIvxzkjL+BQhNvJZ0kmoHDLr0RVdiEr
	 wdFAKEFWORtBUrxRxUsoTgMhZGcEvBYC9aALoJRc5uuz3KQd1GguxkFZQzV75ktIo4kDb
	 NFxKTKFU4hwxX+YNRvyO7oL1qdTMSObADOEEjM3RaWn/vI9U0NOPLXzsvyKHNHhwdyDxv
	 pCctl7zuqBRHQwtTNP1kEMFKKNC5WItY0IO8JNvVH0r9kiPrWnZ6RZjAdEueFQ4sCaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=t14j8WT4mroplpNP7yeXV0e//CkLqeX6eePNn7nlpYw=;
	b=ubzJO1gvWPLqzjYQ6ddoGdyYMQyfAt5o+Ues9Kh5Lo+cjNIvS2SoHBmGfuDJZPDJtPMj
	 c2d4ihXNotxkNszHMKVeYt+BErO6gAd1wFHAroqAphzIXjcmqRqxYEmGIipDvGRoczvTS
	 C+1eJBS56pdC8JY9Hw4VMm4r29Q0x0CzRjQM6kbHYWDMX6Mn93c1ypFtPmc1aedgM8cI1
	 uY2wA0JqjjNzrSMOX3kbhOh5W2pYubNpuk9CbZluy0TCfhVO0VjKJenmxBfvAVf6+1RWy
	 Pa3Wu++RRdgkKBOfs7xVTypKvccFA3jbqoQaJGlyGG7EMRjBFE2h8G+OtpjDGUtYLaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="kR/I4IkM";
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7BE606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C7BE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kR/I4IkM
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4d3dc583029so625487fac.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797529037; x=1798133837; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t14j8WT4mroplpNP7yeXV0e//CkLqeX6eePNn7nlpYw=;
        b=kR/I4IkMyWwdkcuCrpjh8isJbVAXo42/gccJ0IthHZKTPgoMDo4Q9JlYpSMMlvnhDB
         AEbOHohOaGEdQPSoxmHw2uTrRuAwZNkCxLTkOEK7t2L2af3KILT1zvwC0qkUYXK5QlEP
         qM3axN+C5y+rQLTK1NISCLN70Vi0VF+75fa0GOWAguomTuC2Zuqc30aSTK/fus6kzz3A
         6apLdR4YrfR+vJQBad4zZxr6BWELH6kIdKr9OQ5Mmpnv3vR5/k+qAj6l2m7iq7mf3rkK
         zlxdcGkIf4E8CJf7BhTOXVMJUB4/Sn5CM30ssXQHk4/6otyW3LwJ9ztP680PvMU7G2MJ
         8Ivg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529037; x=1798133837;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t14j8WT4mroplpNP7yeXV0e//CkLqeX6eePNn7nlpYw=;
        b=coZMVjLXuvy2h934rn39YRalj3JtAF60qE9ofyd0Me3TdCV5+VdAByCDkQyZiskH38
         n1qey8S2fprYIwlRv8y4bHFqCZcAkDSluVJQBQH/lvaYuERs/5GI5ia1VD4fr79JcU2k
         Nxfb3i2NoL9uliH4z2DGd0Wu4awFiGZgJCMbpmTvYztwjehP+G48aBv+DbpKSUQJNFhs
         0o9Y0/QQKrIj9yQu3/wxI5t5BraF5hDoBpUSp1WiNlCypsiiZAM8NVdxMQmz+V/pMOfL
         k2DklmBNUEOGGc6IBg3voBCZCP2L6TH5gGSMI6tYqdUNy9uH2D9RFIXw0VgTQCFl4GO3
         L4Hw==
X-Forwarded-Encrypted: i=1; AL+hErGN9wHDwWowBCL36db4Ml2dmAfbc1WIcRBrr86n8axgOkboi5IgZtskXyu6bw++gP7qWPG8jKmIB8TYSxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHW9LLygQ8TW0T27h3a4VUngyO6sqLBEmfa+/x7Qw+2yu8RNWVT
	HLLVKYKZdIVTajGogprd8LOudXH53Q1Bs91MS3bJMzeupPTSCcKIa4RRAdCG+3lCf/r7xCDyR+3
	E91Domf4=
X-Gm-Gg: AZFdTZdsOu5c60lzL0BUy29w71yCTTd7L/Yf6AEedACYK59N+THv2WWfAqPcq02OzIC
	ruDiD4RwUfm5YM89XlHiqpxaqdQGcl+0R9dxKLFpDOLr6MWsVDNCJxU6xBLZ0dHCd8KLUnFwT5x
	8XX0ZfMl9+NnyEywVuAmFMp5O0PnZt9IBGRBmumdkvSI2dWuD18lwsQ1pZ9v3dUYWdjBIhmkfew
	odnkQddJ7kJwJN9JpiZalRuoXrGDXWMNCvutH5zGLMhpAjlsI2TrQZGq5G143r9MSY65TinyZkF
	my+OZ34VftSGEnh0OZaMWTHJ7VrwjzKpq2kXdQf7JFTJw7cco6zNKjEK2Ws9lEzaW0mZB1MApc/
	RyRdUs6XNM4+bBGOPlxigB3bZjMO6/99g/CbfYKtQyLMIZyxTLRA9ZMj6YwAQGPSooM0QncHaAr
	CN7qg/VTeJnuhiFuqWr6fVTjgVFuZ84E/tcejhO0iKEWF4SDOkvbBgiVZrLR41B2TvDTwksa5M/
	/0Qr87nknaKI+o/E9eGP0G+ZeI0bNMpIPoc55/jYPTPVQBq1gCFpLSk8JWHecRZcOMMX8QiCVb0
	GPmqVQAz8oTEy41uQyYVK8Q3uCZpTpAEfvHmB2FjXMpkVOOb/TlGtWxdT7fOrMNVphYsL1Uxe3T
	hK0Wn5JDDjtUwV3YQuWLCH2fHX0kX5KpvZqsSiMOGl3HFpX61mo8JJGgxb3BLqatOeGwd
X-Received: by 2002:a05:6870:b91:b0:447:1ceb:7cc6 with SMTP id 586e51a60fabf-50c8de33372mr1878308fac.15.1797529036995;
        Thu, 17 Dec 2026 09:37:16 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1732csm8090334fac.6.2026.12.17.09.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:37:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Josef Bacik <josef@bacik.io>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261217-b4-io-uring-iopoll-1-v1-1-cdbcaf0a04ff@bacik.io>
References: <20261217-b4-io-uring-iopoll-1-v1-1-cdbcaf0a04ff@bacik.io>
Subject: Re: [PATCH] io_uring/cancel: don't miss the last completion
Message-Id: <179752903610.1987321.585320897891605326.b4-ty@b4>
Date: Thu, 17 Dec 2026 10:37:16 -0700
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

On Thu, 17 Dec 2026 16:54:49 +0000, Josef Bacik wrote:
> If threads that share an IOPOLL ring exit with I/O running, one of them can
> hang forever.
> 
> An exiting thread checks if it has any requests left, reads how many are in
> flight, and then sleeps until that number changes.  With IOPOLL another
> thread can complete its requests.  If that completes the last one right
> between the check and the read, the number is already the final one.  It
> never changes again, so nobody wakes the thread up.
> 
> [...]

Applied to for-7.5/io_uring, thanks!

[1/1] io_uring/cancel: don't miss the last completion
      commit: 6a4bd313743bea55b703539123031f4f16b184aa

Best regards,
-- 
Jens Axboe



