Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798108;
	b=T/Jv7ybfl/4L6kkDM6xOPDPaf8CiWfB4ptPpLWfLvO+LRx5TfwMZfA6wQMj4HL2rzQdf
	 gWlPzXwEOv4NQJN8U3rKpmsf5+spTvModD1GbN7ljIiutMpn+dZQe8/Hz3GRxZLb2DL+W
	 KjMZRS4AGNYtwANVwTOpa2x8eyt70sUZccy6p0qEWEBVjBgGeJcO5feZ1X0KLM5+9m9hf
	 FHVhZrWYJQZ1hyEs2OrBfCSIiZH+uyKoRxFTaNa7LQxg02ev4jxBAIWNC8zfrTMqtbMRA
	 qXFHgsslBfWm2jHTSq2JTajCoc7VhzS3myamVpeOUtyVpTiLvN6Pv3pXusl+2ML9xJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=eriL7YXvQpC6TRuFV3OR4ufI85QFBkg7TXYGvaULA3c=;
	b=ILzlWDfXCIhc2httREIQ8yaRGrsYiw1IRN+5w9h/q569D8uhYMIBAabF7bwd5tqt1xd8
	 V28s8uBM0e9uDoZl4gOJiXKT6bUL2f+EBqMz+EMcau+qMSdyvUIFTjWCTKkr79uPW17oO
	 BoPa5gaxDyICYBjLZd1GE79DIs6JQELf6VwJt1iMSHbKBmzrAzl9XWx56AeN0WRAaaJGP
	 8kLE4YMiqSmfCMID9NMvS6S3tz0kz6nT6TmZFWTUUMj96dRPkCy/q5Vzom8KhTvFLSnBH
	 +caufbMVYysf84eRVYV+Wji32nJQSvL38Uad80crEwlOgmpaxKO2m4P6Otsj51jeVWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NOrYcj5q;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286F8606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 286F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NOrYcj5q
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso465386f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796798106; x=1797402906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eriL7YXvQpC6TRuFV3OR4ufI85QFBkg7TXYGvaULA3c=;
        b=NOrYcj5qlL3a1PPNo0IhkK/T+X4Rd7dS+ZHmcsORjd9VFelVJsYoEuWueiX0ft4DC3
         gFZe4cQHRSlVTwt+EVK+EBSKRscSEe2KqWargzXqXVEm2wF9jPAGhOZUg4BPa0Nx6wAd
         T7iCXuW35Ywyi0cN5Qa/OQGH3c3paJgGEGBf8n1I7XEnliQFDf2dlYaPI93cH7pLZpN+
         90cxLd6krTFIHCZ7fmhsheQeRXlXmdOwWVhAtXwTiKIDtr3IiPR926tqvIiE8LAzN4H3
         EoLg+OLyXw7cLvUZg+xb8V9stat4X/IFWWoXmP16Z64zUqAKiw+wpFd2csofiMOS99Q8
         LVTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798106; x=1797402906;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eriL7YXvQpC6TRuFV3OR4ufI85QFBkg7TXYGvaULA3c=;
        b=klKx9XQZVQVtU/RoR4WxFw7vu0OkjNwoAm61rJV9uUILkgLlciZ1fLvnmALINoSKST
         PvVWsF2HnKKBw6sfND93t2FycMrVo20yUbhTbqbiZl1HE7s/lvkZs1u1l14MNCsEV2qc
         J8wxdvkyJWH2FJWwI7+euQbQaoiB8IGLMSxf1bFFYbNkx+eNFXvqlnN2NqA/AVIJiQYm
         rrLjUn+XnsK72uuZ17pvgH+G3rGzNlyRK2sw2CgYvLlLLWAKDj0B0sRZA3qJ0cyMXvK2
         Pwj8t1ynfNcecQdIuY82o/pa2pgPageYOa3Kc0sCZ5cTkjvlmacg+DEgdxndhc3R/UwT
         1dfQ==
X-Forwarded-Encrypted: i=1; AL+hErFslZkzSu+cbijz7iXRgB8f3SD8G8b0dorzfYSctmBnqzOT6HyWVl71DKEhwMeyREeadshgJLMdloKyxx4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+S8yt+uX1dMwV6skIcQ709C+TqYVOBiKO9JqLG4KT/Z3iKreHN
	0dODw88XI2IofraDsJX1ARqSNBFgyayxf4ymgtdi/9wTsak2/c89+1w6jyK0SnhErn6EUKTUXwd
	tRTan15TWUvxpxhs2EQ==
X-Received: from wmjq10.prod.google.com ([2002:a7b:ce8a:0:b0:4a1:7a50:46c9])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8b84:b0:4bc:d9d:f46 with SMTP id 5b1f17b1804b1-4bc0ecc56afmr35987885e9.3.1796798106416;
 Tue, 08 Dec 2026 22:35:06 -0800 (PST)
Date: Wed,  9 Dec 2026 06:35:04 +0000
In-Reply-To: <20261209015319.1395201-1-ivanrwcm25@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209015319.1395201-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209063504.335918-1-aliceryhl@google.com>
Subject: Re: [PATCH] rust_binder: return ENOMEM if shrinker allocation fails
From: Alice Ryhl <aliceryhl@google.com>
To: "=?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?=" <ivanrwcm25@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Carlos Llamas <cmllamas@google.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	"=?UTF-8?q?Arve=20Hj=C3=B8nnev=C3=A5g?=" <arve@android.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 10:53:19PM -0300, Iv=C3=A1n Ezequiel Rodriguez wrot=
e:
> Shrinker::register() turns a NULL shrinker_alloc() into
> Error::from_errno(ret). ret is still zero: __list_lru_init() already
> succeeded, and shrinker_alloc() does not write it. from_errno(0) is
> EINVAL.
>
> With flags 0, shrinker_alloc() fails only when the shrinker, its
> debugfs name, or nr_deferred cannot be allocated. Those are ENOMEM.
> Destroy the list_lru and return that.
>
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Iv=C3=A1n Ezequiel Rodriguez <ivanrwcm25@gmail.com>

Thanks for the patch, but this was already fixed by a previously submitted
and reviewed patch [1].

[1]: https://lore.kernel.org/r/20261128153529.143070-1-adhyanshverma2010@gm=
ail.com

Alice
