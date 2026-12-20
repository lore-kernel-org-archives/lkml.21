Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732513;
	b=P3nfBxGP/Ag7fcDLzkWAJVvvZ+AoOiLJbbBpXsW//TJJn/UzU0FCDJtly72UiEL2xCOY
	 SOfkbudg84k3RR3j8DP51R47e1MZW+/JbdXwhig0PoeGDPa7eG2DZ8sbd/UXxaj1pqXwh
	 u4RPeOk7mMRSKByAmTZvOr8nQALBpsyfQD97P022JM5Rexfzf/MAA9etyNY01MXcVxEXs
	 u4yONPW89eUtMmG0JNdhBAZWtDgmcqwdPN1xZjTSPMBgNyS4rhBMJV4QtwRZJCCWyvhH/
	 auj1w/yVf8coi2wpda0iu0VBMVA2+e4t6gqODNOl0vUonM5juK/htQ2NsRshCIA+5iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=qFqLLXxnFCqEQm2NY/LO8ciPe30SFsRD0bAiTJ4pqIw=;
	b=pTsC98aSM/Ed3U0DNyMGXu27zyNi76pcdKMGrHSmW/R2uy9TYN3XfvMGugQ928Q4Rk06
	 Gsz03+aGjW/QW0Jty1/N22+h36AkRq8sz5HhEG2qwfqaLKylKiMfsFzAX+p7Gz6xX7YDm
	 wvyrQPbhQfRKg49LCKVdRVHRy9mRLhnKv3nIXbh/SAQlsf988WTJzMtQkEHhCSCv9bOwA
	 gcM8eg/AeTgC3GwrySw5wEr9/ia2sQH1TQJSLUx65nZrBJx91rYP072QwyJ7JR/1taP8s
	 8jEvuBVmxKVZUPvqcBjtRDocvUwkkD1Ne/5Fs9zixDY3sLvJuBlYf3GdG/RR91McRKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="dHpws/m8";
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED8C606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED8C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dHpws/m8
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9308eafb465so893087385a.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797732511; x=1798337311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qFqLLXxnFCqEQm2NY/LO8ciPe30SFsRD0bAiTJ4pqIw=;
        b=dHpws/m8DvLRsmMEk4Z/qN/u22wGSj13eGiU+AMZzjhXLVXfPgmhDFf8y9QeyUtQvx
         iQeeikGbbVGd+1xVtZCkoT43edvJF33YgUfcQate4RB0ItPG0EYC0tLPduGgd/QtgPHA
         AFp0cYuihs5LzD5csHiLVw+z41v2g8qjzSmBGnDu96vhct95pfGIgSsBHmL6hU42/7eV
         eiPZtKnCuOVY+k+U98k4f86qT+e0bSMtEiye64hJHXp8NAN4Jz9R4uAJZ/ciI3SyQEdY
         /O/tDn+llNTCmd7l242fbAxccjHYq3153XTtul8jGA889tv+70AWON7+/VD/AhuyhHnZ
         7PiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797732511; x=1798337311;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qFqLLXxnFCqEQm2NY/LO8ciPe30SFsRD0bAiTJ4pqIw=;
        b=T8cuI0uDVbqxdcrM+u9ecs5rtKAWIsYVyXthbuwKEcpcLIlPw/GwjTvEZIueLQjgBH
         IAF+W+X4UEANELGwptrPcStUhWaYy9A41n0b9ZHGGDU7rVKT3lCLks/snP1vMtmpHw4S
         4yz1naUjokUhoX4Ys0OZCPSpRpgM8d6WbYE1EGASwUzjKDyPIks7YEyMMYjFfdwHeei2
         2r4FjeznWIBjCqKpKzbR451XpxEnNNhoXIYWv2FKZh1+INQB5HGijU6XF+oIiXzXd4+q
         XIMskuguf4rXCP2wZEnuhyf37utq3bHxpPikWXEwRQkklIBowPj1C7vNki6aFKqww7Yy
         KtNg==
X-Forwarded-Encrypted: i=1; AL+hErFkBAasNBQDFpPG+dKZkpECa1oIKormFk/BbPCY5LTMpkenxSZnS91qZqhdoGr7M0iHbMk1pjsDWu1hBdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTRA44bZ+SnTxgBqcN6ghZON2y2+cZFWJCPRxuSb8AADyCILPY
	g+AVjc2x8jQ+ASKrBPXYnqmFMGcNG/NmXiOmfig2J2o0Riqw5sxhA38P5MdlM1FgGc2FYIdNyiP
	E8pKJOOsGTw==
X-Received: from qknsg27.prod.google.com ([2002:a05:620a:935b:b0:949:b6e4:de0e])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:c42:b0:94d:713:da52
 with SMTP id af79cd13be357-9520abf4d85mr485426985a.17.1797732511185; Sat, 19
 Dec 2026 18:08:31 -0800 (PST)
Date: Sat, 19 Dec 2026 21:08:30 -0500
In-Reply-To: <20261217065700.3594950-1-wangxiaolei01@kaihong.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217065700.3594950-1-wangxiaolei01@kaihong.com>
Message-ID: <willemb.2585ae1eb5831@google.com>
Subject: Re: [PATCH net-next] net: net_test: align frag_list member buffers in gso_test
From: Willem de Bruijn <willemb@google.com>
To: Xiaolei Wang <wangxiaolei01@kaihong.com>, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	almasrymina@google.com, josef@bacik.io, arnd@arndb.de, wang.zhan@smartx.com, 
	nilayvaish@google.com, daniel@iogearbox.net, fw@strlen.de
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Xiaolei Wang wrote:
> where frag_size is the member's logical length.  The non-uniform layout

Oddly truncated first sentence? Or continuation from the subject line.
Please reword when respinning.

> uses 1 and 2 byte members, so build_skb() ends up with skb->end =3D=3D 1 =
and
> skb_shinfo() pointing at page + 1.  The skb_shared_info is then not
> naturally aligned.
>=20
> That is normally harmless, since build_skb() only does a memset() and an
> atomic_set() on it, both plain accesses.  But with SG enabled
> skb_segment() clones such a frag_list member, and __skb_clone() does
> atomic_inc(&skb_shinfo(skb)->dataref).  On arm64 the LSE atomic needs a
> 4-byte aligned address:
>=20
>     Unable to handle kernel paging request at virtual address
>     ESR =3D 0x96000021
>     FSC =3D 0x21: alignment fault
>     pc : __skb_clone+0x4f0/0x6e0
>     Call trace:
>      __skb_clone
>      skb_clone
>      skb_segment
>      gso_test_func
>=20
> Request an aligned data area, keeping the logical length unchanged:

Dangling colon after unchanged: text removed?

> Tested on arm64 and qemu x86_64: all gso_test_func
> cases pass, no oops on arm64.
>=20
> Fixes: 4688ecb1385f ("net: expand skb_segment unit test with frag_list co=
verage")

When respinning, keep in net-next and can then drop the Fixes tag, thanks.

> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
> ---
>  net/core/net_test.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index 80b41a2b6d7f..6985c110ef02 100644
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c
> @@ -429,7 +429,7 @@ static void gso_test_func(struct kunit *test)
>  				page =3D alloc_page(GFP_KERNEL);
>  				KUNIT_ASSERT_NOT_NULL(test, page);
>  				frag_skb =3D build_skb(page_address(page),
> -						     frag_size + shinfo_size);
> +						     SKB_DATA_ALIGN(frag_size) + shinfo_size);

The head skb build_skb() call at line 391 has the exact same alignment bug:
sizeof(hdr) is 9 (including NUL), so sizeof(hdr) + tcase->linear_len is 9,
17, 1009, 1509, 2009, or 2010, leaving skb_shinfo(skb) misaligned on every
head skb in gso_test_func().

Please fix both in the same patch.

Because both sites allocate a full page via alloc_page(GFP_KERNEL), passing
PAGE_SIZE directly =E2=80=94 build_skb(page_address(page), PAGE_SIZE), matc=
hing the
other build_skb() calls in net/core/net_test.c =E2=80=94 aligns skb_shinfo(=
) for both
sites, reflects the real page allocation in truesize, and lets you remove t=
he
local shinfo_size variable. (Alternatively, use SKB_HEAD_ALIGN() at both
sites.)

pw-bot: cr
