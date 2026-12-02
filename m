Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238239;
	b=xEAond4XOxHWqCVDBBVNYdiExECtaOKmEXbKFr9NB3g1SRcb5XjWM75sxnn5FO1PiC6S
	 8BAzJ2droBuvgALB2Jtw4sm4tDce2XpiYmZ6/448A6xbn642Ry8DEdp7A75aMmfwnLXi3
	 vjDtDfAjqo0ypORkGgn9XnLX21d7t1etWMwAZOcEaXjGhB7WuD9fVkRI4Ca1K0kiEnyH2
	 Ef01SVJeursh8SNw+KtUo4Hm/w9WIPB9M4MbA5oMI3bSHKNRa1s9xEA+bI+5YYnwSweX/
	 cw8vyV8b7lXhtS4bUwPWyAvnmwFCbwEgJoZi63aBgz98oDJzIuxv3wLzGClaxZE/Ylg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=jS4/YZazaEEtgNDlZRE+wVf6LJHEbfl3hEmHrmQMmtw=;
	b=d6tEKZGAsl3qq+ZcTIdYzg9RJQswRp/vkUevH0R+h7W4M9RI/9HMt/mGGs2YPEP4W6oV
	 I/bghCzkmHCNJqaGkilODqvbrX/wwwAzK47jWt2CjVmuq1OuqBMwp7VpAdTxYGSTF6o4M
	 L4x/shsxxY1Lmb+YyUwD6PESoWgxa4kHqEmeuq/nIiHii9PkltKBZEsSBDpRf6k8LORdA
	 FVfzayJj55KyF3LbeY2QLx53BCoFp7nhRiNOX+ZZUTC9H+PCoIoq9UZpHCOQK5r8Naf9K
	 wj+xbThmzTID1JC3p21HT/+XKULwJOSlonWjFwhlXHhQ5OFeJxrvjPfX2BcOg/vizKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JBkpnoxC;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C9C606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55C9C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JBkpnoxC
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50e26763a4so1347320766b.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796238237; x=1796843037; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jS4/YZazaEEtgNDlZRE+wVf6LJHEbfl3hEmHrmQMmtw=;
        b=JBkpnoxC/exktxzpv91AJDOTDnCRlRkILpogSw3WudfUPO5gKNVkXxGcaMrmgY0DRc
         mmFiHwpK5c1Wm7zDhMHwbFxYI2tp8jylX1GaHo6XC32eKm/u7DdpB9SB7VexWaav9gJ8
         Qn83HPcKGHVlj05luuAhPwenCYOQM56wQN8aj2J9JER9DwL02JLaT/ETtblZnaEQ9tqG
         7Pys8G+HiudsltdGNzh+/6KuQsW7QwSdRT+XTS0kEW2bwhd9UrEADIvF4Z8Ch2RNNJ9v
         Pgxoms7w/uSmU7Z+Qf7w2UZu/mkZ9529ian2qFzEdC/MnaAJqazobIZyJwNfXTWeljr/
         88cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238237; x=1796843037;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jS4/YZazaEEtgNDlZRE+wVf6LJHEbfl3hEmHrmQMmtw=;
        b=yeaypxX6Sg23v0mN3vVG8hJQn9JPJvCLyziDyrc/TPKfRyLUPwHlKhSD+b51yiuQKR
         +kc+hZujFlFh2wV9fb3695tK6k90FLUsI73mmz3hd6ukrAmLJ84qwGcuf/HgxAIqv95g
         aeJ5KZn7EWW6Y31JxzpHuxzA4pSH1c+EvM2oGOFaz8v2aY32e/q9U+xdEhzBrMIarYUu
         fna5bGHY174HjS44x1Ubu+t8PR1lCzx8LmfLxbULZxoTPmU1aIt9dbAHCID/A6AldA4D
         9W6jUPkTe+j4Ut7ScBgU0BMFDituaLS9X42veK/XjOR8PhKM2qIg5CG1x5v9YUYtWevB
         fiQw==
X-Forwarded-Encrypted: i=1; AL+hErH1dmGLbbX6y362J8q8howGIwxskguoiRrMoQgSM4uGq9AVf9gq1mwS9qRVf97IvQxFus8jb+PVAlftXwY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mnDKX2ap0b0unjUM4smsBCzofPgCMS6rAQXANzH9XXSA8CMBT
	SA4ZJSnSsDR+Busz/eyPGqDSWg6h749F44Ut3wlMlDPfdu0Xi7YP5eeABUpPReZDlr8=
X-Gm-Gg: AZFdTZcLPz3QLvNybUAO1cr9x2RTTsoPlFKoCjQbSnhbwe7Cy8Na6DQfP+kU4evZaBs
	7d3EnnFW7GqyanaWVOiJMINA3UnVGNHJHvMKoHr3Kgdr9ft+QpRz/jzvINhxc1YpBfwmYp0UcLz
	Uv9K0JawgiYeESEYo6j0MJJOHEd3yY2UMUcvMPyjHsQJY6M6wtVSTy2owvG74JEJhQ7HWw4+WZA
	Ztnm7A6pLusS9MGUymwDZPMzIQVWQFUA7WG1T3q41a3lwom5c9BsIQaMOc/V7WdBe7yKcIHYKdH
	FuGRgsKffZ856J/WMk61mkzfkkntJOC0S0H+KKKGRXag1IZFegbuXfpiG/edM4fmTV3pNYFWgro
	DFroIyJyJgouLi4wWIdNmaYEV4eIXEDmvFIxFb0IRovOJsZKfZ3nGjTtCnTaZhWgTu78cCT6YEe
	mCGFwukMYmB2luLd3kAlZV8eG7m7jWCSbosFzjNNiGlJh5TjGg+gbeP4tqwu+u/MHpKknI8RDPM
	7KIWdUxOjEuunzKA2WQWad8Ah2g/7q9+GowYhUMwG0KgtNoTRAZOfvnMCRUwe6e3eeOGoz5LYDo
	2+wkVEHWcVVaPKUUmnpzL6ckOr8/+kHnT3ZliFUG9sv6Uv6u6pZb2Ri99kHt/Hnvf88XmQ==
X-Received: by 2002:a17:906:88d:b0:c49:91a9:c7e4 with SMTP id a640c23a62f3a-c513ab0430amr2323916966b.27.1796238236837;
        Wed, 02 Dec 2026 11:03:56 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1369261966b.53.2026.12.02.11.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:03:56 -0800 (PST)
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 05/10] clk: rockchip: cpu: Allocate rate_table before
 registering notifier
From: Jerome Brunet <jbrunet@baylibre.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Thomas Abraham <thomas.ab@samsung.com>, 
 Doug Anderson <dianders@chromium.org>, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261130145138.GB90630@joneslee-mac.roam.internal>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-6-lee@kernel.org>
 <mv1weFx4Tu6q87HJMrFzKA@sntech.de>
 <20261130145138.GB90630@joneslee-mac.roam.internal>
Date: Wed, 02 Dec 2026 20:03:48 +0100
Message-Id: <179623822878.3767986.14190863098513127419.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=889; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=rbwLqRBFMNU7bcPH6+54Ny9ZEAnfGMh8E4lR+27hYKA=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkC2VPtgiNfTlbLP5Qp0Cn85k1zrqHAkZcObgZBldv/v
 Eze/vpvRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACZyhYORYUWm0sEf+uf0Dep7
 vmrZijPt/9R+lmfK45ux65aksc9WimX4X3DvxEWemTv8J3CdY1Bo/KxTHMe3KexepVVWrcd2r7e
 /mQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-11-30 14:51:38+00:00, Lee Jones wrote:
> On Sun, 29 Nov 2026, Heiko Stuebner wrote:
> 
> > Am Freitag, 27. November 2026, 20:25:29 Mitteleuropäische Normalzeit schrieb Lee Jones:
> > 
> > nothing against this patch, but it's interesting that sashiko did not
> > notice that rockchip_clk_register_cpuclk_multi_pll() has a similar
> > pattern?

Those and the other pre-existing issues can addressed with followups.
The rockchip changes are the only one that would normally go through a subtree.

Heiko do you prefer to handle these 2 changes yourself ? it might be best if you
have other changes for us in this cycle. Otherwise I can pick this up directly.

> 
> I have 59 clk fixes to work my way through.  Perhaps it's one of those?

Awesome. Could you please group those by SoC family for submission ?
It would help with such questions. Thanks

-- 
Jerome

