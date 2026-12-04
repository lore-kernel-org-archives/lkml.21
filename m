Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796368912;
	b=O4VuOqRrlEZwmq+7A2fyoQhPu66iZLL7E31IjQIe5KgNLjH3rwd52U1NkB/b1M6SGRxY
	 x7JyM4DSE3lebWRS/1ZWxOGEPmh0+zMgLFlP2/52e2gpGJbzHtV0LlpBV73mpBB2hS3Fe
	 3/39kXzJRr2KWp128L6HYEJ66kT9pX7knn7jdFIGGvQzoSrGKz/gLaUfMrxyQ0KzUXgGj
	 OfNLDMM4f2pnxnfFr9Y3M7h+qUzf+C311kfTCwIXEZ7i/OLB8Wa+IQiW4FFI7GG91gtuN
	 v6i+g6hPHVAesMv/9B6/kFPfpfWH8TnnxBCM2BCzKodRJPeOEa1sa1iHzXBbWhRg7cQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JOp1BtpsWboOjWE9t/1Ml9G3n/L5uxCHTXkk2UV9OkE=;
	b=KL1Dkfx84t2CVjoIdITVGcvRqxhL31PIRzFdnZ4azxhVvUKSWxf9mnKGYmHI7qZY8t9C
	 zQ4yMnXF5aROrkhGTRNeF5mGFQ771paft8scYrPAsCB9ihmtqcJRax2Yu1Yl5xt+rgcCc
	 hXHmUqmx57vekCtafzj56lby0oZFsqbeWvjYfZR0+s92B40R06HCmRq4K+JSLsEtCDrg4
	 ngFMVHgPiwMhv9XakBSZBEqOvMKdqkc3K40F2b68dULV9dcOxb8Wp78uBMhWGK1x4RqED
	 csCyu6gki3QFtB4BmyyYjj1w2PYPIkQM9u3BMrGnzhZngbYmc/oZmumsSl5Va8hB6Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pppi3NMi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B412606A682
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B412606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pppi3NMi
Received: by mail-oo2-f5.google.com with SMTP id 46e09a7af769-86203d56413so114484a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:21:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796368911; cv=none;
        d=google.com; s=arc-20260327;
        b=J7dW/84dk1mRKBX9Q8T8sTRhedhcYImFcAQdKTwHLUN3soHOCXY7ttm6xiqh2AlSQH
         Th4b0pZ+JkM+/mCh0kQCi2VtRefTTkR0yTR73wGzU0+ysS95Gygc/aTybsgwLy8lSfGF
         RSGH2xt4xMIfkNfgsffSi5YK7Z1PeFGjKyVbPNEs4IOc7/HjtzVVYGO6s6iUB0el9qCz
         Cc5ySIo/iDchlLVyp/392t00EUG9mOrZxc0DNOx2Czyawvdfa8dFNpN9dYffxclIcWDr
         KmCrU1j3NGsCZ9Y22/z0N/p0PG2iQhbMw0GTgTCmXjJBU7WWVpZyQ46wPW9QPaquU7RH
         NBug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JOp1BtpsWboOjWE9t/1Ml9G3n/L5uxCHTXkk2UV9OkE=;
        fh=ML5WOlNFYKP1gLT53Es6hhGakqhgV5KCa9vfqtHeXM0=;
        b=hux1UoCNYHlnozyXal2OPT6aNxOXXdZ/vKerkCsP3/BGWExqi5swCSTBoQoPlB1s77
         Q4M7V6h47oknQu21pqjmX4gGZqAN5ob4/70CXrFbSgk+K5vg6FUTv/JPgAJjTF4h7c4v
         F7gjLAWOdhV8buAJiLcfAXbn1LFWAscNZ3H8FbdXeKoARW+uKR497b68ysMYYJ9yLBp1
         CYxcuaSyIx64sB0KLC6DaEy8R3y0CI2UY9ONDmoK66GEyqYhxbI+YHOJnelHVHyWn+mf
         FZxNuKgAQaHZNHfy8MEQJCxMaKwTP3eEccUG8Xi+3oQtONjIahe3Hf2Imt9TR9dnHuN4
         t+Hw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796368911; x=1796973711; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JOp1BtpsWboOjWE9t/1Ml9G3n/L5uxCHTXkk2UV9OkE=;
        b=Pppi3NMibBwfecw8vtHsJdxGFyZdBYzxCyi/jdp8MjMAKdwUzA7Nhup6a7GY7jFMrv
         NQANCqd4hHFynes2jXGzfTK8OJYKvZz3u4w8gbtnV8yLY6Hm/TjzLs2QJ4/U9C0cLJwD
         xyGguDm591GJR3iitavhqqbw3YmhO0/vbkpYARuCb5cPEzBvj/KI4wUeQoBZ/Y3nOo7y
         HTozhlaRsBPn4Pm2+xe21QfYX4r9rVKtAkIzNIJ2Nep7L2IYljGqg0ivXiThNeN2WAxH
         AAlvQjvAPi7pSghhIaY+XhEBEzxEMzORNuoqhBbPbfS7RwC9nq5ufCP6VgjOlsB3ehKh
         saWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368911; x=1796973711;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JOp1BtpsWboOjWE9t/1Ml9G3n/L5uxCHTXkk2UV9OkE=;
        b=SiuDr6aCr3FvoqVH+QqNOnR6FH5Sj1oHLBMvdaEoVIdfXiK+809sXB3OEa+Jm8HfOj
         u4/7JUIjrXqCD8RRKW69bCDZZlmYbGJSQAJnBOElyh9q4zUpnARWr0z9vS3O8OX13Zbh
         e/jwwp9tvvii5S1G0W9IMVlhePHz51mNgLh/t6AApv5Zvjzs5HzXCNl1zg/9L52VA/O7
         rLlLoYzz0vsdFZjz5J5B3CFKxyJjjNsYpQMzzEbaH0vls16j+O572y0t4JNHYqAZU42m
         r4N0sSWAwqy3ZXp3Utb5YtpBAMEu7DywXZvE/tuC4v39k/SbHPbOcUlVjVDjpuqhkv8A
         +qIA==
X-Forwarded-Encrypted: i=1; AL+hErGodhqiraqN0NtXO0JUaE10kiD22xzmR/pQIky4m0PK9ri8Xo7sN5xbJe3uFM4/C8vtqQCyN6WAsW9qPKI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9C0cidPMRvZZCIdJ2seGhxfqVH4pc5Ju4urh2o3boukxCwSJUu
	6vnSdy21o2RKMM+ySLdhdsker7Ur4pKNG9aT7PdU9k0A0DTHIDtPud9jQoTGjliFgKpwTc58/6C
	5sSDKM9in/laUFHp7fZHapoLUkm4KFF0=
X-Gm-Gg: AZFdTZevacVtlUsSXyztpBMlZg5sL8RDBdT25yg34J4W4jIwUvWRETy3VJP5QJjoz3Q
	EVNCY7ErQ/MPBF6Kh/fEmSWsABeT0vDXhjtOaAf9VHifi2ogkVF9JikUdyzeM6B28Y3EeU0HsdQ
	UojhYEcju22Msc9rT0EieVKbjZJ+DLIgQ2ECVaxKgdN2TiibN4Ny6rOs+tg936ND7H+yLto7hhl
	QU4fP4fCeBFELqdol77Ck08As44RjKmxJw6Xq2Q9rb/YjAGwnsV8r8hiEZW0ZQNjDp7BnfScN7c
	4/Fw7KAc4Hh168LWYvVxYLhwXBVt8yyifro+aRujSKIQJoLNJ5j+u+WW+vW+ytnxycGx8RpiWf5
	JaqlNtneJqiKU/j3DHTm2XwmYUsIpE0+1LPWWIjoictPW5YdKD1nQ8Ytg16KIh9oBD8bX8QP86u
	YC6sRgqTxnhalfv8xWSX8G6Cd0hugWE427Mo8pW/V/Ulssd1zqUuwR
X-Received: by 2002:a05:6820:810:b0:71a:de33:922c with SMTP id
 006d021491bc7-71bf205e405mr904566eaf.45.1796368911128; Thu, 03 Dec 2026
 23:21:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029225856.1173-1-dennylin0707@gmail.com>
In-Reply-To: <20261029225856.1173-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 23:21:40 -0800
X-Gm-Features: Aa3M54oCQPAFos9hBYQbbTQUA0Wo_d3tW96EZq-mZdSAGK9_Ge0m51PWVemy_zk
Message-ID: <CAGEkeHfdA-nBfEXQyy5K463N2Q1xXwfnQBrz6Vrw2_1CAOcTuw@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs3: preserve colons in volume labels
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, xfcyhuang@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Thu, Oct 29, 2026 at 3:58 PM Hungyu Lin <dennylin0707@gmail.com> wrote:
> With the ads mount option enabled, ntfs_nls_to_utf16() replaces an
> interior colon with NUL. ntfs_set_label() restores the full length, but
> does not restore the overwritten character before writing ATTR_LABEL.
>
> For example, xfs_io -c 'label -s Backup:2026' succeeds on an NTFS3 mount,
> but the label becomes "Backup" after unmounting and mounting it again.

Gentle ping. This applies on top of the symlink target fix, which adds
the parse_ads argument:
https://lore.kernel.org/ntfs3/20261029203457.59990-1-dennylin0707@gmail.com/

Could this be picked up?

Thanks,
Hungyu
