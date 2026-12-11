Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007654;
	b=3/jVjASw4PrcQbBWFh1Osy1cUXRbigD4ftZ+UwiQhtH72K+kLFkMxEVNRuf4AfsncCqg
	 j87csicaIgZYGCz2UmN4+/nw+LWYhXoioW2/aty+KpevteTj5jeBma3ecNiZNqbnHFVI3
	 fcsEyQfUrNKZ01yNgxPLbCU/gUAS1oNO4NtfGZb1vpC3qoMoDBPkxbNmcBWWEwjWdPwf9
	 17XK9UpBqEecG331doP+JxnDaCRJ6BVATQSqCH/DOTr111unLGa78C6+vTiPHAVMkQfMT
	 5UtRrY7DZAzLIMdnuDE1fEZ0uNO8qp40meVM1+9fYzO2MfoRLVNhkMA+k0x0cLUUsCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007654;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6GqKqrLZD1q2e2k1veNkylEaV5likxPF4Bwj9k5v4Wg=;
	b=Ud+BsE2IWs+4LjMl2tTPe+yntW8L4xEl8aN8y87T1Q2SCF/1v/NeyeUSnpGQRggoP7r8
	 7YHQpehsnuSRzJl0fy5t1jzQrUFFgtaeXdJ/TS3WarKt++2WDTDqr6pHlyZfdlupyUN+J
	 bBjeWuXDwiK47/tA9VBYcjLhWgiqcF3OS+uNo5VpWV0CaRlW6C2SbOOyam9exTVSI5bGx
	 CSK/bAcWvgE/PwiL4pyp2Ga/vRyGwM9a7/Tm/CIXRAj8AbLYj2wBhXo3XOTDkX/vzRYxD
	 buHfbv1JnUBxvr/6nWkUisO90m5eruI5a2t3ovEe4cBEr5K0dAiGPmxyluwBBQfm0yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ijA/geTc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AD7606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijA/geTc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80E0B1F0156A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007654;
	bh=6GqKqrLZD1q2e2k1veNkylEaV5likxPF4Bwj9k5v4Wg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ijA/geTcSkAz+PmNGl4h2LXLdtlaHZpR+seCM2alNT6kbzXDxxAb4hRePg+Bc/IYU
	 ZC/dmZnjk97s/8vqqCjH+jkuwo3IU5pIPPCeKByc9uHc7F0vL7CIWU5qVlGwyDYfrf
	 DQQHg+ljMmlg8eJw1kf42xqaf22JX+oyXXuxl1Y9OEGIr1USUVREgpMVjsKKzSbwBL
	 4dL32/rjTlDKXlAQr5Ni2hlnONWs9oAlfaVEPfM8oB7GVsRCioY1MrE8VgQo82qjqD
	 6+CK8o+uSqwuqBdc2bGrxLXz1Cjw12wgMyBfbmB+pT4MwX9aLlWaKUgP+CLJBpiCRR
	 3FuXQ9UI71LWA==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c52748f6330so166699366b.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:47:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGksnJBUDi679VxRtOx8sCbo/fgSo9GsKlPDZooDv5tra5t7Q2eobHGSZz7au8ytlbg6+mtc4qdhV8zdAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7TjHHS7IjFKMld2Dk5DIWlnLmuurKaqyxICiVX2EmbdFwydb9
	e0rvUFnY73jtSSUai4OaxVae1losawYoVBOnQ/ktr9NfyFMFPQnhdrqe+yQoU0UKsP0qkeOYyd7
	xhl9k3lhlEN9xQo7u8pk9eM4Cvpq51vU=
X-Received: by 2002:a17:907:2d93:b0:c54:9fc0:dfdc with SMTP id
 a640c23a62f3a-c55d10de1a8mr235331966b.16.1797007653387; Fri, 11 Dec 2026
 08:47:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
In-Reply-To: <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 11 Dec 2026 08:47:21 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPWVb9QGyca46mTyrUa7CgDR56cQup+WxX=hcQaM_e=aQ@mail.gmail.com>
X-Gm-Features: Aa3M54qw3yzgfjPRru0y40aUNnmpM38LZjWlPzNaLKoyoheicVHkpHZyHccgxT8
Message-ID: <CAO9r8zPWVb9QGyca46mTyrUa7CgDR56cQup+WxX=hcQaM_e=aQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Barry Song <baohua@kernel.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Jens Axboe <axboe@kernel.dk>, 
	Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Wenchao Hao <haowenchao@xiaomi.com>, 
	Wenchao Hao <haowenchao22@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 7:55=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Thu, Dec 10, 2026 at 11:21=E2=80=AFPM Hongfeng Chen
> <chenhongfeng0212@gmail.com> wrote:
> >
> > From: Hongfeng Chen <hongfengchen@xiaomi.com>
> >
> > Freeing swap entries is expensive when unmapping a VMA that holds many =
of
> > them. swap_range_free() already has the freed slots as one contiguous
> > range, but it notifies zram one slot at a time, and zram calls zs_free(=
)
> > for each slot. Every zs_free() takes the class lock, frees an emptied
> > zspage on its own, and updates pool->pages_allocated, and zram updates
> > its statistics per slot as well.
> >
> > This series frees a range of slots together, so the unmapping path does
> > less work.
> >
> > Patch1 adds zs_free_batch(), which frees up to ZS_FREE_BATCH_MAX (64)
> > handles in one call, frees the emptied zspages after the last class
> > lock is dropped, and updates pool->pages_allocated once.
>
> Hi Hongfeng, I have an RFC series that optimizes zswap invalidations
> that I am getting ready to send out. It does a few optimizations (also
> batching) on the zswap side, followed by something very similar to
> zs_free_batch() on the zsmalloc side. I also try to batch class lock
> holding on top. I was hoping to send it out earlier this week, but
> life happens, I will try to send it out today or early next week.
>
> I think our series can be combined. Your patches 2-4 (and any
> remaining part of 1) on top of my series would basically give you the
> zsmalloc batching as well class lock batching.
>
> If you're interested, I can send the RFC and we can go from there,
> either land them on top of one another or combine into one large
> series. WDYT?

I sent it out, it's a bit rough around the edges but should give you a
good idea of what I had in mind:
https://lore.kernel.org/linux-mm/20261211163954.2782889-1-yosry@kernel.org/=
.

It probably makes sense for the first 3 zswap patches to go in
separately, and we can figure out what to do about the rest of the
patches and your series. Let me know what you think.
