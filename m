Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798646664;
	b=OSCgKVWXQnhdUjVMpJkQBXM2IM6PpKEJIxZN1zCtv/HBgKhkUjMK1uA7pEkBAomGDvSZ
	 SOnihiWUBPgkMp6SrbVpX0d1SBtcX3DwPCkNkzWZIP2qWUmPrw+pWUe5pY7SejU37KZfB
	 iid5k8jlPHWJQKUI7AVtdtQSNnoICF748RXMredmsiTuTx2/hZ2+FyGORnLUWuW4blvFm
	 aJAM3nIKwlm6t8BhzNN+SxGILqczEijDFIP8o6Qow6+cTbf1ZfglBqJpwAR4raHR1ygHt
	 Uk9uSWBPSttV94uznJtu4n9U1dsj7XfwTaka1mqiNInmHiLKznOEGsH16YeOWAdBV8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
	b=TZIGCLhhsE16tMHczWvSYqulbQqr1Wc66Fy9O0pNaF1IzMDme4yUraYwFn//+q403Bpj
	 n4HcI6eXoCHQKtWGNrUQUZTbQJk44ewh6KyrfTDNn4lacP05E52XlAyPCiB9U0+CsV/wg
	 ibVlHFqKWNiSY6dFNQPI3XaYkP34qeWVSnDrrA2iakgomUf4IDjrej2ZamR2LKKSN3FBJ
	 nTX3XpzOeLrrviaY/SitMMxs+ufCLnc3S9MYdnqUCcOxy6R32QkFT9PLmRVPZZ3K+yIrK
	 0zj6wZwxGjFLpY2/M58RrzWLptsrqv387/VQOB5qJ5/6mCh68LE86HDR7BQlU/rNcfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfMivmbl;
	arc=fail smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB57B606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB57B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfMivmbl
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-58420540a1cso4308580b6e.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:04:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798646662; cv=none;
        d=google.com; s=arc-20260327;
        b=KXq10MX6Z07TJlqtUdMZPeB5gNXjAPjAUtvuLIOTeOyxdESVyeyEx3LJ6RSVCJFnHO
         m+fHONr2BUtxvNoErCR1VpYOdYMogIbFraxfBjQnVcpL6tFOrDGoP+6Blhg7sqY0fFH/
         i09ZRwHLnPGWEtTF+cwD98sOg5djAZ6Bv0zd+qjOSrPgahGV3GPwJ0T4gSORj7yVGmiK
         08eQD5NLHzkeMjW1HjXBfsoDzyfA31Qbo3kGywrFwkYKtDq7UgF7GTL2ev5XmVWGkt9a
         50VwccVWvbrlbyrpy4Aui3F4VUIZioI/keUMwQZIBh/jmuA9x+qZqOOlvfHBFGeDV1nx
         ShQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
        fh=HeeuxkI4nGq5GxQh37CdcUaIO+v9zFIQyA+8LP6XX5E=;
        b=AD2wJAgGvjIIhKqzoYgjOWIY2MRnsXgxaF/Lxr0QX5QjqypIrpjowCjfeCpuTjai2M
         G1rApPzs1HNhYeTmCD3/kzN7QzrfC5n3BGMw8quZYFPa4d/IiqKvAIgHSMWDXFQq3eMj
         P2VJ8DtXpP6NVD8YUchJQj4CooBVtkuPNj4PwvMOefyWM70ZGZsrOXBO5uKdnT3us7s5
         sU6I7M6u/lxf2dT+/hh91BGdTAGV3taUM0KvO0PWG1BBzIMmdfQIddzGpTblCNjZmKak
         bFo06IIygatjWhRkwU8dFLCGnl6wxuZuO+Lw2q+inX3xub0MrGPNQHpvzrHfvIzHH1ND
         j+QQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646662; x=1799251462; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
        b=FfMivmbluWYncIyHXoZxhvOxftClVfQ4m9RZujzYWYQKzCotii0cALLongMlXZcZal
         robEReFlnFK1izpajeIcp+fPaecZP9kw+wu+AY+bj4K7NRzmz28rQ2R5hH3toEPu8jRY
         ir4MXPnNZbpdKzwg04zqg+3v0Biq82EZUR1KdqQNGWrDtgNacL1S2t3JkClo2wOSJBUm
         3mowfwlLogmB+w4kt1UjTmTYTS/K97y+e5p9+LkzenToqjzeAB+w7kTyW9SIw4VvlBG7
         z7+qevXBnvl2+ow3b7pSjtqfMopLm1xO1mbWidfY9PSUHGyF7JCdF2oockjzoUVBgz26
         SIdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646662; x=1799251462;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g4Lke0cdvudxOpzhfy4NtZ90zSQ3Be1DPaBrjVYQHeg=;
        b=Jma2ceXftsavbavGmO1jz7l1Ae/I0BGCpxqgLWhQB8npFtfS+Ohcb8eSTG9XUFBmXY
         sFHBAtYqXYOPu6rYqAyFmaRR4EaQwUFAQIzkPq180oHTwkT4szbH/+WBP+Uz+Ed/8TPB
         IJy5ZS8v9dpEvcmcOkot+jv+1jc5O9yoAAIzUiYPpJmStwWpwlotgx7+RWY+zKmnl0qP
         MLr1ZoayJv7/Rn4aqV4wsutQdo4MSr6YxdsxiNCfBKQ6RNgICC0SLJVxjEabocktO2kt
         blAiLDPx45ypLkqtcWBTgNM2hrsOXmoEs6fOWGw8SDusk8B7vvXQOSzn1zQMMjIxn29o
         nzXw==
X-Forwarded-Encrypted: i=1; AL+hErEB+nZBQJt3CNTZug12sEilku/ST3/8MkG19X8U/kDPKVIzzlZQGFaDWOgUsYE3Y9liJmCe5BCqZXdZE1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY2u77ma+wu8MHZDC4CGdc4f8v0TFp1S7uZnl55I02bab5NOfb
	meecVyu7Wkkmn4pjQhr6HaIUjaC370csNzxeuGBQIR+HzKkoowyNJ32H0b71xGSNIqRjNVFJNVH
	WMyzv878jZ8p2upnb1XLw36N7ZGVRjaA=
X-Gm-Gg: AZFdTZf03nDVAPjp7p+7SEQnw+lh7sZCjXg4WgszwH3jXNt7kqxFIhOHS/F5Dl8TfYf
	idr162o8z5G6Ot+pfr3zIZiUt4kzvLGc49XKuAdKWdSUAYG/ToVWrx/l00O3xb9jMX79iRQy4yN
	Y24YrnVPtl/X+8G6as643uADPu4D8yc27vL+KGElw8T7mA3WiWRWIpbAF2CjrVxBYNl/dXAS4IM
	tlYmR5/XvYaDjNsswnsdcbfmmK0LNLL6i2c90jrWDfhQ/j123TSlKF13jMj+ABVKQa6D6QfFxgT
	UXdtfraBF5+pPjl628gWxA3A8wLnqWi+ugtzajGkDpqTvJMdfASSE7PGJUb2eJm7qzZBW5QtnMI
	AiVKohha+jju0h8D6uj4seuUn/o97FQVCH+xnqwGsBqd9j3K3na8sQKqjno81OFdv6OxfnzgckZ
	n0Wt2JNzxDzWKU
X-Received: by 2002:a05:6808:c236:b0:581:4c78:2927 with SMTP id
 5614622812f47-5899cabccb5mr21861368b6e.36.1798646662659; Wed, 30 Dec 2026
 08:04:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230135934.77825-1-moha.bekh.pro@gmail.com> <7b5e2131c34913eaa8916f0179a38dd6018831b2270a8531b009aa0aceac0fa3@mail.kernel.org>
In-Reply-To: <7b5e2131c34913eaa8916f0179a38dd6018831b2270a8531b009aa0aceac0fa3@mail.kernel.org>
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Date: Wed, 30 Dec 2026 17:04:10 +0100
X-Gm-Features: Aa3M54oj_gG1LHDw5ylbeUIaHcS_efI9NWe3rAuwIYWMD8KcSz_LU3lKFmCwTxg
Message-ID: <CA+TGQ+obgV8ez2MXT6J_mHMc=vyfz8zb_xGP+TN2d-k8mE1ZkQ@mail.gmail.com>
Subject: Re: [PATCH v3] cgroup: queue css release work from irq_work
To: bot+bpf-ci@kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, 
	roman.gushchin@linux.dev, mhocko@kernel.org, shakeel.butt@linux.dev, 
	akpm@linux-foundation.org, muchun.song@linux.dev, vbabka@kernel.org, 
	harry@kernel.org, hao.li@linux.dev, ast@kernel.org, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org, andrii@kernel.org, daniel@iogearbox.net, 
	martin.lau@kernel.org, eddyz87@gmail.com, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026 at 16:17, bot+bpf-ci@kernel.org wrote:
> Does that match the tree this patch applies to?

No, both traces are from v7.3.7. Since ce857f202923, refill_stock()
calls css_put() itself; same deadlock. On a79543c10b20:

  queue_work_on+0x61/0xc0
  css_put+0x11d/0x130
  __refill_obj_stock+0xec/0x3e0
  __memcg_slab_post_alloc_hook+0x4a8/0x6f0
  __kmalloc_nolock_noprof+0x5bc/0x660

I will fix the changelog if a v4 is needed.
