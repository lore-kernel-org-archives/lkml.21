Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796562597;
	b=EgcX4BeinP6EPC5VDZUxvmsyzBKjO8IsnI4tb4I8sAYd1MJENZ/7rjzEI8kjtd7YJcJr
	 HD1TUGomifN1L28b4fL43FT41vzjA0WPMyNyMP0Zz7W7hy1KV6XrR/01scyYA/2teeuJr
	 dNBoWJrl8+R89xVfmzx5MSQWRGFyhVT/g7WbuCMwZ6Hzx4TVDgZn0yeGHQ79l5ut/P/SN
	 cm55m3VC11GRHTQVCNone2tmvjicxW3yTJUZs9060FYm6wQPbu+l7iqcWeKJJcpTfahUo
	 Jf6fMY8RFrzEgCVUjMG/mfsxSZElHocFPeoIwX+86pG5X+Xk2pyxkYMvfcLo8NNz8uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+qU13ceQxXSOEoZ01DXaDWNY5UgX1EZVnuToM4NRfeE=;
	b=5cOnmsBUpBz+b+6+SWToV6fpMvoejy0lPr+9fp0NWyLYoZXJCZSGXn25MjpbqgwKuDfr
	 if1jxph0qC/rKcQEPDfmy9Kr1kB8cLJ0m9XF7roWFcLMzYLiZNapOqpO3n6xyfFQNZVYR
	 EBIZLsIwWRvYvSwTpOp6oHoI+Af6UMmBMiaJr4PC7grB1ienjksh1zeWrTfz41AfxOTtp
	 u1w/4sdJAKm3P6CO7CLxj3Wl3d1IXSMcbOSUcfaJTwiardgi5LV5cPYeVAyEhE5boEGid
	 /4g5gnDzAWF0eQb5EEDGvvqSGb6jtQuSh8PAABpgxh84MW+m5+IIkiWJuqMyBphQ1pA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2o7uohn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B43606A33F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B43606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2o7uohn
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4e2fcc300so21925477b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:09:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796562596; cv=none;
        d=google.com; s=arc-20260327;
        b=U2jxx/kaApFfP4ZUX6CagFPu4UxtTEisz78rQR8a48tEGIXt9QfXYVAIpir2V5slSS
         tYSKMPrap66pHDfN1xq1jWoNwuwYipOur81Au90IsG850P4u3lSAklzeqjftTeeRYYz1
         7kP3fHC/sjfpUYT63x1RAwKgzTUXtCJYAZlVV3bwZiLTOxOmYxJheHiXeTzehg9plB0q
         vN738Qvu6KpHywXJcfG3MLJLGc+PuTZuov9Kdr+gflz/I4yVGBDy9I4Hbu5vpeJ5stb3
         wD2e21ZztnfkMS50IZo3MrHSnK0X7ZY9kezp2ac7RPkSBWOpNKtZxzl7PkLcAIFZfsUv
         49aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+qU13ceQxXSOEoZ01DXaDWNY5UgX1EZVnuToM4NRfeE=;
        fh=UPcWeUJ3k5j/avQFDtFjprZf65YkSjpHeRIxMltmXq0=;
        b=logcfOkzEPO+2UItWCyYeLV9DxgPgRwLkBvWEOX6jghnJNzvDzfvuXER/LZ0Yl9Cgu
         XRK+2OMATfVOx7YWL5L7nYcT6K6Scr0OoaqLVFqMYfWrDGwJxxbvE8bxkEWxczDqX3Jj
         U/7UlazUKMy0nMpx6w7FdRz56z4RB/g0kpvC7JkYfvXzNAtUmfOiHorkcGxcqzIUItzE
         O23JC0nPagqq74lSEnBZhXc6X4RJ+e0wzAvTAGu1CC/W27B4LIlZnfygU781eiqiXYGi
         MN/IDdyFfTLByZn3+UskiXhRECHknf8Qi9kqTnRVRT2shOHwRDIKjNaEaqjqmc7CfdRS
         xxmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796562596; x=1797167396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+qU13ceQxXSOEoZ01DXaDWNY5UgX1EZVnuToM4NRfeE=;
        b=Q2o7uohncuZgae1hMGXP3zVq+mIVJruEhWWanYEkIzvjy59Tkk7D/kIuqCtXPYGjXl
         0T9AbGAWhJAqkeu7GMisMRX4962V9gSRR8MIVjwNummM2ghVaRUOy31DFH2ajEIeJ351
         v3plpEEd9vjbcBbfYAZ4VEFZSm9TOtwhKiM8RudYJZcIatgsgrHQfw71COqVIPjsiFCi
         6ODZJwWWL/bt+DJagAlPl05ofM1xuJ4c3rQm+M0Ww2OE7veoy4mf0U3LtxYZKDhvC4Ll
         U0KZw+sc2jeXDj/Yia3ePlG1jCTWufvflcDOOqkCXoHw+Zg0wgS10PfaMW4T1/loeZAN
         qtwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562596; x=1797167396;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qU13ceQxXSOEoZ01DXaDWNY5UgX1EZVnuToM4NRfeE=;
        b=oSavnY2XVbqnAvj52yQ5lVWGfTIAcNp/8hxB7ZI0bmw17xad4bcc5M7cloEzjTWYQK
         pI0nUrSbGFnqEDHXNJnmAxFsYUwusTaq7ashqNeefuH9xfZ0VzVibWLCXHT5hKp719+r
         rvVT1QrsdfGr/A93bqrYjicUEwafLqOzIqJCVG9OQE6oOHZOOnlSg82V9eys4guD8Asq
         BYjeZiZYsg05C23ZB8eYcIavJ1Rkb7mTqbrJ2GPUkh2zLQFo9oFLSDiKqWV4YFG5dfvF
         y+qZjygkaYIqC5B0r62i1ys//TC6sGClLlXrsekgzyBpK/FEbF+7aUctrXV/5L3v6+fB
         OICQ==
X-Forwarded-Encrypted: i=1; AL+hErHWE+IVVR/+vBe7GVLPBhPFtWNIytxPqjjwSMwZ4u79/qbxQ+gvXrcOL9XHx68Ihm/E23tjSJqR01YHxog=@vger.kernel.org
X-Gm-Message-State: AB4q+uFum6hQezNg6xVj4eOT5lBtLz7zrFItcBx1xS7qcVzJt0jnJljx
	Lz3Blv2tc9ZPPlnJQw12IOdttnfI0BuCGxPbK1UUVnXjm1GG8E33YgypunDaHRpc3z89d9fUgF9
	V667Fw57MjO4sf7P3T7eEe5gwWj445Yw=
X-Gm-Gg: AZFdTZc454y/+nau5A7knHIRn9t2n5X/Y+AlwRw5V4EY9yiZMMBAdV1wpEziLu/dsHw
	HHmReUXVmmrR93+xzlKH9eoMWl6P63W7miCZhypDMqBW6mFFrO//B302KRjRyjNRDXG8Ozka8/D
	KegA/6idPJTOMf+KBOjefzN9ACutqp6gzX18u9iA9vRAotqy3wmyqqGXr0lvzrgE6cQc2uz8MAy
	5Crx0WW6U85MSNUiNZSgUWVv5tOFoIrTev3gL6QDnhjlKix3hFHeM7p0SAhaiP2Qt76R3++1d1w
	iYJ9YJBhitPzqkm+FUL5ZBYpSDTo4rWVOGhHMMfgAXf01qQh3h7kGdR9JU4yCNBavo4eRR7uEBv
	bsy3ZtNqMzgVplc5BhF+5uOKaNmIqkmRo/R4BbYQ=
X-Received: by 2002:a05:690c:6101:b0:8b4:cd96:e2dd with SMTP id
 00721157ae682-8b659da80c7mr27749247b3.14.1796562596308; Sun, 06 Dec 2026
 05:09:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206025407.560876-1-sidong.yang@furiosa.ai> <CAKbEznsZaFFvpy9sWg4X6a_GxDyc2w+Rh5XmVaksFeDcV4y-nA@mail.gmail.com>
In-Reply-To: <CAKbEznsZaFFvpy9sWg4X6a_GxDyc2w+Rh5XmVaksFeDcV4y-nA@mail.gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 6 Dec 2026 22:09:45 +0900
X-Gm-Features: Aa3M54qEIbYHxk7GrDWYgfzU9gGZ9qZo14kH9BMjen7W-O_4FCxfE5KShU7O6ac
Message-ID: <CAKbEznvL3igGQQrYLPrEKZaWOudy_mPzXNMt2R8-JtBZgo7UPw@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Count a core only after it is initialized
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
	dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 9:26=E2=80=AFPM Gyeyoung Baek <gye976@gmail.com> wro=
te:
>
> Hi Sidong,
>
> On Sun, Dec 6, 2026 at 11:54=E2=80=AFAM Sidong Yang <sidong.yang@furiosa.=
ai> wrote:
> >
> > rocket_probe() increments rdev->num_cores before rocket_core_init() has
> > called drm_sched_init() for that core, and the DRM device is registered
> > when the first core probes. An open() during the probe of a later core
> > therefore passes an uninitialized scheduler to drm_sched_entity_init().
> > That is accepted today, but [1] is going to reject it with -EINVAL.
> >
> > rocket_job_open() also reads num_cores separately for allocating the
> > scheduler list, for filling it and for passing it on, while a probe can
> > change it in between.
> >
> > Count the core once rocket_core_init() has succeeded and read num_cores
> > once in rocket_job_open(). A file that is opened while cores are still
> > probing only gets the cores that are ready at that time.
>
> IIUC, the root cause is that the DRM device is registered when the
> first core probes,
> so it is already exposed to userspace while the remaining cores are
> still probing.
>
> Could we instead defer the registration until all cores are ready?
> That would remove the window for the race altogether,
> without needing release/acquire or extra conditions to manage it.
>
> The component framework can be used for this.
> Roughly:
>
> current:
>         probe(core0) -> drm_dev_register() -> probe(core1) -> probe(core2=
)
>
> new:
>         probe(core0) -> probe(core1) -> probe(core2)
>             -> aggregate bind -> drm_dev_register()

I've sent an RFC patch along these lines:
https://lore.kernel.org/all/20261206-rocket-component-v1-1-57d3585c69fd@gma=
il.com/

Any feedback would be appreciated.

--=20
Thanks,
Gyeyoung
