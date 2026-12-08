Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796711705;
	b=5CnGhalATmoa8dJrnzs6rcwjy3XLynK2OKu12ctgI+p83nWWuFFaSHhSaNmJAdidkgTP
	 yhd73hN5jKP9RvDbo0zzLcIbaS9Ha43qSXQwVVnbV8VAN5iQsBk6M5aG2d3SSf5T/psQq
	 eZ0EkvXRePJgfOg68pL3VGQVWFojxHo0RZrIE9Re1YyZlkaifLFG3uV9TZgjkjeazHcaz
	 iupYGokUumMMH4iLrYmWE2PFvpju2btQ3mEX8FmseY9q3xgU0cxuryBR1AisHVgTxNGJP
	 ehQNC6m1a9rVPjf4vrbPCbwRrSiT3sjE7WACPq+cMmzegqH6T5ilzjLBF5Jb1bovTcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NYAupvWh/CPSdvuzmfssVwPp/PWdvsI39rhaDgo+d7A=;
	b=FBKL2urLN74F55vHrnfufL5QcsdQEWZqPhdo7cW9Nb+kNPvzT18c1YNS+bMFyUBB7EQt
	 zl3HGj4J87tkF1cGF6kqsMU1Oc9LJutY7msE4yJb283k3OT3LlJTv/yo0MJmsEALUXJAY
	 IZmJa5TbnKbrJ1aqMye2Wi6gv3WjDuG2e1eI9xcOB3hBCwux6wsE3bXaXUOBQOgB5cFHj
	 LXgcbT1jby4bxBr+ARUPjJjE2Zuqxzzv40swY6qMAzA/Hn7s4c83fCWjlKmaHocJzmt2g
	 bKbfssMF7BWrMbs5QVy+Gq8i6c5RIENYsAYfEHgQfC+DfhiB5nqR1uq02sNHPUSEtdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bscd0qwy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD55D606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD55D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bscd0qwy
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so788811e87.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:35:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796711703; cv=none;
        d=google.com; s=arc-20260327;
        b=fizK01ZmMQGV9Bqw8XBGx4jv7mrb/AggHjrvztVo3aaYHAHim/hbi+D7m4GUxyFLhM
         uiL+ZeaC02xHVXdbnGbxLQSlQuILt7n/lHIR6pFVwWYA6tDhd9sjqZwXC9aR9qkjA8aR
         gLX3tG9U7PmXt+R257EQvXIcYmAL0pgxcDwY7L7yV/fNW7ZuX1Xkj6FenOhlGzmolSq2
         hrFO0gHfsGzBAl0ocWtlb3H7CeV7fyztl0fanYvP3GnQ3bUJZ2L4wiWeUdrAEQAL0zfP
         0pX/DgPOlz10hG45qm/kcOaHEVwkestG4v9SOhoj3l5Bbdrf38XItr8Gxd7K0RbSIWVI
         M1SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NYAupvWh/CPSdvuzmfssVwPp/PWdvsI39rhaDgo+d7A=;
        fh=YOczlzUO6OxYhQNYH3AwXhCaQqlG8QZhnGVIvLP6Mr0=;
        b=oEPPeW8hmXu9s3A/yG5gb+e5i2w4kTQanh2tbcQNlfDwqyH1HtMQAfoFfZkQ7ord3W
         oEgsM6T3K83BEVh1FR3wnZIuGVfvrIJw/tDyx88xK4TvJJvfVLCzxTHl4E/UPA6eR4QB
         mbNqosrnwVTK9ElERHnk/P0Mzk3seleW8KKOYsJCA5vxEZLKRacx0x5kH4L6FzmSymzA
         wFPztAjzX0IVrMqJr6vtCVTviRg5vxBsyu/Bfb0mtetmbieUenTXG2GQS5CqB5kAJA6M
         POYXO+DcKUAMUjUVGx/ZeGF8J28mZOgx0Y7blZtCHXf3DhrrUA7fRLqktet8hKUvuQAm
         HPfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711703; x=1797316503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NYAupvWh/CPSdvuzmfssVwPp/PWdvsI39rhaDgo+d7A=;
        b=Bscd0qwyGNYGEd++z23rEA47D0yZr2AQYP+SXeEqjsu9YDpwjJrB2sPUCP91z77EK4
         HgE2Hptl2vE+EE4gSeWRuvH5bdKy+TMLVgOPJvL01uac3DD4nHx15+VK8RwKonBBe2qi
         eTZIlGjLQQVsav5oahc+SMCnRchP2sP3o6qtA1n2feVauJjpZcbNHUw60TjlYswLC7Yw
         3263S/ZaPkLZZcG8zWWnAtvJlDWLBxpdL5sIAYgFtbblm8Bc4+P92U2HLWHlyN/epnlY
         Sc0anM7056CG9yB2XhpbCSKeQO+dS17xRJPokIUGUk552f2BpFkmfa6c7OLyPoPshRVa
         83eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711703; x=1797316503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYAupvWh/CPSdvuzmfssVwPp/PWdvsI39rhaDgo+d7A=;
        b=snZu0VJ7zoGc4lpwT1W4eigFTx33V3177E/07tBeiMwIoWwMj73ZMonocU0jC+6Piv
         hJQ7/LCFTC0Ige/9hTZzPfMgfr4+o8CuJM3LOUs/kUkpf5bv5Q6nZsKoTj0XlgmexhBp
         /KjR7Lke+QmRxJiC5U7fGv9LB91X5MQxM7vwK/VFpljuxPSwVORITPm3MLeWR+guV7It
         Ud7oojQQofgcNsAkBBuNn2bNkzr/JFnKxIiONRQCP3QUgVgyQU+3SV1jrGZ0sKGiTE8I
         w+iFXSO6ZUTVX72tH61yWA+GIDHe0phR4f4Jj6w1GoOKRjWJ4r58vqQYHrTla4LwklDp
         AmyA==
X-Forwarded-Encrypted: i=1; AL+hErHbOSyK6f6fw+WS2k4G5qSq8P4qnJxNaK9rkGOMEGsThXiwG670iyp0xSpw6coFZR+3GCLagkeBrgiiFuo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8CkmeOJnipwiRfLLkrJXLi36D/V8Quc8Ie1vvr7zgZdNL4BGu
	NUwKG/RxNMHtHQxmrwCh2k2PTx0Z4how6dbfxwRZeBrfHDQ2XARxQAjvphaomhAWz6NsOyE++qq
	xXX+Z7Ml1a7xSoKxzoC0Dm9RGfksLydc=
X-Gm-Gg: AZFdTZeqCd5ecp1w773vD/cp6rbX2S3ghq+XvTsCZMqI7dEx6KJNC8t02l6+cGBoEBZ
	HSotqd9xUmVcvVESNu+4sTG5jggb6wLeUSErft/yF8win7UrGOTX4uylfBwWek1Ey9d7GuMicI1
	SjCsvVVPwH6tY2R4TSvV3ZAylMiLIOHmDeBvHowPv/2oD4SZ8GaiuqGAAo+UpXIzUoZYDt8GHVX
	nOsiFoSbOT/VtZpRIR0ktPIiLYru0BAggrgZGaeG6g9vYetYqDi7sW3fH+16x9yZ8JoP1zldT9Q
	rfIWQEdr28IdkSafqHSl387UVcUpQ7j/aHsnwjFc5PM7f8xhDYWQgVDlncrQUfMRqs94Hx8+V1p
	gzUmUG6GBGX4G8oZrMsInVAwE0KtJ6SDJOYARdQ==
X-Received: by 2002:a05:6512:32d4:b0:5c3:a0ef:e2a7 with SMTP id
 2adb3069b0e04-5c3a0efe4e3mr1248331e87.21.1796711702801; Mon, 07 Dec 2026
 22:35:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-9-kanchanapsridhar2026@gmail.com> <axcHGVsHU-iawF6f@google.com>
In-Reply-To: <axcHGVsHU-iawF6f@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:34:50 -0800
X-Gm-Features: Aa3M54oS-yIXLyOdfeaxiuT5ObddpTBJunrdZVMrfi6OqrOlJWEeQ4Osm_Al-ac
Message-ID: <CACpmpod+5phh_L9Xjvh-8Hg4wCvvwDLh=DKMpJb2iEUqOi1W6g@mail.gmail.com>
Subject: Re: [PATCH v5 8/9] mm: zswap: Refactor and optimize
 zswap_store_pages() batch operations.
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:22=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Mon, Nov 30, 2026 at 09:37:10PM -0800, Kanchana P. Sridhar wrote:
> > The various stages of zswap_store_pages() are broken down into routines
> > that work on a batch of data when a large folio is being processed:
> >
> >  zswap_init_entries()
> >  zswap_tree_stores()
> >
> > The struct zswap_store_context is used to pass constraints and data
> > among these batching components. The resulting code is highly simplifie=
d
> > and maintainable, where each of the batching sub-routines of
> > zswap_store() can be optimized modularly.
> >
> > For instance, the zswap_tree_stores() now does the zswap atomics
> > counter increments, getting pool references, getting objcg references
> > and objcg zswap charging at the batch level. A new
> > obj_cgroup_charge_zswap_many() is added to enable batch charging of
> > compressed bytes for multiple pages/incompressible pages in the batch,
> > in order to accurately update the MEMCG_ZSWAP* counters.
>
> Too much is going on here. I think it makes sense to batch objcg
> charging/referencing, and pool references. Please do those in separate
> patches, ideally with incremental numbers.
>
> For the other refactoring stuff, I don't see the point of having them,
> at least not in this series. I thought zswap_tree_stores() would hold
> the xarray lock once and inserts all entries but it doesn't seem to do
> so.

I had explained in response to Nhat's v4 code review comments why I
decided to do any xarray lock optimizations later.

>
> Can we drop the rest?

I don't think so. The data posted in v4 and v5 clearly demonstrates
the latency gains from a) store batching and b) compress batching. It
would be great if you can take a look at the v6 data I will be posting
shortly and let me know.
