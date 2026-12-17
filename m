Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797475621;
	b=w5vc2+9EWBzwcrTpjUxo2YSpwLNQNMmyCcIu4KYecyTZfhTwgz6xE7c571kB+Dw4Zjkm
	 +y5XPC84H3mlwywKFoWPijmleJCLUhdLX82aowyaS3yvgwp9y9JWCSnXjh5l5jdhaoMle
	 bj0IZWvwbdUJlKGBl0h0kk78uIJU6T4jbMPZhOsfclP9ARKKk9BXN5fnJHIG5I41+6gSM
	 yi/srWxVkiO7GI3JgM7AcRglkpcaaCRWXZQzCW37TrYuQaI45W7iifBlwl1T3Mg71SDBA
	 4fSu+2R0Inqv1opPDpADslAuqrN+fqFhDmo3GdSSvT18KEVeXKm7EmzE/3N5UUYRdow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dfO+0nDvVEJsnN4Lrq17JAtUy2q5sOjH3YjkYyUH1sk=;
	b=BNw9SOc82cwqW2OBpC9h9WLrodMKIsD4SqkHKFBt4ZPC4emzbVa3XKZukL+B7PENi1UU
	 IuegpiyoPZ5paVcMvQoKPpWZGxEVu5Mk/4DGeY1pLHq00QCExoLV7wZNzVsVvKN3Ais4v
	 9TQU4jBc5btRCZ5TFhbEiO17+dSkry8H4TJnSyWVanDhBEEh2/rgDT9GRZRNff0mIcYxP
	 UDi+SYO9vVZG7XV2amO7r9AvLonEAyvuy7YCP9eE53iAWIRw6gRdyYKbWvPvzKj47JiVC
	 M8Y/s6GXgJdDw4kG3xREpxFnvFvKssgGoq3Tl0RGitWNS7RU6lKxdFuafs0vVaPA0Ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUo8Xq28;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A4D606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A4D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUo8Xq28
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a9be758734so101525f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:47:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797475619; cv=none;
        d=google.com; s=arc-20260327;
        b=Mf4vWlPzbTTpkvsJhgEYva9jntKJMNS54RkEP057rhktNuAZ5uQM6xX6eb7bBkJ+Ur
         y6m2EmE+MPb99giZbcvot54FB7YvleKATrNpzBZ+wvVYxZooMEIfi+8EtBbV9cZCWkCD
         A/oBH0mBaUAR0R5uSXRgl4MextH0ESWv4Vi6oQ4ZxSsF4JF/0O0gyuA+3fnnWzUQ7xDE
         /TGVUqRd6ddZkH/RRv+Dp7UExivwXjl6ffrkIKIZpVRjtKWNTHc9MFdtBZ87JohbyYaO
         mzTKoU0uTyxdho3ScNbK1aqlxsZiK7FP7Sr3dNqkpq5T6duII0VVuteBeSsSU86eiaXM
         v3yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dfO+0nDvVEJsnN4Lrq17JAtUy2q5sOjH3YjkYyUH1sk=;
        fh=UuxdRs25dE/54F60v9jjbkfVKz843od/W+Hj8RPIyjs=;
        b=Hzphl3Qdhn9iLKwe8LlZziwfmb6yKBn5IYeHfQPl+brV7iCyx2YSJtwM5bMtkB6kJq
         sCTlVa/4Wbhznl9ayaksA0z5FQZrqqlmLJ+dq0qFlJp5Nziwp5ZWqxRmtdI7PSb7dWF0
         GB5mjR5A1HCa6MIurpOp884rdZQaFOxINz9QLQGIEjolfJgvtWToMdS2q4aCsaGLlsWc
         2U9m2+xysydIAj33Db7ZsYzc+wPHpuGRhuDqbEsCCyf0lnIdDxFnPrXHkLbdBuL8XXqP
         0ivwAnUp6y8wYY2eRaEdbcXzSBWEXyzeutYoX/47WX4oN8oPIagUPedo2IKFiO+pqIgb
         MdFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475619; x=1798080419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dfO+0nDvVEJsnN4Lrq17JAtUy2q5sOjH3YjkYyUH1sk=;
        b=KUo8Xq28aD1Z+vLg8tV9IiesNuDI5wRfmKnJalClGcOqIJvMacJmsp6ANeGUvupm1N
         pD5aXmgIpJXe1VyhfwRuy10DM7jjrA8XDzLPUqijgkdDAKgpdp202xgbzkx9TDf1ktvq
         hQPUbelf4bY3x30cb4X7PUwnCpm5+V72b1594WnUBmLSylGpTinan6CZSTLpeWXjYls9
         CNih+2e/bgu1kEmnoRXV1fSvpvFC9u9r9LoT1W/cTMSeS7n+8G3b3OCDrgXyeA8CCAsH
         e8GuRXLE/NXySSB1PRYmo8jy2j/kcJoF+Bsq456T9gAsEju1UDXoHLH66JxUq63B1Btm
         GSKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475619; x=1798080419;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dfO+0nDvVEJsnN4Lrq17JAtUy2q5sOjH3YjkYyUH1sk=;
        b=ajtAIBSD52sH6UP+LdKKsCRbLYSgK783in9ls9JIJKXO1x7g27KapxBuqx46hQvmKc
         iX6u867+Sb2k/+TL3CPTTOYrXqMx90kO5fOIOiJHR/vLbYaCsfrD/gLr6v055BnLcipT
         9wNxVpP7aEkW3Goy/WpG6916GFwGovcpQAWUywf4RCA3lP2i/z15iXFVVIcuWNrzk9dc
         XqMp/U+Zr6h5FpygstaNOtabCyMnuFUIWxr41DpbBSE7VlXbSVzTmwBrIzNkjgKedonh
         bCYm/vumAeegoZqUB5boEOyXWpYns6WUyPSNq2Mxr0EngOBRFDYf4AbMwqyBcf0RWwXP
         zahw==
X-Forwarded-Encrypted: i=1; AL+hErG3pckeDA5QH0JMYQ9gV8K6hAthzxoNaNO3xFp146qplwOoG4iHYPHGYWnIKBAv0WKRswN6UAZfY0t/BKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4nfUpYy7VrVQNaJ5Kr7uLZVWyRTDeog5ZRLUOMzlDmRGL6Mr+
	z1tubmv7wXz7UWbYNRrItkNOzoLeszTP74i/j6qA4mHn65hSDip2+wiUtQZao9h9gVn9Hft9UIw
	LxE9jUInmYRMrp62dI6zTrgiJmK/bPzo=
X-Gm-Gg: AZFdTZes3Z9kf3qKhSWDKCATjYrwgY9pBUnPWTsbdmNZC8N/0YjRQfxaqaHEvkoMGQR
	828lhXfU6XTUnzynsIAelYGoJa40n/CWwbqsaqvFY/HNEkSV5h/wu7LLLKnYzjWao8bKtiadPbp
	IKK/4ukX/6fmjNBP8vrPxmWg1N/JMrsORp662uChqF4tttQ3Uyou6BTqKJvxIGI98SS9pq4Py+U
	if258Kc8RomgTUkqLSCqUontEjC5eNoiOS/K5uEH6YYr0XMJF85Vr1EFe4xR+fGrPQmyQk1kxrx
	Rw7C7pIoTCjrItYgph86rPGeXfQLc94SGC38DikoVWwGETA250vNzfXm7QY9pIK2rZg8pL1Ct0e
	pXPH1GQ48boArP8e7yyj+STy6Pqws7R4NzBTLROuLW9RtpCcaJj9OLcOycU/ArQpVd4iUUTQgGa
	rdBkMvf2MGNPDXhcWBN1Q1+aIva7ks+SmJSmZOgKgPpBWjr1pCIsjMdc2Z7QNa0BOUUWR3w1C8A
	udU
X-Received: by 2002:a05:6000:29cd:b0:4eb:b329:ea73 with SMTP id
 ffacd0b85a97d-4ec1d79d5fbmr495559f8f.19.1797475619046; Wed, 16 Dec 2026
 18:46:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216133440.3663947-1-joshua.hahnjy@gmail.com> <20261216133440.3663947-3-joshua.hahnjy@gmail.com>
In-Reply-To: <20261216133440.3663947-3-joshua.hahnjy@gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 09:46:47 +0700
X-Gm-Features: Aa3M54oZejOS1nK_Em8zD-9x70tSLCF_qlOpKBmngnzEtdipTVrT1u6P9z2EhHI
Message-ID: <CAKEwX=M4MoF=P=bbj6spGOgzaw5Y4cNQyfVZihKueFBA6KB_Ww@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] mm/swap: don't retry swap table allocation from
 reclaim context
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:34=E2=80=AFPM Joshua Hahn <joshua.hahnjy@gmail.co=
m> wrote:
>
> When swap_cluster_populate() can't allocate a swap table atomically, it
> drops the cluster locks and retries with GFP_KERNEL. Every caller of
> shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
> the retry is unlikely to do better than the atomic attempt:
> - Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
>   min / 2 watermark and no access to the PF_MEMALLOC reserves.
> - __alloc_pages_slowpath() gives up before direct reclaim and compaction
>   when PF_MEMALLOC is set, to avoid reclaim recursion.
>
> The retry also doesn't pass __GFP_NOWARN, so failures trigger page
> allocation warnings. Even with warn_alloc()'s limit of one warning every
> 10 seconds, these show up O(100k) times per day across the Meta fleet.
>
> Skip the retry under PF_MEMALLOC and put the cluster back on the
> free list, as the existing failure path does. Callers outside of reclaim
> are left unchanged and keep the fallback.
>
> In the worst case, shrink_folio_list() activates the folio instead of
> reclaiming it, the same as when the retry fails today.
>
> Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap tabl=
e")
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Reviewed-by: Nhat Pham <nphamcs@gmail.com>
