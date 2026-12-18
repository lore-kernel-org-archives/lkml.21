Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591322;
	b=uicy5NYZCLYLgQBPdOMh2CWnGY5xdT6SuG8SVzXNm1g97Onth976qrNKJZk9n4Q+dl34
	 euI2FH6wuTtuLMl4zjhOS/xNozd29Mv8rPSxjZem3WR0YoqYUUHeaQ18DXR968PSjKxi8
	 NXGWZXESpA+9yWFWw3fzHCpNdXkM69EhMK/Kbdf8kLP5E+ftOTV9hHrYgx57QhZf/n3Ft
	 JQg6A/UTPcmWNtCEYIf3tPA68W8y+QMZ6Hg8cI9H3K58ZLTAT3NZCkW9QxnpTc9wDHBDv
	 IpHTk2EMZ2a76UB4J/qeeNd0WlUW0CzB2yfUW2SaVOZ0C2oSd0efrCjIN9J8Xymkqcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SJAF7pv7TwpXBR2rmdSayCBHJi/lGES+7J4PH2oGSGQ=;
	b=lHYetGTOcwFGcsPzpe8nXaop67aEX0wGH7rW2GaBS2Yw22zHwnL7Qxs9UYfWVCAjAiud
	 JzkHiT5woqRfsTnfW9lvGD0m0kb9RqryrAc906cRDBBi8wfaCPQF4Mvvfg69PYJbj4t8Q
	 /rFyrPoYlJn9DXZ5Lf4MglPtuuBmOeSXJXEw6QN/2fwoW5vhlWSwNXuZKlc284Ry5zbsk
	 WD0gKfdTcwuVJhl8sZ4e1AoSglgllakfiSPRKxI/D3QyykNLjDXJvXFHyJU5gCldCxs7b
	 x8FlmGJnP0g2yHBSRJp+Y7VP6IhzA+yAMnFKWWTW0u3e1g8vyBXNub3L8bMBe3EVx9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JlSH5yo9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F12606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F12606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JlSH5yo9
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so10663445e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:55:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797591320; cv=none;
        d=google.com; s=arc-20260327;
        b=ZYoOGzJKFOUp9X8VrvQx53rUgrTRfCGPAfF8eJodPGjUtUNLhboWuwnfUpSrWZQuQP
         m1xDhzQbxYAnY9j2ChSuDyQosIKfFkvi1P3CP4z0U8Saoxdtguzc19aT5KrmT1dkUeNR
         TX073YYhTi6MVaqSwmU/t8+na/1hudbRcZ9sdV6v8oQ+DJ210Xl9Nd/xNZrGFnPE58AE
         t40Mv88zf84RAum7jCtFFfgfstZ0FwEjueoIGU9pDdbVc2bjEhluZVaGcxxb2Y1qFITG
         3DVDTUX7hx1ObUkHEJXn63KJ7xU+mEHYS2Zd5YLbAKTWiTEE+v7KeMfTxSpVn0BTWNsH
         8/OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SJAF7pv7TwpXBR2rmdSayCBHJi/lGES+7J4PH2oGSGQ=;
        fh=Hg2WQJYoNUro71Df+EL6yIp09idMdVmBEFoTy+9ToJU=;
        b=N0/twwKi8vPr0d2pE+CoYL714DDQUIFV+68jPJKu8PA8CQGYR8LbdJDI0KNlOkit8H
         FXPC8n1n8XYrW6lYXEK2rFqJgdf71zc7Jq5bfmG7ntk5w26oB3th2Bc+1Zdu5oses07o
         umBIIIyZbP8NEsBCM0hXFOWIjiYEl3PHp7iKxu/fTd7PmxyY7Ngxt0HtxPzUYDIXNwgX
         isS2DHgsRw5A/iNZrbiiqa1b57OaxET9Q84lmSEAP5PBlXnS9W7a+ZMVk7LxvGEvQtA4
         RD2hdggY3CO5RbzBq3hOLUojGIGjbCC9/hJydpNviiqt+VuC9jMsTAUZsGNqyGyZ1+oB
         798w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591320; x=1798196120; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SJAF7pv7TwpXBR2rmdSayCBHJi/lGES+7J4PH2oGSGQ=;
        b=JlSH5yo9YlHrunXtove0xx+btylV4OZZlg/cBkRoOaRXBHCxtlWrNP5x7+l7ngSuRb
         efUgrE7k4YsRhcF+ACU0VEF2c1/9Sy29PYiaKQYr4W/lvVSNVcEWwHc5dvvOYunY2S4U
         H4DEM8j8r58qINA6AxcskCNf5miyuxsIL3ZsNKN1+eIii53uW2qnebZQ9ri16fv2GP4Z
         o1c+7nnr+M+PmFC9dVmySk3zOKSWK9S59Srv93sB/KpY4rA+bRKXr3DAybpkaGmdDcOu
         kIcsPmNgaOAZL0icdCDMppfOrBYQyBwmGxeIAgG8em45PVCjeBRUAOUfQNrdbiNJ3ou6
         3RGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591320; x=1798196120;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SJAF7pv7TwpXBR2rmdSayCBHJi/lGES+7J4PH2oGSGQ=;
        b=TXsOqDwxYMzDqMfZONw/FIXajE1p1rg980gosyX+NEwqstyfFRX1hTVl4rQ29do/VP
         4M8dDIc08YrfAfw/lWEd063usXgvIWT17V5C+jlb0H6UDePti0cpeCSwd55s2hAnAEEl
         nRPjuxzophbojmu0KULfWgrVEhajrmYSdaatRMMxe/C01EPw0vtrzdfaLYWCfJLRojat
         9vSpUc8hlx4ojfoua1psCbEknPYV8t3AKw8S5XLthvDieGOHh0WDL0JFglI92JxAKMB6
         fo63ihfFuUGlkkiUVLUcXGhSxNPmHprhGnmzZIInN2kZ4ugQhoev2GytUlNxpcJOXEGk
         yvtA==
X-Forwarded-Encrypted: i=1; AL+hErEJqH/iKAB5mQeI/kieiOISVq+UWPQv2X3kV8pm0+FzSLFzODdl5oBoRERt6JEIOjiKkU+J/ZRDcfy3mYA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf0eMvwch+1WvsbFOjDXypJN+38ioP59liCSPbPesIiye+ipyl
	KS8yrtq+8YKsOUx5QeR7+eGnqVg6OAYFa9LzrGJySfxPV+fHUqyTwMoKiao3af1VuY7K5I9vZxA
	/51AX6Lm5P87ol3CmqR+cnbkUeb37wyQ=
X-Gm-Gg: AZFdTZdsz1WXOq3H8lq1/leJSj8fYsljq79FTVduujE9hVdc1QUonY/K59135sfKTin
	BLR+oQAIuh4+ZhGJOoZT3nrlHr14zARNQplWB4QEvxy+OYCF/MPe3xTMCnPs/xMrqa9nLwOtz8I
	Trv3CecleRDvbgxH8XS4dhd+wu04ERNn3fEKN25Kami4erPF6dR9ljeJNrNM4vExA/FyFh2UXf0
	GdTq7TzuQL5OPnFbOfDqiILY/kTJVl47VqI0Dxgg4Mv8Pyodoc6xADgijdPpeSrfOd0VS0rLur5
	Y/1zYMm+/ke1slLgdB/mnQdlYtunGG0RPGwPIQPf2veuruOKGFQuQGDzv7KmJfkWXSLeHkOd89M
	9qWURlhUjqJmLsFYK7lvrMkIjUvKqTgkwUeTlWA4ZeS/CFnmO0vC1y9TfWYrsPFYwb8tqtLIrT/
	bwd+OfrigzVv7xhPsv3f0=
X-Received: by 2002:a05:600c:8b27:b0:4bd:a3dd:189c with SMTP id
 5b1f17b1804b1-4bda3dd1b21mr38459165e9.7.1797591320026; Fri, 18 Dec 2026
 02:55:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204145156.2564382-1-poilandgginchi@gmail.com> <179758821666.3884985.13618926476705991402.b4-review@b4>
In-Reply-To: <179758821666.3884985.13618926476705991402.b4-review@b4>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Fri, 18 Dec 2026 18:55:06 +0800
X-Gm-Features: Aa3M54rmq_7X_lsDSP4fdtkJGe6tPbPIV3W2ZzCYfFCtm_V-zEtgddO85u6xboI
Message-ID: <CAGdLfDcfM-qOm_GpRxUWQJ_UxNqoiJAEvQ6k71QiSeLFATeYMA@mail.gmail.com>
Subject: Re: [PATCH v3] rnull: reject device size overflow
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, Boqun Feng <boqun@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Asahi Lina <lina+kernel@asahilina.net>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Zhi Wang <zhiw@nvidia.com>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Carlos Llamas <cmllamas@google.com>, 
	Yingjie Wang <x-professor@outlook.com>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 18, 2026 at 11:03:36AM +0100, Andreas Hindborg wrote:
> You may even want to split it out to a separate patch: "block: move
> BLK_DEV_MAX_SECTORS to blkdev.h", with a short commit message on why
> the macro has to be public (the Rust abstraction needs it).

Thanks for the review, Andreas! I'll split out the macro move and
address your other comments. I may need a little time to prepare
and test v4.

Shengqiang Zeng
