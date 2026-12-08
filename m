Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760208;
	b=g9E1/kJkTYKtpi56SuTQ5rWMVenxWLkiIik4jZZ4JmJ9R+YCSxfFOLMyJuxvWTrEQkRX
	 nNt4XWvrUp++lZKEVHSHCKajDUwUViEDEPWRbIbEhSQ8it8I3VotqCGuXNjVhYi7GQe+k
	 htY/dOy5+wF0W8Q72gJ/xXE2lV9PZ/1RksjqznA47wYWDQUlJWVVgTkknBsFMPKrlXTgV
	 jNQgqzF5s2t1cAGmLdsyQUj3O2og9RFFb0xZsSnb0FZT5TSmUIh8Gva0Tuf+9LpBcXyX2
	 dOAgDLYYUgv1L5vblyv8NjJIMkXNk2RnU7tUnKO4/OTmd5KB5NUHzTDvhksSIw4jFOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H6XFEmSgt15eUPBqWhLVWKWIvMlqFa2VrnjPfZVu4/Q=;
	b=5XeIfJ0fPQry1zvheFbQu5toe3PDBXMFz7ZJ0sujx9/CrY5ERKlTVOgfuJVPXxdCu6Pq
	 /qmHcUDXYg5XP8vcNSrDQ+692F/Qy4YuE0IrCB+mwuC0fqDP6t2UGaYjKOd3rszqDvtAZ
	 FNokXPjCAH1hSLuvElRfJsqYDKEQCHpBwueMIQs7BIihnML52lPoXJ4kRpl7UEesNgDdQ
	 Jbon7tfyEALXr3KGRXqKKrbl6pBNUPgytYVf1OcMIng6XhMqF0TnqSyLFa5j3xFyEeuXY
	 KOivyF/OK+tDDFcGyrjEDucF6SVJ8aknEg72CunmHvyo2hPwr37X02QUu7O9iU2uZxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHzmk9Ul;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C891D606A33E
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C891D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHzmk9Ul
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b59dfe466bso160041c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:03:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796760207; cv=none;
        d=google.com; s=arc-20260327;
        b=Jb/kbHKz/b/Zwv/eGybDinkveqLUME7R5ScnsWLbMn3qCGjXVHycsqTPXLs6gXILaO
         6JsZ2DHIZ89J8vErnqDNNPHZWIrYbekf3G5NvDEKwNc+QXhNCsMRxWoxaoh9PD4NTAlG
         CZx3nGDDkO0IVvH2CsC51ImpAkbJBIm84Lew8Zw9t9evoIeyoRpBR/yXvIFBgGd/erZf
         f5YOtz7lym+gUTCQMkQ0/iZfiaFag8mnHfs5cWR5J1amJPRMC2W/W8H1vkMBO+6BcvDc
         e6ZbnL8m4ZkCxi330BWHBlr3cg/Z1WKAVQjBZadFl6G+23TX9pJCKKUMzRDS3sRY5SM7
         3vjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H6XFEmSgt15eUPBqWhLVWKWIvMlqFa2VrnjPfZVu4/Q=;
        fh=t6Eoh5ZEtD6jYvn9GesLITzCXOiqMd+xszt11M445gI=;
        b=Xf+3rocYjb0S0BqRflVettdZipUNgulkAPXuzr282u9qBzoIdun2gnhkIFDEpuI5f3
         vCCNvZ30sRdO7FEZKCUb0+z9nrkq3mgONYDP73/2oMhbrxxPAoSPwtCGRkbbYtS7B0e9
         umqH8MyX+kUbbxkVlZhvsLPJF4ZLt2nnkWrgmBrV/OsmPaCAsBcgMG7gW4gyyw794q4l
         WK+OCLxq3siZxE0cdukVKav/WY0c6owcIFyDUnq1ngX3FQAPOOKa2yUmIC09Nl6nl02e
         Kv6PX2Lnfeb/h/8X4TWSm2EolOMAYtlcV9+Hw+c+AaYApiKMXj7cmBZMZuWSYvFbjPel
         +Fpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796760207; x=1797365007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H6XFEmSgt15eUPBqWhLVWKWIvMlqFa2VrnjPfZVu4/Q=;
        b=zHzmk9UlZEdKk6kSWG5gwvOLwExyIMirfTuN4MqNrX7F1p5IHM3qQLdVZFNMKKfRlr
         3SYyCufuKywI6oEpphxr2XHoHBmfWvvFXOMte+JgLDkjoG7Ya8bIDTNmCDVtUFGW7owO
         ADFwnQ3b73kdq+N8tOc7Eem1dzb3rx4dM4Qomf0TSBcCfl90wjXVf2Q4GsWb8cyYoAQP
         6pb1YKJQgNFUI/uCxX5GDJGWzT0ovhSyr6xdsjQNIaMSpeRdeNnl6ERSd7cK4EhERquX
         RTC8u3WI70Lcd9PB8hrBiJwNFsoYdmUagAjvMR8hGzpbt6Mwh+3Mop33x0y8jtnMjXg/
         9M1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760207; x=1797365007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H6XFEmSgt15eUPBqWhLVWKWIvMlqFa2VrnjPfZVu4/Q=;
        b=NC43JKTigsdhkyNl5NUKIXcwBvhMey8n/6drMjKEK/E6JVsmppFd3PBYgHz/6VfZ0z
         N1rtf+kGDVqppnGqk5ej9HzR2Q2NYR/NF+zqVkm0/5Iz4k7jEbk7FXF2BUi3H8RXRC5z
         Z7LTXsXpPG/R+sIDvziJVMpfjpx+pTUbql3r9tpXyWiXMGdwqRPGq/oelJHWgU2kSL3+
         nZBVLtmKuiCq03oiZ/aBD/zKK6QHr6UtuPGBI/pFIA4Q57dArffeRNDwSwSqq79rxhrv
         UukjKggaym40/quemev2Z2O1pd5uYhes694NLSh1+gEO5LNgFPFwFgAelyOVvbzeK27f
         O/wg==
X-Forwarded-Encrypted: i=1; AL+hErF8bFQLPkXVn7gTK/Y9CYmHE2Io16OM0eg8cbA54pHgB2/hJlkgyM4Xn1q01tGOEJnMMMrkY6hLkro2/TE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bC5YTu1OtF61m0jbFj2miaROw/3KSh4fJGvLzWjzy29k/AxaA
	xaNzTe2yo6wLHOVrz6y3T5lwnrnMRKIiU/uDFrQgVqiy7zFEie2qi1KhmH+UmBHFHcBl0ZKFyt2
	DeX9h/44etUYUYJzuuxr2RCJ8SkavkIs=
X-Gm-Gg: AZFdTZfcfTxjtgcQObocTgOlax3wEOwUBOA8ZH12GdVeLyCBeaRXrR5AekP9aS6vSjP
	3uQv3UWy04vCMsvYZtw3C9FAbbNnxMZwmF1oP4qGU4Khf/oORw50jBCyu+KX13ZoZcGKPux0bz0
	G0/YP/0NBttmNgA142B+0JfT52vwAVGa9braZ7SSfOmGCyXQ7jsRXHsHkIwLxf7XDkzt3LbCXO2
	S4lULkCbNXqb8Hq1sey0DspL7pg33ZTTg8DSYbmSzQx6PsfMfEH6K5Gazvk5FTdPZj6pgaO2x+d
	MlAgi8RWlsZGfUe59JtUbe4UlIq/WuZ14DPSKwjmGMD1oP1VXGHQ7Ps6Qlpp5R149EMLSMkyr0n
	KxbQ7yUufjUj8RroTDGx3CL/Y57LutsqmD2REB0gu+I9MU/hB1HLTMf38osioUodYrjg0L2IRvu
	/cZxju4z/a32CFgiLkoyCqMddnrqR3
X-Received: by 2002:a05:7022:b047:10b0:14a:8df8:56c5 with SMTP id
 a92af1059eb24-1b5fe846b10mr199337c88.26.1796760206780; Tue, 08 Dec 2026
 12:03:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208174049.1624612-1-zhenwenliang@google.com>
In-Reply-To: <20261208174049.1624612-1-zhenwenliang@google.com>
From: Mateusz Guzik <mjguzik@gmail.com>
Date: Tue, 8 Dec 2026 21:03:14 +0100
X-Gm-Features: Aa3M54q4lenqdz785hr4mmUREDQVBhZIPh9WT4fGdG-wmHo4ecoQ4knBPgHG0mE
Message-ID: <CAGudoHEkzy0iqtgRtJv0hhCx8G2YQVD5RSJPveNDP4kHQCO7RQ@mail.gmail.com>
Subject: Re: [PATCH v2] fs: order the i_readcount increment before the
 break_lease() check
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, linux-kernel@vger.kernel.org, 
	Alexander Aring <alex.aring@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Reviewed-by: Mateusz Guzik <mjguzik@gmail.com>

On Tue, Dec 8, 2026 at 6:40=E2=80=AFPM Zhenwen Liang <zhenwenliang@google.c=
om> wrote:
>
> A read-only open increments i_readcount and then calls break_lease(),
> which returns before its smp_mb() when the inode has no lock context;
> that check is an acquire load, which orders only later accesses, not the
> earlier increment. So on weakly ordered CPUs a racing
> generic_add_lease() can miss the new reader while the opener misses the
> new context: a write lease is granted although a read-only open is in
> progress. The lease side is already ordered by its smp_mb().
>
> The window is narrow: the first lease or lock on the inode, a read-only
> open on a built-in filesystem, and no barrier from LSM or fanotify hooks
> (not audited). Add smp_mb__after_atomic() after the increment.
>
> The problem was found, and this patch prepared, with the help of a
> formal analysis tool we are developing that uses AI assistance; I have
> reviewed the analysis and the patch.
>
> Fixes: 087adb4f0f91 ("vfs: dodge smp_mb in break_lease and break_deleg in=
 the common case")
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> ---
> v2: add comments in generic_add_lease() on the barrier pairing and on
> why writers need no barrier, as suggested by Mateusz Guzik.
> v1: https://lore.kernel.org/r/20261205132700.3482493-1-zhenwenliang@googl=
e.com/
>
> Reproduced on Linux 7.0.0-1018-gcp (Google Axion, Neoverse-V2, 4 CPUs) wi=
th
> a userspace test on tmpfs: F_SETLEASE(F_WRLCK) succeeded while an O_RDONL=
Y
> fd stayed open, 277 times in 1,581,000 attempts. Not tested with the fix
> applied (the test machine cannot boot a patched kernel).
>
>  fs/locks.c | 3 +++
>  fs/open.c  | 2 ++
>  2 files changed, 5 insertions(+)
>
> diff --git a/fs/locks.c b/fs/locks.c
> index 6e4ff7f..9a32eec 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c
> @@ -1977,6 +1977,9 @@ generic_add_lease(struct file *filp, int arg, struc=
t file_lease **flp, void **pr
>          *
>          * We also add a barrier here to ensure that the insertion of the=
 lock
>          * precedes these checks.
> +        * Pairs with smp_mb__after_atomic() in do_dentry_open() for read=
ers.
> +        * Writers need no barrier there: atomic_inc_unless_negative() in
> +        * get_write_access() is fully ordered on success.
>          */
>         smp_mb();
>         error =3D lease->fl_lmops->lm_open_conflict(filp, arg);
> diff --git a/fs/open.c b/fs/open.c
> index bb484b0..f3a7596 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -957,6 +957,8 @@ static int do_dentry_open(struct file *f,
>
>         if ((f->f_mode & (FMODE_READ | FMODE_WRITE)) =3D=3D FMODE_READ) {
>                 i_readcount_inc(inode);
> +               /* Order before break_lease(); pairs with generic_add_lea=
se() */
> +               smp_mb__after_atomic();
>         } else if (f->f_mode & FMODE_WRITE && !special_file(inode->i_mode=
)) {
>                 error =3D file_get_write_access(f);
>                 if (unlikely(error))
