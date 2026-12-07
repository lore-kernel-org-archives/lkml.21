Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614522;
	b=CyA9v4rsaqx12f8OaD3xRrH8jerwWDGPcB7ypJSWoa50cLebZyXHQJD8kY6AHHa4WYug
	 qQVUd15Fm2msjpR3oT6RZFyrt8cHk9TXQril5sEXKtw+s1poi5VkXA74HjFZUSQjldag9
	 O2g3SkWlhKK9evH4x/tBHN3WTvgFXURB0pTw8F3F2qKhUtzODrd/2oL+lUeTSulZcsxiv
	 UarnOf8Ftp2twPWJTpIV2WZ6RbTlqLq1x4UxGoxkEODb1JbCqnXdYScE+AoI5nwGPi/qu
	 nRGcyKjbxFXKasBa+L3woYia+E8ySN6r6t/D8C7J9d+4KUya3YB3vSZJ35JwVIFnkHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Dsn+RiqffIYqVsjBLNSOcMoAJ+njZsn8QmXErqgosW8=;
	b=AO+aqzyURlJwXZGb6iA6NUrcU7VnXsa0opGxpYdF5/WqunKs+6wCQlEiaxUAjyNOw9W0
	 dkww9zWXN9WOYWdeKVH1AcQuoH4ZO66q7bSrnfRFu4S5UP2GUA0kUtAFwCPn0+FI49N6q
	 sK8hTtW8imgopc9gyDjlffTYvwlvx4lzCLnLmCBFVsSvYVx/C/jdIl/LtdfuFYsG9JRZZ
	 fLcX86r8lu7ns0MISWlZvU7t0LcFOCnwwyVNc76oRhAJ12SzraHTTISeZAmTVPh+BA2/x
	 ACv/6sKBAWx8qlRzTdxaPvlvE18bm5vANstIpowKJMwIbLlW5os7Lhw3kZBgilexgsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="b9/qldos";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF89606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF89606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=b9/qldos
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf36e63so4388516eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796614521; x=1797219321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dsn+RiqffIYqVsjBLNSOcMoAJ+njZsn8QmXErqgosW8=;
        b=b9/qldoshFgeXn5hS7lGQfhF617knbTAXgiKM0yKoWnlrAzREF1xpSUNkwTg6vdLya
         L4CVnt7rQmQehxroh+NiKJUkkRfJnsSiIY6od5Gn1pzvpLnl7j8zT18wBgVaI5qQMUzc
         eR8L6DOqX38abUKql6OcQ4QgGZX9DLM4gPD0LzLGBgMuE14/J3O906y+/J9nhvGimOU8
         7dBgu81njeA8fD1/wqoQ5oJ9dlDzz1J25nqLIlKzBS5u6kf+kA0sodT0ZMuQqokr1kIP
         kXv3SUp4u8JwoxZ5FNFASWXXoLSQOgB1NYLNAeitYq22r7silFkwyEgoEg2gL/C2gZN8
         7wgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614521; x=1797219321;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dsn+RiqffIYqVsjBLNSOcMoAJ+njZsn8QmXErqgosW8=;
        b=0Gm3E6073B7udBNH3OSwRfSwKXz5O2zQzCjl1FWv0fy/6TQjZVf7NAj298x+lpGEJu
         PoWZotuNVmvHKzRljfytShfmBxpYlbIZY36zjFoKTADPomL4cos2wkv2n4dAizJvNLQB
         Ki8A1RRjZMmcAnm8svitqAX8IVhZqYxzHn/V+Cw6JdiBT0F5RW1kzZoxB0/WovjX5wqk
         +RvQpAC7q9vSBRCGSXPAlGoSeYQcLTZwUdaMSjGOIETFk2HDyfUhIW9isFhexUdkAHeN
         ETLnbhcH02nEBkpJRcEnPx2KXzY79wOJc6SAo692zJ0uOd29U20D7OvcoM7iE3aitvVf
         aiog==
X-Forwarded-Encrypted: i=1; AL+hErEDIAaYFYEX44e9izB6Oy5Ae2gulZY8HoVDaS6iz3eMcKC3756RTx7dsHz9r0N+fHDx87z9VR5Iee2CJcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2AntQit+n8OZMk4x813xVL7MHI8Ho+8Qs0BGCE53fixjhp+3B
	jzjtHXfENSrTO+1Ju0dijpwx59Nl9FYYqAfaTHwijMm39bCklXDtRftWqOH3BcWfHprh08Lu/M1
	QcCgC5Wo=
X-Gm-Gg: AZFdTZc6882MLrVmtPMJDzTDib5vs+OYxDwExlzQyLScHRa8yrX/y7xwCX+4dlIRpOy
	EX7dunCmuYDMnZIv6V23ulcMeHs0Ubc/0PFnJTbA/XuufRCv/zCshkHvDrZ++N+PXAEqx89JlKV
	wsdNWD+2VjRZhJcv+bTC2rPdNSlX88dxLhxPPftM+Up4B30zC04burQIl+F8XhTVzZx1h82YmVU
	gnKhum+iFdLCwnQN+8ljLNLAELohQDNZRckDbww3jJGvSb8cPLUCp/lwacTr/9xpQ4nGAlXURSe
	FSuFeC67JTceORdU7C6n5MeZveLJWe9JZE8K34c4RP2LQJQhvddy72pCiYyEaVCPJl/2T7JfbKb
	7IJcSBgTdg08cdIs/99Doeov3cy+8+9nMjGK1gQPS/X5D5dYQWC2GoZmnYXaq7/h6SL6kcqIjvw
	BUQD8wajAOnxPO/b9E+/yoNVr5+RX6rInezpWjKToxSNZk8fZcDeuxlLF1ytWzCBHcxB3SpoPy7
	OxNuFALLIteBX1RmGRuLyBrxJFE2JAvR6SVgyB7xGyr7o9R8Ax5UbJ7HJ/ceEFu5dyoSZ4muuzJ
	yc10FMZwDVh2bcH9xjQiIDaQdqScW5iRA6l3FifZ0UiNl+4UX//IjBnEyTYGvplytnt/f88psVX
	6gNyWfWNJ2PsxUadR6yUZAcLwwBXXTZcyTziSzzBUYk0q4zqV
X-Received: by 2002:a05:7300:828c:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3875216e324mr8925462eec.28.1796614520961;
        Sun, 06 Dec 2026 19:35:20 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm38829966eec.28.2026.12.06.19.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:35:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Yang Xiuwei <yangxiuwei@kylinos.cn>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261206042101.2023015-1-hang.zhengyang1010@gmail.com>
References: <20261206042101.2023015-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/futex: don't fail a cancelled futexv wait
 that got woken
Message-Id: <179661452026.271878.10279056134271378687.b4-ty@b4>
Date: Sun, 06 Dec 2026 20:35:20 -0700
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


On Sun, 06 Dec 2026 04:21:01 +0000, Hang Zhengyang wrote:
> Commit 9a7cbe50dd95 ("io_uring/futex: fail soft links when cancelling a
> wait") marks the request failed in __io_futex_cancel(). Since
> commit 7faaa6812aba ("io_uring/futex: ensure partial wakes are
> appropriately dequeued"), a wakeup of a FUTEX_WAITV can still mark one
> of its futexes woken after the cancel has claimed the request, and
> io_futexv_complete() then replaces -ECANCELED with the index of that
> futex. The request completes with that index but is still marked
> failed: its links are cancelled, and with IOSQE_CQE_SKIP_SUCCESS the
> success CQE is posted while the CQEs of the links are not.
> 
> [...]

Applied, thanks!

[1/1] io_uring/futex: don't fail a cancelled futexv wait that got woken
      commit: e0a4ecdc750f4bbe70018a6637237c3f97c2f2a8

Best regards,
-- 
Jens Axboe



