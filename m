Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854033;
	b=JstY8NjDkr2ZiQPaQlBpw/Zyo7VDYFi93JWvLPzURsuCs7S5v/Ql3WkczF+GXkYed+sW
	 Ckaba3SyxFnm6e3y5Yjw+LjMCT/sWKpphPR4pbuV7QSPHw/Boh5Wm/rhFqvSgaxjdWdLd
	 AtaOKx6HtyDPitW66wHRQuk1CnQ0txXWZKuxb0/Yo+FITYv8FJ1trSdNZalhSPDQodc2z
	 2SIs7Pz4yoGFYV19QGKyZUBCmBpWfNaNELoQpwUi0n1MdUHZOCjOuxvAlqjLmhSsyMxUb
	 XCaZTNlhYm/ERvN8FlJw0M59ae2SVcB2TuRnMZKmkRgcVE06GJo9/QAtl7lECHCxfzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jl6ZmpGvgN29aqBLu9yoMCqEqTB+VpkDttU1EuE0W5s=;
	b=t7fD25CoY4ZHBfDMJeVERaQTopo1ulJMIlynRyqDLF9aXwO27oqzlsLvu+UN3oeyWx3M
	 88wru5ZUyfzo4sD3qt8XjhSmWdAel6KBQFJ/bbcvYh093ZaAGTvuvGt1ke/PnH95/2Oem
	 1o7ZVLKBDsDUUVcIiLkhnSmXbieph7tucosBQlT58K3dHC6EdPX1uqxUJm3kyrbguHCa4
	 IX2Orn7iQ/qxmIfiQ81ozNoI6EgDy5DZ4Cyz4qJx6oF9gdfArLQph0OL9cguNn+AcfoDK
	 yhS1pzJBmXr7pFFRv8fk+sXF+B7uNMIgmUUQwpRdAYdhVO5ST8o1Ra2VUwx7cg4rorA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMjvIJfd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D771606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D771606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMjvIJfd
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f1da282e4cso31109e0c.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:53:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797854032; cv=none;
        d=google.com; s=arc-20260327;
        b=WbPRVGn+Y+hqU1slfm+M1OVqtlA/FRUNfyLRFwijoSm9nU2HAu9yvAAeK1BgJE9luf
         eNzGX7nQShiNDHKiGk0MOoUrjY0wKgjcGCVGE1nUGjPKTip36RCSyhgtIjzpZ8pwcXKJ
         O05ZE5ApxpBmTvyLurlh0dVvjFtLTsaHIGaRzZcJa2W0VRFp/dBcZ7yUwPlKJUu7lW7p
         9dKTgyCj+QujPyWwzKly8JA/gHxu+mKdBKJhIf9Xkr0Fz8mBuYiACaqSUJKeLFKzQdlM
         GaF8Z7V8vbjnBi0fGdYTAbx4SnZXjqwBYha2KaCHPMJSjD6b/Oe/ty3GhXq+GYxzbx5j
         cVmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jl6ZmpGvgN29aqBLu9yoMCqEqTB+VpkDttU1EuE0W5s=;
        fh=QLM0B+oChD70DI0wICi23tMhrlzSkO+T+8Zhyn/hfcw=;
        b=QI7iHekEkzDO+9pYGeeCRkv75DAqfzImWE5TytvvUgoPZZ2o8cTd/wrZKGdWY6s4RT
         iCYJxK88EHZx6TqvbUwByTidyL1pQnRNjx8P0Qd8jZKi4H0cqZLCPm1poLic3vqZAYer
         W3ewYmtV0AmwJHGe3CdLk7qJ1av658mYufa+FMwcwIyaW9XjPpAwfqsOoDanPs0sQJmX
         9zFt1S17Pttenbbm5iI4soHudn+VEix46Mn9Tvrz02wxCy0Is37QjS5s6NGODhhS4joh
         nH7jaAgR65yt3xFNcveL0nymjVZ6pH3KDLhPy1Cp49mYAMt8pBlmFGGKOIBll+dX6XpB
         ZR1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854032; x=1798458832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jl6ZmpGvgN29aqBLu9yoMCqEqTB+VpkDttU1EuE0W5s=;
        b=vMjvIJfdEEXXv/QYFEjDHYMlGbNyov1fm6jknjEnln5ZMc7yotrI4ei28rBGh3uUzj
         n8Xm+pBQRU9Hc/UmTzPsocxEUKW47X3tIrkF3Pm8FqweLdyNy8yVRm15XuResWOUurGH
         TWjDBBLrhTMj8AvfVgGBdMA8yrnkrpXpJiiu1Nw/cvc+RL7KxA9GKAojuw4MsdatQ3+k
         GW+37f43TxQaSPK9PB9/4abPaBXyYsvN4spxapVWWi7nQyiTkMlLVQLuqs1FZ9ZCB5VR
         y4y1J0T+Y3L+JcI3ayWoK79x8s2tTnU+bCjYjP/QCj3kWxUKP96+I9ZeVFA5RnPSZrHE
         rOxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854032; x=1798458832;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jl6ZmpGvgN29aqBLu9yoMCqEqTB+VpkDttU1EuE0W5s=;
        b=X/3zbcxZoiF6Rtw8FxZjOQB/6d0nnkV7wdvRruuFCPFln76/z/Rg+gxaWWGa887UJQ
         jmhNc6o1Esr6EEFnp1zoj2xvsyecVWE2TSkdbl+tr+G/9EXccVdRcHG0qmwpAkIztJ8A
         HtxqtZtUlH5tqXQruTddaiQv6u4Koqqq8/0GlsIdU4el8lD0TuFJR++PmQfApGc4hVW4
         CTFuBTPWgfbBFuw1u1j349ZRTBJGH//mSE9ZlVfywNLihAKT/cGQwmuJs5v3Ccz2+paU
         5T3+pRxayxog3evOVW4ftJZCA92oPlEW6/jdclzTbytLjMTEKg3MGfe1HOycNl0r3n1R
         +Fbg==
X-Forwarded-Encrypted: i=1; AL+hErFD9bNIG7/an6ybCM28c8Rt5R1ne8DUj8hF6toVR9QM8g47JwiyIusL0ReM3EjKVthY0Hcqr0o+jIxQl4Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwUHAgiSH5Ppb9GZf1aofuPUCTiHXBWA9KdrrbwDKZl55NlW5A
	uolyqelagCiApIRApibW1wcKrWfw1G7cUJyTyheOUqlsxvmAeq6hEGsHMz98TugS6L2+GcM+kNy
	grKVNAHIAbH8lVm3KJkwO14g71/EeVIk=
X-Gm-Gg: AZFdTZeSwEjET/leGgBTl0oLlyjPR7LrXsVw2UQ5E2BP89FbYqiAVaY0v1tMB7HRtNz
	HzMRKWF/cCg154InP8ZLRfI7Lq0Z66wi5/4Bc3ZaxHn/7T6keIWyVaGqyPSWycMoqv5/pngtO1B
	J2hJmYzl/Q+Y2HzFjXtpsTKU5c9D3opKpWqkgqeDoGqaDJJwym/KDfHLkme335OsfeFbHNwyH7e
	hsUU4DZeD7Gv7c26MESxbAAygHKPLN7wtLI3wdqxu4i7HnJa+6ZWHoRR2e4FG/mAh1glvCR38rz
	ggknSXMajdgO9iCpvcBD5YSEFIOGV98D+cnxhkR57kQHos4UsqpO8mnfWZsSrsp+OH5QUkpC90e
	uZ2/rLLrXq3mxG/EukvhpAf0Fa4/LiYf/dqCZI1eMvdKPHfskrBYugUfobpYcqqlmp3YviGEZBU
	mXWRV6E55Qz3nAmTHX028AqXmds934448lR7fx
X-Received: by 2002:ac5:c778:0:b0:5f0:355a:37c4 with SMTP id
 71dfb90a1353d-5f1d4ba7abcmr1312063e0c.14.1797854032400; Mon, 21 Dec 2026
 03:53:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220142710.2727-1-lianux.mm@gmail.com>
In-Reply-To: <20261220142710.2727-1-lianux.mm@gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 21 Dec 2026 19:53:15 +0800
X-Gm-Features: Aa3M54oB67h_iIbhgHBReRwSkGcOMkHvn0lbRqE1jidfAr3P7PPUIsJbGztBihc
Message-ID: <CAMgjq7DZdCEMfGNiAoKC2LYku2CgB1fp-gVvqZfYW5kAV10=hw@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: mask the off-list bit when checking whether swap
 is full
To: Lian Wang <lianux.mm@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
	Kunwu Chan <kunwu.chan@linux.dev>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 10:27=E2=80=AFPM Lian Wang <lianux.mm@gmail.com> wr=
ote:
>
> If try_to_unuse() fails before freeing any slots on a full swap
> device, swapoff calls reinsert_swap_info() while the device is
> still full.
>
> add_to_avail_list() clears SWAP_USAGE_OFFLIST_BIT with
> atomic_long_fetch_and_relaxed(), which returns the old value with
> the bit still set. Comparing that value directly with si->pages
> puts the full device back on the available list, so subsequent
> allocations can keep trying a device with no free slots.
>
> Mask the state bit when comparing the page count. Keep the existing
> cmpxchg so that a concurrent free can still make the device available.
>
> Fixes: b228386cf237 ("mm, swap: clean up plist removal and adding")
> Link: https://lore.kernel.org/all/f53b388e1bcf6840457fe5041e989a3c0d0cc4d=
f@linux.dev/
> Cc: stable@vger.kernel.org
> Acked-by: Chris Li <chrisl@kernel.org>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
> This was patch 10/19 in the v5 swap queue series [1]. I'm sending it
> separately because it also fixes the current plist allocator. The
> one-line change is the same. The commit message now describes the
> swapoff error path.
>
> The xswap v8 series also includes this fix [2].
>
> [1] https://lore.kernel.org/all/0d61898075921b05c626accfa34a60e16472b556.=
1795439990.git.lianux.mm@gmail.com/
> [2] https://lore.kernel.org/all/20261203164336.864691-3-baoquan.he@linux.=
dev/
>
>  mm/swapfile.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 29a53951b628..3c79ff7f53ff 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1326,7 +1326,7 @@ static void add_to_avail_list(struct swap_info_stru=
ct *si, bool swapon)
>          * that updater happen to be here, just skip adding.
>          */
>         pages =3D si->pages;
> -       if (val =3D=3D pages) {
> +       if ((val & SWAP_USAGE_COUNTER_MASK) =3D=3D pages) {
>                 /* Just like the cmpxchg in del_from_avail_list */
>                 if (atomic_long_try_cmpxchg(&si->inuse_pages, &pages,
>                                             pages | SWAP_USAGE_OFFLIST_BI=
T))

Nice Catch!

Acked-by: Kairui Song <kasong@tencent.com>
