Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654160;
	b=fQ87rZV7Jz+xxkr2P8wbTmNqQ7Jac0PsS7I4axlgullR6Y+8B/05rpvmiV202jIq+npQ
	 5pOGbmfyiTQs+5mJpR2GHiDA2OodT84lujhjxQ0gkA6Ie9J4Uqqo3WVod6KcWXZdVRyvn
	 YTasZoI8z4Oe4DS3rP+Fx5sywJaNUOUMsu1R6ppKTsK82FDSqoKMzl6EGg9jPSvJOEbVt
	 BxE9WHuR/zUaUCB5335pyCZSoXg1sfJPlF+4czTTYyrogUKjwyg8Y0iezNKH34AOb2q94
	 5iMmSqop4aEbz65S+rJ2EEpVa9u/AFVr/mKpr2X1WDwPHzaF7CMrw4sG81JSDGYunWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=17ApPyJQWr0+kLacEl+c8puVNYcvZ02d+5S+kMA/Emg=;
	b=soxPkDmBoHa3FOngzK/m+WXbmj9m7xqPD1Gbys3HRSk9wSVJUJqVA29nKhJRKrE4FkhG
	 Zh1GJ56dpUBtphikxjODE8yQYTCtRWsWTnSLFTNBGIJGp/8PyMeiOZ1w+blzhuz8s4FYd
	 TzSgYWVZjhE3ruOnMiEUFNrrJ4avbv/hdaVWMttKiTm+uvxOQ+BDQZWX8Y1lh0iqIwtcw
	 /eSS2ik5zxQKcc4CsBlWBQvOrsAimgE3/vByHsfyTD7UYfK5U3XoCjCmvc7EdTnaTo11b
	 98eum2JgbU7y0lXUzUXd9jHiIbGhWxP//5h7nna0wGifW/fFQl1eCQ7AV23hSjLG23Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=BuXyTq7n;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC44A606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC44A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=BuXyTq7n
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55e785b41fso1147649466b.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798654158; x=1799258958; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=17ApPyJQWr0+kLacEl+c8puVNYcvZ02d+5S+kMA/Emg=;
        b=BuXyTq7nLwljwY0Pk6PEwj9p/JCKcApn/rE+V7c/vcFiLn9/3GsI1NDTwzwh7H+J9s
         Vy1hGUs1bK+TgQuCzSYj9LfTUg+SnEq7TgH6itFuI1n1cLh01AopaPUWwuN3lxukwexn
         2/jeN7BewdjjL0MdWx7zyZsZJxmdiIlIW1nw0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654158; x=1799258958;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=17ApPyJQWr0+kLacEl+c8puVNYcvZ02d+5S+kMA/Emg=;
        b=QxCchUKqlzEmqCDZT6pUV3MSUEvyzDSa8AURlOw3GWK9TGFSSvQX7Hq5ZhMoHHXfdL
         VCypcM26fABN83utWPoDUoc1wtriWyJyMKiBzIRkT41Y9iUzymF0bDRUl33HvFiMmmrR
         H9cS6pRVQV3/XnegzH/5+ZvA+ZLeynoiR3CdUVE4YBVTS/Atip34Sex5vLJoz41S2jQq
         KlNL/qX+w3Jzm9+zvXADoKSE9kyrUEt4wfadu58OJMViNgugop+YUxlZXyCngQApFlTm
         VzMGfsCGlo+cDdly8169GqDvG3C828sIe8vKOXN5knWwtr/7UbHnWEJM9LyXUy7KYaKr
         91kQ==
X-Forwarded-Encrypted: i=1; AL+hErEZSBaGLGEkdXrEA/64Axcrk3tYjrXnDVMy4KSN5Olg0uic5Tagb5DvjfJMK5qBd+AH9IdK3+o30Qzg8AE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHTctSG5BPUiywIHtHI7ii2quZC+frG8nrzoqlAkSmihgZ0lp+
	V1oQEtd9Nmp5UVo1QD1vSooD9/kgMa0PZXAPFu8n5ab5OnZUKQox1PAj40XHy/C6Y0/oaBWnUoS
	laaBz8a4=
X-Gm-Gg: AZFdTZfuNPIrHk09sTxtiEwzw7XoFUmLSw7DIrHjFGEaWNWh3fl5iOfWTeN+2DAkj95
	/hDcn7LrPOUQQYbDza2JD6RAvi6Wtjtb0cPicTy45ovu6LAFuCGMuVumFITfhtyZWRP9sXa7Fzy
	FKId2441bD3phN2c8yAr6SwciZc6UAL9fQ37OV9D/wEDD2BkQmVGFRhyLq7ww0GlBgT/8ltXRrc
	YIj6DQ9ho4np1JSqjYCt1d3GKDPxa6e5DHaSdv/NuuBwyACBrokR9m6svYzlc9N6sb48d25KM3R
	sGzPBhsZ3fes3QvaqlsTYXyxf3FNUtZG2RMuCCWb7edzMPNSUCiGqhwzJJ2NDFcXN7//3XX3mf0
	YA26PwfumGEo6itJNX7L8E8dSWZ/BtJlgY3t7up3A03TuWBqi/8cW7vNWDJtBedrHjuC7iNEmV8
	OiO4FOcXaJlrbZQYfXXGBp6/QcVrvzEp/3zrKlJECkB6oTuhPMvybqX/6uJWuobfVo71moJx3hN
	zYt+V9DBnS1TDsLRVlTIDAtLowcsD5Kf/5usyS5l7R3ZSuFtT/VYsNVFVeB0LnXoSmpAmqB3n2Y
	SnHP/SH6G0mXhZa3OvjHOEIk33G+EnsdbyzYPugkhurE/f6Z7ZV2iLb63goVQmnMJAvERAK9Ixf
	mC0rs1TfJXWBIrzycaSk5XMU+
X-Received: by 2002:a17:907:608d:b0:c59:c5c1:b42b with SMTP id a640c23a62f3a-c59ea80ccc6mr1668488666b.34.1798654158329;
        Wed, 30 Dec 2026 10:09:18 -0800 (PST)
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com. [209.85.218.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm1009493766b.5.2026.12.30.10.09.17
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 10:09:17 -0800 (PST)
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c525b413cceso1210644766b.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:09:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGB9rY8BNqZkIwW/1Y4a4Cbyn99Y6nIywEbHu9q3fFe6aP1wydNAJMzOeSK/qLYzQLX8iA01EskngiqQl0=@vger.kernel.org
X-Received: by 2002:a17:906:7306:b0:c59:890d:92dc with SMTP id
 a640c23a62f3a-c59ea825042mr1495237266b.39.1798654156906; Wed, 30 Dec 2026
 10:09:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230094131-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261230094131-mutt-send-email-mst@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 30 Dec 2026 10:09:00 -0800
X-Gmail-Original-Message-ID: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
X-Gm-Features: Aa3M54rXRoFaaGt6sC1UnIAB0Gz6UFVjYeEF06GTc86dMWvVM0USJM-q5mkAUfs
Message-ID: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
Subject: Re: [GIT PULL] vhost,virtio: fixes, memcg accounting
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, bobbyeshleman@meta.com, 
	cuitao@kylinos.cn, flyingpenghao@gmail.com, flyingpeng@tencent.com, 
	oss.patchbox@gmail.com, physicalmtea@gmail.com, pulpannie@gmail.com, 
	stable@vger.kernel.org, stjepan.poljak@gmail.com, yangguikun19@qq.com, 
	yhlee@isslab.korea.ac.kr
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 06:41, Michael S. Tsirkin <mst@redhat.com> wrote:
>
> We now correctly account the vhost kernel memory allocations to memcg,
> which is the right thing to do, but of course there's always a
> small risk of some misconfigured userspace somewhere breaking.

So this merge window I've been doing LLM checks of all the pull
requests (ok, so some of them admittedly got more checking than
others, but they all got "some" checking).

And that check actually says that this

> Tao Cui (1):
>       vhost: account the per-device kernel allocations to memcg

is misleading or incorrect.

The commit changes drivers/vhost/{scsi,vdpa}.c but the message talks
about vhost-net and vhost-vsock too.

Following the message-id in that commit, the original patch actually
*did* change those other cases, but this commit only does scsi/vdpa.

I've merged this locally, but I'll hold off on pushing it out for a
while in case you have a quick fix if it was a mistake.

                  Linus
