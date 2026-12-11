Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980695;
	b=lM9aYhYC5MicCXS7iQ3FCah3rwqqg4uEAMGSQWu+cpWFUGgKBmsA3i1j4WkMBHBQDdDe
	 l7AKLnliW8sfuVq52UmjeYFi8vtI4QkeKcmwT3gDa1hBm06Yqj1d1i+6PNXJRaaFlwnXo
	 5biWy9V9wds00SGuy2tO8dZxW/Qw2vwBFXVlyyRW39YYYFEYtdIMgRITPwWlCSTCKOX0S
	 CJfYs3Ct1yZRh1uwYVheCLFk2NTeHIiTUuK5d1X4InYkwOVfb0n63LS3X/Wz1rFdDPiNM
	 zRMZKs93QLQbW2CUBRZB/blaQQ2GXTClxQ3Hq9afJ8YiVH4O7SYPgMf7u0GMa0RcyDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XfoHUNY8pt1nLnx7lHfgAnDRePYrXm9KCX2OgfQOjDQ=;
	b=lAG+4SjO7krQd2AqURZcBNbgLECK7NfiNR/JGgKEnxw68IiP1nWMmUNOQNXE73B19m8m
	 QUZwc6wYIvP9mRbeFdNs0Lfb6/1TouIjHjzHjqUzZgEjSSfFddCtGYgKsUudsWc1+sG+L
	 EkCmIHlQO+TBiQC+r+IwMAsSx0lhjdgMf/XBOtERdmDQ2iVhg8kueSQUQoL/NmM4Ddk52
	 CpRhkjOymUgwmtTVdwFm3b7qXsNkEu6yf9XPWTZeW/O0peAwwdLPJqtErJ9kYCVg/nae+
	 uKR0WF3SscG57ELfjXJlcYDNiqJb5qBcqJ1UhYPW5lenClwznHW/v9kg7uFC4YX8mhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gW+ZvFMt;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C2B8606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C2B8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gW+ZvFMt
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc23a9d3ddso6008105e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796980694; x=1797585494; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XfoHUNY8pt1nLnx7lHfgAnDRePYrXm9KCX2OgfQOjDQ=;
        b=gW+ZvFMtz3PTOa+HMC7lzvk7uXHCh0fXQmlEQfKWZPsQbg/32elJl6pt0PhGJK7Yv3
         hFfZyWuvm7k0FA5nUbWZRPZaDvGgzyvSAH2Ye7VU45rs2pJpPYtrGvRoQPOz/u3XVbVj
         Vvm/aLCgurkb0eGBDKV482BQ1Z/jaRu8irUhmSCKGQCUyT2CwD5VSp0CyffMZ779noZy
         OkdGK6Y7YeiWZDy8qAIS00GtIdvhQhYsaqtxgE2x+Zg0KfrEV+6Yc5TrPEYbKRKQygCD
         ln0hGGTt0eAeUWOncUO+xCTYANbbkSNMTYuHwLxjiGj4R78/U8jw64gU5huPre2esEEa
         ZgBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980694; x=1797585494;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfoHUNY8pt1nLnx7lHfgAnDRePYrXm9KCX2OgfQOjDQ=;
        b=AJPgX0PoGKCpcfQk51QSwO6PhDJ0AS7uLSW84F/rXqOIZHfneyLpRlKGMMsbCFqtkp
         61DoffJVRIy0hCMz7PYUc8OJaXYYTZi+rGTm5lryotGQMT1xMMEHus8Gl3RTdL+rHtCN
         JgpvCDus0S3W68ZUg4XsVQQ67yP4NtZ441f2mQkElmR0kt/taSujBc7jHVIdAG9Bu0tZ
         DBCsZD1ILnmid93hi3fySmiOeHclKAAgktbY0As+b3ua7PR+efndmyQkcLWAI816RYDG
         OW57U/u5Hox4pcc7DCRPe/K3ujt6BwlH3aCr36TIkBz8Px0yf3qkciwnEkrgwcEtN/yn
         ZVow==
X-Forwarded-Encrypted: i=1; AL+hErH3ClKbv6E1qfJAOMOyphb55BS4yy1xanf7MGRHGzMWgxsMQyanmRqC4M78AiLxadu5i3oUaa960kAxiIM=@vger.kernel.org
X-Gm-Message-State: APuU4Z91R0hrUxj9Zy14F4H2AxT9JW5aG/tCwvoBkez8jU+S+09QAjTh
	/C2zG7RGr0NV2A9ji52eLizJlXCdCQYkdaEs6XC6K3VLnHL/JzDvZ/AtfD+iTPuBg+7rDqOx+hL
	36BOfgc23XxPuqGf14g==
X-Received: from wrbt15.prod.google.com ([2002:adf:d02f:0:b0:4b8:8528:facc])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:45d5:b0:4a2:1612:637a with SMTP id 5b1f17b1804b1-4bc27a12e06mr37259605e9.16.1796980693503;
 Fri, 11 Dec 2026 01:18:13 -0800 (PST)
Date: Fri, 11 Dec 2026 09:18:12 +0000
In-Reply-To: <20261203134353.528455-1-poilandgginchi@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203134353.528455-1-poilandgginchi@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211091812.81494-1-aliceryhl@google.com>
Subject: Re: [PATCH v5] rust_binder: unregister shrinker if binderfs
 initialization fails
From: Alice Ryhl <aliceryhl@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Shuai Liu <847807867@qq.com>, 
	"=?UTF-8?q?Arve=20Hj=C3=B8nnev=C3=A5g?=" <arve@android.com>, Todd Kjos <tkjos@android.com>, 
	Christian Brauner <brauner@kernel.org>, Carlos Llamas <cmllamas@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 03, 2026 at 09:43:53PM +0800, Shengqiang Zeng wrote:
> BinderModule::init() registers the Binder shrinker before initializing
> binderfs. If init_rust_binderfs() fails, the driver returns an error
> but leaves the shrinker registered and its list_lru allocated.
>
> Unregister the shrinker on this error path before destroying its
> list_lru so that active reclaim callbacks finish before teardown.
> Return the original binderfs error.
>
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Reviewed-by: Shuai Liu <847807867@qq.com>
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Alice
