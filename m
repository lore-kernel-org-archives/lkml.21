Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797537877;
	b=QuvTvHObNS+aEQAAXledaqJeNrnK9vOxNmt5sGec0zvuDlnBlRMP1OMkNeqzJR5AnG74
	 KJYRkMbCZ6QQtSPKiEPhO+oPvZt/3ec2NUZHwmkkclP+KnZibY3xo/6x0FXqC3UIj+Qmr
	 Nz+uaXOPPC6OxSdg09M4xRrMX3w0VS+jGIIuIGAIFSpLAoQgrST2dJyzdY8S4VaZuG0wK
	 MHFkHCc2GgtBMLkepYIBxPXXVgbhTroeyNKWouyLl4hTjyF8Hd9jYxCG4Fgy0IzjC5xM+
	 BMHupdFjSvhjZhQpS0VIJUQA4WMH4GyUfz4AhufzgK9prSCbw3uKKz476oITTWPO0vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XyzKLoEhCd4f9eFW1OOiCx8rNKC7iskD9NTXmajn+Wk=;
	b=2/mV7y0aPXOHYzh27fAaC9lpWcX6lNTQp4rry92DpijLJ43T+itcpNU7PtZESTSg/i1g
	 3BL5scglx3yk+5GivSa4tSU+4n8J7TgGMiNr5S0c7HFDYXtyaeS7JE21Q9+bc59fzrCpd
	 Odm58nquPx9XN6Wxp9bBLbcFOvkmmS2cOfNqju+xNRnUwav9b4sT+JoqBAnRnuB8zgMzK
	 whgDJiQHWBtXY4mwqzoobYszpGmJmy/wL/6Nt5MYcCUrZNxR3IhT3hctqomw03B2NDOSF
	 DWWQ9bbr5dN3mylDfQfwXBJB9/bVnEdBKNI9d7UMBjUjBXBVR/OmFGv/xPvVzovF0cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFgqhtRC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6062E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6062E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFgqhtRC
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so12102487b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:04:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797537876; cv=none;
        d=google.com; s=arc-20260327;
        b=h60irQ8/2nVj3HnsyZYVAd0B3oZ/mhjap3yoUfehEVPgOXysm5ITZFuzh18DQDe1Mm
         QFnhpFZWXDPauhgpu8ah+bz7pYogtK1ybkZeriWXoEEILkBTQwNxxNQQX1YlaSkLGshw
         asiJHj1LaJpYr2f/Eh53AloqJ9S6S9DgNq16JZRdVIuRb/QibgEInKeKrnC1YG0zH5NW
         qhZOLtmInVpNq5/Q8fiBhVsZQGhnZSsY1ZmHzl6px2wZeLkCfEWiKsSwqBPF5Tia3UpW
         x7ehKWzLsyCXtHC99viK/eae5HCFpSTjI3bj7/UTITBYzt2qmQDt1pF3nbc0hZo/0KL+
         cKAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XyzKLoEhCd4f9eFW1OOiCx8rNKC7iskD9NTXmajn+Wk=;
        fh=SXDzWq8vyC/VVOwCFHZrfLFvqtzAg6gv8PSiQ1xz8qc=;
        b=htEuOpoOLDYmgCpdktRPmbw2BjvLjvu4WAxG3L3fS4BedukSeXZuo9QWZ/iUJRWKiK
         c5ZriY5Zu1wfWFO7OR25Tm4vy/m/r8Qns4TQo8oaeo8L6C5B0Rjfj9W2bILw0nP6betp
         DN3bcbfM9643MOyfkA2XEnxbZDzorm47Jnz1Xb6H2uAmTKQwngK/uzhApiMkbHscMsXX
         GXzyEgiQOCM5YhzPhiQCYxk4ADdUvYN9OV3J2/YcNGog8DN0oVWxfmDS+IHnItcv4PEE
         eGyUEsnWRGXp8Vt28sR6gVTx93vSuPlAld7p7lR19yOx/zZn3sytJsgfjk1eHrDuEIqM
         p12w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537876; x=1798142676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XyzKLoEhCd4f9eFW1OOiCx8rNKC7iskD9NTXmajn+Wk=;
        b=CFgqhtRCrEElnBGng5+oB0VzcXGNC8qvouzPId7DN37SvtBqxOKSLdGoAxsYqrVlfC
         JZhhr2yF3Ia95PofPNON+u5YDyvL+26z1CeSUXXUftm7qYbecrnTDRQDqdPjnrkVVIRk
         XrWeIG3H8QLXr7EwcjP9okDD9QU0hKtagH1kZ3//UvwBw1qKSzqfNCQgzw4vb/xr8CR1
         GWAf7c8PwaqfyNsWbv21hb9AeRlr/qrpf4q2pskSuGUZhf2RrgOeB3+nJ9AyjKqB9zxu
         RUEeMdS1Uh4aHbkX6vR6w+t27gfV/NbRIUjI7OnNJJuivnuXt45IdBLAjByhi5+YZYcf
         QZcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537876; x=1798142676;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XyzKLoEhCd4f9eFW1OOiCx8rNKC7iskD9NTXmajn+Wk=;
        b=jERL0v8Ep1PtBNA66Wfj7bWUu5PKpd6qStx/y6T0/Uh+m6S41HnFu3NKbFkMLbxHYw
         U6dRRL+WCCvSbsCsNU6eV1EXr5x8g8OHnSMfU7wjWV1whbrunwEvZ8IM9q/f8FZwQe+6
         bhLAW5v6rTY9MDJibeLFUoMWFLWs9WpZ3+6pkuIIEf/w8S3hTnZ3Br3MQDLyF7Wt0YYs
         R0/VR2KJXXavhshzJD8WrkkGBpIYasP85ykZGmBn7czx7xkl5XA2f7/tUp7JFSf012cf
         DtvqB2js3jgwFQ9rxgH6WIbG5KL3KE8l+7n9B/C6GkHUGMMvj69aiahUAE3kjK4QKCGP
         nKTg==
X-Forwarded-Encrypted: i=1; AL+hErHov2qwlFz9adWbJj+E3l8VP2g11+UPOqJMot39sKSH4SdnFbtfj4EZNKQ+GKu0LKNfXhtRzgTOjN/QYmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXTpkUym7mnolr2JKDNh/AryaOKkYtdfKPsCJrGcCfugj2a+y6
	tCkUzrpy5V8nLnJo8yVXmTWSZZNCNUOPDJ5bawLgeQC+iYjYifkW1PGFzZMm9KtJ6u6Biho9bTl
	ZvLtHYSbwt3yrBFqNYQ1tnxLyB3OcrKXfs6U4
X-Gm-Gg: AZFdTZdtxIYw2HxRJlU3pkaVSHfphsI497AmdlGP72r9TnUw+fL9sQiZvBR0Z83ilLV
	xw4u7eOEdOh1DbjsoE5JRPr9Z7ZizyDeVE0lrd8yEa0ooJH97r30aAn7TIgEDjH4REcte0BU+uM
	0OfbU/7TSYWFtRGLEta06kuz72DKd9NVMJNzZY/aguTKcyFxPD2M+PYHB0c1tNFQJvieu28VGg0
	pzqqfjDza1yL2PCFpz81c3UCmclf9NH3JPMJYusvKgeN/iV1JOTW50fNTbJZccoO/Nl+hvIfU61
	VqD1qMRhf8V3OuZU5Gtm0RzdDjqj6kvPSypyPTN1LB6RqMOCv1O60mhwNRojvaj2ldthLR2WQmq
	OOl9tKd/osYPR0jEzuf4VB1yX/f9gfvtopAukQsATAeyO1gg1Usko1+TBbG1Ecd90b+rZaKB7lo
	Kfue6kKbiW2fvqmII3Tst9rsdOYQ2lvRbvh7kkAvkY17eZxM5pohrRv+hk1oKELnmpvKbyfnmDr
	njBfjzk
X-Received: by 2002:a05:690c:2613:b0:8b4:e36f:4d55 with SMTP id
 00721157ae682-8b7d86a7fb7mr14352487b3.4.1797537876196; Thu, 17 Dec 2026
 12:04:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <xNs8NpObr1ypcNaYPpxh6nN48YLbkqoPMwsBTEfkd8I0GTDXHmNfZvWqLn-31juVxTNz1J-p7YjAN3O08czPQFR_aYo1OFT0bWO4D6be4G4=@proton.me>
In-Reply-To: <xNs8NpObr1ypcNaYPpxh6nN48YLbkqoPMwsBTEfkd8I0GTDXHmNfZvWqLn-31juVxTNz1J-p7YjAN3O08czPQFR_aYo1OFT0bWO4D6be4G4=@proton.me>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 15:04:25 -0500
X-Gm-Features: Aa3M54qeIluqF8cGF8c7SvXPgCPJGNlh078yEtYOuhcYJuiML1R9eIBMxR46JA8
Message-ID: <CAEjxPJ4oPqADQxjga+Oq_AunxDVCL__WbVQR3Tu8cA5RQy_yww@mail.gmail.com>
Subject: Re: [PATCH] selinux: fix memory leak on policydb_read() size_check failure
To: contectforbusiness@proton.me
Cc: "paul@paul-moore.com" <paul@paul-moore.com>, "omosnacek@gmail.com" <omosnacek@gmail.com>, 
	"selinux@vger.kernel.org" <selinux@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 8:31=E2=80=AFAM <contectforbusiness@proton.me> wrot=
e:
>
> Three error paths in the symbol-table loop of policydb_read()
> jump to "out" instead of "bad" on failure: the size_check()
> on nel, symtab_init() and roles_init(). Every other failure
> in the function goes to "bad", including the analogous
> role-transition size_check() just below and every read_f[]()
> failure inside the loop body.
>
> Jumping to "out" returns without calling policydb_destroy(),
> so everything allocated so far -- the symbol tables (htables,
> entries, keys and datums, including nested structures) built
> in earlier iterations, the current table when roles_init()
> fails, and any pre-loop ebitmaps -- is leaked. The caller,
> security_load_policy(), frees only the sidtab and the
> policydb container on this path, and the policydb is
> embedded in that container, so all of those allocations are
> orphaned. Repeated malformed policy loads therefore leak
> kernel memory without bound, roughly 66 bytes per attempt
> for a single valid commons entry.
>
> Route all three failures to "bad" instead. This is safe at
> each site:
>
> * size_check(): symtab[i] has not been initialised yet for
>   this iteration; earlier tables are complete and
>   destroyable.
> * symtab_init(): hashtab_init() zeroes nel/size/htable
>   before allocating and leaves htable =3D=3D NULL and size =3D=3D 0
>   on -ENOMEM, which hashtab_destroy() handles.
> * roles_init(): it frees its own key and role datum on
>   failure and inserts nothing on failure; symtab_init() has
>   already allocated the roles htable, which
>   policydb_destroy() then frees.
>
> In all three cases rtk and rtd are still NULL (initialised
> so at function entry and first allocated only after the
> loop), so the kfree(rtk)/kfree(rtd) in "bad:" are no-ops.
> "bad:" is already the error label used at the top of this
> function with a fully zeroed policydb, so destroying the
> partially built one here follows the existing design. This
> is the same class of load-error-path leak accepted for MLS
> range category bitmaps in range_read() in Dec 2026, except
> that here cleanup is already centralised in
> policydb_destroy(), so only the jump targets change.
>
> Testing: reproduced in QEMU (GitHub Actions run
> https://github.com/thisisforlearn/kproof/actions/runs/48776777043):
> 100 single-write loads of a crafted 65-byte policy (valid
> commons entry, then classes nel=3D0x10000000 failing
> size_check) each return -EINVAL; on the unpatched kernel
> kmemleak reports the leaked policydb allocations
> (common_read/str_read/hashtab_init + policydb_read stacks),
> with the fix there are no predicted-site hits and the
> -EINVAL result is preserved. checkpatch --strict: 0 errors.
> Harness: https://github.com/thisisforlearn/kproof
>
> Fixes: 9f515660c829 ("selinux: check length fields in policies")
> Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>

With respect to the code itself (sashko had a couple of nits about the
From vs Signed-off-by and maybe another Fixes trailer):
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
