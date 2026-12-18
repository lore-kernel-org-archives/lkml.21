Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632722;
	b=rMokpeh0p27GCshIa7X8G7cICWmYCrO2xkI0YZ+xgfSobc12SW35mmqJ33e2CLNqQ4kw
	 wIDlF77P/wrlOpW2fejJFf0vhvAiK2AZey6HgYkfL7eiu0j7baKTflHftKq+xuN5vr2l2
	 InlnH2dQ1wuEma688aRytiglIfF92Uzlbf7SzhQWdJRd26nF5lZGez5tpBTFLET13ak17
	 hHIvTjeot5l3RQjqfd4oPjPWB17K40ch2ltDWGgGRyKWQJMmPp2svycl3kP4+8O+/AceW
	 Axnzt+QctrrrPMMmUCim/RvxRkoxXbj8+f2fpO+Cy23LW3xYs7/oNbgPcNmW9lIAj9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
	b=N9r6VeknOMyAgPospTKWx2ggY2KrrokTzPLGd3Fcm0IjMvj6IiKYT5c0329ovq1OfInx
	 rQ9SHZscbV8HBJdShTjd5hj66HGxRL2sYoNnUOry9UgWjqcALr/IEHTVJXuDl4PLUabk4
	 EJeVp8F1lXj0pD2EUqLA9YbtiaIaxHZ00tpKftJeoz5Sz3rVMzoEQEvEwTNYav0J0SRN6
	 2dgTM9PhM7lpZLjACmFEecwXux4HzPm1OhCXTVeNGvh7TH16DlPC3GPTzlNCclNhR4705
	 jHt0bDsDM6i7+jGPfTEEJQnNa6P566Z02V1SgLONXHtze29OUL3SzCRaae3Gxrfs+Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KoxC6B5e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8615E606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8615E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KoxC6B5e
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71ba0a93dc4so158143eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:25:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632721; cv=none;
        d=google.com; s=arc-20260327;
        b=VbJP3mSP/HnT0aVjUdYeAdfWEO5Vbynkty1O6QCcgzO5yTgLufu4KIAfl8NRPFc1+S
         hm6VsCQZUxacAfm8mjb8ugKGTFA1Oh9MrZOAt4iYDyIMiui4MTar6kxfG+5FFxa+TcjY
         fp3Y6kpW6oNpEHTOIDkDDn6LV9jcTkGStKrn6WyFowWQvZSVMppidYFSaWD6WqToa080
         CWZit2S2/c6Iagn+7qdAaPGCI6qURFfMPLt3YgF1glGy+Ee0rFYIzXc4fTIjGVRJnijg
         PmrCM+gLvUEWX9/DNAZ1Gma9hQETPHuM9X7ONThFQhW89RG2f7j4KuQcph5Vci4bZmTd
         rdCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
        fh=64bw9hbVF9DFxVOBCuEe2MBvpIELEbcKHzPSxY1Z+Vk=;
        b=USoPvWVnhFLa1gz+RJhdrTNYVLD4jwrVT1z6YqowtkuG4RJ7xOo4d8Sz/7XJ1RCHGw
         cArAoqg5bUXavu+2c0zGZBnvGdadfpGD/M07zi0c7Wet9FGlLVhWrOSRBccfIDZI/uPQ
         3b/2Cj8u9IGtnDMziaSTMEYBdyQdTF8pqwBNYxJgyX6qjkfMHIRWW5+mTOqeXmcU+IWN
         OVIx0jnALl3+jwbZ9d19hnEenptu45slgt/wJY9WxYJSGKEcx6x2Er3rDGmf6aiJOV7O
         e03VrEpktkD+gdHkQK1qkuVIFIRW43hQvjjob3r5XuL1MVQNDhA0uQgEZBl2eGGwLmcY
         YBgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632721; x=1798237521; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
        b=KoxC6B5eEJJ5DOO+J48ZvgGDlJgNvlitZ+uq1/hTSf8oZs9ZOg5gE4xfT0VngIC3K8
         fexfRkD07zuT6Clo+K6xT+2DrFQNzIG+D/qsq5Gg73i3OpralI0eXAvuqJVY+AQKjol7
         ZfiShtVZpn6jEFWvFASraFoatPSBP1ZnodoM0h5NwCWcq1EVz6UBWU3IAFToecZN6zFL
         A46yfZi3J9ZREmN5Yv9THrWxkTe37H3T3dPBCJiWXNzLKt85wPGmqYX8jGtpfNCa/Apr
         1lKZfzbT3jVJgj+K7dtR/RpeVLPR7+T/oZzkqAeR9Ut/nTWDHXilV29yBm3hWJnZYcBM
         M7cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632721; x=1798237521;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
        b=Q+/reDzYnyYp2sEURZr2BBG9inwyKuNx8yCGGQrMgRXSwJfuMTEuGn8fr4yZS13ijl
         m9G6G16VJot3Go4jyaR+ZTRBXqH2XUFOspsy2iaNemSNkCWdqxxL7zZ2mTsML3h26cIy
         kdpuM2JjkH3daPJUCVnCHQALubQZjO6hpN5PRQhGLPegwJ5okUZqAEZVAF+PR0t1EOeA
         D2sgjanLh45RU+ukmuhFrUUlg1akekHu5RJUwORV9rh4NKSAXZoEEvtvXxkMBB91yh75
         oOinTKQyHSsHAMXe2A2Iuj2kXlpCdu94Pmtaq/1Mp/EdVTZunymgA+rywu5AqKXLhHKu
         wkuQ==
X-Forwarded-Encrypted: i=1; AL+hErHCrjmOSC08P23Q/3nbzzQtbXu/le9PPKWopvT2iiNhlmxD6utLT4lBEJG0olaRLdWMFqjBzGgiSjE0I3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPR1t30vhuXKBp5O9rh93Hj4WKozygGMfIAe9cu2J2YX8SIHiQ
	Fk6iw4nV2bYl2xhTK0hjO/gOdNbCv+pmaKirbWwlfPXpLULtuzubbyAS9twud2Hqyh/3bh2ITdE
	FVS2x+2C/hIqYH+nMZhx0GDPwCMO9sus=
X-Gm-Gg: AZFdTZfYiM6z5u+w2iWDWl3FBYyOJbpNVKoqdW9BCTtVYDnvbT74bOH4lLQwkZMBlw3
	t9VLCcc2GZavX5KBtog4Nqr0c0e8xxu7tk5vB+ZBavABSVkwnphQw27bnttByUmVC/7pjHOPQQN
	z+CwBkgZaExtnfSKDuXlxiYrkyYZQglJpqwtjqB4p5eIhdzqiZsFL/w88orIe5UMZXRfqEUr+uZ
	RHQPm/OoLXdbcTIsYErY+Mz+/yrLYUoDALGjXiTxAjITAgvgkZ4WmgVAJdWWwhP24dFL4FVoDAx
	AXNHMJrJ4mToXjkxEQ6fjmQlQOIi399um8KnoFI+tAluyG5p2DOPU+de/dfIee3kOHdoMSQoSJq
	fja4IujyI6p9tTmqehFTYaBSDxqlJ79ejxDFizhvZTY9ch35n+iuf+gpb4geOdy64gYPrn+FsNm
	X4UjZqg1yMCLWTEvsJMAQ=
X-Received: by 2002:a05:6808:4c04:b0:567:de70:d493 with SMTP id
 5614622812f47-58542b0f978mr155930b6e.5.1797632721374; Fri, 18 Dec 2026
 14:25:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
In-Reply-To: <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:25:09 -0300
X-Gm-Features: Aa3M54pgFQZEQhcuMmnpJfFFDlSUxv4K2YxG-e7LzMrcgIiFqMAH072b9ymy5mA
Message-ID: <CAGSyskWYsHavC+328Xn8XJCgPb-3qxrBR8e_a7NdTvgYwe40CQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 4/4] selftests: netconsole: check that targets
 get distinct console names
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de, 
	printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:44=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Add a test which enables two targets whose names start with the same
> seven characters, reads the console_name of each and checks that
> /proc/consoles lists that console exactly once.
>
> It fails with the first patch of this series reverted, when the
> console is still called netcons_<target name>:
>
>     # ./netcons_console_name.sh
>     FAIL: /proc/consoles lists console netcons_q3GAf8B0 of target q3GAf8B=
_alpha 2 times
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
