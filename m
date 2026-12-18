Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620229;
	b=nAACWdw/3AJX/g47ZkOQB4GlNRDGcK/0ElYN9a5aFMc4QzEWdffBapJPrLOXlq2lj6ny
	 tH9qBTNcVZf3xpzlQcOw4+U4Hz+HEjVV4n9NjksBlFF9/KZ8jKYJ59RbP1F0b3OTdLd9p
	 LbCB/lpKZk6xKXRV59uZEN7a5zYU+RTJmTIWywIcqn0Ez6fMuF0YqFk/BJjoNYN1YuOaQ
	 1qa7JY9c5Jev2rst/2c+rznEa5/XwKgitKMmkpgLjo+BftMY5aTqn9C4b/d3X9NecklR6
	 U7vKto7ZkhUhLNdU6fw5a4rgY8EbZLCjRu4US6iGP3PdVgzje/x40CFsskUgRwYsV5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xc8hmqyyTSAwdfVY+nrqgaHUYin0IIwL5gdZjTRgO7Y=;
	b=DzwISsbIB7agyXX+I+Lm5gRc53gYDA/Sv6hPHAyymkFrQi1Q/kYIvdSgW8V0ovAcOrmX
	 Td897FgviSzCGJ5fgvGJxPAlupZrFdBuh2uLot3XmkM/z93wkOZS+IokTA2bcoNCob1y3
	 aPogF49PfbmyYMyugBRmpciV8aWfPwPOq8f/LB1xpNZ6TD+Vu1g48hqm5SAxlUVmXQEcL
	 0Tibg1iyBpo3pGsR3DDfsaPq0PlJHMZrw/PUStYWIcRgKwFBCk0vxEFfCMV5UAxXDs+pk
	 xvf9/YTW86hNNKAXOe83NHwRGRvlN+IyZESTdjTQsI2Ibb2DPBazwhu0TBanZXUJS5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eourzh+j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 861F1606A697
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 861F1606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eourzh+j
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9a103509210so436837241.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:57:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797620228; cv=none;
        d=google.com; s=arc-20260327;
        b=rUSIOSZA/TxdAlw/mIAKzUoKIKe2vJYrUSGo5hBZkIALpyKRQNZENKXe1+ohTxGDjK
         GJJIQZzLmMSYx6ibhkRCW6fHCygDo1wH+BLy05BoMy4gCFA+CKZ0D2RfKcO1GQmm5yR5
         r/e6dpuQf9YjmOVRVKmsPr4vADZ77BfhIilhspllafv1jo9ROlodErsQGe4tNEbHUNB7
         +hSbkwnuDSrRU7jtYY5PBvfb6Y6Pi2JxL5ODzMJXKOd9fp14aZlwL+37Djj5WFllXd5W
         i3YHMud6rSCSZnfKbC7XIU+wXftyex8HpAFfHEfAoj7EL9lL0oukvS3ipR45Y5DAgCoz
         pCCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xc8hmqyyTSAwdfVY+nrqgaHUYin0IIwL5gdZjTRgO7Y=;
        fh=XNuPOz15I4ux51cLj7B9zZR9TLA2TAcWfBSFZ8Sa8rY=;
        b=esXO9mvQwRxf7RIxy64bWmPfjWpWkHbBfoJkPQuYN0vSgHIZeD81SL2aV8HLvi/dBK
         1idySCERvP5U2mZjhybe++lYSt22mDqIEsPtfpvluu30U5FfklFjRxs48mc9GgA3mYOs
         JzQyKByjJrmmjWUaC7XYGmvcbct0fT4EiKZ+/zmTGC+Rv3XuF/GTiT5glQjM8QzAECEm
         4ddBMlwcVjhD1aLR7JkBCWw6NRWMY8BilznnanclHfg4wOEV7Ycns/RziVPwXLk8Tqss
         uoEPGJgyAJY2H+d49b3IRSZ/QGajRXX3EwcQHurkK06TJ7JUFsBEYFLfbYIdimgiO43C
         KuTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620228; x=1798225028; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xc8hmqyyTSAwdfVY+nrqgaHUYin0IIwL5gdZjTRgO7Y=;
        b=Eourzh+jE/oBuJvfnZFmR9oB8ML8HKJ+VaPOm5NzPpH59tJQvxtwXIEbhkNXH/I9b5
         mvfznEWiQpY2BZFhF8IOfRteXookpDGv4M0kPMTKmXGeyiUF3BTZAgHhLdHzjsxJr5Go
         Qao47HMtqmW398cd1lfi7Fw9k05ox9Voh7SoB2idGe7M+4bYDvNecHKoSKQ1rQ49NBJ3
         Y9vzHXqDtgSvWjFsX7xJbEvGi1rP7rs3ZpJV1I4yUqMvJ7gFIB8qaMRTYGON3ru7ESEz
         svY6FrvyoOJRGFBT9+BU3ypeGvpFXIDhTIDkSKTuEhISVUZPNI+1gCxX4GDWzyQxuk8X
         wloA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620228; x=1798225028;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xc8hmqyyTSAwdfVY+nrqgaHUYin0IIwL5gdZjTRgO7Y=;
        b=y0zPXMEZRAqiVi/tNQbOjbH6Cm6gx6udYaVFbyRIpGOHV/ZTNJGgCoLVhH12XimSyO
         jn/B/YHRcIeRrZvcsWrRUTdB833mpIizZAnhJkdlhBuyLuwDM4l3uzkk4TfJ0SdLCwX6
         FRVoe1R+POgVwsKpi5feTys8vac7mKlevauj+9nIQNwQqkk4cVbfyVILnFfXAP4ujetc
         PqgsPc1I/jLrKI3WHlY43N+OZ3/CK5aSi8sd6PquVaZ6mv+u6YAz75F2pABIB6LQiwaV
         HfwlObjIqzwdI0R8ZKOTBEf8Tkiz9t6pf8WS+h8AMXmELiL/CEu4y5Wokn1FgCALfbm+
         a4bw==
X-Forwarded-Encrypted: i=1; AL+hErFdGjlB0HR/cCEoX14DDWXouLpIJS+qtSI+1/CMGJWCchjeHNBfQsSFj3mDCRLWDN+Kd3+8L14vYxXU8iM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyYNALwmxsM7h0fQwT3RqHK6vHRBzjvzsDcvOp3ZI7eAkkvtTI
	gJ72ipIVzswSwVdhch2Elomeq+FkSSceP9fcfMj9yAp50GboxVBAFcbO3cN7tjmYJn6pwiSBFqB
	vhvvWMp2LmhGOwkcuH5TM/X9XGhczyFQ=
X-Gm-Gg: AZFdTZcFanHSNSnq2Ja/By5B0Kzv1YoRyuqsE2YT98UEoS37nqu7IKnHFwaKpoy4uaf
	iRULqmcI5HOSmDYacw1GfyujuQKqD1UT7g3FCAgtLHmv6MyMRlN3gVOP5Y3nIvylzP1glAPS3Zs
	1rnjU91xlo+WbGvd3pguJBfKrw6NOgVxVgvjxvAh7yZfdbtmiXlCh541FjBb5/Mzdo2ZRo9e//w
	qpJh05gIi2Dcv5ydDItPnun4N83RF1tEMybhg2CVjqWKk/4LIRKGErESYysSTHjXeIOCn1Q/lL4
	eXhHVU8gQRc1tHrxShm7CLN7dCoiqkCiPhvZISo6349JVTyg5Ct+NVv10pl6qtW0BUegWr7a/mp
	KPU0FGSAWBeb2PjKIYfR4PdTwXU9riNf4V2rpQa0N+LkwVkYcrufXpLko2TMqEyWkF7rq1PGTCH
	E+xAKbZkk6N8XrDa8=
X-Received: by 2002:a05:6102:dd0:b0:7db:1c67:bd41 with SMTP id
 ada2fe7eead31-7dd6c1ea29dmr2970200137.25.1797620228365; Fri, 18 Dec 2026
 10:57:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
 <87y09mmz0r.fsf@trenco.lwn.net> <CAO=70tSh5+0iECwcrNyxwUJsNCMMVoUDERdpBt5DNsXLbsb+FA@mail.gmail.com>
In-Reply-To: <CAO=70tSh5+0iECwcrNyxwUJsNCMMVoUDERdpBt5DNsXLbsb+FA@mail.gmail.com>
From: Daniel <florindanielflorin2020@gmail.com>
Date: Fri, 18 Dec 2026 20:56:56 +0200
X-Gm-Features: Aa3M54pVr1w_p3FCFuhti20JT55roguPbXmC-oqDmQsRTf8He-2Z4Rs7v7ER6Xs
Message-ID: <CAO=70tROBJxdLCfBdOBWvLabqr3fVRgBxFVqZgQ4U76+9W5z=g@mail.gmail.com>
Subject: Re: [PATCH] docs: proc: Explain how overcommit_kbytes affects CommitLimit
To: Jonathan Corbet <corbet@lwn.net>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

should be good

=C3=8En vin., 18 dec. 2026 la 20:56, Daniel
<florindanielflorin2020@gmail.com> a scris:
>
> From: Daniel <whatmanhere@gmail.com>
>
> The /proc/meminfo guide gives administrators only the ratio formula
> for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_ratio,
> so that formula yields just the size of swap.
>
> Document how vm_commit_limit() adds the fixed allowance to total swap
> and compare both settings on the same system.
>
> I reviewed this change. I found the issue, drafted the
> patch and commit message, and checked the example.
> Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
> Signed-off-by: Daniel whatmanhere@gmail.com
> ---
> The arithmetic was checked against mm/util.c and fs/proc/meminfo.c
> for 4, 16 and 64 KiB pages. No documentation build, runtime test or
> checkpatch.pl run was performed.
>
>  Documentation/filesystems/proc.rst | 26 +++++++++++++++-----------
>  1 file changed, 15 insertions(+), 11 deletions(-)
>
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -1219,23 +1219,27 @@ WritebackTmp
>                Always zero. Previously memory used by FUSE for temporary
>                writeback buffers.
>  CommitLimit
> -              Based on the overcommit ratio ('vm.overcommit_ratio'),
> -              this is the total amount of  memory currently available to
> -              be allocated on the system. This limit is only adhered to
> -              if strict overcommit accounting is enabled (mode 2 in
> -              'vm.overcommit_memory').
> +              The system-wide limit on committed address space. The kern=
el
> +              enforces this limit only in strict overcommit mode
> +              (``vm.overcommit_memory`` set to 2).
>
> -              The CommitLimit is calculated with the following formula::
> +              When ``vm.overcommit_kbytes`` is zero, the kernel uses
> +              ``vm.overcommit_ratio`` to calculate the limit in pages::
>
>                  CommitLimit =3D ([total RAM pages] - [total huge TLB pag=
es]) *
>                                 overcommit_ratio / 100 + [total swap page=
s]
>
> -              For example, on a system with 1G of physical RAM and 7G
> -              of swap with a `vm.overcommit_ratio` of 30 it would
> -              yield a CommitLimit of 7.3G.
> +              A nonzero ``vm.overcommit_kbytes`` replaces the percentage=
 of
> +              RAM with a fixed amount in KiB. The kernel rounds this amo=
unt
> +              down to whole pages before adding the total swap space.
> +
> +              For example, take a system with 8 GiB of RAM (including 2 =
GiB
> +              allocated to HugeTLB) and 1 GiB of swap. With
> +              ``vm.overcommit_ratio`` set to 50, the limit is 4 GiB.
> +              Setting ``vm.overcommit_kbytes`` to 2097152 (2 GiB) change=
s
> +              the limit to 3 GiB.
>
> -              For more details, see the memory overcommit documentation
> -              in mm/overcommit-accounting.
> +              See Documentation/mm/overcommit-accounting.rst.
>  Committed_AS
>                The amount of memory presently allocated on the system.
>                The committed memory is a sum of all of the memory which
>
> base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
>
> =C3=8En vin., 18 dec. 2026 la 16:41, Jonathan Corbet <corbet@lwn.net> a s=
cris:
> >
> > Daniel <florindanielflorin2020@gmail.com> writes:
> >
> > > The /proc/meminfo guide gives administrators only the ratio formula
> > > for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_ra=
tio,
> > > so that formula yields just the size of swap.
> > >
> > > Document how vm_commit_limit() adds the fixed allowance to total swap
> > > and compare both settings on the same system.
> > >
> > > I reviewed this change. I found the issue, drafted the
> > > patch and commit message, and checked the example.
> > > Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
> >
> > You did not provide a Signed-off-by line, though.
> >
> > jon
