Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797024786;
	b=g8VDEOzc7pgsYpva0zlq6Pnoj0yCriowvvBZCS+9jrERX3FwRK45z7ft5PrHVUK6NcyR
	 lE1g3cJO3WVJQ3pVQRpGMjL826xfvBuZJ9yPnCmB97oYcgUjRKMRExH+HgqT6kop5I2NY
	 Fxj7yeg62s6ybTV7XkoChQ9raJMKMa1Q80yvyHrda5GuEW2ATaaDiCYJQ8gRSie39i304
	 BEzJvZfe+rCNbQsCm76pH3NWHo2fuLfRAAXut3y3ocIqhz8/p8FkX3fqFovg8bVRmGVb5
	 uSaedHdleBjuhHJtaZ+t/zUheimvyfEr8iHcFRr2+F7Gpy8MsX5gPcMSkHYDoiyo7sQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gTtmzRi+145HU7bY7Fy8B4tomoPNnqNltjzpfpjTkRg=;
	b=U/F/OalEO0jEgc/NNVCYmZ86825ZyF97LPjG1sf47kFKgmp2Fyt+bNut0t3WMO0ux26R
	 jQpJG2S6q/6rFBsmfbMuHGy22tZ55XbXrNpBOdRCw0YuDJSzVi2zhUh58kmZbWv6Dv4wy
	 +r4QQ9jkCjjsX6FCBR8oww8aTR3VweZKRJJ8yh4rAOAJVkNLxYeIv7wJx6+9A5LhSE4MJ
	 pVa4FPiv2pfV+o+3/vG/ipMbBvviEArOl8U6Os+KUVFe2abk8RspFdNryUrJFKHsx3kWY
	 76X7SZ62jZ2OWpp87dkyA5xVwYxJ4bhxoEx7rrU9Yeo/P32I3/B9TIfeKg4UOyOXGBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V0Axz33X;
	arc=fail smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609F5606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 609F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V0Axz33X
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so913341f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:33:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797024785; cv=none;
        d=google.com; s=arc-20260327;
        b=Oczalu2gOesl3b6r1KhnfEdVR/X96fJ0UyT3WpIP0QJUq0xA9GoVY/YOcDdI8Nhst1
         vK15DVaq0F0EtqrTfI4Uhx/8QeoW6YizW/Vq7Aw9nGDX7lamFSz9Px3hvaLrO6urPt9J
         1A0pjlk0OEzqt3n3YFwJwLCyvu7lI7uiwkfoDEv4Du8/dDCWH3KA5yi6fu86HKh2KIqJ
         ovE9eZkWfpJ47ANTP/9hXAFXa4vOGZs/EK5rIHjSx/IEUuKQEgTr23G5gOUJwRg2tOkS
         23hZhJw6aN5gql/2HPhZmsnmVpEoVb08pbcLN+7O+yMFLh+ZMHih+aR24Igajt+0AHcX
         mNjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gTtmzRi+145HU7bY7Fy8B4tomoPNnqNltjzpfpjTkRg=;
        fh=kgK/wI3gcY2FbnrHeMF5OLOlgEFvxWllXJpS/x09p6c=;
        b=XYymznw42p9usiDQbARkPa1Pf0TEaJI3q6X+Bkfdnm4SEzbgJ5/ZIKGj0ib9wvbGHo
         OMbTaR2UpN33UF1iltAou/A5VGMlw7FrC6pf4j2Ox2ZzDVVfU1e7P8tp1hF1dqHtbuKY
         U5Ap7q+n+zwBZ7FP/YMMzpMc2uhLZhBntva/z3Efy7zQsz+a1muQOVeHG+BmkGl5WCft
         EJBKzqPDj0uhejSZ3iMcwGIm3ECbNc65NZs/uI6e+mBSKl33f820PI2YHTD3VZ3msAja
         1yIX8Kz9xspqBE5bk7s0bvNCGZjBPp0JOHgqhVYcdMLERMLEw0xZLDKsFdRoZu9MeCtg
         riMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797024785; x=1797629585; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gTtmzRi+145HU7bY7Fy8B4tomoPNnqNltjzpfpjTkRg=;
        b=V0Axz33XsxfkmeGG8kK1Q/GxZl83yf280ZtDtTokeNazaOT2TIJ/ZzhFffFY7GOgBi
         KULmL44TOkY0Nb5AHgzjnBYR79QEt1HCauwvYDVVHEMNW5FJUfCzZdz9gS+DrltiPLQv
         3JAz6jFe/01IL26A9Gachhw2WDfQlKjs4vvj/GXUC9ONwamfy8Bp00Gl2/0wv/Liqp4z
         PpX2RrWjgLHNcvGF75Op6QpSKIF1Md/2paDnOPlq78baxg28lMe9RhJMvjOA++vOIvjf
         aJ7w9bUCUN4U5ntx9Revu8iUjxmj2T4FUPFkj/zy5nNAcrwdxWlLJW+dmfc/OXEbI9No
         3nbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024785; x=1797629585;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTtmzRi+145HU7bY7Fy8B4tomoPNnqNltjzpfpjTkRg=;
        b=Vg5lCXh4oMrjHqdIED93vKhPU8g8xtibwqmQu13NMHwaymwl7r0x0j7k1SMTq04O6P
         st/RU33z+aYfI2VYUAh9n5CGPVDvNKEuzkpLX34x+ziR/GOWbMBMYQJHFdFLC9Wb50sU
         3NAxnPr1HQrHDX2hidcnEzggNIZ4JBq3gt/U8g+xFO8kIrqGv+AIgYuuGvrpdE7QRNYl
         U9qZrp39UmgrE4+wjl4fjgUbIqCaO8c1IKUVWh/UOuGfl+2iqFBtqq4rRogQoi/oy9Kz
         v9RTXbtKsgx/JDNYIYDp9VPko9otueMU9OtvWF0763XJXEiVKU5+Bx1JaZMP0dZ/rrOq
         ieUw==
X-Forwarded-Encrypted: i=1; AL+hErEPTaR+5NKjHE7vcTz1foe0NTtV6vViv1o1CT4zg76UgTJoORQdgq2rEUWfi3aY72saB+3lxfcsNCbgvqY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEz7sqk8huSvSMBYejnb3hPFw7sTraqkRrnpb4bGnNbux0rTl2Q
	koBGifKlnNKfaQxcRqqMNInhrdJcg8rAbCHtxDvLh2yovOZCMnbHj4sio3U4CVAVdF6CCRGoxrV
	biv+cNTyPWAuHO1gPrKE1o/L6DcTFXpokZrsm/47y
X-Gm-Gg: AZFdTZdkyibRzlSzXTbImR+5kG+7iHPLBIbPIlKVmIGoDNZ7HvCiuD5WDWUgbgcyx9R
	JtqCXu/zE4SGqNUXFiEf3LagBRGQgIZN39GbgmjSBgvy+EOl3vgCNlKQFSrw6WggdriZ09mpnRL
	VXLI64ou45vIkTkVcSO5RZIF0RYb7DJDFHjbSJJtP1sLbHz8LJF1YZqvPFDqFn8+piavu7VnzDm
	NT8Si4nX6fh1MuCd0krWJoxi+YEBlkxFM6voCON8GihSobVHQrT8KqSvvJqudXIgQL0l1g6Bl7K
	0iOfm6vdoy7dDkOZixa/OlsvfmPrYjZaIf+cw7hhyopNZ2GcKLPLF0twyFDapgmjpfk0uDhhCJr
	7X1NtRvPjoe+5IqH8oxYDPOiaDIJe7A6G54XRVaUhhEAUX5VRxnpTYtPrZ3U=
X-Received: by 2002:a05:6000:4a16:b0:4c6:e973:cf27 with SMTP id
 ffacd0b85a97d-4e33e9768a8mr6894033f8f.35.1797024784184; Fri, 11 Dec 2026
 13:33:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com> <DNGS5BHFVOCI.3MUJ9QDFC4NVE@gmail.com>
 <CANgfPd85VR3FzhhVPk37C0bo7LKysLOCNMU4sO6DHBBzisGKNg@mail.gmail.com> <DNI70OZ3KVNY.3POOM468KFCKI@gmail.com>
In-Reply-To: <DNI70OZ3KVNY.3POOM468KFCKI@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Fri, 11 Dec 2026 13:32:53 -0800
X-Gm-Features: Aa3M54o2Thpo1Uz6vJAK1jdV1kd_KiNxuBGBg8-X7dvNGamZuD7jQL-XXd1qLao
Message-ID: <CANgfPd_tK9B612LuPzASVa4EobadbAgRTW=9dUkOH7hpxUHLeA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 00/13] mm: BPF OOM
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: chris@chrisdown.name, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, JP Kobryn <jp.kobryn@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:41=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Fri, Dec 11, 2026 at 11:31 AM Ben Gardon <bgardon@google.com> wrote:
> > Is ManagedOOMPreference the primary usecase you care about? I ask
> > because I want to understand how you envision this being used, given
> > that the policy in this series is invoked reactively in response to a
> > kernel OOM versus in response to PSI or some other system. (Though
> > such triggers could certainly be added in a subsequent series.)
>
> It was an example.
> What I sense between the lines in your response that you want to land
> infrastructure first and truly useful bpf_oom is a follow up ?
> I think we need both from the day one.
> Production worthy bpf_oom will give high confidence that kernel side
> struct-ops are solid.
> I want that bpf_oom to continue being developed in the tree
> after it lands.

I was mostly trying to break things up to make them more reviewable,
but your desire for it to be actually useful from the get-go is very
understandable.
I'll remerge the series. It'll wind up being quite long, but certainly
more useful.

>
> > I'm somewhat inclined to only handle the ManagedOOMPreference
> > initially, and add the pgscan_delta stuff in a later commit running
> > proactively off PSI hooks or a timer. WDYT?
>
> I don't quite get why you want to push pgscan_delta to later.
> It doesn't sound complicated reading your discussion with Chris...

Probably it will just be a separate patch.

> But I'm ok with delaying it, but, again, bpf_oom needs to production
> worthy. Something you're proud of. Something you would recommend
> people run in production. Maybe for one specific case,
> but it needs to be real and thought through.
>
> > I'm nervous to take on the potential maintenance / compatibility
> > overhead of claiming parity with or, similarity to, systemd oomd.  Is
> > that valuable or would calling this just managed_oom_preference_policy
> > be adequate initially?
>
> Similarity is valuable imo. People already know how systemd-oomd picks
> a victim. No need to promise parity.

Ack. I did like the ability for folks to use existing configs.

>
