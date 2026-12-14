Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797261307;
	b=leXgXh9Dixs1JqMYdaPzwxpMoKU4H7tKVxx7Cnw/cshMoSVgRWFSeWUVUWKJyv2RyYH5
	 HkR+bbu9t6tVIoGSgc1xCTT7z2l0h80fQlSZ4cCedOR8hHBw7MK3Yc1Z6tMvc8iQUO+6A
	 i1lPwFeGz7vfzmTjTEESSVtdd4YRA7yIMckZa29lpAvmraTlmHRwl3sqUmKean3bzxr3m
	 +9Elt+LRzuZmLvz2L9HDHubTF8wy5H/1PFrw4Ss+eiIdDS5PTYQMm+Fohcr+EF03Ib5zU
	 rtmRjhgNukCA5e1wvTDWFscIGDY9GR9QXQ3+XBkXcIoYXcgvOPD5rsx69fKfwp5UDyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261307;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=h8E8cIN0gpCE8CcxPIdNvuE1+bC4Zxah5yrBKTYWoY0=;
	b=2wybn2loanQ4jwom9GvqCDqESFw0U0j733al2tVP8AkK3hcoFw/ezfEoIN0O52i7d8Sb
	 EyH7hWBpnztvRe6sd674gdBAFmKgK/bWEwUwfLmbooS7A8VeQ6XbisEleMp6POZCwRHs3
	 jRH7ZPnLkAN8LkrNC9rlSqdJwPRLdaJekXGaBdu25FfPgyk6eGcetARDp/CSGzD/oyjOY
	 jy1cDNqp8sd0o12XiMOGxi33Ww/JU8RDbnZfrQbwxe3cH1tFbaQ0nON8N/szC5BJQj7Z2
	 TvpUo92BOvjLKhgq3iQQ6Qm+wHoO0SEgiWuDr8f1WwN08HMbsAWj5TeWiR6SKKu6fvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VSg6rQ1o;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Agakd7LE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3147606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3147606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VSg6rQ1o;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Agakd7LE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797261304;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=h8E8cIN0gpCE8CcxPIdNvuE1+bC4Zxah5yrBKTYWoY0=;
	b=VSg6rQ1oPfy41j59pYsOAL0NDgOXo+yJRmIJC0jvck4Vk6jsai2UxLmrkRiCipPoCbbT32
	4Bvf/DNhi+oiqkFrjB/GITDR6BDTIOoqIngjEVSn5zefmKNXg6oqlUchdXrq48UkjDX55u
	8nYzHCNMs/fzyUh1MHmZzUDlN2kOoT4=
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com
 [74.125.82.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-515-tHYiDMbSMray7wtYO5Iikg-1; Mon, 14 Dec 2026 15:15:03 +0000
X-MC-Unique: tHYiDMbSMray7wtYO5Iikg-1
X-Mimecast-MFC-AGG-ID: tHYiDMbSMray7wtYO5Iikg_1797261302
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f27b91so4050742c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:15:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797261302; cv=none;
        d=google.com; s=arc-20260327;
        b=TvC8abOgYr2vLTZBkopDh4vWVFOOdpxLCyL0V0qoNoPxrvDwmoRvlNfxIdUuVSQU4D
         XagggiiN/arKc+VsaXfeoQskAst2qAOzq7GPDnniqY17hi/ZuRGygvCGThpW8oWYGdC8
         UKEMCl0x6XJF+SO6lB6+rIsRJDeecwndSZzOUAYSFz3/2GaSsJ0v5EUUL/iQkJMseaGf
         3n3WiuQ/4NLTLi9UZcEo7Kk3O8xRWRadIBYNZavTT+OdsyHQ3207YKCiHRiiQJ5xRguI
         U3KjXBZ5KN8N0QZVie2fST+fDR9qzB1fW6z15zPBpgJEeM+mq5wU8y9VIc7b4bMO5tPn
         KLuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h8E8cIN0gpCE8CcxPIdNvuE1+bC4Zxah5yrBKTYWoY0=;
        fh=XqFZ+b+M+7r8dtyrLBm5jT8oM/lOWlX0W+kuBLXsri8=;
        b=c1Y/5hzZyAIAOEc8eSo6noZvR4M4dkg0AnIv67YlLiFTMvgSxzyMpG83g+EmCAeB1c
         L928V7PfBiZhSnnDW4w243tcPVuIBxeb9URAQmdjJOCHVfmhjp8k9m6PiCbC9lsc7aXZ
         OsXJ+cQM2IrjlvnowV2xgy5cR7qt7aqVwS2Ggx1j2/bE+5GZjS5mWhVX6n8NKjqX7XIu
         RKfR2eGpBiNwDQpDQdeeY1i+azfFs0rO5IxaCl13Hnq+DcKyDh4aI/BubK+LMP5SZawW
         RcAhv7Z5M/yfLgU9/o4znrdQaEJfsQdRt0PxBA3qO2hKuF9FvuLAMxP1dDfvb0pgf+gW
         Dqng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797261302; x=1797866102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h8E8cIN0gpCE8CcxPIdNvuE1+bC4Zxah5yrBKTYWoY0=;
        b=Agakd7LEk1XZpwwS1W2XGY5g0lVzZUXKihxbYQggegCKNgkA3MULGoKHdul92xScFq
         iNVzmoNRkrR6YXXVuxdh1lOib58+qdviV0VvcFWdHxCzGWZv434xmeZUXZY1zYA/7UzF
         v4GMSCaHwxh4ww6hpEoql0utkNqL1pmrK53ug15FxY064UxEoV8hr7Q8fZYszWhx0GPu
         Rr1ES3zxI55LUJozQy42a16daD1y3L7rn89dAOUetU20d1KLwlfymadP2hJrxYTWyWqI
         yrqtirtjJmGPE06MF6Hha0oZ3LviL6ypIpXXPnF4Zmb1Yi1RgXdg1Zrk1y2cACDZZ2wf
         heeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261302; x=1797866102;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h8E8cIN0gpCE8CcxPIdNvuE1+bC4Zxah5yrBKTYWoY0=;
        b=KaxcahZH1oWKA5z7wygTNDMY8XuXGgIovAfrDPkOU5NpZTOq7Q/LSxq8qJyY/dYfVa
         TT6drgFryY+ms8M7bCaRLHWMlJBN6T5vWJNIadDxmyzvSY7DLEh27C+Nke5d6JZaUft4
         TAMKED/FW16p6o7jzg/cNITwsmrfNBLp3MHzM3SqB2sURt/e8D5DOKotpT73biQFra9F
         5Bv9Dh5UIybpeSqVCNYEhH6ALHSCsKyNVDkyHHK3OsZeSp1c/1yLMQMdr9rDpVXtdyYH
         utaAQjCEc0R1WGfjoca8k17KqtAlcUMdumuX3Ns58UHGErSMGS9A1rqREcpcvioAWMdk
         PeLA==
X-Forwarded-Encrypted: i=1; AL+hErH8mXOzafX+TqZ3KfSkZtIK1uPXkETffqH7B/yozYg+DGYumVkNHer6l4E3YNAjaYTttmea7xA5bTdo+YE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrgiiQO98yw1zM49semRHgYrvssjcOgUnEEx32S1/HOYRGXQqV
	PKT2Cg7XRmZcjkhxTG1Pfpaz2DKWUBc+MCd3JjwiW2D+g/JdlWIlqB91EuFaspaJ8JgeXY2666E
	NypCHYWFvrXYKIX7aM/naVOzh8g43CpBp08/1e10eOqPMgmmyF0vUlG/vlM7jeMXXQNWV19WeMt
	W2JTv5gS3AMssG3Na6eiY+6PNZojLQ5l98Gm3IbGVN
X-Gm-Gg: AZFdTZcEgBWxt039IWDnm2hPowC8l3FyYuo+BivG6d/LLCWtu/SkKhWsOmOx4z9QqqD
	7faecZ8zJnYKjoRK4ygHDvBmdA3WkKCCro8x6EV2p+oUgiWL7psz4JqR0vq4upHfsbezhw/n+iI
	I8mPbF50JCmSQnlTV+dkHylz1xkFUjp2GJPpAHKJohU6lXFkJ9/l82myeQ2+jweLgTy40=
X-Received: by 2002:a05:7301:1f01:b0:389:ab49:60cf with SMTP id 5a478bee46e88-389fc98a332mr7166526eec.30.1797261301533;
        Mon, 14 Dec 2026 07:15:01 -0800 (PST)
X-Received: by 2002:a05:7301:1f01:b0:389:ab49:60cf with SMTP id
 5a478bee46e88-389fc98a332mr7166503eec.30.1797261300839; Mon, 14 Dec 2026
 07:15:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAL2CeByu46f48j8O9=237fvhpPUCsKjOZkFuuHU3xrr3wVF5Eg@mail.gmail.com>
 <20261126161526.1745191-1-jhladky@redhat.com> <179717324358.1220243.9439684244441016182.b4-ty@kernel.org>
In-Reply-To: <179717324358.1220243.9439684244441016182.b4-ty@kernel.org>
From: Jirka Hladky <jhladky@redhat.com>
Date: Mon, 14 Dec 2026 16:14:47 +0100
X-Gm-Features: Aa3M54riM25WzMuux-k3CjEZccVusbkHAezp6Zm0D-4S3bUtyPc8zGDy-RLaKiA
Message-ID: <CAE4VaGDYcAWRrBbmdTJU=hduJ0XNgY0y1aqp6aMR=XwY59Tbgw@mail.gmail.com>
Subject: Re: [PATCH v4] arm64: clear_user: keep alignment padding out of the
 zeroing loop
To: Will Deacon <will@kernel.org>
Cc: catalin.marinas@arm.com, mark.rutland@arm.com, kernel-team@android.com, 
	kristina.martsenko@arm.com, luyang@redhat.com, dockseed@proton.me, 
	jmario@redhat.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 9:16=E2=80=AFPM Will Deacon <will@kernel.org> wrote=
:
>
> On Thu, 26 Nov 2026 17:15:26 +0100, Jirka Hladky wrote:
> > Commit fe59e0358d9b ("arm64: lib: Use MOPS for usercopy routines")
> > restructured __arch_clear_user() and moved the loop alignment inside
> > the function. In doing so, the loop label ended up in front of its
> > own alignment directive:
> >
> >       1:      .p2align 4
> >       USER(9f, sttr   xzr, [x0])
> >       add     x0, x0, #8
> >       subs    x1, x1, #8
> >       b.hi    1b
> >
> > [...]
>
> Applied to arm64 (for-next/misc), thanks!
>
Thanks, Will! Glad to see it picked up, looking forward to the stable backp=
orts.
