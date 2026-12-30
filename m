Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637862;
	b=gnVvwg8BXzZYRvfj6kmyTo62EKpVLQ7NIrsk6T4P8Qfm+OVl5sLJQLNSPD662U88KnJq
	 QbYD/ndICvqe/oNEoQBHK0yCbYeV3emRX8y0zTWJE9wKg/x2aKBbeSUFn/PUymEK25uiU
	 sL5vhltxzQcoMA4NgYtqPbmvwX4zBlaaGgnQ8MMvjKyu2BVNAYQIbsgHt35IAcEorliTf
	 OFt7AyMDVIn5p7Kthx6IuVDyDh66XNLSVdL9bBX+tMwE5Rz+FQRcWBeYpFkptqSjYKbOR
	 F1xFAqUT7ip7kDPK5aMrN0mQKIWMjRO859WmB+uojv8IuCc3pBz06A2BjXfYjlM9txA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=BUB4BmoCFS7Tdy4x63hBgIH7ro2iOekF9uyJm9e4Cbw=;
	b=sZ5TXOBtq4r4KUutr/N8UgIQV8D078Fp8eSKwxHZFyzyjk8ZGeFzLn7OkU153dUco9fs
	 7u9zLJo8nBES3fdlF62j2FGp6rAOiSE9ZxElCXBJQ5pdwmsjG3KCXK+FKS2slOzXTcU0g
	 xFwKnISPq1whARqhs9V3covCibQeUVxjIyHV5jFieNPWMprJ2Lrie/H8LLXLFh0RL91Tk
	 Zn98SM/jcUYPDLL9avoMAWnXbr11PNHb47T77sSw0tCSBRmPmlNIzUju1b/SVtxmDv4JE
	 Wpmc+wRW7963zFboI0b8zOICHTUkUY4fIuZ48n2amKNF4883wBgTCHf2TiTMioODrCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fBr3cpr5;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45498606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45498606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fBr3cpr5
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso13761568eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798637861; x=1799242661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BUB4BmoCFS7Tdy4x63hBgIH7ro2iOekF9uyJm9e4Cbw=;
        b=fBr3cpr54H4IXNSlPxoSc10f+NujJmqBYvSe+J78GDg/vp2f9fxAWUfIj9LAwa6u1V
         vdkheTyYXhcsyLuvOR0YFpoBsly5EIhi+3DkA92RcnYr81cLal3TXFUVxgT2YWTz0VBi
         a0tsTzfrz/Zje9X+BLYJKe1qKyE30zLR6GAimFEx3DlKBuqjPK1/nPdUco9No2ibly+k
         an0c5PEfQ0xsqw37JboygyUt/zuwuUbZt8Em8t4mqKJsaYwHZtkce8uF8m8ZD+aLMy8t
         AsSpogCfzdXF2+HRaad4ds2Tor5vjMndplDoee4D+Wzq36cHTSFQs+Cw484+gws2KDji
         VpDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637861; x=1799242661;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUB4BmoCFS7Tdy4x63hBgIH7ro2iOekF9uyJm9e4Cbw=;
        b=A5NgCb8zZsgtHjDzlnUNdi5jTMvSaceEuOAK2xUkejh5d2b76mrQ2JzhjT6Gu4MCKG
         fpvf4rV3eNfG17b6K8yy3xxiJXFdLbauYJ5XsB5e41BjIiZLs7GN5zO/02p8my3Zw7/7
         1EujKoIW8NSVN3TbzgDfvJgtGToZ/SFCCFiaMTJkz1vo7SvQXAsT10m1jgOs26LxIVx1
         kaCXkOmzx2L5aLzZ1ZO/HsDqIkW1OZKlROpv7Uq0RgSRWItHglDIB5kIqCBuksZQx5dP
         ZZCvB80/z3exHgjCd8iC/aZb1XWI6pG8zgT3wyXOWyO9Z7sbPb4TKBxJlSXO3zxoZWhM
         LEEQ==
X-Forwarded-Encrypted: i=1; AL+hErE0Wr591ylfw2R4fJhC4uI6HwsaeTJXxKH6UVBPE75ttYIFYnJMuGhjZEGVMkRHefPILUGSVg9Mr2mJ1dU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBH6qGaogGyg+wKg3jHrniK7S8EeJFhfNjXNg45EpqbwcgYGz0
	fRWA+pHMMPEYxVXgpKwTKjZDNZ7qXb+u5Nyes/pZDBiDv2cSYmeHElyiOAkEk1JIsVo=
X-Gm-Gg: AZFdTZf/Mj8P9Txt068dmCg0Qgxxw5rrPKyIgQMl4YppwqxCM3fCpXg9jZ68P2OMSjw
	Kdy6jTFHWFs9GQppLU9oDl7mpE/24u2Uq+jXADgnCAVESWrUKg1FrHOoYsVhHJtcTOKqmXLitud
	i8f0jd797Vctp+gkUvsGerj/Se5ZVqlzVFT0s6uOO4ttLZW4LLCuvxUIVysnoC/5R/WS8LKbn71
	SGsdGtgYwUYhlnKjlRsXIk+1YROb7TImPyKC4E7hTrNMVNl4r4auXrkECiNUf2e4d3k8eprfYFe
	PmAJIg7bDYQoLWRV7R9iBvFePJK5oSp35Nrt06b19pmBjCUguoTHA7ndOvglR4rm0h7tlPkTg2O
	I9k/R7FAzCfy01jdeUh/hIom5JG4V4o+cKzD2plpwNE96S9iSv6W1zeQIybviAG4Hkc7FoVd7t6
	WAoY3yBbJdK4ylZ2RDzIPpNVuS023ITiLV1xZcVxFvvGKxtRsjv0Q5C0nkgLnIOEeWfGJWWzHWr
	AfeI0goqhINWAnfEYlYGVgW0uWFDiAGuah9EEv4bHUt22JKlD8EP6RMkpaVPXKYLgXQlt465WM2
	kqO+dp3uqZcG6HAKZ8nBdhMs9LTCvtGaA1j61kkrfGaUEsLo9QYmE7JSuCZuMtMaTtkbggZaoRP
	dusKz5gTCvXrYNcMbRfOQJS30PL3hmGJllTHtiVU/Kj3hMYnTdKcnFIZScGFkKvTv2VvqwdTRHq
	GKbzFfqJR9uFqcTBvHFw==
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38b180cdf07mr42867683eec.3.1798637861200;
        Wed, 30 Dec 2026 05:37:41 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm61581607eec.22.2026.12.30.05.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:37:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Dom Huh <domhuh@google.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261229205822.434321-1-domhuh@google.com>
References: <20261229205822.434321-1-domhuh@google.com>
Subject: Re: [PATCH] blk-mq: order rq->deadline before publishing
 MQ_RQ_IN_FLIGHT
Message-Id: <179863786037.30729.10713338752872513824.b4-ty@b4>
Date: Wed, 30 Dec 2026 06:37:40 -0700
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

On Tue, 29 Dec 2026 20:58:22 +0000, Dom Huh wrote:
> blk_mq_rq_ctx_init() resets rq->deadline to 0 with WRITE_ONCE().
> When a request starts, blk_mq_start_request() sets rq->deadline via
> blk_add_timer() and then marks the request MQ_RQ_IN_FLIGHT with a
> plain WRITE_ONCE(). Concurrently, blk_mq_req_expired() reads
> rq->state via blk_mq_rq_state() (READ_ONCE()) and then reads
> rq->deadline with a plain READ_ONCE().
> 
> [...]

Applied to block-7.5, thanks!

[1/1] blk-mq: order rq->deadline before publishing MQ_RQ_IN_FLIGHT
      commit: aff61315c3c87b15c7066e764a8225da8be27b64

Best regards,
-- 
Jens Axboe



