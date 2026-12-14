Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797208325;
	b=djuZHI2yWQeCrP51hGeoDb47R7BBrxYaFoq+kxlrr8vcV5refwDdOOlz9lqTqwIxsM61
	 GcshjprKGCjMuXOckPj2GQAmcPtfximq1ZFWobwVV9jV7suWMT5UVBMzM8oXFV+WwBOAk
	 DEE6Ri2M8HYaJJLqdsgrMjPpgswDikJeim/nFrQ7+gqLDPPQ2D3lNjIWY6XLrTJSzsttK
	 hTfBFFGgakN67gvdTkTYoe0oqBTpXRTyHak+oT40W5DhpL4vbmcI4MnC1NvtSm16P2JMb
	 E5F6lrK/aqegZj94bWGnBdEHyVJTouHY7P0Fj5YJznpUqleA4411PwVp5g8LAskjCDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797208325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hWsyQyxC9hE8PJfiEZhFNjuNyR8d4GAeyC/MffoSzx0=;
	b=GoVLEHIP1v7HbNdiegewovMLcHpF1Araub6M4DvrC4Ml6aA1Bo757Vf0Jt/OiVaIX7GT
	 sSqsRrFBnPYWlNFUN+2mpoHoUGMk43HtG9DDz30flf3sy+nXllz710BZ8L6MA8b/xo9xU
	 r03bLmlBF30BqeeVH4FNVQAqIkt6vFOqVuAjK/RbvWW4ijYJD8lyUaKoxyB/5UNAXFCbQ
	 FUN+Yjl92llW6t2q9TH7Wj43ec9rVH7rzv0QsfpUmfg1e+AEciI7wkDpzObao1A4uV8Kw
	 8b+go9OCgZ5NOlkcf/A1XBBu0b/17h+t1lKEYIHw+1SFvg1+F9XOmFrfdnaDyBMwIkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RzQ0PNY3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF8A606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RzQ0PNY3
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71b945cc4a6so1896424eaf.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:32:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797208323; cv=none;
        d=google.com; s=arc-20260327;
        b=j/gNFfyD0FiIjN6qCWLO8ZV/ShHt/0y/CUp3zBUQu0EXOBHPjkpw038a1lbxaa+5IX
         PVjUgBnSOMpDlSnb3/GRtzkozospf0yZhrn7wWfHc21DiE5QxUNtNl5jkTe6eFVHbXBJ
         rFhVDpqYIzvct6YQ83uWL8wCYyH4259CBgw6Y3szjMF/BAP9QuXVns5i82iJphFUQ/AI
         BjVj9Hjv1rSl14IPyH/KOeKXgREC1DBLeLFGyrkry44h/epwEHeSgxemZAPYRpFKB6GF
         hGUHJ6kvgEzyPsXRdAGRtEfD1PzIPgj8qrlNxgCxha0uF9z5N1bwSmzp+9PFPoNL5fw1
         JHLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hWsyQyxC9hE8PJfiEZhFNjuNyR8d4GAeyC/MffoSzx0=;
        fh=ll8ZXg4XOu4KYxFeOuka716bWtV5ioJ+u+XOHC60ADs=;
        b=Z5lON4U1kV7gpezCi4f3Mx8lZO3doA3PaEBUutOjtVBNu4oKgUO1dsA3oUMwBcr2vu
         SIaTbADPD0ZquWcccv3tZyIVwVrajoDGnjStUbwg8f4udG/x7bjmS1NhtxHcgDwGQv+u
         OM75zKnT0UcwIC9/pNJ03svUlW8RwoxnAR3+E4N0fVSjtUhyhiedULEnpTGQVJsxKVMj
         D/9vUOAVCv2o7AFEhBQVK4FkJqRdZjGmM9Tq4pJ3sV8Ry3dRMPzkTXmvdWaTPzASTJ15
         WXxOaL3LHr7880e9u4ojqbpemLGlzNXhmIOAqPX96sHjv8pXT04T/5LniMiyhvWeAUGZ
         6thw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797208323; x=1797813123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hWsyQyxC9hE8PJfiEZhFNjuNyR8d4GAeyC/MffoSzx0=;
        b=RzQ0PNY3KKJLNkZf/SWUdNQ8bsBR5lqfy9wTT9hRM0+/2ppiuVhuZDgktiFAGc6Iuz
         f7fzOlIaaBYuBoum7SSZjA9cdj9nCUFHed68ufc3eqCxUWsueOjMc3RB8oWJ3mhKO36/
         EKFiIpPXiBVyAT3iDqHHTrUCmy0ZH3kHAtMHs7ItUGB+gRjFG2QMficOnyc5m2nIqSIB
         VLRfVKwpHARMijtxOGDcFc967HOpUQXG+/Iw1XHLY1fRiugU3uzr+ODZdlj77dG2ex/y
         2gVTl+gmCNOb65V5GGMU7twt5qXTISn60XAX7AM/5rAeDVgtgCi/bMKT3TizvL2RxqZg
         pmRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797208323; x=1797813123;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hWsyQyxC9hE8PJfiEZhFNjuNyR8d4GAeyC/MffoSzx0=;
        b=P8KUEVBiBp4+QerJf/AcpuwTHoaAjlp5v8LCujvaBx312yPMKEMZlagn4TqkXO9DW9
         rsp0kH82hrLI2ff9OuCYInF7F8Dq9zp5Fnlay/BamuVPE6zLvAY41+SpsiGnVyJClrwe
         s4NQYTwKy+VRE7ICEykTCaphSu7djZ5wYLVT3mFSjw0CCdMAvunry3L2YhiBRmkbfNgq
         sV5sSqw4m/Ybt4SvD7ZUxvih+wH84FUTvP0ovYE7wWCz9f9GAs/oWQK2sJhJk+IBcttW
         g1u9Y1tVsOBvR0sxRKm1rP2jq0D3c6ccQ5tebwxmnhO8AzJglr0i7avgCPi2UZXvua24
         rNyw==
X-Forwarded-Encrypted: i=1; AL+hErHDF0ZpMb3wAJk61X4mnxoXhULKlsf4qZI/eUIRepRKpWZWH/mre5JThOs64LffvheFJmqCCCg+1f4345Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8shdsPgIlXyTXfgqzymBfghUBeeVmcVAoBbu9PyHztR0BIDxz2
	Px1Uad0raFhZ4WTxnO9cRux9u3P6//bzUiS299LhdATVJvR4fclRsxZ7JYCjLNZzPHfxzPicVum
	xcjOw7R4Rf3+8Wsnjzc8ZpuA5lvVS3aY=
X-Gm-Gg: AZFdTZdWQ7TW5wkrYTe0bN4vTXzU4gZWp3LtZZG9Fu3x0KtvBeXrI9lnnYwpSiqxSTL
	4mOVNnFWk4gHeNr766Oc6ExznH3VodVlhAQkXEjJ+fIsf7Mhr3HZ3Agn976bo+MzfN0oSviRpCp
	jCOA373BGCSnDbmzbFF3DYeYmxtUd0W6kcPcW1MvDk1H/CqWojFTIyxqHZR8y2/vPg3EQxCPhNm
	VSFK0mcPSRdDyOHRlZ7W4GGzL5EpsSWrB8hwfTGJsTI2K/Zb6abl5cE2AdqAh5rhzUKE7+H4kXl
	ZvAtBd5Yn0EW/ayjXrzN1+7yQsDr1Lm7ON7/P/3EsUcVTrazzrVjR3BD8jsRWVjvQVLKSfzZJnV
	Cly06Xrq5a7mHDQ3j7lBAtQ7efpG13KlG4ThwM6Bp0hl3062jxObur4veCLZ3hGmiyOw571sX/H
	uxHBkg12Wu9SfeojU7Pg==
X-Received: by 2002:a05:6820:188f:b0:71a:fbb7:da20 with SMTP id
 006d021491bc7-71c5fc95652mr5616707eaf.58.1797208323565; Sun, 13 Dec 2026
 16:32:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203083330.3300442-1-jiangtianfeng@linux.alibaba.com>
In-Reply-To: <20261203083330.3300442-1-jiangtianfeng@linux.alibaba.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Sun, 13 Dec 2026 19:31:51 -0500
X-Gm-Features: Aa3M54pAG1fahM4rqFEpExiwLYG5P5phybnGmsocUcSqVBnmOC6hjPNa7HkTPKo
Message-ID: <CABb+yY1MSM6wG-USDEhbnKJ3c1mEJ0PMjk0AJ82yPT1UVO5V3g@mail.gmail.com>
Subject: Re: [PATCH 0/2] mailbox: tegra-hsp: Reject duplicate mailbox clients
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: thierry.reding@kernel.org, jonathanh@nvidia.com, 
	linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:33=E2=80=AFAM Jiangtian Feng
<jiangtianfeng@linux.alibaba.com> wrote:
>
> These two small patches prevent a repeated mailbox request from changing
> the state of an active client.
>
> The doorbell patch rejects a duplicate request while chan->cl is live.
> Using the client pointer rather than the channel pointer alone preserves
> retries after a failed startup while keeping exclusive ownership during
> normal use.
>
> The shared mailbox patch rejects an occupied channel before changing
> mb->ops or mb->producer, preserving the original client's direction,
> width and interrupt mask.
>
> The failed-startup channel-slot lifetime issue is pre-existing and is
> intentionally outside this small series.
>
> Validation:
> - Independent static review found no High/Medium issues.
> - W=3D1 tegra-hsp.o builds after each patch.
> - Complete ARM64 Image build; size 44,833,280 bytes, SHA-256
>   f972a099b2da6e801c41d25558c3803af604bdbb1113adfdeda931b6e94e0d28.
> - Fixes tags were verified against full repository history.
> - Final patches have no checkpatch warnings; only the submitter's DCO
>   sign-off is pending.
>
> NOT_RUN:
> - Repeated client, BPMP, startup failure/rebind and IRQ runtime testing.
> - NOIRQ suspend/resume and hardware fault injection.
>
> Jiangtian Feng (2):
>   mailbox: tegra-hsp: Reject duplicate doorbell clients
>   mailbox: tegra-hsp: Reject duplicate shared mailbox clients
>
Both seem like addressing typical AI paranoia -- one guards against
broken DT and another a broken client driver.

Regards,
Jassi
