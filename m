Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242122;
	b=XVw68K0Wa3i/xs5tkj1M4n3ZKKWLpYWcHYgeHgnlxkFaNdZjmQ/5YZFso9JlHHwhXRTm
	 39/g66udvqm4aWmPhxc+qEBaXahumgTh0GFCe+XzrutTV7bCHp/l4AgwDjaPTRdxmn4Jv
	 TKC99k/If06/eTW1t5/F5RRtwrFrd4ozR1Ht/P01eL6wOsnqwjUomNtqVQ7HWVVRhn3ki
	 jyxok5yLpF3ltMfQ8oKefby7L8WIq3Pb1yZOfaZ2E5PTGMAg8xXFX/+HaAg+CFbwrkpLT
	 lgSnw9RNE++8mUW99ySMACAcAVjqG5lUC26fxO6nxw9/XoEvMr0EcMISlXNzst1S9Aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BA8XcIV78p+x7ccg8y5V9fM2dg29E03a/D5K5ZOGem4=;
	b=XSFAzG8Q9JXkeqpHiVZWsHM98/db3Kip/3JQwnMPfU2nZNLWUw6IQwIJyOrUQjmjIB+p
	 hGtV/4bzbQYZgKOHcK05CgaJ2P+TF16EU7dgFeFrVVwWlRzjhMH8hUrOpx3WVNKomLTCL
	 vFwPBDSlBxdYXl8LLy1op/tunXAveS+rShQApV4+9iurgyTSiCd/T3CHWHHLIYHxFwxv/
	 cOyWqCcJ0JpWiLalIaYaXRXBntlmc4o3EBnJKiLJpB4wZcpHTZrB/Yz/OcseAZrOhRRrl
	 DfZHoOujmvfaDPKOtmC6ovZaCDAWB/zhym3rDVQlWU5xOJsKCZMuNPyQYHOzoOx/FnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P6OM5uPq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02EB606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C02EB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P6OM5uPq
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so2531a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:08:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242120; cv=none;
        d=google.com; s=arc-20260327;
        b=HFiJwPkNLOhdsCVDrQ88HVjfk6RYw+8KGZi6HuDQWlWui6B1G1Vo2fITmOX8o4/BxX
         tn+31x5CluPJDXE3p5d5eIsW3a58JBaZ/rFDIDhmU/8E4JyjqoBetvtTAjwuOJboMRyZ
         OxWF5eoZcaMpiT1D3jqDmYmfL5PcSPvcG1iQ+mk0AqI/OaQK/70EZKpvsABnudDZ779+
         PMo6ETVcRxYOL7FCrj+gf/eLHvsV2+gw4SU74aEEl342QHPhoHGi7ayhz23PBudbPQrl
         IYnGuPj+RFL1MLZNPvGX5ujXT0wMQu9/w0M4jBOTP4eCubjx7EPdBojJzt8jiktxW1jS
         /AOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BA8XcIV78p+x7ccg8y5V9fM2dg29E03a/D5K5ZOGem4=;
        fh=5/0HFQ0uMz2Syw4nnujrPi15T0hsihnPS09KM/6jB2Y=;
        b=mM3Vd2ZwHFeVBMa9gN3V15ZV0qMq/DsfGrcCkpg3V61oppEbzjFRJ/m/89SYe0o2vx
         5sDglng2kJ2+Futqy633pELQNWqZf3mL+IqEqgR/6kJbpPPaCeyqa46W4S0KLYBIxRm1
         MpYl9hUKVhSaKsDhwpadbuOsbTMRg1chsZz5xamYddhxfgUSabNefSkVw/IYOdTURMuo
         b4hVtqXSOeiYDlWUFQ4fZeXoAGJCArYKnWbL/MkmCSJqe/vgqHSp3EKR5aclH5n06NPW
         zvwDU7K53b9CNhactO/y2CApO+4XF/KKjiGY+CFzrDYnVAQUrl1lVASJv1JD9mDp3i4d
         QXjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796242120; x=1796846920; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BA8XcIV78p+x7ccg8y5V9fM2dg29E03a/D5K5ZOGem4=;
        b=P6OM5uPqVOouSeJPYa5WlJju4PDuNTlEs9qkAjm0CPOMNFWyIGi8Evs2HT42DXwNDx
         myPndwI8FZY++0bitlD9+WUpRcSe04Hy0+ooys4GA6J3gXrVy1fslQEHF0+J+xm9L1kf
         gcRAvTOD4s3dRiRLgk3sqBhzTRZjVPHd+ipyVyMUy5AinFwAbRk112Bn3p5BJH6E2S+W
         gEqPh/9Y9tdy+CnM6iT8NmKpbvhGZBpcgJktmRRdaK8d81TNwAltTczCViNVCXhDQVws
         xHsOCgfYS63HN9tXqNcaL1tMvs6eeIdALkKkz52YNVukcETIeAgxFuVvgC1/hwBoFy9C
         ty8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242120; x=1796846920;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BA8XcIV78p+x7ccg8y5V9fM2dg29E03a/D5K5ZOGem4=;
        b=Cg7wyDF+0B2+smpBkAO2BeEeKrCApoYAIYDaWTOHhfgFoP0+y4jh9vgwghA4b+Yo08
         EpG4ynORbmJVJnRHZzuSZGyq4WrBUKLJPq0Csox7TudlhszqIiz3j9NOOU/xdBpCXZRg
         FyuhBp5jeyrCGAa5JCYFyXwL44O5jXZUWYNzcedHGM4bcwsAQMNlGf/q7WMgNrgZwYbq
         BkbsXvCuELhOoUONlCjKVSPUvzombMhVl+TwvcBlHobOeBMqeqD1Y3EO+LdifcWxH9Iv
         fjDMSQtgEuYp4PY61daGEkq7YCguc8wO8j8AWPvB7WHwiaip9ZIEpo99heTyQFl/BdC0
         oglQ==
X-Forwarded-Encrypted: i=1; AL+hErFCGpRZO2w/3ofOVV+UfFJDUwqCOwrfNzkvXgH2A8P+ZjMZoTK3uqlLbPwonDz315Y3eH/m1nsgruMMFLM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DYguefM/pnxF1wAOIoLXnZUb+99gOUQvwCH8i3ZC1DBc4w6Z8
	jvBKTVzVjaKyuv4w2V72GpZVnIMqO4bDrinvkG36N9YyQ/Ma6ta2J+zi1lJRHr1I2muuQZaFRbV
	w/ivPrS1NtZVWM9OJWS29wDDfA+bEWzejx8AWeafg
X-Gm-Gg: AZFdTZfWOenO/fyqenYw1RfWpY3Q4Z+JiiyhagsIGRqQWVG8PGb3FR/BhPZ78yGfqHG
	eZNhYnn+t81uHQ9ioiR/1g2wAendk05QNHq3wjnaXLcYoCEf85K4jCKQY5kClf5YqIlWB1zP42F
	IlI3QzPN6ldt9Lf9OpyjS+/FeIrCuUWvwO8kvsgWahVdcibBgo4WLIyaYd/Lg0jipUUZ9h+c4KI
	VvCdS/7pdFjE9UMXmQKBGkWUG9rNUy40Wmx+Q7NKN8BaT9Je2xn5/u1713meZIrSIFE/vmnzwfn
	tlrZErB5Ren5ErFYdOnYy9nLwJyQmkFtwblbwaTXyPbksMcdYn4RVUk7gDnpxg8GugJMvhtNzg3
	PRchiTYQkRr2jzp/D95OJDQvP3TENtxHYf5XOxCiNT1y0CPPfcHfRqPcwLMNDcGO/aD25hkRU8w
	r++AmIRQodso/FrpOJBl9xR/Yb9Qo=
X-Received: by 2002:aa7:c4d0:0:b0:6a6:7dff:61ab with SMTP id
 4fb4d7f45d1cf-6bc919790e3mr14700a12.15.1796242119747; Wed, 02 Dec 2026
 12:08:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org> <20261202-fixes-uffd-sashiko-v1-1-a6f5a874334a@kernel.org>
In-Reply-To: <20261202-fixes-uffd-sashiko-v1-1-a6f5a874334a@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Wed, 2 Dec 2026 12:08:24 -0800
X-Gm-Features: Aa3M54pfFGe0RxYy1lFXPbjSEk3dE7FiCFFjnvW8Kuap0L9__PlBSC4VLqp8tsw
Message-ID: <CAJuCfpHOSTrFAmmpk=PmbmXMQMBmsu7ufHn5GNyy6CKTYfDL7g@mail.gmail.com>
Subject: Re: [PATCH 1/4] userfaultfd: write-lock the VMA before clearing its
 uffd state
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Peter Xu <peterx@redhat.com>, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 10:20=E2=80=AFAM Mike Rapoport (Microsoft)
<rppt@kernel.org> wrote:
>
> UFFDIO_COPY and other uffd operations run under the per-VMA lock. They
> check that the VMA is registered with a userfaultfd, but not that it is
> registered with the userfaultfd that issued the operation.
>
> When a userfaultfd is closed, userfaultfd_release_all() clears the uffd
> state of its VMAs without write-locking them. Another userfaultfd of the
> same mm can then install a write-protected PTE in a part of the VMA that
> userfaultfd_clear_ptes() has already walked. The PTE keeps its uffd bit
> after the VMA is unregistered, and a later write fault makes it writable
> with the uffd bit still set.
>
>   close(uffd1)                        UFFDIO_COPY(uffd2, MODE_WP)
>
>   userfaultfd_release_all()
>     mmap_write_lock()
>     userfaultfd_clear_vma()
>       userfaultfd_clear_ptes()
>         change_protection()
>           // walks past addr
>                                       lock_vma_under_rcu()
>                                       validate_dst_vma()
>                                       // installs PTE with the uffd bit
>                                       // at addr
>                                       vma_end_read()
>       userfaultfd_reset_ctx()
>         vma_start_write()
>     mmap_write_unlock()
>
>   write fault at addr
>     do_wp_page()
>       // the PTE becomes writable with the uffd bit set
>
> UFFDIO_UNREGISTER is not affected since
> commit 35f7ecd55ce7 ("mm/userfaultfd: write-lock the VMA before waking
> waiters when unregistering").
>
> Write-lock the VMA in userfaultfd_clear_ptes() before walking it.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-5cddfd13-146a-47fc-97f8-feca4b2339b=
4
> Fixes: c88033efe9a3 ("mm/userfaultfd: reset ptes when close() for wr-prot=
ected ones")
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Reviewed-by: Suren Baghdasaryan <surenb@google.com>

> ---
>  mm/userfaultfd.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
> index 65f7399e79b65..772adff8883d3 100644
> --- a/mm/userfaultfd.c
> +++ b/mm/userfaultfd.c
> @@ -2216,6 +2216,9 @@ static void userfaultfd_clear_ptes(struct vm_area_s=
truct *vma,
>         if (!userfaultfd_protected(vma))
>                 return;
>
> +       /* keep uffd operations under the per-VMA lock away from the walk=
 */
> +       vma_start_write(vma);
> +
>         if (userfaultfd_wp(vma))
>                 mm_cp_flags |=3D MM_CP_UFFD_WP_RESOLVE;
>         if (userfaultfd_rwp(vma))
>
> --
> 2.53.0
>
