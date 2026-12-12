Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087748;
	b=CPT4TdLpa7y9gh2Q+dz0K7DUcPO5j2MIqCLpTWsd38bQCwhgjZOTcWOoUZEcpg3gz4YQ
	 PUQlg5QbMrZq6do+xWGWtVtmJZHVLyzyRMfVIazNazb30lRsXhuR5IQ4eQtmkq/hHqm8L
	 0NMHNgv/ENHn29q+ZEzhryXMEFM6red1YROkNpE2DFWE1YakbKqyYZ1oxECnBO3fqQsOF
	 7EYuAnhpYZhh1UK8yr71u+Is/41nbcZMGaMmHFUHErCz9HQqpG+VszoGM1xoCHLo2kHiZ
	 rL6cnEKO4bcYQdPHO0IvytKa7asKEAu9TguAhzVjez+EZDoZ/K7y2XPZhjHW8m/i13g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CVA+nsHPdtnCyl2hW5OrVYq8W3NoPxcmiElapPvsXck=;
	b=sREGP+Ey4wyM0rXUKlYkOX7OxXMROf2kGtRYZg6HRkazMGiJNYWTdj0NzfPgVtgCzuhF
	 pXhQ0uD7DgX00f6G3YjCh7GY2UE6NPTn4/oyXRub5hqTX2AZLDDX82p/25iLwrw7mHIuZ
	 xjNfqfFGzHEQYT5df4CDG4lSF1fjYRn8gCforhikwN8VA40TVoDkNJRQyp6lyDwy8oxhU
	 JJWAPc1LaC35JqJjkJiAx71HJWi8Mfhw6c8SG+DzJ970Utfn26R9M101E1DdiAKoV9ePH
	 9rg27KmeO3XgeVADO6G/90KTMbnGvFvcJqOO9byhRQIugZKFnYjIBuJq/usTQ981QfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zIMqPc2/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05BAA606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05BAA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIMqPc2/
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe71bso702500a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:02:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797087746; cv=none;
        d=google.com; s=arc-20260327;
        b=AX6aEojXL+kiqUaxh38ZEJq2Akua4e+d+4E/f5+CG1YW7OUU7uJJMwPBJx6PsZyHOl
         GWMQ2WbRvSc+enQHIC9lb70oFI1my2jAZ/7ATeLdUjb13VviagBtrcB7jk7TSjZyZ8vw
         dAV7GRl5BgZ2UNjapCpMYxujvtFNHuW5KCSiQ122WGmjwPAoKRIOYBtp+l5NOecEe2OZ
         RV2l8NyY3ple1SHFwRkWXpnyg4IRIAYA44uZN1YrXDfCI3HElgBJYLTzLISj+ZBTkBpk
         IEgNvHc+l6AftI6jU2gnmIW+yNRkfRHqF045MazG4CbUjt29jKGOlgXuVQFemySRA1mK
         ijgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CVA+nsHPdtnCyl2hW5OrVYq8W3NoPxcmiElapPvsXck=;
        fh=y/8Yea6LXAmxLZm0Gh+uIbgis03CBqbVZS9mRSxQstc=;
        b=NAo9HmCPKaESpLTAsLTkLTWaTm18O0aRAKkeIYIAeXFZ9aSaPCWr4cEtZgIUfwqghd
         iurx6jsnfsv4h5nIyQjGk7xh3zJBVzRbkKOLECZzIa1hVFYV4ZdyhQTxOlNwENj51fi/
         k+mfMYo/aHG8B4ZiFQcWHf2/QgukbI+l6bD5A8UPY1N82oCuazh5aT+YQGsKHddnQtuO
         L/pmkNt5d6c15l3VTnG/Br50YizU8HTRMyI8TmT1CfikH05jauqdRu07Fb/ACo9fTKva
         noTRIWaGUHCBqNrPFon8obuxQ6BA/jj1RHaxmcHLgtdvTyYQkAsW5SbRHXMmp/8bMm++
         8HIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087746; x=1797692546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CVA+nsHPdtnCyl2hW5OrVYq8W3NoPxcmiElapPvsXck=;
        b=zIMqPc2/I3rcvQO/hvs3sFanwMsTxJDzJ4N5OUB0Kr5lQ3fQZJgZ+Y0q0dqnRg9YY0
         gEFDJwIuEZrIFXvPA/SBFGZZ0jgqwfpABcDxSbh++OIS6TayQPuFIRdfDyYtapyrljYv
         4+6GhxsOL3+/qinpsX+uM16KVeOthltIv4MV4A7z6yVda/E5rr2fA8ONXSfari6zoXE0
         sKG0dNwiQfELDNj4qBcZyKWhA8MK3O6U3TP2rtuN5nW6ip1MLQ6c/an7pSdq9GDNBcKw
         v2hzJaEYqMzU/98LVll7v3lk3SCqg1NN5h6f4UvhyX/8ktVthuP6j/q0JH9ke9Jon+XZ
         86yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087746; x=1797692546;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CVA+nsHPdtnCyl2hW5OrVYq8W3NoPxcmiElapPvsXck=;
        b=xFAyRnbZfdodDvfKcmjXEquuaIS4Hn7KHBhH6BuxoqkKWr9KXzNcC4o049KphRwPDZ
         3r+/Q7T10RmsYMWL6VPyaiDHQlEsgdv/FAWE2A9E6HG8n4dRfByxqztOz/KftvC4GwgJ
         wT4aqzxRFFXl3m3GVQZFclqvz2g+4hvVZDaszYxT88co1bUuKlZOZsZBH2ZQ2zGIXTLT
         rzTcn5ExBUioToS/uGRA3V5xWsP0sHnfwf3UW/SXL7hngvU52Y8bZ1Fs2+1iZXGTng7i
         pWXVsRZIJChj+hcFzz/KXmHWuwV5qb5tWIyxgYYbEexiFJ2iRsVxRCx7/nPzxPZOYZJ8
         MSKw==
X-Forwarded-Encrypted: i=1; AL+hErE+RZG5h7Js0EFNfbg6Lp69Vv8q940GEMwS0skJi08AhEIUvdSaZbg1VGVmH84elO8ZVMVtjMU41znNuCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVyptI9LMxWsfDClxK7Qu7T+/Ala+AjuvjwtE1wYNlRlFfFCfJ
	39JsT1r5gB47ysWPftIp4IehC1tA1hkI+bKnCRW+MDDfWHmgGmzcSCFeMgIlMXQmeSxQPmxlpBa
	9asuyW49KgjEXscGpRtQsfkfgjXi1XIc=
X-Gm-Gg: AZFdTZdbC4mP7iFIw0p+/iJ7IZGo16j+Adh8JgkAyRf4kz6EfxFgfNjelXqrVhcOWjA
	cq+8YCZDq9N7FqRdCiCp+foDG9Gjeotvd6UiAamU1Tc7sNsl2R0SwPX6gT9nviXA/uo+TpjviBX
	bJxHJPkcxAaJLA/acetDUy75NnaCQRl1ljBwAbWLHziLjt4NPrd8GzzGsrdUfTx06BicQTcb2nw
	BURW0aqxbCXO8W1kwYkCzP2Xo3qoa+LDHnYYv5OsCZOmUVHzm1ogWA3G7umNvhxUatZalpL19os
	MK774ch7bACAscCkKTcsQgwP7Bt+aWwv8MtJjYDwgowUlVvnxl/HosqCoJWUaQYtjfEJJwJ20FS
	trppx3Gq+4e7tSjyB0KGVdTnn9LcITikhBgYge8VDe2UBjHIQTd5W/wvxOsiZZbjx3L5VUQ==
X-Received: by 2002:a05:6402:2114:b0:6b7:182c:5d4e with SMTP id
 4fb4d7f45d1cf-6c3c282751cmr566015a12.5.1797087746318; Sat, 12 Dec 2026
 07:02:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212124342.1477113-1-pointerliu@126.com>
In-Reply-To: <20261212124342.1477113-1-pointerliu@126.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 16:02:14 +0100
X-Gm-Features: Aa3M54qD9syIrxFAhp5lA8wH_Yz0Gn2nLA6PFEUaDWVOWaJDmjIvZZbMr7_Ws6I
Message-ID: <CAOQ4uxg_UtLjxHjr-sj_4J8BoLLoZfMx0dsy1Zhx-P8nTXT0ag@mail.gmail.com>
Subject: Re: [PATCH] backing-file: don't use the kiocb after a read was queued
To: Zizhen Liu <pointerliu@126.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	linux-unionfs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 1:44=E2=80=AFPM Zizhen Liu <pointerliu@126.com> wro=
te:
>
> backing_file_read_iter() should not dereference iocb after
> do_backing_file_read_iter() has submitted an asynchronous read to the
> backing file.
>
> Currently, commit 48b50624aec4 ("backing-file: clean up the API") replace=
d
> the saved user file pointer with iocb->ki_filp in the post-submission
> ctx->accessed(iocb->ki_filp) call. Once do_backing_file_read_iter() queue=
s
> asynchronous I/O (-EIOCBQUEUED), backing_aio_rw_complete() can invoke
> orig_iocb->ki_complete() before do_backing_file_read_iter() returns.
> In-kernel callers such as the LIO fileio backend (fd_async_io=3D1) free t=
he
> structure embedding iocb inside ->ki_complete(), causing
> backing_file_read_iter() to read iocb->ki_filp from freed slab memory,
> which is the same bug class fixed in commit a63f17c4caca ("ext4:
> don't use the kiocb after a direct read was queued").
>
> Save iocb->ki_filp in a local variable before submitting the read and pas=
s
> the saved pointer to ctx->accessed().
>
> Discovered by an LLM-driven Linux kernel vulnerability discovery tool
> developed for academic research, and verified in QEMU on mainline v7.4-rc=
6.
>
> Fixes: 48b50624aec4 ("backing-file: clean up the API")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zizhen Liu <pointerliu@126.com>
> ---
>  fs/backing-file.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/fs/backing-file.c b/fs/backing-file.c
> index c601b27f0fd3..2f4b635629db 100644
> --- a/fs/backing-file.c
> +++ b/fs/backing-file.c
> @@ -222,6 +222,7 @@ ssize_t backing_file_read_iter(struct file *file, str=
uct iov_iter *iter,
>                                struct kiocb *iocb, int flags,
>                                struct backing_file_ctx *ctx)
>  {
> +       struct file *user_file =3D iocb->ki_filp;
>         ssize_t ret;
>
>         if (WARN_ON_ONCE(!(file->f_mode & FMODE_BACKING)))
> @@ -238,7 +239,7 @@ ssize_t backing_file_read_iter(struct file *file, str=
uct iov_iter *iter,
>                 ret =3D do_backing_file_read_iter(file, iter, iocb, flags=
);
>
>         if (ctx->accessed)
> -               ctx->accessed(iocb->ki_filp);
> +               ctx->accessed(user_file);
>
>         return ret;
>  }
> --
> 2.43.0
>
>

Already fixed by:
https://lore.kernel.org/all/20261116-work-fs-frozen_writes-v2-6-ecc4a2aac40=
e@kernel.org/

which is the correct place for the fix.

Thanks,
Amir.
