Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007001;
	b=GqZtYRGNKDDFwVhmRTBkswbTHyqLwJXBfINAcLzKnWwfQBQnwXjhWbSOnZp1gtFXKACh
	 rfFbwxDmqig99tHVZTdLeQWFlQlyZsx1y88CgtUutrwXuvOZYcFp3LyeJ2Y8skpOuaIs/
	 aVztHsJsHxsytx0NfLxs50OkR/sDVJxpoJpYK3m12wk9dKOjKfnDr6BgDXoSp6sVRfBjT
	 KPK3m2vnko4aSfB/JZ7+8TUXQpoVmHiNBMgSrIH2TTfH2r8jClBcXFbSopW3xJD8AO1YC
	 TVpLEr54pIVbbPbL7oMA4BF3Gb73dzZGwYN0EiYO71O0Mi9+rMV20gjSox6/KE0NB4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xmGUDDmZgpvdsMEAPgkzUH/cHNqIai4t52wg2XjbXoY=;
	b=ndhL1kaF9+lt/DYGKXX6qA5cHlu2V0zcszdlsKJTnQ4STITe2Og65FEonWoZA9Ir5d/v
	 ymu1o5WrC5pUm3ez6eFGmGO3tA94GwKDDTbdSArlrGTzXQB43+5zXPrYv6eXeLU0jbGgV
	 o39eDJj6Wajl/yR58NDOncA5Rc1N+BuMafM+ji2IlAOaeXnodgQmn4FODCGKDVMdMVdXM
	 qiLyGWQJsyAY0pCQCc+ZOf4AbbAYzRFB7qEoiOBXu6ScVTspqgelWUdSg4C0bySBPcvud
	 j4wZ8ardlTNO4Gth0DoAOBBRlYcTGzV6XhpONo1JStoSkUQDIIQIHBlCwyMRuzilK5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xp5ZTJ+U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AED2606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AED2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xp5ZTJ+U
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1686789c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:36:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797006999; cv=none;
        d=google.com; s=arc-20260327;
        b=fWgCh7lOi+pKiWqhYFUD/jL3pXIBlTBaqvtqW1vQgGKBg+zBlGirnDJrJE94M41d1/
         g/00wH9W3MzM1O+k9UcoClKl4c0UZAbnnEHNsJ9ILt6fI/Ci/QiT39uCnrYOx85IWYqn
         F6SG4oIP98W66KILP/m1f2KmmFE6xzrwW3UFfSOMIo143C7JNH44OMC+P75ImRziCboQ
         +VGCPXfR4S6Yi2RB9PVa1kAgd/HespVEDx7R/yaMMTElQvSTNDy7W2lr57C59/oMWIHs
         TUGee5VmkoWY2cpnnwHLOdmPgrN8yKN8yyoT2yluwuYJP1bVQE92oGDDF+bnquN+v+q8
         tJVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xmGUDDmZgpvdsMEAPgkzUH/cHNqIai4t52wg2XjbXoY=;
        fh=bUn6290TzjsVZdKDZvjl19v/JpxRkQEokHxgYJhEeRc=;
        b=DEiE5LD+/8M7fSTBbC/vT3ZA7TYlDFgG3rwUrMOjS3JysSb7OOjDYf09BRuvaGOH9X
         Niysg7kRV2URLEKwULS16WkOkUHcM44ep2E18uFCvar6kl/qI2oV6EK+qyoxQ3n6JD1U
         hGyZwFU83LHpTN9fdD09xIB1TwhKY28dCSU08du1FToNma5CBEsj9shNlUwx3eJ+tOiW
         QmRnj5PCcX4T3rlOrdez8AvPmnZJUTtVlXxKXwzv763p/FjL4DhVT0d44PRbk9SB7SuX
         LmRNKBk+8BO+me2QOw0emz1KKJXzLCP+r0j133HJF4FSh2ABETP/tq2+PXPpNmE12Wpa
         tuXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006999; x=1797611799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xmGUDDmZgpvdsMEAPgkzUH/cHNqIai4t52wg2XjbXoY=;
        b=xp5ZTJ+ULgcbLNs7mHzUmIzXPeZfolPAlB8VtAvdLGD7chQixAa+wysz5EIGpHgYsi
         2LvOzZEKIt6N2atjFhbASIWRBJ9/9RHsC/Kww3VyBL/vD/FeUdDpNbPBfkddSpKBRi+b
         Qysnt+40ZgbNHehYevCpAsP5hWF8TGcmMuYSD34fDJ/3oFIswmJUuhD8eBQ7xvjHZ4F7
         9HOZ1vEMwPnKz7Tfl5hVPccakMkKD8Mm/McK40pABuOjvoRV1cTaeM5ffTLsxVBxaGkA
         r4AKMGr9k2xkX+XzllQYXOT9iRRKOtwqusJbpvIzkNr6Qaw9zZqAI93OrYOVUGRnVvuv
         UMPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006999; x=1797611799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xmGUDDmZgpvdsMEAPgkzUH/cHNqIai4t52wg2XjbXoY=;
        b=ZEw5ma1qSkJ1ngf2PBdA7/NW9+Oqf1Q3wltT/hlqbBX12221BgDgdj0hMuH0ubCc/N
         b08cfzbVhmkLm95rVLV3DHiFvtD65LWK2aSZ8s0ydX0erP4NRyhp3Lhm2ddPAyPtZ2lr
         gXaKr6M0z3FXUJGnweqv3+AqweVB3HHl/PaLBsl4os3p80thA/U45Wic3kKKzpooyfjs
         znGFtuY6bhnhAyz3vMJRDFRR6WpNOS9KHaN+ImktoLTd8EWWbNiLU1PUxN4mPDRxWqDe
         LENY48LCBG/w/ymby7REuLA/GwwBPWeqKHb1GWNrtsBTeLuA0r4OvL5E3WanmSWbnl5T
         z5rQ==
X-Forwarded-Encrypted: i=1; AL+hErHq8oICg8OuyOZiKOSz0yn/bHyqoRUiIPQr9QPKVCyFv0fSpEUKD3HwMuEsmBFf5u8hDDgpeKu0/V5tYA8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1urUK7SM2gXU34TxNhCDLyvC6VX9HVlY+MhxsJfRuoAhc4OKP
	ARux6il7I98MtaBPKUBOz/d6Hhd185TGrM8V3MtsA+mYJt4WMP8RvO//W9TCuZaodpdt6rYwmsS
	fsMb58go6ZJJ6FhW3vtACSBNzIhHZueU=
X-Gm-Gg: AZFdTZfr2+6QvU/0lg7iP1ZL8FJFZan3wGbczpmDNCf3qMOySt5IK23RdTiEUHsRcN/
	QfnDKMXDWbryRNQWWZzYAqtTRN56oQWoYBS6hOk2poTK5vyYZ4ERs2q4StuYoSaV1YdlcLirTVV
	p13IJYe2qdWmQBKWuEectyvpRyWm0NkjEoLWaHLxqvtcveuHwDN5qL/Yyi03yScEJRm+2Vvf3U3
	XWlvuSL15U/oq9FHg265NmiOb9bxBaO50x1ZJCooaX7Iu9utjU2O+qi2zUTAsWJSpH4IX2Lspxv
	0x8eJd4WWUy2oLlHGW+wzuecN8UWrqcawrGcdV8GNU+cUe2EVW8LsViCAYE7GqCzapGUbc6j5re
	S9LVJl7sbr6wTJ/2NPYrcK3qoBpLvObJPqrSJCvCCbBAil7KHh/h4mEFimdIo4J2hHFCdkEFpQW
	GK1Gz7qiUvtijfXT1n7ILgko/+/ACX
X-Received: by 2002:a05:701b:464a:b0:1b2:3497:5998 with SMTP id
 a92af1059eb24-1b614e006c9mr2375859c88.36.1797006999325; Fri, 11 Dec 2026
 08:36:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206214429.50817-1-mjguzik@gmail.com> <axwZuFe_PVDj22yi@infradead.org>
 <8a2c69ff-3133-42b9-a03c-1ab4ec1bebed@acm.org>
In-Reply-To: <8a2c69ff-3133-42b9-a03c-1ab4ec1bebed@acm.org>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Fri, 11 Dec 2026 17:36:28 +0100
X-Gm-Features: Aa3M54qfOBJ0_q1vmyxN9GgfCc60rmGNWc7A-xtDtdO5gQ6RH3R17QACBrpxfv8
Message-ID: <CAGudoHEPOTn0avWc65wyAe7G-L4aB6UH_c1fLh=wNAt9SgCWCQ@mail.gmail.com>
Subject: Re: [PATCH] fs: fix sparse warnings in fs/filesystems.c
To: Bart Van Assche <bvanassche@acm.org>
Cc: Christoph Hellwig <hch@infradead.org>, brauner@kernel.org, viro@zeniv.linux.org.uk, 
	jack@suse.cz, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	kernel test robot <lkp@intel.com>, linux-sparse@vger.kernel.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 5:34=E2=80=AFPM Bart Van Assche <bvanassche@acm.org=
> wrote:
>
> On 12/11/26 7:41 AM, Christoph Hellwig wrote:
> > On Sun, Dec 06, 2026 at 10:44:28PM +0100, Mateusz Guzik wrote:
> >> Fixes: 36b3306779ea ("fs: cache the string generated by reading /proc/=
filesystems")
> >> Reported-by: kernel test robot <lkp@intel.com>
> >> Closes: https://lore.kernel.org/oe-kbuild-all/20261205021350.CpVtXk0E-=
lkp@intel.com/
> >> Signed-off-by: Mateusz Guzik <mjguzik@gmail.com>
> >> ---
> >>   fs/filesystems.c | 5 +++--
> >>   1 file changed, 3 insertions(+), 2 deletions(-)
> >>
> >> diff --git a/fs/filesystems.c b/fs/filesystems.c
> >> index a09f4fd95ac0..319fd02e1667 100644
> >> --- a/fs/filesystems.c
> >> +++ b/fs/filesystems.c
> >> @@ -247,7 +247,7 @@ static void invalidate_filesystems_string(void)
> >>
> >>      lockdep_assert_held_write(&file_systems_lock);
> >>      file_systems_gen++;
> >> -    old =3D rcu_replace_pointer(file_systems_string, NULL,
> >> +    old =3D rcu_replace_pointer(file_systems_string, (struct file_sys=
tems_string *)NULL,
> >
> > What version of sparse warns here?  I've got v0.6.5-rc1 here, and it
> > does not while it sees the other one.  And casting NULL pointers is
> > so nonsensical that even if sparse warned, we should rather fix sparse.
> The Linux kernel test robot uses the sparse master branch and that
> branch is ahead of v0.6.5-rc1. While adding C23 support in sparse a
> regression was introduced - sparse no longer handles typeof((void *)0)
> correctly. I have a fix ready and plan to publish it later today.

Ok, cool.

I'll submit a v2 afterwards with this bit removed. Alternatively
perhaps Christian would be kind of enough to whack it from the diff.
