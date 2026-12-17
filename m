Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468048;
	b=vCEWLrJpfZGHobMUn9x79Fg8R3v7kNS0pCGf1vzBQCpfQSck1ZaKK1GBriqd51mHa/A4
	 xn5/VIZD+p/eg4ExVoywm4mh+plAYgl/u7d5OEJIwNGDcAXzm0c54Y6y/opOOQ5jr5/rl
	 wRdL9g/3Qp1/YqcMDcSHIT2ItIOMYtG30X5QpXys7gA/HkTNDw2fJFAsc1cja6r3HagPH
	 YtYyArsVbXJVRprbTsWMF3UWG7wWiEhffT9vC+MBGS7isgFohD80imxETxlqdGIi8w+ao
	 ngOTKqCpoNHURrFm4LBTSFjQG6dg0e0dRoZcXbrMVhG6nrRLlihk2KkwuhDaennsXBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468048;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4YkGxrUnTYBsSVRbfNV3JkugK+sFPQFeJEsal2TBxCc=;
	b=YMm14rxtMeAq+6351x5WOOGn/lrIlSUSNkGOksuPbgAlfSRf1z4T2d91H8lguRlq9vGk
	 qynm27PMuQor7now5AsExJJKr7tUX6glGi7jgdmc3scWit7c5Co97XycDIn2RBqFMsZAw
	 UwMHKZJQkBwNo39pjAuyJF4fYAelDOsCkjzp0/qTYmjBVWNaM8rggHsDs022YP+CERmxd
	 U090288siZAlZq9UferAxfPPZaoKBIWUK00pzNG+UM53WYxhIo1Z9ZlcqIk+gbrY93ijT
	 KDf2QPmWWAO0JTVLdE/J6Z/qlcN2EseUjNS85qBY3AGwMY3zaXFi61MTzdbZBSNYXzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rz0YVJ9J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D6D606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rz0YVJ9J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8D5A1F01570
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:40:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797468047;
	bh=4YkGxrUnTYBsSVRbfNV3JkugK+sFPQFeJEsal2TBxCc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Rz0YVJ9JpJIol++K1vipT0pGxpHUzfg779PiE2qvREmLYWBCpxBFbTr3/3WahYUEz
	 dJa0O9dglm8IQEqAjxiXdKXqmTyySfveBCnxP7eEIjqFcGve5q1wu94dwpEiz/TsDY
	 VhgS74qSCXuOLzy69bjAsC1yBfHc/ANALf9gzQs86dJV5uWso5/FZ+kmJv+bfL2+Dr
	 mEDnwBCDO+0fhwLwOkuFC8doZOukZedXuN2UIiRpg7g8myGa5ct0rKHGcdF6mwVb5j
	 EF5acBW+H+iXdsVxKak0sHV21FNyNh9BLHPMh/ShpT3meKiMngWkBiqaJqNiJNMMqu
	 juk5qB0b0qF6Q==
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921d556c05dso8088656d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:40:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEcRPwLSR0ortRJmTu9N03riO+CyRKO7vmhEVSrzyCDTbL/aNxft1AXxmzCB32kBpr2M1eRues3rvT0QyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9jjZbx/lPSLrlMRgUyOFEFP2gINNqSgK2i0c78zUF6H6dgZPv
	iLn9+jG3SeIlIaAKgcIcfv+Yce7jgKhD4Rslxu1FB1QPRItwZLtIyNd3xpoU0j7bkYKqVhNwJc3
	aGPhUU+C/sC7uDID3EblGBPfA9KuKLtk=
X-Received: by 2002:a05:620a:29d3:b0:94c:a370:37e7 with SMTP id
 af79cd13be357-94e6d544992mr346177085a.23.1797468047262; Wed, 16 Dec 2026
 16:40:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 17 Dec 2026 08:40:36 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wZ5mp7Uy=00QfymsYPei46CBYhk_owtDVBsECGzA5LpA@mail.gmail.com>
X-Gm-Features: Aa3M54oM7QlfI69jQJHVb9QMEezIFuS9eoLZzWn1YMIwDCUtInpOAKFhZbynjRo
Message-ID: <CAGsJ_4wZ5mp7Uy=00QfymsYPei46CBYhk_owtDVBsECGzA5LpA@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:42=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
[...]
>
>  The batching framework established in this series allows us to make lock=
ing and
>  bulk-processing improvements in each stage of zswap_store(). One of the =
ideas
>  that has shown very promising results is to replace zsmalloc with SLUB
>  compressed caches and an RFC will be submitted separately for this idea,=
 that
>  directly optimizes zswap_update_entries(), where compressed buffers can =
be
>  binned based on size and bulk allocated from SLUB.
>

I think a major drawback of using SLUB might be the loss of the
compaction capability provided by zs_compact(), which allows us to
relocate compressed objects to reduce fragmentation.

So there are two dimensions to consider here: performance and memory
efficiency. It would be interesting to see how SLUB compares with
zsmalloc in terms of fragmentation under long-running workloads with
frequent swap-ins and swap-outs.

Thanks,
Barry
