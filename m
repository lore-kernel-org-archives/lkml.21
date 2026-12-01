Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796087838;
	b=nQmAWMhOGKFY24r+ArcPNdfsPD1PYi+DBnF5SZc2kN0H5Uh+p/HWKXm8XEwpHb0DvRwM
	 XQuMu3yKzr/SOIXh8zJEYI7z7WLXswuSdGKaWHtaiWgzlS9jUWVEAoOn1yZkrDrtPxHPc
	 70KYEg9emLoQIn23YAR2CdhiWmLASrpAlnx+bJvOlvyQkRC+KIhHgukQe6nm+zPQW6zq9
	 QE6SoI6Wm5FsG2nC6Isdv1OylkH9/d3HruH2E2UFFxzYXHzRI+ebYkvWNfLjb9RGCuXcQ
	 d5eKRS+dB9P5pgnl3GISc8+cX/CHxZFe7x5NAUVkN7TQ2Bica/MIKEYGr8asM2aj1jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EM0VXWh4XROHTmk3bjxjOpYzDC3Ffbdf0DUo1GTKozs=;
	b=5Z4bA8Ocl0R5azXYviG8SYIzc8yrs8riEjHyHHQwrjmgxqopbko9678rqRDszxG1rwhD
	 KqnS6J7+SfDden9W7p9g+flpUyPTmaA8DWBBXWn0b5zZFd4Dyz7PX8Hv4jHxOnkSSS7gz
	 3JabSdkH+FKczKIRX4sDls/aOo0mbAJ2aVlhxh/slAdSRN9JsVIvVolJ2I8MzRCzltDLC
	 IVB4b2eY5pF/SfK/ZwyM96bROGQgTZ9VM4NHOojsxY8Zswyx9WZ3T0UnwCXEiD4PFPuGv
	 aONXD8GlX66Pa5I4q0x5xHymmZq52dIFgFqx/PJUYIrQ1ts7D13z5VD3wj1CUGzqV6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QN1etWn6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F340606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F340606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QN1etWn6
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4ae5a7c2df9so8396402fac.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:17:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796087836; cv=none;
        d=google.com; s=arc-20260327;
        b=DgQW6LvWbwhHwOwgCi3/6J6I6jho3CEU/0KAaQlW6z/jK0C+kZUs4q/x4VRWEqzWoy
         b/2L90wMQL74QlggL10UTDCfTBi0GLkyBAi651LOM55nSvhXu+jnZ4X0xg1QnNTV7AnG
         qgU1+LQ/MCQrghcXD/VEq5yqSoav1+3tRuZA24u1lbT596xcW8aY4IRZ72x8B5g0KTk7
         Px4HVJD8GIGqMwQeIS09IiT3Edja9rabzuMHEEn9qXLNPhs3JcHTpYmoinEbYHLx6bv5
         0MyNTkTSiA0Mq02Zz4ol6ozLFiztmzXoPqNH1hm46J26knzVl4YaxVkoaZOODAmpV/Eh
         0h0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=EM0VXWh4XROHTmk3bjxjOpYzDC3Ffbdf0DUo1GTKozs=;
        fh=H9kB2V0BnmhG027lP9Y7y4ZT93B3P66CSpPtqiXTXCk=;
        b=eJD/1YEZbdYAWIO2bd6U19SYQV2viMQQTJXwpPRq453Bm79oVnG6x0hrjzjaNEXbMB
         kVXS7B8LdhqNVUfxcPc+PzJz3Mj13s8iQ+NZuiXZz57u6OlFuIpjsIqb75qlViyVJi//
         MQ2eU9JDteQLtndrtDbU75j9qPPmor3pxUcBbs42gfc7bfJ0kfIcUXphKP0C+gLXkzBM
         zrRf5syBk/GBstRybu8xT6imfxVQJxZjtwkMFBsNGZbgCNfkhe/uoKDKd+6zTtFUI1ww
         QqFgY2VfNRXMHV8w0xSBzu6YeECwlw+lEtWBK9+5+k3YEwCMVVlWg3l4wPJbVg4xfUx7
         BXcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796087836; x=1796692636; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EM0VXWh4XROHTmk3bjxjOpYzDC3Ffbdf0DUo1GTKozs=;
        b=QN1etWn6hI/tDhCEShpHxyAUYLn4TXfYgF25L0EgP24XRcbucUih4/cdRpYpxbLlzj
         HGPFIN9WehLPbcm0Yx3IOBVDJmNTJqApPi0uhRNOyvIjQufkb3Qte+ztvuSUuQi51Ggn
         0cRqUrwjZo2fMJCWyhes6GpJWUwUBc/faYmvvOU2pUgQBFo8LgxwLABjme3eaO7EheUo
         YmC2y2JHBga2TbHn6MuMy0WBPlxbwrkgPd6nh/zVWbBe8cyZpY7p3OYYTnzI7FpZjAoC
         AEvzbkLzm5krJXRImPeWNnKdR2gGwgVGfsXY4zszQ6eq03zpCYlwAl3sXmNJq6FBNzNQ
         ecYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796087836; x=1796692636;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EM0VXWh4XROHTmk3bjxjOpYzDC3Ffbdf0DUo1GTKozs=;
        b=0xBXzqVWs8l0Hh1eU4B3KWcQ750/46+l6sV0TaWpgZWiR2xj7Iet0r4KEohb46/rh1
         F+Fwnm7mBJvnji7lPUVsKus3/GBc/kWGrYY7kTC0ylRMrpd+l3LOvnJa0RBIpQwA9Bgj
         hegD+NIG05ZB7IGUaKo3Z5/zElFFdD3nTWFvF/CW3x/8gm90+VEZqYAwlqjQp+xns9js
         i9DLXBuMvl1xOzJm3nAll3/jk4wcLLxaYiKRQE3cwFGfUlarQ0i08TiKIZigA0Fgnm7s
         8/VxOHUT/FIxe9pQqv/x4KOIHl0yFFhb5rnw5/XoSYtZM9YYwnhW0Xywx1W6CQfdMhZZ
         +K2Q==
X-Forwarded-Encrypted: i=1; AL+hErFJmfgSwg4J8VfGUc2StzBMmTSR5tN6em4h037BzXNKkhW8k9Zx8XoyiIG0p3P6ObdJcqiACCN/MtzbFZk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vdVEmWBB2UJm25NhxLNMi6xEhCDkrtvuEkG4CQC6QLe8iQLzW
	D4hKv99vgXs6erlQdUhX3XWRpdEhtOHWsuHaNwKOEFduuNhyw4hUM0LWscUHVBzGVD6s678Xxxe
	+gN/gpXoOTuq/eyQXZ3qh9vPGJ6AUitk=
X-Gm-Gg: AZFdTZe4ftcDvmg2UmWC8ryWP9hGrGgY97KsIJosAdEnEasPOEvrXTUYEH5fdAYz3G4
	T+bxYj+/r06ALLqUwqMjy5WscK2yyPa6LktkglZldCDclHt4oQend6bc30O/fQQvW3mmhVsvkbS
	ZbhOPQ3oJEyTEass6YfAC3VnsCLe4OTgoe6dUQds2WH2qZQ+ZqYrhvKG84zWsmcNABqtIOUFa6v
	ObVNgRsYGSYuTFDxlhRQLlSkSxQuy+SD0j2op88md7gbAeHciIYEheyrCf0xaClHthH0iLxauBT
	WoJjPxRILWmof8UZ8bo2NXru9/0t1nWgLp/NdzCUJLjhjBg3zUGuIVmQGVu08ndnIO278Q97/E8
	OJZk5hUxj4T+hK9N4jQvZogs/78tDgFaOb+N2CHHh3Sm5CEc4cULcaxwknfStgXi51SgwJJms0D
	j6EdrYkMdzgL6GHeuICqkC2FC1hmJVKgx8bAOR+qobGeWsCfk4
X-Received: by 2002:a05:6808:1a1f:b0:4d6:93c3:3e8e with SMTP id
 5614622812f47-57a0d2e7173mr32435081b6e.65.1796087836414; Mon, 30 Nov 2026
 17:17:16 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 20:17:13 -0500
In-Reply-To: <aw4XeQOYZ-7iz2uG@os-N5J97HY9XQ.tail2dda0.ts.net>
References: <20261126-hugetlb-resv-drgn-v1-1-345a6ee7c08c@gmail.com>
 <FDAF27F6-A5D1-4911-BB86-6645272E2BD3@linux.dev> <179578806997.38.3754686117717776990.b4-reply@b4>
 <43b57ca6-cffe-4fc8-9622-c3e3645d2976@kernel.org> <CANOyQmF=a=iPi65witUpcEtSMtVQ4g-0g5NeS2aa755c4gKC3A@mail.gmail.com>
 <aw4XeQOYZ-7iz2uG@os-N5J97HY9XQ.tail2dda0.ts.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 30 Nov 2026 20:17:13 -0500
X-Gm-Features: Aa3M54qGpN_sBHfIL4BSKOUj-Wc9DN-dVZpbUIGHOh-UTriIxULEEfVIkIiNHh8
Message-ID: <CANOyQmEAe945TGN5rNJ_tFdgF-23bx2384_mkuk_vPKp6HNxBA@mail.gmail.com>
Subject: Re: [PATCH] tools/mm: add a drgn script to show HugeTLB reservations
To: osandov@osandov.com
Cc: vbabka@kernel.org, muchun.song@linux.dev, ackerleytng@google.com, 
	akpm@linux-foundation.org, david@kernel.org, enderaoelyther@gmail.com, 
	joshua.hahnjy@gmail.com, kmehltretter@gmail.com, liam@infradead.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, mhocko@suse.com, 
	osalvador@suse.de, rppt@kernel.org, usama.arif@linux.dev, 
	zhoujinmeng@bytedance.com, ye.liu@linux.dev, linux-debuggers@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Omar,

> To be fair, just about everything in drgn is closely tied to subsystem
> internals, so I don't think that has much weight on where a script
> should go, and that wasn't my point in
> https://lore.kernel.org/r/aACaf4_molKromnT@telecaster.

I agree with you on this.

> 1. How reusable is it?
> a. Very generic -> drgn helper
> b. Specific but generally useful -> drgn tool or contrib directory
> c. Very specific to a handful of developers of a specific subsystem
> -> kernel tree

Yep, that's also why I submitted this to tools/mm/ in the first place.
The tool seems fairly specialized, at least in its current form.

> 2. Who will test and maintain it for kernel changes?
> a. Kernel developer -> kernel tree
> b. Author will support all kernel versions and write unit tests ->
> drgn can take it and maintain it from there
> c. Nobody -> either drgn contrib directory or kernel tree, doesn't
> really matter. The former is usually easier

Personally, I'd be happy to maintain the script for mainline and major
kernel releases. I'm also willing to write unit tests, though that
might take a back seat when things get busy on my end.

Thanks for your perspective, Omar! These guidelines look quite
reasonable to me, and I'd be interested in hearing what others
think :)

Thanks,
Aveline Noir

On Mon, 30 Nov 2026 16:40:25 -0800, Omar Sandoval <osandov@osandov.com> wrote:
> On Fri, Nov 27, 2026 at 08:14:19PM -0800, Aveline Noir wrote:
> > Hi Vlastimil,
> >
> > > and automatically detecting which scheme applies (not from version, but from
> > > what fields exist or not in the relevant structs, etc). Like e.g. the crash
> > > tool does.
> >
> > LGTM! I'll work on that :)
> >
> > > IMHO it's better if the support is part of drgn itself and can be adjusted
> > > with kernel changes while still supporting older kernels at the same time,
> > > [...]
> > > the user, who doesn't need to fish for the right kernel version's scripts.
> > > Which may anyway become out of sync because nobody notices, and are only
> > > fixed in a later version.
> >
> > Regarding placement, this ties into the discussion you, Omar, and Ye had
> > back in July:
> >
> > https://lore.kernel.org/all/20260715-b4-objext_split-v1-0-9a49c4ccf4c3@kernel.org/T/
> >
> > For tools closely tied to subsystem internals and accounting logic, I
> > think there is still value in keeping them in-tree alongside the kernel
> > implementation, as it can make tracking relevant changes and maintaining
> > the tools easier.
>
> To be fair, just about everything in drgn is closely tied to subsystem
> internals, so I don't think that has much weight on where a script
> should go, and that wasn't my point in
> https://lore.kernel.org/r/aACaf4_molKromnT@telecaster.
>
> To phrase my preferred guidelines from that message differently:
>
> 1. How reusable is it?
> a. Very generic -> drgn helper
> b. Specific but generally useful -> drgn tool or contrib directory
> c. Very specific to a handful of developers of a specific subsystem
> -> kernel tree
> 2. Who will test and maintain it for kernel changes?
> a. Kernel developer -> kernel tree
> b. Author will support all kernel versions and write unit tests ->
> drgn can take it and maintain it from there
> c. Nobody -> either drgn contrib directory or kernel tree, doesn't
> really matter. The former is usually easier
>
> Thanks,
> Omar
