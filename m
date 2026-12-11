Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797002450;
	b=dlYAKSzBsvPc/hFIX95/1ur9Jl9K2Kfwi5Y1v9zJXwH/bufYVUGCkDKtOhFZ5mo6zoAw
	 QZQtXhJVXbYIWybulhEXmKqtM+P75Sz3FoEoJ7VtvMT79KrKEl9GOtXp/fw+TrBo9DJWw
	 /y5NajgsI59YC6+O5kK8KFhz5FrRxiRl9Bh1Bh3MnPiKvHa5uanVjCCjNIbFEdYWRI7hQ
	 Kv4m61MquXsjyxdCORsH9eGOI2N+5xz1s0MbECr51M2l17kFkgJVCPr1qJL8SaSJ7D9up
	 kxD8yF74MYloQ+hJb3ISYKqU1lf1XTBJK4tbFO4p97NognEWW7lpONMGHJ7I3NujqHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v4+UaF+lgM67e8UyZQC5q8sdLpEXYO04pnR2+Zm/5FU=;
	b=U8rF8uqycvknOmJueO1JYZddsHGFaDLcDP4KYl69QDzPLoDgnz2leeW6Y/TMBJOY78DN
	 ACfYuD3Z+GI290gI+5aVF73wQv2+U8NsaPeqlOz0/uwQBI8kbLWgCfo3yED1JfhvEZ4ZZ
	 l0/f9aRZUbIs/lCaTNM6tLbjDNSGG75CRNm+uwHA7/bmHYoME4av4i4dljRxwT5S85QAb
	 8U/O/Vyb7vwAZepQBpsDro6U2vYZ9D1ZXhswxQg8ecCZ6lC0zkGOq2EbyWQ3lV0vY02+p
	 OYngve8ch7P2VcqUjWwfzMPZnFv5POUncrzl85ebi3mtlGRPx40fzF6uwRbgWb6palQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SY1B4S4T;
	arc=fail smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF1E7606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF1E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SY1B4S4T
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99075306daaso570027241.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:20:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002449; cv=none;
        d=google.com; s=arc-20260327;
        b=AOycGZwPaBdwfy4ICgm/hvqIQx8/LppR9wXVXWZYnHPsVWFjS0H7eanzfpYugWacQ7
         T14Ey9UgLsPLAZXtGFIilciv8fCE8gazFUxTIJQo0EhHsQQJzWfXFRPzn0NDPXRpWMik
         v8OACgA7FZCRIZYqiHAqQbkDfDOAjOMIgZRcrOcwmU7JQoh0hyp26FForPxpk6L6dIv/
         NkU9LMtHypotyTcEA7gTPNbrvcOlsVFeux3LlUqUq2LQgFj63hvyUKUVqSDg41MPaTNE
         Ca/+IfFb5D6Ruqv2tQvBkaKo6JGC+DBqxXFvKATGh3uA+Wt9O2enofSk1kLGty3B70F5
         Z0oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v4+UaF+lgM67e8UyZQC5q8sdLpEXYO04pnR2+Zm/5FU=;
        fh=MkmIusoQLCqQHb2xQl8B49gHtmrzY0yIrApS4IrERd8=;
        b=eccHtpGtWATII6YQqrOoTU9WRuU+uWR33ScG9JYR95QQpqSb4y/oD5H2q30wzeAnnk
         dLIMZjUJS7yihKR2JnViYlQTPwFlpI0FIZV1BrB8nFp0e/6MNmJCDAXQkXEv8sa0xjhq
         0Nh8lKFI6chKgHeNXpetth9pLZfnYssR+gvX+V+CbZsqUxSZG7lCDtPz7joCxdQHgPIB
         2aaXRe5Jw436BcsU1qMhbs77UAZ8vF0JZYD6yaqkoFpUwdSM384o0wzKlvsF+IhnWm8N
         fd17mT3+MSrQPSFjNpo/0kEkbcZi7e17pXhgkO2oQgC11FaCVd/mi54zfMFPxQ3EWMIQ
         WIGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797002448; x=1797607248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v4+UaF+lgM67e8UyZQC5q8sdLpEXYO04pnR2+Zm/5FU=;
        b=SY1B4S4TwCwFf2qwJdKb41mp8/jeCghBFkzYY45KFxevEJdzrltiecoupdtPR5pE+y
         oyuReT0iOpG2Ygg4LOxpXOT1i9ccJS7EFx18Ojp928GHrXsQCfyvSOUOKE1lY8Nw7ukZ
         BZrxtyzVXPTCYc+tl2HbpzpJlmnHwyNFRDduTkUaCjiTvYWd4jL8PHTwJJDIpAVPVvr1
         9RsmQxqlCWMRmnOwxAyVt7BJUQoOGsFgW1x6V/oKfr39Dp+o3UI1f/NWGDT4d2oAc1Q9
         Qcomdu6NphiDDQ4u640OqdWbMkSmxVBA9h3Cquwumogs2/hUU8f07wY3AIvxOQxWDpFO
         D17Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002448; x=1797607248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v4+UaF+lgM67e8UyZQC5q8sdLpEXYO04pnR2+Zm/5FU=;
        b=WqLvxcaCaMKRyijK8Xo/Gpnv2MLQwsMw/vD+NyTiDw6axWdoNo7fl+KLFdJxTj6+70
         Oi93ufV+Ey+zRRq8whvheukKEHcBfq696h5oUNYwBVnX7T58QxOn/W1sGP4PfP1Bsl0M
         lxU3O4//zUqR7KUElFHfUgN+Ds0iK2NLbm7uub4/e6O2gojjb9b9jP+/eLYy6cqiwwz6
         VTTN5fVTWwF/yBIg1PguvFXBBvRUttiYkHlKiGrOgWD/fO3e4d86ipJlUPtnZAE/lO93
         Et1plId4yhAsj4d7vhWdmQuZ1ezgDAyvpfZBzmeh/rS+nw2w/YUpVx3fviVKlnY4ST3M
         ZCGQ==
X-Forwarded-Encrypted: i=1; AL+hErGRhKBhJSFWhOavoK2vAr3tonwdSeCfDBYDzLkEf3Tb9ROx5aGyOkUoM3bSZ2RcqLwaMhu76Azaygtn8Ig=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbKF2KgtYmhicranm7+W91snob+bHcH6ZnAKDGTFVBhjjTPOjO
	SlDZSk+4bm0lkWlMwjE4gW9QJIc9uXtqoSZ5XbgSZlvE1vabbNipdfFUOzihIENHAC2fiWdfT9e
	Yf3yIu1iI53KrN+kyGOdBoiMCKCv1Bhb246EHJRwl7H0=
X-Gm-Gg: AZFdTZe8x1jRINWFdypLF70OJW0QHAHC7rUU52wcrLpb2kb8/FyDnuZGyChqNLat96G
	MGRTDnQ2sRuyb66MpFw5X54KOfLT9yYaegBxHyuVEG329pYGUGwlojBbOz8DAus5szP3qSMuKMc
	S0nL5ZYbZihWr8JaIQTVu8U4VSDYIQiNLwksO+e12YLpc/JP+PUTQEtcMNiTk7iPhgHUxAzYwsq
	JpCT9QkjpSE27w+DYbkrGEpdwP+Cm4suu/eIGh2g3hMbnhmYM+bnXdmfDPFH0v6tTtMx8++pK7g
	koEg1g4luXpsc/oRO1t+Vg2q7czO143+oOl0SUu6J1n8yX0GSdTm00IaQ1XgBmyaORxLhopQNq3
	O0ToQc0BLT+P4dAbRuDt0Pnsxp8ndEMcSWezGjYdGblSLhuyKyQI+jYp/ijpwPCcx2Bcc
X-Received: by 2002:a05:6102:c07:b0:7c3:2f13:d905 with SMTP id
 ada2fe7eead31-7db72d5f65bmr2670473137.3.1797002447654; Fri, 11 Dec 2026
 07:20:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209145227.114323-1-alex@amutable.com> <20261211-exzess-trauben-kritik-10249fb2913e@brauner>
 <axwS7OPpClBx8yA4@hallyn.com>
In-Reply-To: <axwS7OPpClBx8yA4@hallyn.com>
From: Alexander Mikhalitsyn <alex@amutable.com>
Date: Fri, 11 Dec 2026 16:20:36 +0100
X-Gm-Features: Aa3M54qlNhaQ2cs5UaA9Ff1Vu6RDZIbUQu84tF8xcD7NIUpWdtodeN8SmoRd81g
Message-ID: <CAL65ydQ7Z3iQUS9MmcgodG-knQ5JR5pjcffi7EdcBUb4n33ngw@mail.gmail.com>
Subject: Re: [PATCH 0/3] A few user namespace/idmapping fixes
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Christian Brauner <brauner@kernel.org>, josef@toxicpanda.com, stgraber@stgraber.org, 
	linux-fsdevel@vger.kernel.org, Seth Forshee <sforshee@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Manfred Spraul <manfred@colorfullife.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Shuah Khan <shuah@kernel.org>, 
	"Eric W. Biederman" <ebiederm@xmission.com>, 
	Natasha Klaus <natalie.klaus@runtimeverification.com>, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:12=E2=80=AFPM Serge E. Hallyn <serge@hallyn.com> =
wrote:
>
> On Fri, Dec 11, 2026 at 04:07:40PM +0100, Christian Brauner wrote:
> > On Wed, 09 Dec 2026 15:52:00 +0100, Alexander Mikhalitsyn wrote:
> > > In this small patchset I suggest 2 sanity fixes to make sure that we
> > > prevent objects belonging to the user namespace from being owned by
> > > foreign IDs (i.e UID/GID which are not mapped to the user namespace).
> > >
> > > Examples of this principle include:
> > > - user namespaces themselves (when user namespace is created we do
> > >                               k{u,g}id_has_mapping() against ns->pare=
nt),
> > > - all filesystems (in generic VFS code we have sanity checks failing
> > >                with EOVERFLOW if uid/gid is not representable in
> > >                sb->s_user_ns).
> > >
> > > [...]
> >
> > Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
> > Patches in the vfs-7.5.misc branch should appear in linux-next soon.
> >
> > Please report any outstanding bugs that were missed during review in a
> > new review to the original patch series allowing us to drop it.
> >
> > It's encouraged to provide Acked-bys and Reviewed-bys even though the
> > patch has now been applied. If possible patch trailers will be updated.
>
> Thanks, yeah, I meant to reply yesterday.  I think it's all good, and
>
> Acked-by: Serge Hallyn <serge@hallyn.com>
>
> though I could imagine there being a user out there who's creating
> ipc entries as overflowuid and happy with it, and now may have to
> work around this failure.  But it's probably for the best.

Thanks for a review, Serge ;-)
