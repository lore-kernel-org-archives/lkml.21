Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796669768;
	b=tBCmJdRSde6vgFdy8yqT6YEyRgmpp32sKgjxMb1lmDJxrWMaMtIcfXuAJ/vQQWdR/Oc1
	 YlqOte4EZKxZOVtIG4FD82Sk0wRoyh8iWDJ1MCRrbxm5MWBtWQb7jjwUQFZEY9U+d512T
	 Wyoc4ErdF0Z4IzokHWH6O4uLL4XCob4dqoZFHyM622p3nilSH1+7aocDDdkrsmazxzydZ
	 Tn/POw8QAIDuqZmVSxradanORT3rARtLWhwCf81tL68DtjlcU+mQdgsOlhuRLrZ7X3tL0
	 IOtWfXj6EvYWlpaJ5sYpf7Nr/aLntAe+fBDipc3vDIClMzZ7zXX1pkdclEVlZW71jAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uj5czMNl3JAkfuUpW3sczpLG1htcCM+k/KdHOxBJ9cc=;
	b=eMyaxlUy2XjjRsI2pScch6NzMQSa0+bvNbzqDSDf3fEFD5JhKsD3nRAwozveVwJAtLB3
	 CxD3JoN3q7UdQTkgQTDO0t80y/yMbhfKcB9KGo6f1OTc/wk/Hx1z+zhreYR2xkSj9490w
	 s6ffMkxljGzlL8gjxVVTdY58ppCnVU1BUpwGAG1C6BhvtUiQtiUb4X+1yRDMNFWCuYmSh
	 ymHERgrs+dFZHFWgzpk+LwQH/aaNIT+Syrc42ZMI1oKmAwSvZ2YKZH7PzAtgnbN0Hr9SX
	 r25/EryWSBU/JbOFR8IlRDGg9FmLyWhWlduXG8iEtS9J4aIBGH9bEQgbP6I26VojoQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFZU1K3i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1CC606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A1CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFZU1K3i
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67df3b1ca06so3763755d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:56:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796669767; cv=none;
        d=google.com; s=arc-20260327;
        b=eqp3DgvSAf7f2RQnKk/M13Q2p3ELMjGlxEpxjFl9Ek4c5DFFu6LWUAOE5cAOU6hoxA
         NM+8GGfW7q7UHxnUpe/Am2uyK6acASBpfAIfwl4rwCVv4fHkyZsIMW7uP1bynH4E9j1p
         WVEals0pn8Eb4grNe4vCSgwBV90T+8nDBS9dLVdm3iUXS7ZyA1vKeXpgVVLWPWGJduMl
         eBYMwwXyoLJUfheKx2dJ4JYsJct8ScS02l8UsNT+yyaMHmLkghcBbvSU3qDa4pcLcAN7
         5fEM8suNubAl67c4X4mLsphOSQQtGxjGe60G+NLjThim4KV0m+1nw14AEToMK3iS30lb
         PcWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uj5czMNl3JAkfuUpW3sczpLG1htcCM+k/KdHOxBJ9cc=;
        fh=3mrt6UOSyp0uQWkyzuJFdnF/6D/CoCwm7IGEMtAAu24=;
        b=rASgUfGW4yyTyVpB4K5w94nizFf+967FYp3wtKphXH/KEFzkSvXxIVKdMvehdsKvnf
         2cIwQ5EdYXHSkQANc+KyNI8lnBOtw7qfWuC9P4GOCCNKko3FZamBfmbEV4Y+ZXyqXlu8
         KNr7DtBRKWnqq4G+RpdeIcRGH2KIgEP3iousoxv5auMRzCsCnZs32kqkvTPfasQQ/4cf
         GWXOwO9I5SzaCLIl1lY8fdfnRFaV58LE3P1c6CVWr5tN4biyqICUrdo+azbQMndRScYC
         Fce/0XC9J3vSh7IRLsAtVhxBRWJgkJ0DiDH1wcN2X1XkFKwtO43cbI+jgsaRp/wNsLmo
         b8Pg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796669767; x=1797274567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uj5czMNl3JAkfuUpW3sczpLG1htcCM+k/KdHOxBJ9cc=;
        b=pFZU1K3iZGIN/++sUTy3RlFWIHdMeaowAOOthi7A3XK25bzoKQCsraf1ksHg2ykPMJ
         8TvE8iJfcOhfrQFGK66ULJzrrxXemrwes5IL9YD1WNjFH+fka0CCKkrSFuW/OncxI/uZ
         l77qNaN/3b/LQJtq7DJnPHVTMFElg2NmUmpIR8fSumup1zxLvO2nGxUZz4mCVRn1UlrR
         trdeCx3zB0lYPfl1FTZDOKt+NX+LF+t3DHYNrKNVFBNyHgvrT9ersMkNvwib/+HP/iMO
         5DXccq8Hidrc7xNrkTzmdulDkiYg5qKYQfHynmqmglSnrx+c0zwTJSWjfsUHnJTRbpsa
         eE1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669767; x=1797274567;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uj5czMNl3JAkfuUpW3sczpLG1htcCM+k/KdHOxBJ9cc=;
        b=S1Wl2lvy8iBRay2ahcjWz5nTSH2cU8y2nOWIn0qZWIzuNJkUxoYmbQ2nGWoSwQbqvz
         SOpASEAGfQcFBIN+Ao5uTUfNOh2DUDXIw2UHlc3+S2w8b4ttL3golM1zkruODgnudx4M
         4JQg7wkB3CFyM1ZWdnKN4QrPtbKbRYsXZfVgOl97vjqOkpyaA5xxgEBYHvEeMY/LQpjg
         rEW+FVMp8HGILxZUXtRFgh86TX01dDeL+ixGq+BnECwyOITdMWmR0wobMDvu+H6bL+uH
         H0OMklxxh8JrOZcOydDhZepir6LD/BlhpdXcwUKDxpFvijDqwouqFo9T3KJZfXZFGPfs
         vyeQ==
X-Forwarded-Encrypted: i=1; AL+hErFqCm0eiGHv0N7g/6AbHOhzFlPRlXxQi/doQhDk48S1s+F7kEkj2+1r4+mvu9gG9wfl58Bx8RIEZVoCFAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbw34ouAP3dQH7rGcHjPN5g+LIHITcAfLzZpB7npCEPenWtGqh
	ipcwOTCcgVmeu3loQgf/VUd67NUtAN0z2y06z42QnsVSMq1RgAYont+QHIp6TIvf/D0jQkwjoY9
	wY7KjQEViElOUZHYagVZanCljVCaQur8=
X-Gm-Gg: AZFdTZf9A1m5+1CJD/nD2KZvG/76lbkwJX4xvKQEuGEpImwocJzW9A/GPvh9XfRDBEE
	/1CiNip3GHlwdh4PQ7eiAL67T2ZvBRM33FQEWiWAb6ZUMWMeZ2tYBhSDZZ/eaaRbfHyBT037NS9
	Hdr1Y/mjhhdUBVyulbtCubiGWsQ8gEMeuTdf7or1Y39hmzDY8u7tCw7O7m+O46cYoaV0a3ezRNV
	cP1uNrfZ+/UPb2KRrf8YxVcUdDF76Gu73qP9S9pUZZS9uiXQz8nN6AmGIr1HF3et7LiTalwZFsf
	/8Y7MpAS68SCfjjGgZWoWThdrefqTmMbaYGIblh1mOSmVqZQMIAU6dcoelbDBdOIYVr0QMZe224
	8BEuajPEe8XZD7BgsZJXNu8xkdCyEA1TUVhXde5LpLDfKleGeVqB1ZDwRTzjxVTGw9/MZoI1z1+
	fy7nqkpYH+QFjn5gdf9sprKJPab9ja8fvz1RNFZVigWOLsH1fRv13AQgXxXrAqFA72vFdKZ9Q1v
	zBVvsU=
X-Received: by 2002:a05:690e:1242:b0:67d:b898:4b38 with SMTP id
 956f58d0204a3-67f6a3a63bfmr5229229d50.9.1796669767457; Mon, 07 Dec 2026
 10:56:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179658091337.2387411.9246076824763501981@skku.edu>
In-Reply-To: <179658091337.2387411.9246076824763501981@skku.edu>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 7 Dec 2026 13:55:55 -0500
X-Gm-Features: Aa3M54rijFyT0sq5ByKSwVdqmx20T-_9f1XZmoS9WA8C2BRtbj6iIkAoqhFuk4E
Message-ID: <CAEjxPJ616H4d7kzWYRzKBc8UK=QKuX8xXaxKgSCGLsjYj7Smyw@mail.gmail.com>
Subject: Re: [PATCH v6] selinux: validate primary symbol count when loading policy
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Paul Moore <paul@paul-moore.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	sashiko-reviews@lists.linux.dev, selinux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 12:34=E2=80=AFAM Kyuwon Cho <kyuwon.cho@skku.edu> wr=
ote:
>
> policydb_read() trusts each symbol table's primary count independently
> of its serialized entries. A malformed policy can therefore request
> oversized policy index arrays and trigger allocator warnings.
>
> Bound each count by the remaining policy size where the format guarantees
> at least a u32 of serialized data for every primary value. Exempt the typ=
e
> table before POLICYDB_VERSION_AVTAB because type attributes contribute to
> nprim but only version 20 and later serialize a type-attribute bitmap for
> every value. Exempt the role table at every version because role attribut=
es
> contribute to nprim but are never serialized in kernel policies.
>
> Since class values are represented by u16, also reject a class primary
> count above U16_MAX before it reaches the later GFP_ATOMIC class-array
> allocation.
>
> The input-size bound can still permit large arrays when the policy contai=
ns
> padding. Allocate the bounded policy index arrays with kvzalloc and
> __GFP_NOWARN, allowing an unreasonable request to fail quietly without
> requiring physically contiguous memory. Keep role_val_to_struct on kzallo=
c
> because role counts cannot be bounded by the policy size; this preserves
> the existing KMALLOC_MAX_SIZE ceiling for the two role index arrays.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---

> diff --git a/security/selinux/ss/policydb.c b/security/selinux/ss/policyd=
b.c
> index 1849505e97f8..66c0040059ad 100644
> --- a/security/selinux/ss/policydb.c
> +++ b/security/selinux/ss/policydb.c
> @@ -831,23 +831,27 @@ static int policydb_index(struct policydb *p)
>
>         symtab_hash_eval(p->symtab);
>
> -       p->class_val_to_struct =3D kzalloc_objs(*p->class_val_to_struct,
> -                                             p->p_classes.nprim);
> +       p->class_val_to_struct =3D kvzalloc_objs(*p->class_val_to_struct,
> +                                              p->p_classes.nprim,
> +                                              GFP_KERNEL | __GFP_NOWARN)=
;
>         if (!p->class_val_to_struct)
>                 return -ENOMEM;
>
>         p->role_val_to_struct =3D kzalloc_objs(*p->role_val_to_struct,
> -                                            p->p_roles.nprim);
> +                                            p->p_roles.nprim,
> +                                            GFP_KERNEL | __GFP_NOWARN);
>         if (!p->role_val_to_struct)
>                 return -ENOMEM;
>
> -       p->user_val_to_struct =3D kzalloc_objs(*p->user_val_to_struct,
> -                                            p->p_users.nprim);
> +       p->user_val_to_struct =3D kvzalloc_objs(*p->user_val_to_struct,
> +                                             p->p_users.nprim,
> +                                             GFP_KERNEL | __GFP_NOWARN);
>         if (!p->user_val_to_struct)
>                 return -ENOMEM;
>
>         p->type_val_to_struct =3D kvzalloc_objs(*p->type_val_to_struct,
> -                                             p->p_types.nprim);
> +                                             p->p_types.nprim,
> +                                             GFP_KERNEL | __GFP_NOWARN);
>         if (!p->type_val_to_struct)
>                 return -ENOMEM;
>

Is there a reason you didn't update the level_val_to_struct allocation
in the same manner?
