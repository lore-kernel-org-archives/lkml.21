Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258406;
	b=2Ujs46UuGQTSbbJJBUqlCSYseSfIr2RNW562WRzFroIUREo/FxqhHDzcxbHmyRxi9nW2
	 xaddFxUtvRBLHoKYp3hON3wrcUjtAXH5nLSND6Xkt8DSFpBGUl3i0EpAHWpUyg3OJD6pY
	 NrSuPx9woik+xF8vfmeta3VAANk5faporpDMvVKjEzI6MCY1FxdJVGvjtXzruRZkFBN/D
	 QgZyWLcVfsfe2UAJOmJzqg8Hf/uyHxKTdWSOVsdKCbV8pgqt2Ho2KgzFlXS3cnRw5nzZs
	 540sdyNiuueP0Np+8kPqyJZvB+uJ7M7Hq9a3IpKIuxFJuAklZrGflXuK/12zsiGSbhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tFkXpQMQB5Bif59/7bE7gZKdrB+SUY6Zb353/qxJxVM=;
	b=5ErMtAy80mX/BwGMMYvII+S5TcAztNwuyGXvaBa+kFrl1woTnGXzNk8sFAC2qldAQd49
	 jGjdXdMhr0r/P3MOTs5lHYhW/6WaCvr6Bs/o8+6uZNUxHOJntPoYzHiFZeTqcdZ9fGyhi
	 wcNKDERgTKAFLXzEBVXc/rciI1M3gDTZsVs9UeGXKjR+nUXdB/zQIuQkPCOkhA5fxUgsK
	 bj+PRLp1L6NzDCAXwJWjBjcT8DO5KHshbvwyyVN9cldqi4I+6bASY90S5hO6AKSyvcHGl
	 6fb7dSYLJ+bv88PsumKLfcT/QhxypLljogLsgZ4Mq6OG0EFT6eZD8zcykJFyb0HVDfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=alAnXT5j;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F68606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F68606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=alAnXT5j
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921d253bb28so32079186d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797258404; x=1797863204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFkXpQMQB5Bif59/7bE7gZKdrB+SUY6Zb353/qxJxVM=;
        b=alAnXT5jr6kgWlccug/vUdWIlgpvSLqgLBKlHhMxqkk6xkjzjJ4elDjiunnyyoLq5Z
         PdDjIrs7x+nh8nHtBwY9T9H/sFDP4KV/lVsG5vHaTN6JCLrfKDR9+g470WBcs5L40CkY
         hmy24qIOd6RoYgvn+rM5/rTLsn2P9sZK6v8+p2pfVOBxfNKjACjKWVkFYumtRjr1CimO
         BCbIG6jim08GnnJd1R2eL0GN8NC3x6z4F9RA/KRXFgIg0SDPyhOZy5PEHZy3rWPbEbEt
         yUDbVaoYXIeEv3Nm5nv55mdqU7t4NY2Ddmgg491i5WMGnQVLenqEqQ7mS88YiG5n0RBJ
         F5vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258404; x=1797863204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFkXpQMQB5Bif59/7bE7gZKdrB+SUY6Zb353/qxJxVM=;
        b=XdrmiqYbiYjyl5pDztd5gDPnnPf1GrHU2mIGxN/mbwY4tt2r472hAJC/gyCu5O+Z0e
         BG0Mix0+dUZ0WisJxO+YSdpmOGLyR7TKFYWg3eO0OuBS8R15QMdIxuA6t7rj/nNY53aQ
         uaKepFms4srvT7MZZRf8pyw2camcuFjwbYlM2TnOe5+23LhFkfuZRNivggxvMpIyxKNE
         ozU7MHKUa78yS9Rg5H43Zku6Kb0SvXRd3W3gw2PlDLHVCbnrVISBeN0oz3gBctsGhc/g
         6FZQPaieXd+nv4tSd1DtPLcxZHZ2aPZDux480GyTeNqyc+I3K0xqb3972eB15Qu7Dlb8
         kviA==
X-Forwarded-Encrypted: i=1; AL+hErF4obHAQ+Yd1X3mfFI9mJF82eI7wxOzYZrR1IQrG6qtVFJ6dZK5bwbTz44TO0hUycAsb+yUJR1Hym/HX4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHktme4tnwkThem2jXmI6R+7yqnL0Us2HOnG8nrHSJmIZB9vnKO
	cW6G52RMm5jJ7yliyc8WK9laX6fKxSPbRHbJjSKmcCNovtidYB9282MtFiDRFBKgqrjQhIxQFXY
	yA3OwLYA=
X-Gm-Gg: AZFdTZdqndpA21HjKe8akZCppZ0WKGOP2gA0v0lGjUHs6fRzW+cocqprEf4znaifty5
	zSlKa58VKwEmOVgB+qBcBUUmOQf8pnN+Upqn3lpNp0KXMQnzdyssqkyTypERSs1iwsE/IsPwN4F
	8bZIp2Io2YfFeP4rMpOOtix82Pn0i2oNxL/06XSOxU0mp8YDFx00vOAo0+Cehm5s2LFPiL4lGV3
	tR9kffwuWQWPvj3Q7QiWr24cKNEQ1ojNkv38qKKPzChGUVmxKi/97sLCSzLbAS0oXTSAVnywNlS
	YdJUgO7OQG7JY5W46E53Gmc8/T95s0ipTAq9CVTQebZfjVPhITX/Q46u1blNCjsMJeFhbqDJuPy
	utdQ1XDzZ6NvnyKB+qdwatwHS4T4B7Vxx5S4miUhVHfzoKEjgnKENY3GCjONdofYISqN0irEm0l
	tKkDg2ovjOhJTZV2i07y0Y4Uooy8kzrKHzxzI06N3SaE11wZ4RPhAFCZ+t4BV4klx17QhBliHg9
	m27aetCfJZto8ZGvS/w0yH40mbVxVrRXKbQw/aYqjzr3zse9ZEN7YaNiVMqybbgQ7goEo00Ouoh
	ZpvhkNuH7XEPkUKO/XShQbFyR+aZcJ+cIImmajgnByJSAbOCLBzQK35uPtZYiVXHUz3KBq6+VrP
	3Nw==
X-Received: by 2002:a05:6214:300e:b0:921:2871:6fef with SMTP id 6a1803df08f44-923fc20e9c0mr128492546d6.45.1797258404519;
        Mon, 14 Dec 2026 06:26:44 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:b94d:e256:b39e:60c1])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407958cc9sm36466206d6.6.2026.12.14.06.26.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 06:26:44 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Subject: Re: [PATCH] SUNRPC: Advance cache readers past oversized upcalls
Date: Mon, 14 Dec 2026 09:26:43 -0500
Message-ID: <20261214142643.89960-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <f5d60ea9-406d-4d12-9c48-91559061cd3f@app.fastmail.com>
References: <f5d60ea9-406d-4d12-9c48-91559061cd3f@app.fastmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Dec 13, 2026, at 11:49 AM, Chuck Lever wrote:
> We recently decided to begin the deprecation of rpc.svcgssd support in the
> kernel, since most everyone has converted to gssproxy. I'm inclined to not
> apply this change for that reason.

Understood, thanks. I'll drop this one.

Andrew
