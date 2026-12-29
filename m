Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798571923;
	b=TYDy19U2v+QjO2UxoocDwC6RO2FidmL51ODlgkid2/HAQJLVfb9rw7xC+V3OBSCEC4lp
	 40nqHOdr7rjoMLQISli0sXD83Yj4MdX7Y7n+hbiZVhvgRoSJl/0LScX4qIzntFD5PHI5l
	 +jknwcHWW6x/IYHx2ms16NAkY5fxYjWLSiTn/TYVv/yx+eDIb03Jh3JARbhksbZtZqW6b
	 MP+FUo8C98pFikrBSkZ7GYmzzhdNmzEaj5/jAv/L/tPzLj40ptM7ldC0tnaVYIubBtbm/
	 xUYl7HqpiUx1AZDPoAC77f1BsZBjQTztLX9MVk4xzI7H8VxDsIk9vflKY/5NSM+q3cA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
	b=uMNMBegGrsVTMjBZVjNzsOFLWNiQnccOzl9Ta3Jy/HeIys+yyW3V7RJPYKWoF0G6ijp4
	 FfkIxIrDB79lB/3unbWdpWVymlkwBXgZM+Xm9oW2VfksyeLIuig3ljw3kBf1osWsi5vbd
	 bHnq+d1s0Ttc3/oXXOwS4tlV3BQXrx8qVZWItKm6JB65OGw49ITx5J2sjsOvWU9dKC6X1
	 xs+cvt+ZeNM/QfgU0k2HZuKwlS5S2e4VRvOPwTwOo9Z0XK4zaihAaFQ2Ck/rymDxRvfij
	 0WfYduwYT8iGkEP6WL0/nekPZDI3ZYm0KN+NJq6G2yofNG38+7DAOG2DXevpa8mmLvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="bZmt/lP/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ABDB606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ABDB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bZmt/lP/
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-5135e1fcd25so4736579fac.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:18:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798571922; cv=none;
        d=google.com; s=arc-20260327;
        b=o/r7l48o+wAEe7iSqjiDPk0PgIYEgUfDjqBXqACjq6AFs95F195hmqEVYK9Venfv0o
         XYoPga0SmGaURh7nsG+EKmnbm99IP6l2F3hVpbFWFWm+92oUHbC1kfoFD8Ew9CFJpex1
         t9Q8jKijOFzzlCqF20J9IMMnR6sBwEUENIpgiS4+yXZg8YReBoxtFi1JFTI42fHcZzqR
         +NJxgUJAfrVQ8lmhEBPcWsNTzDqiZh27Ejc6QMUGfODt5AI0e6wayCce21ouQbA7nnMg
         g4cRg8sFEO4h/WR9lB2xHyuCgBcgYEFpqEf/Tsph8wjwivuXiZvT2b6gS0A8FLKksobD
         +2eQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        fh=IXld3krZX10THP6ny+57aMUEIYkHFahDFIDcLVvkPHc=;
        b=g2qv180xYefUUadY/iBy5R3dxz0EznPvAyWlNF39uIqwTr6gBn7DWsd1jFmZ0cStVS
         JapqCC7iVweIQRWVz0zUjmr6D2OCimCuAm8E/SlWMeBcg5bmA3hr3dyOwsUWWO/A194x
         ctGo5eTWzts+OyETHRfHXdJA/Un18Ym+AA5e0kYtD63a1B2opdpM24mQWvxtmMUvPtHo
         P2MiFIGp4feNdnKVB+O9JfEAFxemlbl1ni5V0+0TNUcSghM2icCZxkRJfW0OytPIarYz
         txOJQU48LGppipZoOqH3ov/6kxqfXd9XITNbCVXOtSWtrcSqwOLUKsr4giken7Cf19ld
         FfuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798571922; x=1799176722; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=bZmt/lP/XryZ+DGF85c3wHb1Pi+1fOxT1SXmdX9fgj0/7Y/YfyAROQgQRy9gl0dIED
         z0fVdjbIayNXGqmMEnKDpmOqB5t0tZFLfU0oq7KW0sjZq5rgGIrQch/oa8vWIgNN+D95
         NKdOLKmppzput47QLj0hE/sPKpfU3uS0HHTWtD+qj/GepZ9DfA5X7BvweV5tLcfIZFoD
         x/CjPzEfQM3DCzRJayS0RCHVDiqTPbN6FwSPwsjzhiDDVwQtyI3NItRLksxgUgqO84k/
         cINvocH+NHqTXV+LM0CMS3lAmu+jQfH/xKyBXHf8M6UiyrKtLpBjqTL3+TQRyXIfZd4j
         CLDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571922; x=1799176722;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2B+NxU0CZTK0xwM8OLVyFfmzdA22KKzORXTSg+xy+M=;
        b=EbqDikhf3XyqPwMgSnsNqmVFJSKMAH+kRum6Go7nygDEGemNzLvx+EESGDqtTMWZLQ
         jz78ti5MnbqNMw9gczrdSNh9f/CfFzPGBeVgXfsV+hWkDl38o0eTDOW5RWB2gtBjwfhq
         wbSH8q7hztmpD8K2ewJY3pzVtPOxfOMUX8/3+vRBGSym9bw3mV04yufC3RM1ZDpCDQSJ
         iFrz6jGqx1OEPFmhihhA5FX4RFTwIMPymWCyQoVqoA/m4ZMzkB5d/ItMG2sQXiiaNjum
         5zViFxWtvmoa0RXEUzPCAn0ztIi5gk7pTEg4zwXETSK1z8jGnGaHSYvPqI4k5C1A6Tli
         4x+A==
X-Forwarded-Encrypted: i=1; AL+hErF7SZqUToN3o6PYANemgGKi8wqXqXw5xml1psguhdjI/n08MTeWGEJxAf2qtvnNAIgyvuFHNMYUlpVCQUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEob8PWMXm2oV1MRRxtdNiiG0pu0KNa2HVigVEA4swLRMO8kvHS
	MpOowHmUXJGAI9i/LG5dyotSYS3XX53ag0bYHxwjHLW6Kt6IUV8/iBq3Mv023pe1SQu9lpVxkA9
	UgsobMywd/g5fESDfuuauR1At/4rJHf1lys289jmH/4DcjEdd9Fb13Pz7
X-Gm-Gg: AZFdTZcMA0payNAtDcBZX6MYWWt+7bxHtTM2iJKFqkLeXJJ0Im7j08N77V+VxpwG+6r
	HGjkIlLdbtkoLYLixOQf+TeDgT0XbkTalrZUL2y9x2/KiMu6JbbhExSj2IX/kgpl79IKkXJOyrP
	KC8kjpQQRREESQ0SccleAsg87UuYtvNUqYUdAVfu1K3lirLnOvdTaYC/YgXndKM4xJlL58n5b3w
	+c2q9Rsu+3PL6nTkrUcPiW6VnKHQW2NaBg5hGf411A3iT1VCLO9E15IbnF3X2v3RqvOwcEUdirN
	zz+VROs8N/6YdFDTbIuMNBn0urus6WKJaX2xDKfMdj3uhUjSFnFtkvZN9hu6jsaU1I54Ft56NQn
	UdYJLRgMgFGCf+NnJ45ZMKnt+yojC8TsvUpYTj0N6YeOy5ORPN+zbeXlW8UUP/zCQ2kCDmleVoQ
	kA70kaiYFVjZSlL6t1spLRbDa6tHb4gVU4ysZRDQtqarmQNUoivjVZGy/iCPSz3Crmy8dYF8MJF
	bdauIz8QA==
X-Received: by 2002:a05:6870:2f08:b0:50a:8d1f:5085 with SMTP id
 586e51a60fabf-51a789d7c14mr20135653fac.60.1798571921352; Tue, 29 Dec 2026
 11:18:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229183032.1900725-2-rathodpriyank@google.com>
In-Reply-To: <20261229183032.1900725-2-rathodpriyank@google.com>
From: Jacob Moroni <jmoroni@google.com>
Date: Tue, 29 Dec 2026 14:18:27 -0500
X-Gm-Features: Aa3M54r79knyTDTL7vA-X4XueyQ4n7WV15-8rgb3o_2bpxx_VAMc4A-ia5UA5Nk
Message-ID: <CAHYDg1TZYqodK3iw8bJwcRM-wcgByizZKe86xnuQUOMNOHxRRg@mail.gmail.com>
Subject: Re: [PATCH rdma-next] RDMA/irdma: Synchronize shared DPC tasklet with
 AEQ setup and teardown
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, Mustafa Ismail <mustafa.ismail@intel.com>, 
	Shiraz Saleem <shiraz.saleem@intel.com>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Reviewed-by: Jacob Moroni <jmoroni@google.com>
