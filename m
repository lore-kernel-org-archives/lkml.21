Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866415;
	b=OIaoUfOhVthMnuZqcVB+sHgQIQ97Wj2NhQ7C6l+H+rZJOMBvF5Xm1Uy25OOUyz6HyvMO
	 WKJtOpD9E4CLa26p8bUQMABCjsBiX1FL1UbUxYhKSZLDn+BfsjuJXGRzqXS9IQh6JHBKd
	 G1r6q6vZFV7zEutsgp1HfmsVXFhSrOFHqmi4alFWqfdwJPA1GbY+RRb7NrVznPzGg3X0U
	 g5dV/ta2w1TVNETSJb3yNucDAdrfy3pA7XoVpuJm8j4KsYWIIPERrhBkqo29X4XHMPSdi
	 TxaZD4diLnt4Eznh7ndltpFFxtvUCMkuQXoFyh5ZKU2/H736YpW2du+YNXAFLDxxYKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tWGJ2nVdD5isjAht4uCJtuD5KK0bj04PUiZ9mPMF/rw=;
	b=R8sxtekbM6N1CSFG347qHapXCFoTczKNYI9U0ewu3ilYDcyWKo4klVNG7z6UNVLCIV0G
	 S2agSu20Oj1nDj2wYOs2L8B3TI5GKrHfjrjzT8RnXc7S66oxQwcllGO3DnmH5uukx1Can
	 3GedDEVdmPEyz1AbQpSsRlv9czRQ8i4v7DmclTGrNjnLB3GyS+89THwg1D1liwSGb32NM
	 xyMn8LOl28Do4eKq2EQcQVYC/B4JcybmcoLwb4jtpAt7EEN7mYxLp+F6RqHNqQ2Bo8U20
	 cnpKYUkustZVbO3bsvMZ/3rnhsaIHIzotxEpAKYM7cUfSUMHoyuCGV25h9hGVbwNi6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IiCV3PH4;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A49606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A49606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IiCV3PH4
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce174c97d2cso49395a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 17:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796866414; x=1797471214; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tWGJ2nVdD5isjAht4uCJtuD5KK0bj04PUiZ9mPMF/rw=;
        b=IiCV3PH4OluQ73w1ktUofB1sieSnqm0NA+3YL9y3VE7/gJxFxi+fIYl1ZqrL0VIHhl
         onxyg3CiA6UJMH1/RtD3WnLQSTNXhaKwEJ1KFLa1t9GTpuSDtH3IphZIvSfXtm/ERTvx
         aU80cdaYPL6hcaD21QZVaPFGYheaUneEN6nJI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866414; x=1797471214;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tWGJ2nVdD5isjAht4uCJtuD5KK0bj04PUiZ9mPMF/rw=;
        b=YjrAL4UAwbmw/R8tQBW09ZexZL391YCT/ejLCGgqbW+BuxKiXpTCuqFbCt/D3AP+TC
         I/bUSOlntZ5WyXczzoFDDz1Kw9fUHT0fFuMTBbSj3m4JP5gxxJb2XK5dVCylCIJ01Q2M
         +Vi0D1VZlHg7mockp9cANcscUvMoNBBmCRzxodLO1jDiFpsKVPBVD2bPuxs8RgeFm2wk
         0fRrUAnk2caAZCbBg4LFQKgJODWUcRTYeB8a3GNyNk+nzp7elVhbHLhoPTSVbM14Z4nh
         GxVpJPso5e6AGscvDCm5Xgnb6bDmnSrzkz8LeK323PL37FidNf2GlWlzcokBwRPCAyLQ
         3UQA==
X-Forwarded-Encrypted: i=1; AL+hErH3qTvkempB00Vg0PlWea+2F2RX7wiSqedFhHKXxkTztKu2P1ECoGqfwwzl1SENgYRKhex8n2G0Bx+Vyus=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zMfu8h0IzXZnkHpgymjTFizhKAgf5sjJUrQa+yRMeKrI27eww
	c6lexp9gb6IkRkUXTr+wxbxyVsBQy2UbVxs9XCdryQfiuSpu891BHfdwWFec3++Z0A==
X-Gm-Gg: AZFdTZfwpMqRc4jCNyHqz5GUh5Ov+WnDLQfERCOw4racTKQ5VDC78P/iuSbAzC2LTKQ
	KdX2LEDeM0zNhJOyQYKXwjfPs0YyAyeBmgOLbl3ZRy06EbXdFzGJpVh7NEIZGW9/iT5ZMWSqyM4
	3tinx/IHdTIdZla8hm//Zw6PgKaXhLDAO6a6mUAn1ren1nxQpLeMT0/8TSOme4uu9yszCFsMHOU
	h4y9B8LKrbFN45/E/TfALEj0gFyBBRSP0ZZQViGINP9KPyjmAn/sZxD+iqReJiPMGiYqd6wyAU6
	p2OzCUelAMbR1oR048T+yBinvNpnSEZxHCbVZ+r0BtTwVkDRmG9Ypq00urPGEe/paK0rEEuSWof
	ZHfDr5JXBWWckTkdfkw/rwbkbXI5YCY+t6K209BR5KKP9ueKG76DigUaD67wf9nEa+o61FsVMgQ
	nomQSu+gx8dzDkGxtM1Pi1UAdVmglBWsvan6iq95TA/jz0N7QAG1daG5APWbyFAEBnWFUI/tn7r
	Oh+iTho/VzGpkT00DPxHN0S6aEprFzE7VslZ0HQm9mkPLdaMPqIROh91Lhcf1Iqm9YIRWJAzm7E
	2FaUJ+1BsDKm4bfMmvPV9VsMKVJVlCRsPNScPG4xA82M6qs2O6klPoY8dH00YPOcvEwamg==
X-Received: by 2002:a05:6a20:b72f:b0:41d:5428:4e45 with SMTP id adf61e73a8af0-41d54285f45mr1928814637.28.1796866413947;
        Wed, 09 Dec 2026 17:33:33 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:663e:40c4:ebf5:bc47])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746ed31fsm2280957a12.10.2026.12.09.17.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:33:33 -0800 (PST)
Date: Thu, 10 Dec 2026 10:33:28 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred
 compaction
Message-ID: <axoA8280qlc5-gcN@google.com>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <axiIkDkzZaxRyK8-@google.com>
 <axi2jKUf0NQkPjeR@google.com>
 <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com>
 <axjegZk9ga61L2n3@google.com>
 <CAO9r8zPWa6_V54YwrpkJpz8KbO5h8FnNPRfj8QuqLQANc+cC-g@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAO9r8zPWa6_V54YwrpkJpz8KbO5h8FnNPRfj8QuqLQANc+cC-g@mail.gmail.com>

On (26/12/09 10:19), Yosry Ahmed wrote:
[..]
> > Sure, I understood what you meant.  I need to think about it.
> > Primarily the concern is that maybe a completely different
> > sysfs path will require some SElinux, etc. policies changes,
> > but I know nothing about that.
> >
> > I am not opposed to the idea.  We traditionally had everything as
> > zram knobs, but maybe we can fork out zsmalloc-specific ones.
> 
> My main concerns are duplicating the knobs between zswap and zram, and
> if we somehow allow another backend in zswap again (very unlikely), a
> zsmalloc-specific knob could be problematic.

Sure, there are some benefits.  It's not off the table yet.

> What if we start off putting it under zsmalloc's debugfs directory?
> Then we can promote it to sysfs once we hash this out. WDYT?

I think many embedded setups don't enable debugfs as such, so it
likely is worse than new sysfs path.
