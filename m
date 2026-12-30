Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798648041;
	b=OjWL7y9iFwGWwdUU15I4NvPbHsOmFCZqoOG4onmTqPmxGWWPZR9TEfqEWYlBldUSO2BJ
	 P0TwiE/yDfi3JLaxOzQkdh215QKmzlgE1soh+dBAUlm0k/1JbuRnSewGOyjcVPywgrbE1
	 0gzIfmSZT3GIQkwFhCQTPTzLBKtvlcIK4kdvn5gQH05FNJW/6+BqCU9KLA1wtm5p+RzLU
	 VP4cT3TQKP13J3sbDkvLStXeS4xrudB9C3msx6sD+DBRoynIM6h/9OicFPyBPJ/OkiECi
	 nf81d3B0OkJUKUfRgRPk+UtzI7d21VHz/cVsMJ96cHHEuA1yp1wyGCVcqjkeKieLRBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K74/Pntmduho8JZH4WUW2QlZYEnj3Nn+GWuBiuySo1o=;
	b=HwOxungwjAm3bndrxz9il3I0hb9vOE+a3DroothgUgYm0R7xrIic4kM3WKwZbCqgknPv
	 D55W2sUXE7VlEmMCT8TYeGcKgB5YZ9WCC277WCBvgHfMIqIi1zz4SXJ+LgnDiIwjCUwat
	 G4zWGFWPiB/rSJhpQ36xHbY5FQoR4uoNTYs2GDvRkOhtSitKY6dC2C0a86GqzTXRNk46h
	 leslyX193BGWvirRfoGrHIA5WXpBZ6mCTpg1vO4h5U/IZvi31ZdiM1Sb6j33z5wpjq7hE
	 rPsM8fcQ+fCANx/FjX7GzqnK9kmYCV+v7DzuPUUERm/ro6yezZEH652gDPkhr+TBW9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=EuRGfOSe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1E9606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F1E9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=EuRGfOSe
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so3003468a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:27:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798648040; cv=none;
        d=google.com; s=arc-20260327;
        b=ABoKx3QKrf7YFUfoykQQegvzQBYuP5f2yAiqAB4N9Q8H2PIp0IJDvcbqAz4gYYq8YB
         RVw070zLqMbc30y0Dj4Hq5g3kTIBrglYHO+BZ2jvzJ+vS0noHUHehQQGWblQhLqDa7Be
         WMGe0EpCAnMZ6DD9w3u/qHCNc/It54T8vSRWzPt00wDargiZKgoWDrPp28z2vKWO+FyG
         7Fus/P8aPpR8DHbfN8Sr2FRK6CZWrH5rr+GbwT0GDqwvm/Ptterp6uLMPD6FyH9AkhEx
         iH5aOn4RFF1HU+G3pFhqoBCre+O44pGWtx9G3Zi0caVuOGRRYu/MMLW2iXy+adrrm7rX
         /0cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K74/Pntmduho8JZH4WUW2QlZYEnj3Nn+GWuBiuySo1o=;
        fh=Lz4GdeerR48eGCxnCaGpgtLXkJZ+I2iNNZXADv01Hhc=;
        b=TFyu0rJfL/iE5Ad79YNc5WTHyFR/JOHQl4pyidzaGBksgWM8JlGCtvMj8PQhvpCcpD
         nFSlp6pPzzr19VRKwxUeyVhv45oyR/NlwPtObwtIIW4jNqLH+j9M3+Hsvsuk8L9KvyB+
         PLYFwoJ8c+ZFWeyKwPPNUVb76FM7R7Gv0GB14Q+8a7NDOX/DzP/gJuZbpT/Kzggnahke
         rn85rmjN0ybxOovQ6B0SN/A5wO4x3bGScneCOoliG4R/TEmAngfu0h+GIbuoH4dNO8eC
         1Y+iUzjJcggrMWiVDDS/SfzC51VdhJhL3oCoI4A5xZniLF3QrqGD+2/FaF1z4kf/491g
         5UKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1798648039; x=1799252839; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K74/Pntmduho8JZH4WUW2QlZYEnj3Nn+GWuBiuySo1o=;
        b=EuRGfOSe1K0NwxSqUhop33LOLhmhT+RMUX7AkQc6+HZe94My+01s6NHFOWsJqnKoy7
         yOkbUiLpAWL6pEGbRKU2L7skDiTgBX2Mghxs2Uq8YFqk+859aZlxENQtzDz5CavXV0X8
         q9XU58J491JSfLhsc7B+DNi1Xb5pNsQGpvWBKl9DtnJECb5VpccJ4OchZQXtlRwkryzw
         qIrfJatuHO6JaPUksQ+HksZHZpikstZb7xfYTVMYJVOUrXFVZij98kwD6LpedCd9zAKv
         vIDVdxTsvPA02JzWvBLZWFEr0pfscHZNiGi9Vvtt+CzyG8GN8JhGDGdY4EUQazk8nkbB
         EnbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648040; x=1799252840;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K74/Pntmduho8JZH4WUW2QlZYEnj3Nn+GWuBiuySo1o=;
        b=mZ9u0m0aEgiNnVFIlFFGcM/hliyfMCGv2Ww1u83MUhWno0mzJx4MW3yQ2DZHoXowc8
         1p+9hEsf9TRhBxk20Hfn4vn1e0M/vS8XnW2DDIjENMSIOs8s+pfYOx632fTvqvUnhuGS
         JtAkQw3PIfNpzAcsEbG5oq/IyuQr/v0mrbE/1Or1xQEMqfWTdG97PTZt0j8gNLU9aO/b
         eDh0hUpojXZ9WXghvhicaendfXgpmX3I+oEn1KD2AMmx7euxZwp8BF9aycJuETEFIMkc
         d50l1N2oaoXOOHpK8KW5WnmjYGHM2zem38Ag+KFTL+LOD5/bVYGZM4M3NasuN6Tex+V0
         fEvQ==
X-Forwarded-Encrypted: i=1; AL+hErECHoylPSIax/FNytPLHPSgza1KSPefJbbKnXs6poUGVBggcNVJXF504TTKyLQwyEj7BDyUP9QNlNp7phc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLEEnBphzJPZOEmCw6WkoVVJ/h4ybJLi7lTfM8WWKAW0oZGNWv
	Zm+2PSzg17cJPdf/55PaJ7Dw9aHm/rfV00T9gcvn/mFGwzVfRbzpUIYpTqa5zYSFz6YkbIpxnqR
	b1fjeRpCPq17hVGgNMWbzk9JxFZKa4wLIZc6NYois
X-Gm-Gg: AZFdTZc0aN00uD3RoSPPWOleTdzcc8Yebc+4cXbULJOwvkSYhZ7TU6QYM6HC4ZZ3VqI
	ZyiV8Kx6ZihmAnHmOVvWGqpZ7996z0Ayly69m0a7ucnZCuR05ljpEQgNxokLQ7n+uHk3XaCdUtD
	kLjGSDOlzg179hsqaPCx0XZfaRYzN8ncKmHSIEf/F8/foxhbKZKu4HnxdCRkifyB9homubVX2Tj
	YQHPRSifZ7Znnsv1+eU5gv6mcl2AvHE5fMrDiSrX4mOsQlqfepIbEMzkhCfDhSw5w4rAsfZCN3R
	0mLNxrAOtPrTxERqMzfBnYZxmiiVXk0dWGzuzmSgiUKJb6EB3D+1b4eirgLU8X/WAqcz/v1QTyM
	lWH6OcUY8iwTj0DVLluVRWjSBufvbn5B867uQ/dyGjEZXmnz75/oI1NXSZFFQ4Kd9MuKCoSu1xN
	KZfhC7f1TWFyAx6NfxMAyBYYYDHPi5L096gw+Q2fMU9wpuNnm9zQ==
X-Received: by 2002:a17:90b:5606:b0:3bc:1581:1bb5 with SMTP id
 98e67ed59e1d1-3bc15811df6mr15802720a91.65.1798648039383; Wed, 30 Dec 2026
 08:27:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230130025.11225-1-danishkhateeb03@gmail.com>
In-Reply-To: <20261230130025.11225-1-danishkhateeb03@gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 30 Dec 2026 11:27:06 -0500
X-Gm-Features: Aa3M54rzIp6knKYFRN3y5fIydQ_hh8005yCnkUNj0QzduPqTVJbu-L_UGqxA5-8
Message-ID: <CAHC9VhRq0Q3xXzY0ov+d4tZf=PBkR25rGPNJMF=DzraPWec0Ow@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] selinux: don't check setfcap when creating a
 nested user namespace
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, 
	John Johansen <john.johansen@canonical.com>, Georgia Garcia <georgia.garcia@canonical.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Christian Brauner <brauner@kernel.org>, Serge Hallyn <serge@hallyn.com>, 
	Bradley Morgan <bradley.morgan@linux.dev>, "Dr. David Alan Gilbert" <linux@treblig.org>, 
	Adam Williamson <adamwill@fedoraproject.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 8:00=E2=80=AFAM Danish Khateeb
<danishkhateeb03@gmail.com> wrote:
>
> Since commit 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP
> snapshot for mapping uid 0"), creating a user namespace asks the LSMs for
> CAP_SETFCAP, and if they deny it, the namespace can't map uid 0.

Looking at this quickly I don't really like the special casing with
CAP_OPT_USERNS_CREATE in the SELinux code.  (Re)reading commit
2397c70f7645 and the motivation in the description, I think the best
option now is to revert 2397c70f7645 and find a different way to
handle this.

> Existing policies never had to allow that.  In Fedora, xdm_t can create
> user namespaces and has cap_userns { sys_admin }, but not setfcap, so
> bubblewrap fails there:
>
>   bwrap: setting up uid map: Operation not permitted
>
> "bwrap --dev" maps the user to uid 0 in one namespace, and then maps that
> uid 0 back to the user in a second one.  It has all capabilities in the
> first one, so this used to work.  GTK loads images in such a sandbox, so
> lightdm-gtk-greeter aborts and there is no login screen.  The check isn't
> audited, so nothing is logged either.
>
> Only skip it if the parent isn't the initial user namespace, so that root
> without setfcap still can't map uid 0.
>
> Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for =
mapping uid 0")
> Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
> Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> ---
>
> Notes:
>     v2:
>     - Only skip the check if the parent isn't init_user_ns. With v1, root=
 in a
>       domain without setfcap could map uid 0 again, like before 2397c70f7=
645.
>       Found by Sashiko.
>     - I didn't add the Reviewed-by tags for v1, because the check has cha=
nged.
>
>     v1: https://lore.kernel.org/all/20261225024254.88465-1-danishkhateeb0=
3@gmail.com/
>
>     Serge: I kept CAP_OPT_USERNS_CREATE, because SELinux needs it to tell=
 this
>     check from a normal CAP_SETFCAP one. If you'd rather do it another wa=
y, I
>     can change it.
>
>     Reverting 2397c70f7645 would fix this too, but then a task that Landl=
ock
>     denies CAP_SETFCAP (new in 7.5) could still map uid 0. With this seri=
es
>     that is still refused.
>
>     2397c70f7645 is marked for stable. If it gets backported, it needs th=
is
>     series and 8db7265b44a2, which adds CAP_OPT_USERNS_CREATE.
>
>     Tested in a VM with Fedora 45 (selinux-policy 45.23-1, enforcing) and
>     a79543c10b20, with KASAN and lockdep:
>
>                                       before    v1      v2
>       lightdm login screen            missing   shown   shown
>       in xdm_t, as user lightdm:
>         bwrap --unshare-all --dev     EPERM     ok      ok
>         unshare -r unshare -r         EPERM     ok      ok
>       in xdm_t, as root:
>         unshare -r                    EPERM     ok      EPERM
>
>     The namespaces setfcap_test selftest passes, and the results of Landl=
ock's
>     cap_test are the same before and after.
>
>     An LLM was used to help with this patch.
>
>  security/selinux/hooks.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 54bec0ff7680..1b105d705fbc 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -2261,6 +2261,10 @@ static int selinux_capset(struct cred *new, const =
struct cred *old,
>  static int selinux_capable(const struct cred *cred, struct user_namespac=
e *ns,
>                            int cap, unsigned int opts)
>  {
> +       /* Policies that allow creating user namespaces may lack setfcap.=
 */
> +       if ((opts & CAP_OPT_USERNS_CREATE) && ns !=3D &init_user_ns)
> +               return 0;
> +
>         return cred_has_capability(cred, cap, opts, ns =3D=3D &init_user_=
ns);
>  }

--=20
paul-moore.com
