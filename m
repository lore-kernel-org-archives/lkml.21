Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796479337;
	b=AzbKtCj+gLmfIGE5KUM2SbErtw5GRs0GOhDI+B5BbggxykastD0AUmqHjpsVphltAc3N
	 TAWpUcE/vNYo8pvLlYL9D5/rnrcqqojUOmE9jOhIl5xe9z6u+vXsa1igxfwMeTDbb3KmA
	 0OTjajNnksIQjuP15LPEqKr5CHIWzJoehSbZlDycuEltYIdVJJ/Iz4UIZw6kRFZVkOW7G
	 W7qaZp5sWTf9/QRfT9xPAkttZ4oRIZDBxszm5g4jP5TNfr6QQOGg7nWfnXGkAchJevrPh
	 7ppeMViPJncnWCnIJXLUla8I4ZsMqiFk0+6mHe023fQfN3UvpIUnmzRTDpeQPj+887w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479337;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=12Xj2ZKoqzhpWLIahHMHoCectfaP4Qc89Fe+3whwA2w=;
	b=m+z466vIiomiEoB1sGG5gYNPF/Tjq/ezaltvVvFJvWLcofD0HhpH7++U+WA7qnyKWseV
	 Go9SA5cozuv+MO+Dk/VF4lOs1F5REqkKyc1UVtTI4lMJAOrFniuAoCg6EYCj+E48Cm1Lj
	 z+0mcR5EwWns3oCtj+yQBzgx+36CI3Q69xxbUQ2PHnEy4hBapwsI0IfRxBZmN5cvQDab+
	 nHw58hv/2IaroxVwfhp+hjQtVfjpNlgyhCe60g7dMUOirVgQu/1I96B5avmONC3Hft4s6
	 bAnoO8NPcXd3DJD1P1kptRA3QXD1AslXuTZzCj8YkSwPU8WvZCe07XABcqsbs3LiNdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CzPdskRD;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=o2WVLoQg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCBF606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBCBF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CzPdskRD;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=o2WVLoQg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796479332;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=12Xj2ZKoqzhpWLIahHMHoCectfaP4Qc89Fe+3whwA2w=;
	b=CzPdskRDFEQzsg/si8HMwdIIXEPKU68bvXW53KtkEZfsV/bSBitCDlvqGNqWI+ZHZgIrnY
	3y15HG3n6EUigWUHLqa7zxAlG6px9aL0BIVYmMkDCncYC/o3Z2PBfL02O5AM7U3mQb7cAV
	h0/A5tDjBdwwJYIPIH1KEh4Z5Es8itU=
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-632-iRh7xgroOVCzoU7GTCaoUg-1; Sat, 5 Dec 2026 14:02:00 +0000
X-MC-Unique: iRh7xgroOVCzoU7GTCaoUg-1
X-Mimecast-MFC-AGG-ID: iRh7xgroOVCzoU7GTCaoUg_1796479315
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b37869f851so25052167b3.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 06:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796479315; cv=none;
        d=google.com; s=arc-20260327;
        b=IcnTBFupAMXCIvMO6U04DxQEEmGOrE8PdQVu7k30zccXPFvsY5iY/3cMEq799LygZX
         w2IsO5aLuC3GeNjyUvfUE8wLFp7/6JLFAVD4U4JeohvePWs+zqiwKyoqYiI8u2J4tQKh
         0ks/YORuWQT7g327ufhwM+hh12P3P9XU14VhxwAsvh1LPdlBkbKNLOzb/Z7pFO9RyO3U
         yZUPXsJRkSONt2hlYJ/XB4RQS7WJ31J1aD//KefzHuRGvqpJlLeSeEOJ16rkxm92LRsh
         a5tHKwFM7N4fb3Xcj8RNfkPYtgr8K46xFpl9O0x4P3apRR9m+b5QNMWMKQVLuQ+NS9Rl
         OXiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=12Xj2ZKoqzhpWLIahHMHoCectfaP4Qc89Fe+3whwA2w=;
        fh=W82uSUYIhFEE1wT8JLz9mVBcSvoJYQkn5PY1rb0OAcc=;
        b=UnDXLqr/Y6FtGcEWI0ndYOFYZVYsik6d0+XyxoHFChxjxbvpVxiEdK9fdthr61OxMT
         9tXanETu1YWuvU9fnpW3cnkQCQkLoGqAjPUhNVo/LSYDrzHdgO5iZBHO4K7sEG8yoBYv
         YXjERlxFeZflfqK5IJ9Rf/OUXequ6CdE2Boj9YQ16AnKPYEELTBGYeBHrP57QvT37ywe
         RF39J0YGeQOJU1ZlO+nRj9ytzcqEC+iD8wSNAwaQ7VOy+iN/5bItgLdiBtrJxT7Ft2iy
         xPruCUNdEJB6m6/UaxeL9wvFOp86tsYUOpKeSRcvmgXuZBtncil1ko2udmATzcdc6jTQ
         FFEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796479315; x=1797084115; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=12Xj2ZKoqzhpWLIahHMHoCectfaP4Qc89Fe+3whwA2w=;
        b=o2WVLoQg80KIgyAndERK5WYCRy4t69Q7Qxml85FxVLacYsKT/eqXeI/mpXebU/gu06
         yeS1hiAJ/XBv9U7qOfVGjKM4vEpj98xsMGUfO/TfqaDzxdCaYAxC7lPIZgfgtt7E848k
         ZWd6DqyYoMspFifTnxupVJx42f6VfqhDt8SSjLKMNSYyKA2rfo3upcniht4LpP37qHdK
         ugNY4fsBbjXHytr6mDD28hks6uGe3aflUF9b03Md7tdNb+6pbA1Pqxu4wxc9Y1+v+zfR
         1SauLz1GVKjDijduUAek8E7RQIqWJKO45lokqInS4EbUbBVdq9v+GxUft802oeHevOWP
         yaGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796479315; x=1797084115;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=12Xj2ZKoqzhpWLIahHMHoCectfaP4Qc89Fe+3whwA2w=;
        b=N2wkuRTjoDSM68DyDOO3ouo4hYnFntl1kfLCn/eRlhPLQnPUIZpzBw2Kb5c7Lc0ACI
         lpN9OQtnV6oBEUGnTHed8zyaE3TZqQK3ly/e/VHZETqBibdkt0GrhD571IInulG97nFr
         AUzJT+v55EL5xTIlamU+1nAQvsPmGjMNhwH1lO08aG8ri9yAkNWYNDkBI0cV93L6E1B5
         vdKcWNaQvHdDBCb5xRIjm9TadzjEbfIMakJ45BsiKDs4CltGfmsKReADyH161HScB9lk
         +rjwE/6vpFmGXFmzHe8KJRw3ck8VqZoDRgZUzs0kJ1Qgm7Vezlpm7Wj+fohmFEXfhDNU
         PSTw==
X-Forwarded-Encrypted: i=1; AL+hErEADLFG0E4h4Hp+O6phEv3jFPY9wH061o2Lyz1uiUul2QTvkmUTYNZwW+jfA3POOwjmHGHekCyFx8BeW6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoYShARCwBPn/9NokH4Xam95HrqLPZfN+07XZpq0waKEohWca3
	4eEKLxEHNJuzXbMPCQVcr2+E4WQVcjDCPmybWzAZH7U75Nl3L/4YDIf3MJORgtyJsDG7C2ThT47
	5v2v+UNmGQ9WP6mjWSdQxi8GPBwSgoH4OrCux7xPYaSH0bB0YhG0b9qCCAw0noJMTBv1OTz08mO
	irfcLlvoQpc7n7h06VuGDqQ/XkOS8dSM5TAl0EMpuf
X-Gm-Gg: AZFdTZdsYV3s4ArPcc08rnfakTSmhio+87CBeAFbL/J3iqC9MSaOwx7nT3NT6HYVquM
	d5OkmfdYJ+ANDnPw4/qWtYUTRHQsm9pZ5+CvR8aGia6ODdxWRfYPlttXQaUIXD4XtpU2H3A+H3L
	CvQRJ5K3+vsF5LBFOu4CWe1gupmvJDly11vsgOcG0BMweMi2i8xgk0nZtb2QgapUTjF9eePIZTM
	WnisMqaMsWOdV6xNk703lLeD4pkL0fKF99tBJ6vJS9bLA==
X-Received: by 2002:a05:690c:680a:b0:8b5:6379:ea88 with SMTP id 00721157ae682-8b660d51352mr19839657b3.41.1796479315426;
        Sat, 05 Dec 2026 06:01:55 -0800 (PST)
X-Received: by 2002:a05:690c:680a:b0:8b5:6379:ea88 with SMTP id
 00721157ae682-8b660d51352mr19839477b3.41.1796479314902; Sat, 05 Dec 2026
 06:01:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179637501339.1425433.12125703467334955836@skku.edu>
In-Reply-To: <179637501339.1425433.12125703467334955836@skku.edu>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 5 Dec 2026 15:01:43 +0100
X-Gm-Features: Aa3M54ob8Gx58qiZB4_tMJ1IpMV3jriCH3OebiUU0ALpsUNTmt4rDgFSlhEr8Ag
Message-ID: <CAHc6FU5aPRJoYDOR+2S8a025_S2sOfY-Oqd5-s_rA9CYajNLng@mail.gmail.com>
Subject: Re: [PATCH v4] gfs2: validate log descriptor tag counts during replay
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: David Teigland <teigland@redhat.com>, Steven Whitehouse <swhiteho@redhat.com>, 
	sashiko-reviews@lists.linux.dev, gfs2@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 09:22, Kyuwon Cho <kyuwon.cho@skku.edu> wrote:
> Journal replay trusts ld_data1 as the number of metadata or journaled-data
> tags stored after a log descriptor. A corrupt journal can advertise more
> tags than fit in the descriptor block, making the replay scanners read
> beyond the buffer.
>
> Validate the format-specific tag capacity and the exact descriptor length
> before the replay-pass check. Besides protecting the tag scan in pass 1,
> this prevents pass 0 from advancing with an invalid or zero ld_length.
>
> Apply equivalent consistency checks to revoke descriptors. A zero revoke
> count underflows while scanning, and a count that does not match ld_length
> makes replay consume the wrong number of log blocks. Compute the number of
> revoke blocks without overflowing the rounded-up numerator so an on-disk
> count near U32_MAX cannot appear to fit in one block.
>
> Fixes: b3b94faa5fe5 ("[GFS2] The core of GFS2")
> Fixes: 18ec7d5c3f43 ("[GFS2] Make journaled data files identical to normal files on disk")
> Suggested-by: Andreas Gruenbacher <agruenba@redhat.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v4:
> - Use an overflow-free block-count formula and validate the revoke case near
>   U32_MAX. This addresses the Sashiko AI review:
>   https://lore.kernel.org/all/sashiko-outbox-249266@kernel.org/
> - Keep the revoke descriptor checks added in v3 at Andreas Gruenbacher's
>   suggestion.
>
> v3: https://lore.kernel.org/all/179636379461.1106205.14894674361180500595@skku.edu/
> v2: https://lore.kernel.org/all/179632380570.3852104.9882872917590234700@skku.edu/
> v1: https://lore.kernel.org/all/179620509057.2012504.1338760759852960966@skku.edu/
>
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>
> A reproducer is available on request.
>
>  fs/gfs2/log.c  |  2 +-
>  fs/gfs2/lops.c | 21 ++++++++++++++++++---
>  2 files changed, 19 insertions(+), 4 deletions(-)
>
> diff --git a/fs/gfs2/log.c b/fs/gfs2/log.c
> index d6876d2091c9..8dbebb432ac2 100644
> --- a/fs/gfs2/log.c
> +++ b/fs/gfs2/log.c
> @@ -58,7 +58,7 @@ unsigned int gfs2_struct2blk(struct gfs2_sbd *sdp, unsigned int nstruct)
>         if (nstruct > first) {
>                 /* Subsequent struct gfs2_meta_header blocks */
>                 second = sdp->sd_inptrs;
> -               blks += DIV_ROUND_UP(nstruct - first, second);
> +               blks += 1 + (nstruct - first - 1) / second;
>         }

gfs2_struct2blk() is awful in several ways. I've cleaned that up and
applied your patch on top.

>         return blks;
> diff --git a/fs/gfs2/lops.c b/fs/gfs2/lops.c
> index 657edd406dd1..e08d221f038c 100644
> --- a/fs/gfs2/lops.c
> +++ b/fs/gfs2/lops.c
> @@ -790,7 +790,12 @@ static int buf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
>         u64 blkno;
>         int error = 0;
>
> -       if (pass != 1 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_METADATA)
> +       if (be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_METADATA)
> +               return 0;
> +       if (blks > buf_limit(sdp) ||
> +           be32_to_cpu(ld->ld_length) != blks + 1)
> +               return -EIO;
> +       if (pass != 1)
>                 return 0;
>
>         gfs2_replay_incr_blk(jd, &start);
> @@ -925,7 +930,11 @@ static int revoke_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
>         int first = 1;
>         int error;
>
> -       if (pass != 0 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_REVOKE)
> +       if (be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_REVOKE)
> +               return 0;
> +       if (!revokes || blks != gfs2_struct2blk(sdp, revokes))
> +               return -EIO;
> +       if (pass != 0)
>                 return 0;
>
>         offset = sizeof(struct gfs2_log_descriptor);
> @@ -1000,13 +1009,19 @@ static int databuf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
>                                     __be64 *ptr, int pass)
>  {
>         struct gfs2_glock *gl = gfs2_inode_glock(jd->jd_inode);
> +       struct gfs2_sbd *sdp = GFS2_SB(jd->jd_inode);
>         unsigned int blks = be32_to_cpu(ld->ld_data1);
>         struct buffer_head *bh_log, *bh_ip;
>         u64 blkno;
>         u64 esc;
>         int error = 0;
>
> -       if (pass != 1 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_JDATA)
> +       if (be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_JDATA)
> +               return 0;
> +       if (blks > databuf_limit(sdp) ||
> +           be32_to_cpu(ld->ld_length) != blks + 1)
> +               return -EIO;
> +       if (pass != 1)
>                 return 0;
>
>         gfs2_replay_incr_blk(jd, &start);
>

Thanks,
Andreas
