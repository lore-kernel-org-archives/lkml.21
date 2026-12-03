Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310329;
	b=Ukqs9t0mTCD5InBv1HzkMZCl0jlLajLtJE4pBlG0sXrCCOCzRQTmwBHxI8+r6VgvLOWN
	 kZt8k0V75kygnhM7OTnfXE0/SIG5aCb128KPsnNDEByuVQjgcmaB2WO5zvhE9RLAGSook
	 w8eTCkNbGeqiiBnUJKTn9n7XWRcWwfXHkXDTTVAymBXnq7EmhXQH/BMUcfr20q8L4OiTa
	 Y0W/pcDXurjsRfSGQsy6+BQcuAgtAtsP13c38MLW3CNH6Xvj4NZYrf1jRjOE9PCWYHtKM
	 va/gGHnIv9FHQ+exxmU1/bkZO45oGbYb9V5JpsDzcAWcsEvYsnugMdG4ApfwKDlNxFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/PO3Vf+Fdysxs2mCQYKBrg5HIY31eVHzT2V5D+Rx230=;
	b=tMYR3h5FjuVFwpxOivmauG7caGbA+pexeqlYzlaXl3LYCcQZr7jMQUXvZWzr2CGJKVF7
	 id0OaXZnUuflPICpZjdnN13WMexVF9znP+mCme4qtY5fNDfr+5TF8E/G8x3QwHXQBwrvb
	 7Dc/+GJIjWA6ZYk4yszCqABO9b1CbDAiZogZOHsTk/GG2vqGLrsRJ3GGZ66F9yQ1/oFE8
	 A1O9UUKAWTeLbHBDQtgGz4xe8wkXBX8+Vb69Pd/qAI5bfjoFuSyk9kXGivL+N0Yk/erh9
	 PB/dYgFQ3Y2JlcAJPNBXTB7L3YKvmwQvk2XG+IEeXfWZWB7Ze8EgZ5aQgYP7ocXwDow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYiXuTGq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DF8606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60DF8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYiXuTGq
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c515369b627so1670149366b.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:05:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310328; cv=none;
        d=google.com; s=arc-20260327;
        b=TyTijO7Z0f5T7BfZ0dQxkAWaoQEB3FIazWZVMN1E5Ux6wiW5kLqv5S1Dk9V/RvmeBg
         +p7es8Q1dj1dyz+jpLv1yj36RkifonHqdxfugIkZ/3WOmulf2fdkHFKvyRaUSzHM6gH+
         TW8O2e4tFrItL+2UaPXUftQQFD2IcdKfb9gaVHLhXNDB4+dLDTS5Wb5Roa32EAhqvM++
         YvDB45dRgG2rXUMe3+rl4gG0wCGQizjv6/H7LK1K+4nsPUSO3L7SRxdJgKhH+jwRoQ+c
         /fW9dgAE81XXG6phxozL90//1Se9sID/094I/75pMuTCnMC+y41OTdVw3ZOFUmBJ+S2e
         fY+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/PO3Vf+Fdysxs2mCQYKBrg5HIY31eVHzT2V5D+Rx230=;
        fh=LYFbv9T5OXBEBzEVtqOy5aM1jThg9mEnTwVjBLBkMJQ=;
        b=Ojf7hyphHKVQ+Z+QpK2Ha3Th1+4DGnbCfVvATctlHOyZedj/X4FXmEwD4RGayLL0hn
         LPuc1X5LXpZJTLgLfqm711YV6AdIaloErNEPoyOadJWen7Vr0Qn4ecmFWMC0notNqIFB
         HyJQeXXMpb7IvPlO7vt3+34i//YilhUKU8oYvrDtS5HCE3S/QwYCrZ9WjOTPNrZMCo5W
         Hbw+LBX8Bas2CSXQOKBztr1ZcvTVHgfEP6OXEa8WQkerto9TESRdIgSEu1nWHHQLQCz2
         +Sgq4sf6A8j1lYAWRLYoZi/pzVgtJAAA0kY1vhMY61Gt5e7APb2LrUl2FhdF5I3p1Ray
         LDFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310328; x=1796915128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/PO3Vf+Fdysxs2mCQYKBrg5HIY31eVHzT2V5D+Rx230=;
        b=lYiXuTGq59SkBGFQouG+ChzmhYdY2hG/olV1Ykx2546nsBCMGYQ0O+kwKNAEFHsGBb
         meOIC24gvZPV35rpiZLvggyRE5MHBHtXGFLck8eAfPJqU+1FgKYlWSqRXcZv1MZ475qk
         0nTq33j4ESCL2jDuOxBkNAdhMOjZMlogfMJDR5HHwWqtOqUqMRwLzCgtrJX+0rouLVMi
         u50jTBhDYpRbA0PpJuPjuoNqCy6Z/j6DHaEPoUDWeeEyoSPSuLZFyCYLDn9x8K9b1IAl
         Dc2XSB2z2De3V2ogVo1o5pFIhYFvDr2VGw/6J4pA5N5lQxCAjf6/31/pXUnnvUJfFQoA
         Ilkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310328; x=1796915128;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/PO3Vf+Fdysxs2mCQYKBrg5HIY31eVHzT2V5D+Rx230=;
        b=xeOYG/kdV5dyGT6MCO5cNuLq74MPopNKeAL/oHjZroV9EPwLElSrTnwo+CTrWoLmYG
         mea4dDG1oMpmEGzb+LjxrYpdfieW8OMfDetWo/T+P45z9AnK2few4tCjsvqmokIE2VE+
         OK7Q4chZkPPPoWQpt3fnOkv044PxDSmFHBdWkO8q1rUE+iFUBTDS7qmIOY9MB/wmiTQ2
         fj518b6qS8JUdXjhwE1S67a3wE/LTM7+k9DvOsu6ZrlAZdgjqhIj2+KOYKiqyRdUI1zF
         i3M4EOyqa5jesIJlnCY3r2VOaRmv5IN3OvkP2N/LApx+zfqQmkBn97TErrnsI7uETQhC
         shgg==
X-Forwarded-Encrypted: i=1; AL+hErFu7MgmEh4jNVWv9rPxA7zU92z9i/mgSdm97A5yh1SLDaTT+xkTZWmRC7zmr3o+jZEVFBWd6YZLzyoIwXM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ymEsDDJ4IFGvDQs+IHLfyrpmU5kDsXgsHiZf+xqLMgid+Lxxh
	AOj/n4znTB6Yt5eEt9pJkpv/FDOiAuC5oAptlGXfKHtSB4Ui45OZwL6JLBDez75vbCQDJyJ8w5C
	FUioYp2jz36A7dcWF1EyUSFhDPSp93OU=
X-Gm-Gg: AZFdTZfuo8/ElO/M98rffJOeHRlgermogQHtrBaAdoQCUog4jYj3Jr4x2dke9PfRKoY
	IAuc6vNjEgFCBPUj+Qjvt8GZQbZEnrzgIYXa8pPOAjetMmSG+P23gO/UPNXlEGwseFYs+x51AUI
	QKMYrqlJ8B2+7cAj7laZsZkhVG3+ef6OJyHc9u+taqB9WMIvWuMNRabRxXknovGBVTK7JhRt9i8
	dLX33MMUrXZBWQg+x+nv0u0+tvxP3ti/S7uQCOW2KUBA4KH2ZR3ChpFmVBVadhDgF0RJE+ZqevX
	QyyjlVP1YYgJKZlf1ePob20fGlTU3Z4kdg3qWSzeq+6FgF3efSIWOg/GQ5HqL7JYmyC/c8HK7Ds
	hlAflwUkjcb382JY5+4miJ9UaN/OjyxcUzluExIgDOqiaDphHUIV2d6g2dKy3RYHAUOqeFA==
X-Received: by 2002:a17:906:1103:b0:c41:1e13:4ba9 with SMTP id
 a640c23a62f3a-c513a52dc83mr2626962366b.6.1796310327468; Thu, 03 Dec 2026
 07:05:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203104244.1015716-1-a.s.protopopov@gmail.com>
In-Reply-To: <20261203104244.1015716-1-a.s.protopopov@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 16:05:15 +0100
X-Gm-Features: Aa3M54qAMSgJDd6JCBOKrccdwximbfS-t-THwwJ1d0sxpzr_echVwAtlfyrUdn4
Message-ID: <CAOQ4uxiK4fFWXXjfT00HKX2Ew+ns=MxT8jKGVYwnhz--M-ZFtg@mail.gmail.com>
Subject: Re: [PATCH] ovl: put the copy-up credentials when the copy_up hook fails
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Vivek Goyal <vgoyal@redhat.com>, linux-unionfs@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:31=E2=80=AFAM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> The security_inode_copy_up() function calls the inode_copy_up hook of
> every LSM in turn and stops at the first error. SELinux and Smack
> allocate new credentials with prepare_creds() and return them in
> *new. If an LSM which runs after them fails the hook, for example a
> BPF LSM program which denies the copy-up, ovl_prepare_copy_up_creds()
> returns the error and the credentials leak. Nobody puts them: the
> cleanup of the copy_up_creds class skips error pointers.
>
> Put the credentials before returning the error. put_cred() accepts
> NULL, so this is also right when no LSM allocated them.
>
> Fixes: d8ad8b496184 ("security, overlayfs: provide copy up security hook =
for unioned files")
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> ---
>  fs/overlayfs/copy_up.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
> index c147ad155b79..6195e5d47174 100644
> --- a/fs/overlayfs/copy_up.c
> +++ b/fs/overlayfs/copy_up.c
> @@ -732,8 +732,10 @@ static const struct cred *ovl_prepare_copy_up_creds(=
struct dentry *dentry)
>         int err;
>
>         err =3D security_inode_copy_up(dentry, &copy_up_cred);
> -       if (err < 0)
> +       if (err < 0) {
> +               put_cred(copy_up_cred);
>                 return ERR_PTR(err);
> +       }
>
>         if (!copy_up_cred)
>                 return NULL;
>
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb

Hi Anton,

A fix is already staged, by the LSM maintainer:

https://lore.kernel.org/linux-fsdevel/7695c09e696343176f9d1e1c3a3f4105@paul=
-moore.com/

Thanks,
Amir.
