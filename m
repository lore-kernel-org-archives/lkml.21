Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765834;
	b=4tFxsPVyXRMX88WV0ZhF/3E2VWFjAej5ViseZFOl1jmTa1sdAblICzeM8aEeMUbpAPAh
	 JUacj2OjNnxYbtLwkfZPyaUGqttcs/uHdWQDtz1hT++Bjil6DNo9W950l/JsfEEtrwpuG
	 9RGc+avpDzPm/BUUTnVYd8LDK2N7fJxjKcJDUvUN5M0INB4j7OtyVCbTfn8jRBF0Qxuco
	 qBebzrbF6GnxjSs+mi6pMS7AF11X+nAlXTv1PwWof/C86nAjDQYwxme+q9LxSYDYdq9iZ
	 mgZLrw3n9YigFR8uU9rucpZbiKed+4PCxN5sTyhuJ7sevrTvyLlszbvceLXDfOxXqcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
	b=e53gow45EK1MlhPNrgJWicZUjPKX1gMVWkGnkZDtH1uH+OiDxJlmHkw4pQXzrM3cSNtG
	 o4zVB/2cdwVRei1wihJTyiSpeqfBaLkv2YTqBtiL2eBZwqV7utYnbn4vBJyeW1QbbyUaQ
	 fF+uKh4UGVunI0yCUUU2Qg5OtKoQEJu31OkId1GJLNfNtkzFEsEyhNFk8d3hWAOtIurbD
	 6m2EPwJvFmfRS9y5HcmpSA2ac8juX/KjbGfd71mioxc4INYt8dR/rs4w2/tniB0RwlPcA
	 kWly8ULR+tHDJj6aRUuhhtTY4kZO2d5uZHssw9S+0i39dIGzuVs1+l9Dj10ctS7ryjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="IyPLt/Xk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E9C606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E9C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IyPLt/Xk
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f3f8e00920so1476335ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:37:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765832; cv=none;
        d=google.com; s=arc-20260327;
        b=ba2Yr+CB6+uvH7aeriZeXndsEWhjoiHpX1kkHX09kKazEWlhgLyrWw8RYYEUpoLIfx
         51fEmn0BOnfAK+7fHo4zgFKKN31hLchsUQ7lk/GbKAyWuu8VbLB9bNgdANMs2OUZ1gQ1
         m4vgt95eHuWG2GmcHvtJO0PvJSrVahc2pqfcBwh/2Me0O4BLs7L2+KZOiyqAUa+6sZxK
         uMK7s6cm4gzvEH6Da+XB+ME56/0w0HX4TpIa1jlmad3nAOm9mE8+LH1oIS4vyJw44INJ
         LibGo8ywrqkOp4E/mL9U9dwnIzobO4KPS8lhsKuRa/kLBKfOzC5jZTB6JomlmWQySE++
         oDOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        fh=nG+ND4uXNd1b8MXEuKZuT9k4Q/NHrKLBNS659dFZZ1Q=;
        b=Q8WYfGJEl7kXcTQ4vmy8NfqC6YJZytLRR6OH3RyY9tlAPYAxwuK4VfTh/XI78ir25f
         jCUaFKvis7tl4l3jx9UmJ5l3rtzxRkxxKgJm5HkSxFZo4P0shHtSjUXMoi8Wt+WF5R/S
         ZcdIU9WQtNpOgTSiwjNyY0P6ng17tQU6Gfb3qh/Yx/1eiPXHHUEUt7MjFWcsgtp/z125
         7DuGCT5UOiUpdpk3eQXyAAZWvVLW7NkC1oooXO+p9IL9APQLWCnuALGp79P/Mv4QmDMJ
         Fo2tdjMzRDvFObFF9yyR5EJwOQls/q8sQLgkMCpDYMCrpomJT5vvoDP38nrAykCK0OS3
         c8Cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796765832; x=1797370632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=IyPLt/XkbFncc3z5CqaiXhMaoLvcXYfSaeJ+5FwLNgP1bHOMA/hSndNmNax9RYzl/t
         IvTf1x37vV5tnpfTuCHKzY7AilyS+4ymUp4pTiLmGFFOWNIzNGX8ENnio6p9f6OInsKi
         jdHGc5OJ6ShJe1+vQhB5DdQ9hiLtuKc6Ui7KEKcPMh8k4slVeNrzvobKkPr0ix9B9Y/y
         mUlyMXnnAmoe6qFrxon7a5Av4j1bCBIbNZw+5DTMbIdrDtvFeWyM3WVsxwWRJ7b2TgAX
         YvtEqkcyxhLPZtklb/TzFkYR4KJ9FZjxHk7OFFCj15dj0LsR5RARK8oOiO2OudynQADO
         BtJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765832; x=1797370632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odFdfWFJPpjP5V//7IIK9DtkfjCud4qL3Gwk4JyPrKY=;
        b=o/90ft4RSZ0RGTKQAWgWTTA7keR+6tmYBdSA/B+gvvcI/ye5UDgyHkNI11agShXUv2
         u11Z1TowwH4Iu7UsLctD6wCZZo+ZFgflUIyn6PMpcEjwXPmJ/UH/TsHA703oG8cPpRKZ
         SXR59pV53sdQdHx4ujPRQ5n63E37kDjKdV0eInKIlO+dXpWHPoxCA2a+6vnSLaVavop5
         bCDaTdqdi7n+kT9meNTZXCgOTg1bebX+DCpoaX6rjMVWZAiJijVOGrvkUUNeYXLHDb+P
         ekSolKQE10Dl4WfcX/J9dWc0CwSjoZz2QAWOKOTk3eJ3RrMNfvubmnkuJCHLlaA1vF21
         5Zpg==
X-Forwarded-Encrypted: i=1; AL+hErGJXT7Xr2CoiJ9ZmcRoY5d+pTIcOmwS8Y5krV+q+EMhuaMLGD6oO7qLSG7pL972aYDsMagIy3RSfmNw8Gg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6LGAPJNnGx+30rzdvqrHWcDvELnABUn08kGsGHXQLR961FlzP
	8Qlpg/Awx5M9jVIjcRvHwRb/6/HOnGnYmNZRopYcVpt9y+/Si3dqQaDy71bwiP/Xo8ibXah2If6
	If26aWrvZ4t8ATUcKRlcPTtdeUgborX1uV8hqBPGT
X-Gm-Gg: AZFdTZdFuiOo/U0Qh2M24fMYJXOiIuXDlRBk8sGaDxuGTc3/vPYZn4J7M6rkFReww6x
	X/Bfj1eoWj87h0ct6CkSZGs+38vIDYunu75eQqqtcylLNPhU4/heQZh9Wt3Tm8WWg1CoA5aiDDe
	DdFgOAAhjtNOW76tOL8GfxB2A0xXAA7XKqS70bObdzamnIq0hAP+qT3CBdiNKaKhItF/l/JXU//
	+lEQQH2642Kp83lmOmRwaYllTbYOmxbfsAxw0oOQHGacWIO68/ddR5QxU6dJXHG5mNB+5RMouUj
	qYKisZ65Q4A29Z1gImBPYbCIrN/hFrkb2RdYSokJF4maKzBuEJ6NFqNkVxslA38vsloil0IK0/h
	tlqM1ILrCyx3oIS8dL3zaQkmQlfl8tbnQ8Z49HNF/C2ZzisY8pFxfZQcFLfLV+K7qXLCC
X-Received: by 2002:a17:902:f291:b0:2f3:ff8d:10fa with SMTP id
 d9443c01a7336-2f42c58b877mr3098845ad.36.1796765832386; Tue, 08 Dec 2026
 13:37:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com> <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
In-Reply-To: <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 16:37:00 -0500
X-Gm-Features: Aa3M54oQWLI2kT0fA5VcihjQJeV0x059coQjZHZFc4LAXIQBXjbZ8lO2rGtbJwo
Message-ID: <CAHC9VhQYLnBMFKHxnc29sOuMXbujCHX=v4UXx3nF0nB9iiT3Yw@mail.gmail.com>
Subject: Re: [PATCH v7 11/20] digest_cache: Populate the digest cache from a
 digest list
To: Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, mcgrof@kernel.org, 
	petr.pavlu@suse.com, da.gomez@kernel.org, samitolvanen@google.com, 
	atomlin@atomlin.com, akpm@linux-foundation.org, wufan@kernel.org, 
	jmorris@namei.org, serge@hallyn.com, stephen.smalley.work@gmail.com, 
	omosnacek@gmail.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, 
	selinux@vger.kernel.org, linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, 
	zohar@linux.ibm.com, dmitry.kasatkin@gmail.com, eric.snowberg@oracle.com, 
	linux-integrity@vger.kernel.org, pbrobinson@gmail.com, zbyszek@in.waw.pl, 
	hch@lst.de, mjg59@srcf.ucam.org, pmatilai@redhat.com, jannh@google.com, 
	dhowells@redhat.com, jikos@kernel.org, mkoutny@suse.com, petr.vorel@gmail.com, 
	lennart@poettering.net, kgold@linux.ibm.com, linux@weissschuh.net, 
	Roberto Sassu <roberto.sassu@huawei.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:01=E2=80=AFAM Roberto Sassu
<roberto.sassu@huaweicloud.com> wrote:
> From: Roberto Sassu <roberto.sassu@huawei.com>
>
> Introduce digest_cache_populate() to populate the digest cache from a
> digest list. Call it from digest_cache_init() if the inode is a regular
> file.
>
> It opens the file, adds a file/digest_cache pair to the digest_cache_file=
s
> xarray, so that digest_cache_from_file() can retrieve the digest cache fr=
om
> the file, and schedules a work to read the content (with new file type
> READING_DIGEST_LIST, so that it can be mapped to a new hook in IMA; for n=
ow
> handle it in SELinux and IPE). Scheduling a work solves the problem of
> kernel_read_file() returning -EINTR.
>
> Once the work is done, this function removes the file/digest cache pair
> from the xarray, calls digest_cache_strip_modsig() to strip a module-styl=
e
> appended signature, if present, and finally calls
> digest_cache_parse_digest_list() to parse the data.
>
> digest_cache_strip_modsig() does not verify the signature, it just preven=
ts
> parsing from failing due to the unexpected data. Data verification alread=
y
> occurred during the kernel_read_file() call.
>
> The -ENOMEM, -ETXTBSY, -EBUSY, -EAGAIN, -EINTR and -ENOKEY errors are
> considered transient and cause the INVALID_CLEAR flag to be set in the
> digest cache, so that dig_owner is replaced at the next
> digest_cache_create() call. The remaining errors are considered permanent
> and cause INVALID_KEEP to be set, so that dig_owner is kept in the inode
> mark and the population is not retried.
>
> Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
> ---
>  fs/digest_cache/Makefile         |   2 +-
>  fs/digest_cache/internal.h       |  26 ++++++
>  fs/digest_cache/main.c           |  37 +++++++++
>  fs/digest_cache/modsig.c         |  67 ++++++++++++++++
>  fs/digest_cache/populate.c       | 131 +++++++++++++++++++++++++++++++
>  include/linux/kernel_read_file.h |   1 +
>  security/ipe/hooks.c             |   4 +
>  security/selinux/hooks.c         |   4 +-
>  8 files changed, 269 insertions(+), 3 deletions(-)
>  create mode 100644 fs/digest_cache/modsig.c
>  create mode 100644 fs/digest_cache/populate.c

...

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 3f4a6ddee322..f294a47586e9 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -4528,7 +4528,7 @@ static int selinux_kernel_read_file(struct file *fi=
le,
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(READING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(READING_MAX_ID > 9,
>                          "New kernel_read_file_id introduced; update SELi=
nux!");
>
>         switch (id) {
> @@ -4565,7 +4565,7 @@ static int selinux_kernel_load_data(enum kernel_loa=
d_data_id id, bool contents)
>  {
>         int rc =3D 0;
>
> -       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 8,
> +       BUILD_BUG_ON_MSG(LOADING_MAX_ID > 9,
>                          "New kernel_load_data_id introduced; update SELi=
nux!");
>
>         switch (id) {

Instead of just bumping the BUILD_BUG_ON_MSG() test, we should add a
READING_DIGEST_LIST case to both selinux_kernel_read_file() and
selinux_kernel_load_data().  In both cases the code would be just
three lines, looking something like this:

  case READING_DIGEST_LIST:
    rc =3D selinux_kernel_load_file_file(file, SYSTEM__DIGEST_LIST);
    break;

... you would also need to add the "digest_list" permission to the
system object class, but that's a one-liner in
security/selinux/include/classmap.h:

  { "system",
    { "ipc_info", ..., "digest_list", NULL } },

--=20
paul-moore.com
