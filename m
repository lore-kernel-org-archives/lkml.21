Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.129
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798079394;
	b=vjBW7v4tbIO8o1SzA2IFDggx3SEwDddVsxZNTkscDIp93EvFl3jyYQkqjJegQZ9nD3Ov
	 MwvTviT1Z60Izfn00+wVH1fYGrMPK3mnseKu5dCqZoYiz6meA0zCT+Omyyjyq2y5XvBRt
	 nxZIUaXSHtCmWML4oGQl8cB7BuYgovn45TDcnmgjCtic37cG+iPLZozn+RT2Qpp7anWzG
	 3MwZWZRHoN69PlHzYvO0TPHQF+2TeZ3qZtSFI+Qw/kt60a37OJYoDPqx67hvdxRbTIUDF
	 SITCj0H13TVlPvLGnI+25NQa1CLUKFLsFiGxaUrb0dmLunEutNYS2O/DnGRkwOjA73Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l2Fa1MtiUrYmhNDiPPMA2eNw41o05Bz/KwgH/LL+Yzw=;
	b=pRiOGYkA2bCoUE87GAoPVKmQfVTPO4FuKJ3zDzeCt+wpmCzQ7TbQxPCITk0aKyMaLH4L
	 gPO0bSXKwWathbj1Jigy2yj8BqsblVXySoWrhIoqElwT+A7LRuCogIzF0bCCvhfkvz0em
	 Da2DhBuJn0qg40X3VVuBoF0qiI+6Etvc0ROvXe5LndCY+ltw0zt1YG0L6HQo63H+kkZv0
	 IW/q010B3c+UBl6QBdCr/RJKb0dmLwlKh7ps7mGH9jD+SCH4tYtOWEwHSM+CxI7303qd8
	 tUzAigkTVwSe118nOIYi6eBZVXjZa42jwDorZeXaYSdsofPzkNzYXyh1fkDy5S772qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9z8fxCg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2664606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2664606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9z8fxCg
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f7779e325dso1583895ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:29:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798079393; cv=none;
        d=google.com; s=arc-20260327;
        b=pnanoEkafZRfcwultr+KkujYy7BzliWU2yHIATsTiqCuob+bVYUGTqREe+rEaJKBZQ
         viIXclx0+MAKQNl/UzJNrvvr93LWjCLn2WJEbqpyp5EPsri4+CRH8SNlBNkV98F80shm
         6giYTWP2/B6nCrk6gBZJqd9E6Ks9/9QoMU2WMxZX/lFFEq/E3S++TOEl1vT0QZhZgGdB
         98Awr1Lmt3mM4B+d8poorGu9KJ/Js+MyJWm7UV0HKeKfrb88acfKZIDMbrkkLp3wQVat
         2PcugWBh+tFsky9gyYZn87dL3Nyd9cfhmg7Jfc9Ra2wokfZyv2b5qtXGwhHafvUoHz7g
         WHlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l2Fa1MtiUrYmhNDiPPMA2eNw41o05Bz/KwgH/LL+Yzw=;
        fh=iutXsaKpAdANcYm/pjsYAlWf/uN6CrE0Z7D9kdoJUS0=;
        b=mmypgSgeYKzDW2SDWmPpLa7eWeM0lNJahRMDecOD1/yVJMQIN9hTjjLnVDW+lidEFq
         QdyCAgtiWRozpOcaLaehw4ddSFCjL62taPXtHo9+sfU/Db/ojhtrWIERwBtMysglHu5z
         kWB1u1ByQTxkU0thjXcjketOHwVe8mHTiMHPlQsxzA/a8SoBLRL3OfxTx/EiEqD4nOpZ
         sfa71w5pEPNEvrPvGeOv+WiY8NYefPg710OPLykPSe3eRk4jZZCagM12t4jYATQk1cnB
         VH4mpI7rD380S3AmsNvhXyFq1MOwihXt8wHIVW4odccA6td7BSSWVBueHjzYEtvOduwp
         dkAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798079393; x=1798684193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l2Fa1MtiUrYmhNDiPPMA2eNw41o05Bz/KwgH/LL+Yzw=;
        b=K9z8fxCgsmW7qopsgcVDgv1Y8Zp/q35mbiVGyMYb0dMSMc/hjBnBTEZTxY0jFF3Dij
         QEYYeB8EOIhm9v8z102n5x6gW2ecrWuyZv823Sn1OwytEHSHUQASoow9INTOvnmk7t9X
         KtF6btRl+f+C0t1tttSWfvwSpXc3k7y4JCzVWE3mc3gzMLAFGmhaEgYTUfvo1CQiAXiF
         yT5ZjTd+9vq8ovuquT7Jy41P7CSMA4Inw3Wy6tXEvNGb3H40GKVMoCYPixrAsLn2uhvX
         hrK8ZPCi1iakTVD59KYu4sdpvdRkH8NteA8twUCMJKL84nC4UGVI/ULkpQAUpqDxefc6
         QimA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798079393; x=1798684193;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2Fa1MtiUrYmhNDiPPMA2eNw41o05Bz/KwgH/LL+Yzw=;
        b=vSGg6pUeNP8dG9TwZ6zfhSwzBeVNTzwOQzXFCALwjU82GzVVuf/DMVWcnn0h1bby5G
         VgCMYkfZIEuRUaPATBqVmFCXbicU1pojdJmUZYmbeejPcQ6ZgfKHAxU4y5gefxGq51Z1
         9cl+3g7Yj5chGEpRApqRjpO8EFMtYqx7m4cco7Nwhpi2yF+WPtufnt6rmverMv3CGGNP
         e4a4U8lk6KsppXGuZmFrLqSjyF4g4RZ2KfnRfOSaVBotAj6n7P1Yv3uuj5J1vmsqFSGB
         yhH8vsTpCvmq2FuyezZ4CfKKPGDx7wa+xE2MukVRIeLkqwfw1EP3hfHasJqHatfFm1Qs
         KZlQ==
X-Forwarded-Encrypted: i=1; AL+hErF0DBF1b7QxyILrYmZk0qJ4rRInFAP/q2k8U9rvFuEnpOKPHfJ7iqOG+96q5fM8fjKwBh6gvSd1/X9RJps=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLGf3Np3ZcU1yoZo12usWWdLQ6f5qksyyCosJ3nQygss7IVlga
	k23riKzp1yK41xXCllYPIxWAgR6YzQgcm/J9fZfKfW2qBkiKyaf5ZjmK8vK603hPfxHCR2IZUnn
	7RTIemv/6DwupDbRZZ6FNi5cz1JmuNFA8rvTbqv2oOcPSyR9hWA==
X-Gm-Gg: AZFdTZfWsUgDBGSS+N6PoVZACHOpMwgazOdsM/s3+3pzcTV2k/SE1R3zzS5dgsTI8iq
	XS88Apa9F1f1kQ1h9NqGVkdIpRcK3aldMvbzvVa8B4qVBhyEHnkDcFy+XQ5VaGW1+32Lo2B5/rq
	b29nHyE/7BARxbN+zGWirXmZ5FhxzW4zneOVe67gw5aTB40N+GN1/00+6fgTZof7LCeO0Q3L3Qy
	wKZklyeA9cQv90A+1sYv4CITYqRfj/wjlMgJnoRim5MnrBfQDzFIOpoyqI00ZecQhsUIiDsfJ24
	h7iaVhJ5jFrSZ11ogG0Gj9TGftuYnNu/5+FRbwXJec93ibkk0PuEhnea/xaudNrSykhJORJu9XL
	mlvJOhJSg8x6Z3FtFKKDQs4cnulG5+Ehx2bB22xy1x1fL9I2vpuH3QdmjQfmgHRn/0El7SPERSg
	==
X-Received: by 2002:a17:903:9cc:b0:2f7:5605:4f10 with SMTP id
 d9443c01a7336-2f772373befmr76088895ad.57.1798079393008; Wed, 23 Dec 2026
 18:29:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-patch-fix-mm-migrate-device-compound-mismatch-v1-1-c1782910e1e7@gmail.com>
 <aykPgdxMDR4lCsHL@raptor>
In-Reply-To: <aykPgdxMDR4lCsHL@raptor>
From: Pavee <pavee.zheng@gmail.com>
Date: Thu, 24 Dec 2026 10:29:41 +0800
X-Gm-Features: Aa3M54q_siG5DS8y06uvhg7_u7C4raCpvfmMZJeVEWYGTln3G9xK9e-9cx4FGZA
Message-ID: <CA+razEP3c3WyBoLzBSEWtCaX1WAkWmQ7YCnHkLVbSRhWZ4FOEw@mail.gmail.com>
Subject: Re: [PATCH] mm/migrate_device: skip migration when dst is compound
 and src is not
To: Alexandru Elisei <alexandru.elisei@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Alistair Popple <apopple@nvidia.com>, Balbir Singh <balbirs@nvidia.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Matthew Brost <matthew.brost@intel.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alex,

Thanks for taking a look!

On Mon, Dec 21, 2026 at 11:37:37AM +0000, Alexandru Elisei wrote:
> I think we should skip nr =3D folio_nr_pages(newfolio) instead though, an=
d
> mark all the source pfns up to i+nr as not migrated. Can't put my finger =
on
> exactly what will blow up, but it feels wrong to migrate __to__ the tail
> pages of a compound page, but skip the head page.

Good point, but I think we're fine here: for a compound dst only the
head entry is populated, so the tail entries are 0. They hit the
!newpage check at the top of the loop, which clears MIGRATE_PFN_MIGRATE,
and nothing gets migrated to the tail pages.

If a driver did fill in the tails, __migrate_device_finalize() would
blow up anyway, since it would unlock and put the same folio for each
entry.

So I'd lean towards keeping the one-liner, but happy to send a v2 if
you'd still prefer clearing the whole range explicitly :)

Thanks,
Pavee

On Mon, Dec 21, 2026 at 7:37=E2=80=AFPM Alexandru Elisei
<alexandru.elisei@arm.com> wrote:
>
> Hi,
>
> On Thu, Dec 17, 2026 at 10:32:28PM +0800, Pavee Zheng via B4 Relay wrote:
> > From: Pavee Zheng <pavee.zheng@gmail.com>
> >
> > When __migrate_device_pages() sees a destination entry with
> > MIGRATE_PFN_COMPOUND set and a source entry without it, it clears
> > MIGRATE_PFN_MIGRATE to abort migration of that entry, but does not
> > jump to the next label.
> >
> > Execution therefore falls through to folio_migrate_mapping() and
> > folio_migrate_flags() with an order-0 source folio and a compound
> > destination folio. With CONFIG_MEMCG and CONFIG_DEBUG_VM enabled,
> > mem_cgroup_migrate() triggers
> > VM_BUG_ON_FOLIO(folio_nr_pages(old) !=3D folio_nr_pages(new), new).
>
> That looks to be the case to me.
>
> > Otherwise, folio_migrate_mapping() copies the anonymous mapping to the
> > compound destination without accounting MTHP_STAT_NR_ANON and
> > mem_cgroup_migrate() moves the single-page charge onto the compound
> > destination while clearing the source folio's memcg_data. Because
> > MIGRATE_PFN_MIGRATE was cleared, __migrate_device_finalize() then frees
> > the destination folio (uncharging a full compound folio and decrementin=
g
> > MTHP_STAT_NR_ANON) and restores the source folio with its memcg_data
> > cleared.
> >
> > This mismatch can be reached in nouveau_dmem_migrate_to_ram(), which
> > caches order =3D folio_order(sfolio) before calling migrate_vma_setup()=
.
> > If a concurrent partial madvise(MADV_DONTNEED) splits the device-privat=
e
> > PMD after do_huge_pmd_device_private() drops the PMD lock,
> > migrate_vma_setup() splits the source folio and populates an order-0
> > src entry without MIGRATE_PFN_COMPOUND, while
> > nouveau_dmem_migrate_to_ram() still allocates a compound destination
> > folio and sets MIGRATE_PFN_COMPOUND on dst[0].
> >
> > Jump to next after clearing MIGRATE_PFN_MIGRATE so the mismatched entry
> > is skipped (with nr already 1) and __migrate_device_finalize() cleanly
> > unlocks and puts the untouched destination folio while restoring the
> > source folio.
> >
> > Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zon=
e device pages")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
> > ---
> > This analysis and patch draft were prepared with the assistance of an A=
I
> > coding assistant.
> >
> > Compile-tested on arm64 (Debian GCC 12.2.0, defconfig with
> > CONFIG_ZONE_DEVICE=3Dy, CONFIG_DEVICE_PRIVATE=3Dy,
> > CONFIG_TRANSPARENT_HUGEPAGE=3Dy, CONFIG_MEMCG=3Dy, and CONFIG_DEBUG_VM=
=3Dy)
> > via "make W=3D1 mm/migrate_device.o" (0 errors, 0 warnings), and checke=
d
> > with scripts/checkpatch.pl --strict. A full kernel build and
> > runtime/GPU/HMM testing were not performed.
> > ---
> >  mm/migrate_device.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> > index b4660eeb975a..8b6396b666ec 100644
> > --- a/mm/migrate_device.c
> > +++ b/mm/migrate_device.c
> > @@ -1223,6 +1223,7 @@ static void __migrate_device_pages(unsigned long =
*src_pfns,
> >                               (dst_pfns[i] & MIGRATE_PFN_COMPOUND) &&
> >                               !(src_pfns[i] & MIGRATE_PFN_COMPOUND)) {
> >                               src_pfns[i] &=3D ~MIGRATE_PFN_MIGRATE;
> > +                             goto next;
>
> This is definitely a logic error, because a source pfn without
> MIGRATE_PFN_MIGRATE communicates to the caller that the pfn wasn't
> migrated, yet the code migrates the mapping and the folio flags to the
> destination.
>
> I think we should skip nr =3D folio_nr_pages(newfolio) instead though, an=
d
> mark all the source pfns up to i+nr as not migrated. Can't put my finger =
on
> exactly what will blow up, but it feels wrong to migrate __to__ the tail
> pages of a compound page, but skip the head page.
>
> Any thoughts here?
>
> Thanks,
> Alex
