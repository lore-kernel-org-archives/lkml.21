Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797487205;
	b=MfK2cnyDuCwtP7rKAkeQHGSs03TLx7mpRblia3QJfJ/1oR+guqBZrEMz5WR16z9tKJf7
	 Izbvev5GlEGwUYX6xJQXwzjb09ZtaszOqSCRE1qqvnz0FjynU3ZvNkmNmlZVmV9ut1P6f
	 RAAx3/wng2xroQkn7cAw4//d5mKu9qHXNfpW3UbBwvxO0uYhR4hIFt9FFA67hqVPpuRNo
	 /OI1Tr2sQFtQiO3imNnfFFXHHA3YTNBNAUU6izqNlmR6FC/PfdggrKCko4XYDM1AB5/y0
	 nurjdlSlbiE3+HR/X4B320ZuCH5/SUqHm8wOk0EkUECiYHJ5lwc2UArGMvODjXzMlOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
	b=OazkodnJioBSngrQUe/PSbp4wfcydHiO7qRoOsO8mhrXAfqXM2zy8BTQV4I2gJFaUE5e
	 FI0gplbwDwPwrMXoWXQuVzhqtFJ6BBCYmLhsGer6mjB411l0qG2Naus0NCJIP+jVs4xJ/
	 BMIpnzty23rU/3hGDTw9Ysj8nrGf5VLzT1f/rriNRs+StQe8l0M/ixNqr94rXO4KXUXPz
	 +4+wBoz1KgUVbZfuywH7Vnbhm55EQxOfKaDxCJVI3yEEOE4v98OE6pJK9X4PPzRGPL9wR
	 heFTQcWcM6FHXnXbLYVDquF/PxrwDihULDxX6MRm+jRDSlOahyj+u0+Jkvqf18fhfbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n+jPJRJb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C700606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C700606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n+jPJRJb
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-560369c1dbbso180331cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:00:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797487204; cv=none;
        d=google.com; s=arc-20260327;
        b=D1vr8SZ1poXljjc0pKEY/ZYL2nK0q33n2C2Qcrcn7HRBHTPin4S7cTrsGv3aKEf8Ok
         YkGh6qoRkC7HVkc0/nFOD0kt1npIONz0u3OtG58y0+svTlfQEQ/S9akkW8TWjrQ1CzDT
         qQBl8KmdsRSTc8UhqaKe44Y58TxmfdogM9n9N8Iqk63O5LAjYvFneyJyKkiSPzW9vpY/
         QSnomqHMXVA0o3euu54Vj08O9xlGI8W2WD9ZQwNtseNuwiVEqnqxqgBoroxP3/VKCLQ0
         aCxhbtnde/2U1m0hQuCYxi2aUYXtdW/D+KqyKGSRlRhoR1BEWXlSFre/oYrt8WcRsTOp
         dZNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        fh=uQu+092MaoO+PgUo/L5G87xiLtUbYUPNpZ+iPbyZAqY=;
        b=heDVCAnWYzqyLOJWetJTqtTBFxZk3siDvsvdQAQuiFkRjF/bwedFsqGxLA8PnLtHQ3
         PRA/dnlw+ijupwK4ZqtS3+3pLvGBZogoEDBcERLmUtwtGa/4KFP0ctwMahVwrh7PisxK
         b/Q0rjEjpDrBgohUUWO9c40HqquO9q5N/Az1y3k7TxDN7WRcjWkzpYv/9vLnEA3vt757
         n+BtC3Lpwy/gUsWKvRi1R2uduSngoNShlBQ0IyuLVaJW8xEn1Hmpv5pJQyvz/P1iS1HU
         IEsoC+99/J3oQvEOiOJg72mnQnVpvYqKVaTbZ9ziwI7Hd324MY06j7PpAlI8BopnUyHt
         /Zow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797487204; x=1798092004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        b=n+jPJRJb5qw+IFVyyNJwGypjHAeGLIECx/fW1mDG+hw3KWA0EPO4YKb2GO8bzFCysJ
         9ejFmQY5E8MIzX0Wh28nUB+lHozPY9hJPsilWjNOqZmI0HgZ7b4rKNMcEG5S294jus71
         /rVBMRkHXf2/tvkZH8iytS3pf+gIxrLfshBLcWkXxcRIBbqns88Snhi6/7mHYwDAR3Cl
         EotqGkkAZq8MAtU7DGnYD/MXr6kotPDjdmMelYAGXXEVYS57NyCsZu3Apj/3zx/KxgCu
         XX/s8VxXTm1MTPayM4SWh/FeZa7kJGzZ5P+yC0FkGtlFh8erV5LNQRY+jenq3ZOzuxeL
         wTFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487204; x=1798092004;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9D21saxpngxtKhTBayNTCdk9dx7ug5S/cW9+bFnvoc=;
        b=zTdKpuGbcijiT1E5x0qqt1Vw57Kfx0yvRBwbb07px7H9j0KDsVPBDu2sCminpJQzqO
         tfAHixDrM2JKwvo9mUzeV5fsMnGmwDAB2g9isa6Vf7abQbUzUHwOy1iQgoJeXiqR/2Qk
         7jzp2YxMN28DyR5dTFhJqamEA0SqRDJ4oLyoLd4zbO1QRE2QzWwCo9K5Btr2hWVRPgEU
         T0ydaIlqtbeLTRk8bY4QryV4oH/GMLOCEMquC4qrm0uxkypyoArtNnxPN1c+V1OV7Uco
         JY2nq6CjOiJOBgPYqYTFxjHEFi6/30Q3aU5FQMsvlCmv+y1RCcpzs9g5h16VFVptfuUj
         UTYQ==
X-Gm-Message-State: AB4q+uG6dvQhfUzzbwj54IcPll/mo3/+QRGAawfTb0N+m8Mh8ktB6omZ
	5Rn4NB7tmsqWUh3vHLlGDzN/n7KBibVAcofR4KV3e70L2+zHqRsUlAL79AYy4R2bbV3SB7xws9w
	iTqbSI36HZlEegLvHnD44bycghRHjn2SNdfokE9st
X-Gm-Gg: AZFdTZet7efzH9eOfJEiOIEo/T9VmHmYFQD0y1Uc2JFob+OHogyesUmhjLoW84d1khz
	oWdP6brSDsyT6H896snRPaods+I+mSRLWjFzh/bGmWDg0M7U9PPejFiprVInz5fbW5+cd16Owzc
	V7LUxuFcebkS4t9vGO8IwdV/CESlE//BvuX6K0TbA40sEL2p3xrb+NDw4cAFuY7x4K0ayb65p41
	r8qmcS7MFguk8lPzqR3OTUU4ANNDkOabC8U4qUHLA0Um9EZiW/s+H+tbzKzdsjc+rOzj2juoJuu
	sYSjVoDrxwo9VtH98PbQXVtM6QFhgCgWe+q/797NKmfm3eYUASLKUdLjwAwIzwczaMf15CB/E7x
	C8qMRhRyxs3CJZpndgSfSI3fejHoH8bDik8hmhb/16cvMSG+/vVRsgGCylA==
X-Received: by 2002:a05:622a:410a:b0:560:2907:1a61 with SMTP id
 d75a77b69052e-5604af6eecdmr7323851cf.31.1797487203609; Wed, 16 Dec 2026
 22:00:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com> <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
In-Reply-To: <20261217055133.GEayN4ZdkTCAC1MWe_@fat_crate.local>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 21:59:52 -0800
X-Gm-Features: Aa3M54pbfH-qHn3TWg_3psMmlg-B3dGPjeE1zSB75wh8o4wIjuRaQELFJ8zBVEE
Message-ID: <CAP-5=fUxp5agPgMuumbrLWMpNMTJ=0ZTpnMgUjajGhr_rXQiBg@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: Borislav Petkov <bp@alien8.de>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org, jpoimboe@kernel.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:52=E2=80=AFPM Borislav Petkov <bp@alien8.de> wrot=
e:
>
> On Wed, Dec 16, 2026 at 09:46:15PM -0800, Ian Rogers wrote:
> > Overview
> > =3D=3D=3D=3D=3D=3D=3D=3D
>
> C Dec 14 Ian Rogers [RFC PATCH v4 00/15] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
> C Dec 15 Ian Rogers [RFC PATCH v5 00/16] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
> C Dec 16 Ian Rogers [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI u=
ser-space unwinding
>
> Stop spamming!
>
> You're sending a new version every day!

This follows up on today's SFrame meeting and was requested by those
attending. I'm happy to drop you from future emails.

> From: Documentation/process/submitting-patches.rst

You are quoting guidance on resubmitting the same series or pinging
reviewers about the same series. This isn't the same series as made
clear in the cover letter. Indeed, your quote above shows a differing
number of patches. Anyway, don't let the content of a series of
changes get in the way of wanting to shout at somebody on LKML. You
may want to watch the youtube talks from LPC on AI code review where
the expectation of slower feedback was called out as being
unreasonable.

Thanks,
Ian

> Don't get discouraged - or impatient
> ------------------------------------
>
> After you have submitted your change, be patient and wait.  Reviewers are
> busy people and may not get to your patch right away.
>
> Once upon a time, patches used to disappear into the void without comment=
,
> but the development process works more smoothly than that now.  You shoul=
d
> receive comments within a week or so; if that does not happen, make sure
> that you have sent your patches to the right place.  Wait for a minimum o=
f
>                                                      ^^^^^^^^^^^^^^^^^^^^=
^
>
> one week before resubmitting or pinging reviewers - possibly longer durin=
g
> ^^^^^^^^
>
> busy times like merge windows.
>
> --
> Regards/Gruss,
>     Boris.
>
> https://people.kernel.org/tglx/notes-about-netiquette
