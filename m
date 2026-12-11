Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797018149;
	b=0qA6/Ad2XmoM1y5rkqhSZKTm/ImGzykTLlKPpc47588NOytog7y7s6xVbsTjW2Vz/grq
	 OJQhFQEcKQG1HjG2NVqNJtGCAnQmymP8AktUw0QNMKl3hqV9PCZMnMfP0z5htBiod5aRz
	 UtglBUllAcBmr87ZBqL3/KtSc/5TiyhIMwkrL4uYnkF21Eaq1+zh9Vq4y7pvx2k0kjv0t
	 eXx6AoJ0zeNBd2qzc7+4BzOSTsQeWf8fuYIAEKcK4NTahsNBoKM3+yHc1LzR+9d/S9W2p
	 y5oLqP+H0wjzTDuGXpi/yeyGFOwAhVtXppzCPu9ynPhkJkuKD1TwcobsrhKxPVSSHBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tmLiay73sz4a2WK3+boxQsr0rse40OStBtSPB8LOr10=;
	b=vjD957XtYd+pq/rw6KZcE0ecGWcCKz8RPFtRdm/qu+b6qnuRPrwt3lHA6uc9k9TVCCMz
	 keclzYuMS8plCIzU2qy1IJaxrnsCa2sDAoy1rZmvdMpKKeFE8Ijs91jegtb6NrqVQeUkz
	 E74Eo5SDqEqXVOaW7761cvMiBLMyl3FbDKvmf6MzG1AaiTRYOVqRI9rz5U7r/d/iqmtQ0
	 i390/+T2yfPTcti6UywILsBrRZgX6p+OSbog0M4Q2G6LLUVwqLZuwvnDEtwIQJRKCKbKP
	 6BjkuC1Fq/MrSbjbvNGjXa6FHVC51YxKqIvFuhaoAX+FTVc1/wwFu1cWM9NRmFBNedw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P10TWkot;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0042F606A697
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0042F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P10TWkot
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so8794821fa.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:42:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797018147; cv=none;
        d=google.com; s=arc-20260327;
        b=mIfGTizkSQrg1ua9oEAR++fXS7TIgJ+vZzHKTgox39JhZv6phuKpGPcVcM4qi1menW
         dwoC30vo275/XMEGKyMrExhHoLucZ5l2GRPbBPktwlIUOma1TtRcGqoxWLDF9kvbOjSn
         AuGluaQNBfg0nGm6w3Cif9Yj0hQqP04TUndCP6Rx48coR+ytP87aOjHH0h9hz8tFinf4
         3SYNFRLHtF/44m7LsV10LwsZz4rz5Zq7azvlTQu6MQbC0ieVIF8h01PjdYWXAqC8Dy6V
         IIAXjD2NxH/xR45fqtTWSwXZqvBefv3gF1K+M5Eqgbe8hxRsA1xRxwN/9MeT5UICb9S6
         bXzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tmLiay73sz4a2WK3+boxQsr0rse40OStBtSPB8LOr10=;
        fh=ALzv8h4w6+jrv/P4klesq7t9erOhqXQhuvsWXMD+6YI=;
        b=oATOre5kH4mQusmWvwLXJEwI8Q/4/kzOvff8p6lIgIZqwVoDQFGALvghjLyCmKIkqq
         cbrJeBUmVsIFyxsOC6JwigwGfmCX5GIs6hZakweVoxyYojYPAlY6PCRTS5JjA9OyET0G
         fTWtRfncULe/HnrWsUW0EuwflauDycCbYpiKBnqDMVxHf3mjKU7gpiMc7GVp6GotKA+Q
         4KkEzUfn/xZ6o/YPinY3lq/0+quJ7BYbWS9ilynm6sfmTyMujLWnIMFki6860dS+OkpD
         FKpgwh8rMhdlPgPcxt0Bg+15OkQd3rLmyn/KIzsA7ep6RclOyIRkvy5cZfZYjwBwnAiF
         v3dg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018147; x=1797622947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tmLiay73sz4a2WK3+boxQsr0rse40OStBtSPB8LOr10=;
        b=P10TWkotffMEmPNc8Sy3mgq84Y7g0aceT590k6YyzE7GPEz8RmdA8a0aNxpCqZX0Q4
         +hivBEtac52RPOiRujrjbF6+rPadfkevgZX8Pm5i0U7a1cUYK1rtNMXTxnPEaoEH6B9x
         3gJpNySevJFbzJIV38zcpWdOAScjj5ZGuzN/5c/NXPHUNjgAfm1YJbTdu5eK++WQsngb
         93G1NZzQV/6ab3pzQMn1lVrDS7+nz6QAzWF0JDEWq62ptQ2YjpDzibsXmkhqmLhbxcDT
         JPCZLuIm5/EJWtVk5ArKMurZv1oUJEhOAx/qllUAU9BT9knh0/ZoL/97Jbi9K0AKzy+q
         KdVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018147; x=1797622947;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tmLiay73sz4a2WK3+boxQsr0rse40OStBtSPB8LOr10=;
        b=JllOl6DypL1xwv2VA1mNJN0xtgFX+HsuXyk5Rz+BxGXdu82W14gY19cl8cY4/TxZoQ
         E0E7uJprV/v5PRpawH9u1tMlMxUuGi8IyBc08zG5uR5wnZnFvCXe8slyTJxqtqK8Xja7
         SWjIJ0VDP4lFNltC/CGzn4GFGXzJjBf8r1dfvGWhLXzIj8hOXHA788xk9EF9uQ2OSTi+
         f9S8ebSsF3TSU8K5mW+diX/dNMRXSdZXZbFoxb5mDXG5A2igudr/vfpvGYOBnm+3PVcA
         fovNh6KU6WPxhy53XIDVv5aTukPQzW6RBgQbALc+dZn645iNl5SRg9qpxQYLoahKqYXW
         /DzA==
X-Forwarded-Encrypted: i=1; AL+hErGEggs79BRYYTwYAy8RD0BhC2B1Rixyf21OwqYnrsPAZGE+KJVxg7BD35BoWArWOrmpAcoH8acyCWsvums=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpNAp05hm58xraVVB2TABp7sv5CfRbgPGHtvGQ5yNM9OP1jNOW
	s96ab0KHyWt4hwgcSEHr9TFhDOXPzy4MQ6qlpBnwLuAXiA3g3qEyPxVAhCsNK4acjxFB2oyw/Me
	Pj0jaLzIf+Jy9lwZNSkiTlw87QNaR8+B2uCDCbFvC
X-Gm-Gg: AZFdTZdoGjvl/gjuudBO0tMK1ylb1kqrXY31+wrH3DBl52WnFSGWSYt15TesuWx9CPJ
	zkYK6M0/HkG+B1cEEQUX/5K63eOgvwmlBTtgx76eQ5iAOwRTX2NYYI2DpKPWO8Di/uOk5Kmn6AJ
	eV18K3RtV+n0tecM5uPi7rw1uz+UAe6Ad6G+IknOWOMAJ5Skb8BK0CGBEWsjkmyhAjFEMkriS7g
	qkyQUsIHPiPeVRGm+uWqfxK+Su4OI/+5HkGyV1C/8b/MHe5w8TBhZrqT4TVAfZDRpgYhmPDfEI6
	ydZhoOfPf4qLpr0iRdqoKunWwH6VAGnY866siQorQQNlwYt7k91FfBYFFMxQajyAo3t5eMN4H6E
	m8+8w7tZ2bJAxSQyJSrF+198mHgWxw8XRXej1nWMgPiMMYnHbM+jXUBA0lR+ELm0p84uZLWjAAb
	3eKW/h/loecd4cvpruAse3s1qM/TxWn/TPow8Hf56FWyeD
X-Received: by 2002:a2e:a903:0:b0:3ae:25c8:dce3 with SMTP id
 38308e7fff4ca-3b4115bed06mr587911fa.0.1797018146708; Fri, 11 Dec 2026
 11:42:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211002150.826553-1-nilayvaish@google.com> <axw2cp8WM4Pohou_@arm.com>
In-Reply-To: <axw2cp8WM4Pohou_@arm.com>
From: Nilay Vaish <nilayvaish@google.com>
Date: Fri, 11 Dec 2026 11:41:50 -0800
X-Gm-Features: Aa3M54rauu1VckkLERUdyzxT08waRmlc9hrxmf5N3zWbZZjvqMMor1UGOtoordE
Message-ID: <CAJm2bjo+bvSHqb-+JJxMbPiGfD=vRNqng5ojfGjG-CyWMB9utA@mail.gmail.com>
Subject: Re: [PATCH] arm64: hibernate: save MTE tags for all pages of a
 hugetlb folio
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: will@kernel.org, mark.rutland@arm.com, david@kernel.org, 
	yang@os.amperecomputing.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:44=E2=80=AFAM Catalin Marinas <catalin.marinas@ar=
m.com> wrote:
>
> On Thu, Dec 10, 2026 at 04:21:50PM -0800, Nilay Vaish wrote:
> > hugetlb keeps its MTE state in the folio flags only:
> > folio_set_hugetlb_mte_tagged() sets PG_mte_tagged on the head page and
> > leaves the tail pages alone. swsusp_mte_save_tags() nevertheless lets
> > every page of a tagged hugetlb folio fall through to page_mte_tagged(),
> > which tests the per-page flag. That is false for every tail page, so
> > only the tags of the head page are saved and the tags of the rest of th=
e
> > folio are lost across hibernation. page_mte_tagged() also warns when it
> > is called on a hugetlb page.
> >
> > Decide on folio_test_hugetlb_mte_tagged() alone for hugetlb folios, and
> > use page_mte_tagged() only for other pages.
> >
> > Tested with QEMU (virt,mte=3Don) by hibernating to disk and resuming wi=
th
> > a tagged 2 MiB hugetlb page mapped: before the change the warning fires
> > and 511 of the 512 pages come back without their tags; after it all 512
> > keep their tags and there is no warning.
> >
> > Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Nilay Vaish <nilayvaish@google.com>
> > ---
> >
> > Notes:
> >     This patch was written with the help of an AI coding assistant (Gem=
ini).
> >
> >  arch/arm64/kernel/hibernate.c | 10 +++++-----
> >  1 file changed, 5 insertions(+), 5 deletions(-)
> >
> > diff --git a/arch/arm64/kernel/hibernate.c b/arch/arm64/kernel/hibernat=
e.c
> > index 8c39863d2d63..763ea1497ec1 100644
> > --- a/arch/arm64/kernel/hibernate.c
> > +++ b/arch/arm64/kernel/hibernate.c
> > @@ -286,12 +286,12 @@ static int swsusp_mte_save_tags(void)
> >                               continue;
> >                       folio =3D page_folio(page);
> >
> > -                     if (folio_test_hugetlb(folio) &&
> > -                         !folio_test_hugetlb_mte_tagged(folio))
> > -                             continue;
> > -
> > -                     if (!page_mte_tagged(page))
> > +                     if (folio_test_hugetlb(folio)) {
> > +                             if (!folio_test_hugetlb_mte_tagged(folio)=
)
> > +                                     continue;
> > +                     } else if (!page_mte_tagged(page)) {
> >                               continue;
> > +                     }
>
> Thanks Nilay. The hibernation fix looks right. The bug goes a couple of
> years back, so I think we can leave it for 7.5.
>
> Reviewed-by: Catalin Marinas catalin.marinas@arm.com

Thanks for the review. 7.5 sounds fine to me.

>
> While at it, could you also have a look at mte_dump_tag_range()? It
> seems to have the same problem. It saves the tags for the head page but
> skips the tail pages.
>
> There's a similar check on the !write side of
> kvm_vm_ioctl_mte_copy_tags(). It gets the tags right for a tagged
> hugetlb folio but for an untagged one it falls through to
> page_mte_tagged() which warns. That's just a warning in this case, no
> tag loss.

I will send two patches to fix the two functions you mentioned.  I
also went through the other callers of page_mte_tagged()
(memcmp_pages(), __access_remote_tags(), copy_highpage() and
arch_prepare_to_swap()) and did not find another place where a hugetlb
page reaches it.

Thanks!
