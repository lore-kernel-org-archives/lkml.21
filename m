Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796905494;
	b=a05J1W/Xz6TLvloTMvOrHYGzqUR21WY8D7d3sjUzCkfMb1kp30OvXAH+zNLksmTB13/F
	 By/Xrp8wjHvbYau+/+/R5Ill6Zma4ZKfduEuPo31tkZ3cjzxVgrCm6JyAWj+1VAeZGTbh
	 Ihx+rUvuKg3ty71yNsa02kzBxum5cvcHI34ma1CcxGEoBZnMDauvidqt0vb+hurTb1Ebh
	 fzbj3d6QePy5+o617Rq3ZDeYEHUkXNUB8uyaXbICGeKar5OP45uBQ4z6YdxZNyO6j9XFO
	 hEqOVzi5q79eCs8vN4A/3k4oP1mxt096ih6hJo849v71gVLe72LFiIqCOgtRI8Xkj4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
	b=QHHdYL0Joz/elBWlVBMgv11zWGBr0/uaZ9GpfgtUKnz/jyntLEuIhBeuNvrB2KbOWj3K
	 YqzHQWgDVZobopzpvvjLRG0DkazKoszUnICtnyc8SHL1kEgAWmOPz5zCvP0a61f+W+9F3
	 U8/RBHQ6gauBe3oVcopOFwGOsBd+rH6sNjdrOwqsg4py4SiU5Sj33DGbLOhe3AWkziz/H
	 R2a8EHtnc0s845cPH8NEQqmAZlcedfjzbMNThGhkG1uApwIBnVprDnBc/nhl6SkvYgbri
	 svHDPVmomUKwYUQGWCRFjw1TLiu5iflZ5c5MOCoqaPp/x5S6HSxcRZBv5w1U8YqRk6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=ThsEJd4a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75445606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75445606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=ThsEJd4a
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7dad1e3e649so630675137.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:24:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796905493; cv=none;
        d=google.com; s=arc-20260327;
        b=eJOtAHfQqq6XJOLXxHJayWKfebMoFsVZaT6lIgVLnE8medwyOtdZP6EO+iUKv/FeQF
         BsFXQM43Ieuj8tWmV8thRs4GEEyOgGYU4JqSaEKR38AJKnTKUr6wAtwKmo9hF/9bxFRu
         vFm+msnswyLEt0zi4EneWUUAuyecze0sQDJEjrvqeWu1gHuNzCcX5uYMVzYdczUiCg3j
         wQEn+kHe3KckpiuxFcEElGhm1Xykzi/iaC89dMgAwYJCCk9ZjT4iOt/Mpo8isPFQ+Huj
         VcygHn+ra8CTTLgSe5c17u6Wc406InEDQfUDxr0xqQ1/sl8Z31rZrkT0y9pTwlF7ByLF
         SSwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
        fh=YwRkb6rEtTsn38sPTVcW+UQBmX+XfTHTeJwGEFHf4MQ=;
        b=rOylT1mGKwosn5Xz7CQlS7Cd7P+xaQOf5Bl4Tqr3xjniuDVp9coZ1Gogz8F1mFG5C+
         UHG28YIJcnF6SlMAERHlO6egAj6wx8kGVUSBbJ7EA5inMZLSFpxKcf/tvIyo3AfiXLrw
         /DTPZtclpkkXUtdHiMJB2TGQBHc4QLUvNTLLF4EWX97wB/4bJkTqmV69qmtwIJDDDl5V
         IssGMcRzoMtx+HVD+WJnvMI73VfV8Nch3OqfBZDpHFbpw5/qtNpAoX8ojUNtqRK+dPmu
         OrmAtVr6aChXpL3R3y4UHcQbCgbdJxmmgk4W4Crsp52q9YGhlFv2IU6Z7cFo/mRy+4Th
         t9Jw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796905493; x=1797510293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
        b=ThsEJd4a+RX80slL6n7HCD0B0EfIRdxN11ZO2UsIE7dDSF3TUKdkM2Utw4mQOGEFlL
         Yh9eVJ+ezUIaLzKWhHElAj8aCHyohM37NdSI8o+XrSd/NZZs8TJhshuWJ4kcT7FGLlcR
         CKiuKOg1nTmSItFoTrwRAjZ5gG1DcU8dIHNPkvZCnKsDXb0rhP+dvAhwS/tPlUi9LNu0
         zwoSetQvphPtmJMdtbIdsPHPDXZzFBlXEdIcDn27ahIKg0wgT8+F3s2dk1EaSS4B5/jo
         JZAQbTUC0lX9KBhDbZrqB7CX2etK7+9+gC3VQjqsUNsgLUaADqEe8fzfPXMhp+bOFwxH
         jyVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905493; x=1797510293;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fBb558rXkndnzlczXLol5nthR0EDfAzYD8mvQVLRz1I=;
        b=i3nLyMlQ87Q0qsqcBc3wL+wCxiVWYdmYl7i4ymBnjfWOIux1Tr7Jb1FEWseLbZB0yA
         3nXnG9Y55jEOzmcOh6JR/qJR3DeAysGOPc3HYe4U0C/DaXDcvYaGAYrr+l5w3LVtEMYV
         /UQV7RwcY+TjOT/uTyIb14SbvBg6/PTcZicB2HorNWwh5hiUjyTix+HwVOnfZ94JDLwv
         G8JGkq43mKpsuuNLx1+Q346dx+DpjtCjQ0D7EmLnsaY7Voq0OfK8w32RiprX5d5vOivK
         kKNrJu/gcQ5q7lBwtgO2N2t8KMEb61Ar+aXVQQj06fZWA6NykPID/3b4S107WcdQUajS
         z7/Q==
X-Forwarded-Encrypted: i=1; AL+hErF6TDsVZzhJ4sQ9laHK65gTbHHBaRGTjm+UKfhmhjgqfJF0m1xaLd2/dCRcaqWj4pc0V9q8nEvmKZL2F0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzPgr90+gueteWmDtGIL9nUU5WgJX5n1mU3VPlz2tS/vPGpnaj
	I0+y94eTcM1eDsKc0lIJnSCKVp26XlExRQlU1RXA8ZkVdiYxHf+ySPILE67JeUEUfJQUzX7a+vy
	jbq1k8NzzuF2obi3SEZNSZhS/ZaQhr9zDMG+ByA7cYg==
X-Gm-Gg: AZFdTZf9V3AHnJ2CV1FXe8hkJyHOiOytkHnb7NqNBJ4GbqxCZ0hH7hWReOyL1JyGnXk
	2ppEWTYFuqUHVHbypQrXCvIRmLDfBLk9EYl6PesRs2G4iK2TYWKWFV1sTY60zOcg743VVCb/6UK
	PdPMitqZ8auRpTmVNxYLsbHa6brlZ+Fr4FoaCWerWzG59AFD9bAZEywMYn5HoOPWEJ9Z0wBllmH
	2qduQ6zBxfAr3/AbFd1uFA+RocJUvEGEpJL4EXQAjij6gAJEQGjqvF+SzugXBIfIr0ernORegnp
	YPpJrcC0ZwZYrsCNsijWkBJ8wLeMT1NhAlCaD161iBz4Sv53E6TEVg6BZjbz5O1vkB4/wP86EPX
	MMEukES6tYcN4sWTarVtEIBpAEg6/i0CcjLtvvn7HTzeeqT53EV0z+GhbVg+j6bD5n3nYudwFd7
	CAHNu6t/j36Q==
X-Received: by 2002:a05:6102:4191:b0:7b5:4700:3a6a with SMTP id
 ada2fe7eead31-7db49030c30mr2996317137.26.1796905493225; Thu, 10 Dec 2026
 04:24:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com> <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
In-Reply-To: <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 14:24:40 +0200
X-Gm-Features: Aa3M54pJQl-9fNjTgp8KlDxxOXE_9f-cSYrkg2CTPyp15JQEIrRSMFxNFQsgUWo
Message-ID: <CAF950WJO-8gKZk7cA8MFsnj0oBVRgq3E641GSOKeVg9fnc_3mA@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 1:35=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/10/26 11:33, Avi Kivity wrote:
> > KHO requires a bunch of memory to be migrateable. This conflicts with
> > applications that preallocate and mlock the majority of system memory;
> > they may start, but any reserve they leave for the kernel will be
> > shared with this reserved movable memory, and OOM will not be far away.
> >
> > Since distributions are moving to default KHO to enabled, add a way
> > to back off without resorting to a lengthy system restart.
>
> Find a simple way that does not require any core-mm changes.
>
> Like using a cmdline parameter. I know it's nasty, but so is having kho a=
s
> default in distributions.
>
> We won't hack around kho problems in core-mm.

I posted a v4 that makes the release an undo of the initialization. I
think it's cleaner. It does however add more code.

>
> --
> Cheers,
>
> David
