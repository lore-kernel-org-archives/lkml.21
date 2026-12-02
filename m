Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233308;
	b=FyVfPAMu/U1b0QEpsyLQBKVY/ArufT14onMmPfG4K4JfjM7V1TyH4vFqq38gDLESzdOD
	 3RlMjDOhDH0bjrdnLmmV1Tg590vDjiqN33OAMYxQ+nP8PhNwxRVNzm+utyXZC3t1eWtWh
	 D/juorM5zu8zpbJCkGccDp7sbhZCaQtwfQO6l2igCDl5cnTEWbX6h8sgrf1BCHd5RyZgG
	 wyfM60L1LBkBIzd/vOQ3bHxQ1mD9j0dNH+WAOuBtr2nYgMWgtxZ0wOoWO05A0utUQt+e9
	 BdJeeHFh8g3XQTP8BYjHlDgK2XBxd6CnD52bAYN2x+ANUTJZgsNGIw1oW32a3dQSmlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uAdkx6VhZLwLvSOnD+zmMnHcLFe1hKC8qbziXsvIhP8=;
	b=wnS9KmWZaLA/SaNtdITB0jf9kKiVLL9g8iSzr5P6houQF1JeMihLiTOsRVqwSzOlk+U0
	 rvnwRHJPAvdRG0bWYyD7Xt7UUZwBQeYsdrmAoRxWIeDky6+1uGZWeGohWK6HTdSIf5qur
	 pCoGvpF+uEWKjumuWeu2tpoZDE6avuPgmo1OApldvOi108lVNmk71BwkCF6Fctjb0vsT3
	 P0piwTdT4qvoztvocw7/sLZGSNkwA1PR5ri9yQufVRulZF/n5Y2itJOl3wYaxTmR2fHCY
	 guuhjwTJMF0PgntShyajqr1qSY9gJJF2Movv3S3ZMwPgI/7E9SiopbqEyCZv4Ohs1yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XuVa3aM0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BBF606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66BBF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XuVa3aM0
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949664ee41cso1365883085a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:41:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796233307; cv=none;
        d=google.com; s=arc-20260327;
        b=qZdoggtfS/jkQeDrM45w03GjU8w1wGADJ7/iYQskblDoI9lFv4goNmKRATz4KqGDJK
         +SXMNDEjW+BoMRVGjQ9hgJSxxXgJG9+2AbGYkVEc2SnBv0xGxWCI0hM6HBmG6Yap16Pq
         5RyhDet1Eo8lFVsJmOgiDen78yEhN0+e/nEN3/g8Z8uezGwnOU/MR8RRundRBIciQeK2
         kLiclkEe3zI+DdST70dSe6DHs8c9WAby7fXyKFfaSmUSiJwO3nxS743UO8IUe55kgISt
         hoBHsZV+OsGM+H/6RQDJUscnZdrwZL3XwPTCJe5PHncXAcKFB40E595L2RoCWfpSLKIV
         z3+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=uAdkx6VhZLwLvSOnD+zmMnHcLFe1hKC8qbziXsvIhP8=;
        fh=Q/bwfBY0ZwG2qs/7igFArXxGg9+0CywLb/eCHJax5XE=;
        b=qYZ2Q3ZHYFyUOfLq5TSEGo4eX/uKaScLYsCF7ZMUMEegspssTabjKuAXL28irNc2b+
         6T3WlHJTl8Qm63cYSrvrYaOF0e0jjR+7gDglMMJlEECPmPXgMhOdFG+rZt1SWKJx74Nb
         cBxLqmVvdWWy2y8+haw4mRQa5FVeVTwT+QZsCGoI+ohqgbJfq3U2cfZbWMvQ/fzYBj+x
         5mqG+kBZyxjUg6bZR5cKg0TN0dbfn6alDW+bCTn+nNEAt53/4I/LadjRWJ5eNGsg1zmC
         rBO5rUGNXtsK+vJVCNcfzHWSGa/gkqQGYauSucAN0GkicgQUHdfXLHRmRXL/eKUqOlx5
         U2Zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233307; x=1796838107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uAdkx6VhZLwLvSOnD+zmMnHcLFe1hKC8qbziXsvIhP8=;
        b=XuVa3aM02VsA+SxDH8/K03AfRIrMJYZuZIpO3q1A0ZTdn92zWpEg6RsNCJOpZEKq9Z
         sYR9Q5ALe3Nn5JT3MY5aNOx08YK6ME/8n3BQs2QQ95UFlCbdbH8jTvxE39g58zRvrKjP
         VbIFZvTNrro40kdJQDktz/z4EjXacPARHa88OGvwkjm42edNt4o0YZczUUBF9GZDzawo
         syEcgeByXEEkUTHCpg171/t2Eow2E6JPI0kYzPz8a/ikX27xqnsXanSK+eR/nyu8d3XS
         bTCXQvbEY/taHxxqpBdhbZKeT7p6ic89ucnE9bCTNjcoxlAr7QHajkvCLRExqoIXM7gk
         GGDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233307; x=1796838107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAdkx6VhZLwLvSOnD+zmMnHcLFe1hKC8qbziXsvIhP8=;
        b=V87Q9KcCpX0v12RBu6OKvUMRW/b3cyZ+nOT2TZiM5CK+65w5mOYzvl2Hajkm0YKJv5
         6ZL6NOno7e0inFdnfHy/QAT4EuX+GHLfkCF5MI/IW7x6bAaIiMmB08zvdLYxhoJpX77L
         UemS9fH4AOelwlqbwWdHDRD5jOxOukPQ33oNwZ0rRj3vfuxYeJC7ncc8BarObKfEEPX2
         c87Yu21Wit1uDqvOacmX4TZhENDKSbSyJ3OsZQqEAnZ76J7qgg4V0HxhTKsD+73prY2d
         fXnYH7t8hPtPhrZvgghupH1qA/ANi6wY72w8U8SoOlo/Erl7pM20f4D5N7ic8wezMKsV
         neYg==
X-Forwarded-Encrypted: i=1; AL+hErHCfIV/ayO0EefPW0mUeg0x+GJKy1FYyTqOnf83d40drYitEXNsFH4eGrJJkAD8UWHGGEjP8TyQ+pZcl58=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YSLRW9zj1OTVFcX7TBV+c6SFoyaem7//uxT0JGMzAc1i4oUcy
	IFQ5lLYluyX2ZKrgKIdMZ3LCXiQz0mR3UfRV5kgMro051mkEzeqgDiQKEeGelg/bLrFLZkirrDD
	57/VRF3UyvTMR8jqOY91vsVNpwBM54yY=
X-Gm-Gg: AZFdTZcdLy0tUItz2bcIN4DE2Ql7XrhcgH8JYX/1FfSWxe6PcL18lPqNDdzH7k6ppGg
	olFPaCbIdBq2MblwPkzyPy6rUqIPYQsReE5Hr5SWUnH3pbYpezrpm6qScm7ZACfpBUmhPE5XvZi
	os8GQ8JJWFyipWNZsjgqU/AfMv62c9OQzqxr8RlZ7JHPtcuRMhFNdlG56R6rZavFsE2wjYRtuja
	6rdFzVaRjqIt/vKmjliRShJtrTAAi32p2nQ0qEP+0xEz1wrmUW7i0Arny+pWoO8/o4B0gNY0qtt
	4FQzmHRwCfamxjhAaD2mjaNqTN9b3YOndZjx9DRV9sOLF2qrdv/T3is+PsGtaULyWYXXzU0g2V5
	vRGjp0GkUHCvgA0Behs+nDkbfdFa/CeQlvrdYGFfULUOzEQ07l5+9TA4UV81Y2mrBWJSQQtJ0+T
	FOG+nO
X-Received: by 2002:a05:620a:19a2:b0:93f:5f83:2ca3 with SMTP id
 af79cd13be357-949bab4704emr7052779885a.54.1796233307351; Wed, 02 Dec 2026
 09:41:47 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 09:41:46 -0800
From: thanhnguyentuan2007@gmail.com
In-Reply-To: <daf9e8bd-14ff-431b-8938-16f51a433cba@acm.org>
References: <20261202041507.603-1-thanhnguyentuan2007@gmail.com>
 <46018d9e-df6c-499c-adbb-4de10edc8806@acm.org> <CADjmwVVbxqiZg1eQcCVfhDSJ6u+df9q13TRQpMACfNYPdR3FRw@mail.gmail.com>
 <daf9e8bd-14ff-431b-8938-16f51a433cba@acm.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 09:41:46 -0800
X-Gm-Features: Aa3M54r3BNVOJWTzP2UFQBlD8JFXD8rQ_yFUSj65eZTI11dHxB3tCcVndJFvuI0
Message-ID: <CADjmwVWfQ6wYqY02JiS46yOUknVC7Mgu6F=6g=YYETxn+7ZrgA@mail.gmail.com>
Subject: Re: [PATCH] sbitmap: reset alloc_hint to NULL after freeing
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes, please feel free to add my Reviewed-by.

Reviewed-by: Thanh Nguyen <thanhnguyentuan2007@gmail.com>

Thanks,
Thanh

On Wed, 2 Dec 2026 08:59:00 -0800, Bart Van Assche <bvanassche@acm.org> wro=
te:
> On 12/2/26 7:18 AM, thanhnguyentuan2007@gmail.com wrote:
> > Thanks for pointing this out. Your patch is indeed more complete =E2=80=
=94 I
> > missed the dangling sbq->ws in sbitmap_queue_free() and the
> > init_alloc_hint() failure path. I hadn't seen your patch before
> > sending mine.
> Does this count as a Reviewed-by?
>
> Thanks,
>
> Bart.
