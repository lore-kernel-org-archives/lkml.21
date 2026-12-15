Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797298317;
	b=ACjN636IKe9NXkDCRzB3rtdCKcSX92b3jSVCR2zHRMxD7vrbWtvuOKUo78lmF+mjFTZG
	 M+EujEUoe0+kLLsdwND3WLXE9CWkaaXY6DknIfu2JxoSGVWX0M8lngW64NwgLtTLwWh2J
	 cuCpUjp4I42fkXpNHGIDGgVTnMB+MzEo1/OUbMzshUjtr75qvxdGriy9K09Dh8JxcnQF6
	 pMkMtXuYCr+UeEU7PxFtLgQs2zVT2qK3S0dwyl2L18XkR44oLiPuzELkzSbY8X+HmkTt/
	 +D+8lIGVJiyltk97DCe2z7pxmwAkYTiIee1JMDOpSaENWH0z/+At1fX3Tz1s8DH4NyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
	b=jmCcNqWrsTwpf7k4p3mxL+QNQR4zLUa2GCpKjWPmUAiMurL9/eks4YIk/KbwueQOK8eF
	 fMmQHjXTJFyVeW496kqHuWyQ2Z8opFr5DUteyQ9q1JlY+f3FfIv6QvpAiiyfR8QNweG3B
	 4Aoi3OPHAxOxeaS303c16lXxr71db+emnSIuSUbJGZo4cxrMZYvTG+UcILRnoGsohgwVT
	 OFTXwFJGtRC3FKOz7comt/2HsLXHnHZVDgsFDTIrsb2edeDZQNu+3AF/XY0Zoovd5Xgh7
	 TeZGVNC9veiNxcazwQ4OCb0A5Jj942nY5w74IZOF/yCHucOf2wZ9toc1DKMf/ikTyUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVOmYdio;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5804A606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5804A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVOmYdio
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b0083b2fcfso300781fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:31:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797298315; cv=none;
        d=google.com; s=arc-20260327;
        b=HL908+yrMqo1xmjkLk/XtjBl5nI/EcjbRwitwrQaOERMp0MCQJhROU3tiUvNK0E6jQ
         vB1mM0wQEjrVMvvvoviidP3Xxyum8Rn1jnmW0HkOrlGwx3+AdVc8zcLDxb/vTy6cBp6a
         g1qhkNvFCOBp+V69yryBZMG4FKRIVXTy5kbZRpddggDlL+XnNaR2btpC+iufm6xspWK7
         rImMt5fBbvKZwgT1PhJzJ5eufFxrq8crq3MNE4I+0aTqCguNyTTHZ4n2WGxr3zo049b+
         qcrMNH62b/2YBFLPZTGeBeBseuNAxZun8jR8WDYfkI2ov4YqCN82isPTgx0ndwB3VKOv
         7dWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
        fh=aHcCkwEDEpVZQS23gB9EFg4f6eM0EHXN8i+hUhJsJJ8=;
        b=Qpn/46iQqEIz7EUDdBQgZG9CZT104IQCPS0ijOmh4FsVRzIIQMvQEf0YJw5S6VveyH
         Y/TiI/qQoJ/lg9HDfDg3xCIvG5+lPrUaXjWAicXuW5v/D1wMLEeqUlONRbvG0KdBA8sb
         QHjMXOnnHwedHgXZeb/g3IULZceFPUN28XQwwR6yh6USeLVm9KTVtrs5YQ+yUUTaD5bd
         31KTh5gSVsbi9teYLCbK/zKscymbRm3aCME814gZqKuZBEM3XV9zQilNv8TJGWo1Cuje
         Ew6wsLpa7yRuCUJyi/miko4+KF/lLulhGLv4/D2kHMaZYFk9ylEU16MeKsB9qQZH1LSl
         P7eg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298315; x=1797903115; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
        b=aVOmYdiod3huai39SFex09NrnKVN9nuveO7fyxE1guTPl796x6AJZUzrtvrOHZpA28
         vX6Qc1P/n/1cyLFzbjwg+0eOR6kZbzTHmuWtd8L6+MaoS2sJXJQPKZMcw2uAr5vbC5xu
         lp0LgzYJ9ArVHNeauJPCk+vTyHu9k58L+eh3lphNupQ62rqx5opAGwqQ+qROQKPwyZgE
         phzdGMlmDlpnxo4vv9SgEOBAf2O/j2/KUIs/9XWjYpbZ2wYWDDsFPKRKDl4PP7r3bHye
         q8U51IErjXBOO7slXYhwAO5o6JUx7G3PiX7t8bfsJTc0+PVdq9XTuf9BYA+v0d8DNIgQ
         EDrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298315; x=1797903115;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
        b=X6wYxThOxVneyv4i60ztAbo9ffeyc9aVWEh8ubkghGyR1BzaEMOIR8vZPiwTzF1r1m
         pZMndMy8uucksxmSDQaG4HOnk0CWs67mRAf5mOmGvJwi0U9MvXT1Wn9X/pNbDHe1lmt/
         zNIoMusSxm1BBlDuBfxAf3TzAIeT2dlJekDEFqFo1I18bChpJf4CDXNSGrv2RZec1Azz
         Ig8lyXNotcVfyN0nMl9jHbN4bhwx1YeLx6d0xU+b/COi5sZwJocNlxxE7DThAvPOvbir
         JrsFEt76wMf7B7gTgzdvzXvXcQ7u4spqtPAKgKdP0d7AYk8LxUy4iSOwtcI/ElbiHv5M
         oHBQ==
X-Forwarded-Encrypted: i=1; AL+hErHRuyIuRrAo7WWCHFLP4QJ4+34y+zLVPOJ0mUPkHsvdarPY4/fEyJH2qx7EcW7q8DGpRlmhgtS8Iy9pcBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE9pRhzhQ02Eu3AJSYSffN8u8oPVuFGwJyLj1BZyoSNiAdhoFk
	xFLmlEgrn3l2ACkAWWw0LZ3WoiZrXM5I8s48e+yqyqO8SXRCGqE2Dpsp0hs+Sp6bZunBUWcYtkT
	by0Q5665U3nMNfifyQACCedcLZNbIYO/RYY71EnM=
X-Gm-Gg: AZFdTZciw8G7V49wg5p9FjoHMOJcfEea0DmJhDlnBz60X4kRpzr2Vj1IRC+V0bf8Je0
	kK+HNlHZNoQcXjgUYcl4wQH7ETfcgmkAUkGVC9bUOUO6MxwgWUktqeOh4xaxr3YambD+2YYY0Fk
	mxT9GuK6jsAwzptRz4nFvUGTS7s0LfBfvfr8jqcknCCkWobTe3GH7TR9U8xXJbyW+6NvPsPema+
	4ROcbhgPLMF4SYHx+mGoD+jtLaI8IPfZiLZDCVj5SKbxI4+rP6FJUw7fbp3dq50Vq8Jxebj3jR0
	tHl+GZnl7pPXoUXU09ugz086BTGRoQqC1/yJX40aTEh9Lk0V3CeEHRpHeTsjPGTed4NhVpY62yD
	5+lXPpeatoqY/JYqXztclW0AJm49wKu0ropYkWw==
X-Received: by 2002:a05:6512:3095:b0:5c3:9015:772e with SMTP id
 2adb3069b0e04-5c53f0574f8mr238454e87.1.1797298315346; Mon, 14 Dec 2026
 17:31:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com> <20261214022125.150073-2-surenb@google.com>
 <381ad59f-fe30-4889-8267-13d25af2d0fa@kernel.org>
In-Reply-To: <381ad59f-fe30-4889-8267-13d25af2d0fa@kernel.org>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Tue, 15 Dec 2026 09:31:43 +0800
X-Gm-Features: Aa3M54plAiferpeTGJtkio0UpF_LWJOZEWFjh-E--CHrI3KB3yRCWEg1JnHKtx4
Message-ID: <CAD0eUrYGm9KGx5j6wa2-phnp9TBNwrebnM7dVp8GD_i2Am-cSg@mail.gmail.com>
Subject: Re: [PATCH 1/4] mm/vma: do not drop the RCU read lock in vma_start_read()
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>, akpm@linux-foundation.org, ljs@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, rppt@kernel.org, mhocko@suse.com, 
	baohua@kernel.org, wangzicheng@honor.com, ast@kernel.org, song@kernel.org, 
	jolsa@kernel.org, ihor.solodrai@linux.dev, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:37=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/14/26 03:21, Suren Baghdasaryan wrote:
> > vma_start_read() must be called with the RCU read lock held, but it
> > releases that lock if it fails to lock the VMA. Callers therefore
> > have to track whether they are still inside an RCU read-side critical
> > section depending on the return value, and the two callers compensate
> > in different ways: lock_vma_under_rcu() drops the RCU lock only on
> > success, while lock_next_vma() has to re-acquire it before retrying a
> > detached VMA.
> >
> > The RCU lock was dropped on failure by commit 0b16f8bed19c ("mm: change
> > vma_start_read() to drop RCU lock on failure") because mmdrop() had to =
be
> > called outside of the RCU read-side critical section. In the current
> > code, the mm is dropped via mmdrop_async(), so this is no longer needed=
.
> >
> > Make vma_start_read() always keep the RCU read lock locked. This makes
> > the locking simpler. Simplify its users.
> >
> > No functional change intended.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > ---
>
> Acked-by: David Hildenbrand (Arm) <david@kernel.org>
>
> --
> Cheers,
>
> David

LGTM.

Reviewed-by: Chuanhua Han <hanchuanhua@xiaomi.com>


--
Thanks,
Chuanhua
