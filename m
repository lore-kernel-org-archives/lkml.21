Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796339050;
	b=YWvuL6BjkJ/7t0Tiv2ox8jv949twd13Zu53nIZI8FTxgJwcFxGCHfuvyX+YPMDoeYcsD
	 tCOTAUtTuFtpWmUZUHEP0C40XthCX57Ym2ynEO4PdsvOawcnDRYzwIZZk8DXF6DR2KjH2
	 YYEd2BDzgjXbBCMW6vExG0F7jxP3m08cav7ncdRl78C11CGbc4P7NRyB97Qsix5hgtZ6F
	 WtouqDr3pQyvVWfqjfPL7XCk05ffY8nDUzzM/fOdg88MP7Y6EFGHpEi9Dj9Bhm3RoOo23
	 fzHvgyhOFnq74mDXN0VrW9JRBeb+M0g8kejt/OH8VS5gXTTH6Kr2FqESPyI697My59w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Vnbmc4VjAU1eoy6CQvZTiT+ZHSO/R3n84QD3WbSiQac=;
	b=llhTHhzU4W3NQ1byEWJZWvUJlI0hEKrqzfakCQwQqb16IAdTNlU5cYndmUISUXE4MsoM
	 tVofVM6CibXBmAbxoWJcNBHMMpple71nlG3+QMvugRhe3aUVFyw/35CfnC8O+Fp9u58iF
	 LHppEhe6Fr38vCx9pyJjPyWV18LF8A3NP4Uupzzz5W2sKKnsvVu42YLWPGzr6ctwdV7pG
	 xU6K2Y9Itx4aIpcQpYSoswvGgtTsdxjdBKL+PL17lGL/Yw616rgDdSnNffB/cLx0fnHh2
	 HepBJktergfdXJbuxFvpboqbDhjLErX/almZLi/Um44rnB4GoGNTZhncVubWj2WLHoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="QfqCSsV/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B68606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B68606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QfqCSsV/
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55c7445cf85so44121cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:04:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796339048; cv=none;
        d=google.com; s=arc-20260327;
        b=mOJ9I+nD0QqmvdO2AA3N0cLCgvusvxgMPxOhAfF/oPqOnn2Eir3P/+timbIhde5oMU
         Cxhw+yHC0DRcOEdr0oRWlEZW+uTOnw3DVhC7gV7HYXWpFee9fHj/i9a1NasWf7V7nzA1
         8sWQGTErdA8uFHeKJEMr5DN679+E5xtsK4hpgh/7xQurG0JIBZsFWtSQezEu+oRTodGU
         HEeG9wQfOCInI6BFPWZtWJC8tAujjxInObfHB2SsBJbltPuSHuCKDTNkI+VfbFFFTpjf
         1wK7EJ5xxqKGquYiFg+7BIofQ5rMiGCCE78Pzd5qOiQCkpwKzeqoD0/LVZxtUkYpRDpR
         bTUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Vnbmc4VjAU1eoy6CQvZTiT+ZHSO/R3n84QD3WbSiQac=;
        fh=3VIqFZiL9PYdkxYAcMWNvYwDZ/ba0xgFN7TjbpLUPzA=;
        b=gNFmWLyL+jUN0s3+LfXN1RF4ahORk1nhCJpDRWZf7k4WGXZiPooCJwm4+lRSv20WBv
         j5Pnww8Jy55GC7CUjZuJPYX3/qM/zSTWOgc5ScLZjPQFsC+dlKnieEkdiWpdBweq8MSr
         ygoyQvE/7KRiDZREBYbQ+R1c9WbH/3crEDX05A+dtj8joB9p3dIODeu19yzFAkyxvlga
         EAKdeH1cMzkZLuX9+MGJw4ulekDYww7er8ZqXNa/xvqZYhkY+Yw/WV6Ee9jLbLOB+cCI
         ZIWLQFPufLcXTZbkuAjXFpOO9Pr9OJv69yWTaub56SFxSVVRvSIwXpE6JRzSB0uXiiQk
         DGbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796339048; x=1796943848; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vnbmc4VjAU1eoy6CQvZTiT+ZHSO/R3n84QD3WbSiQac=;
        b=QfqCSsV/tW9qEG3kBGbVqh6Dfl+BbpL7kigE0LTBUMKbaLIGtrYf0zk3+pJPFVficJ
         +w8er39wvQrdA+HhkhQWExWukLmZn03RWwlBwOAMyBXZtj/9yG2QuqW+PGPY5RrRNWkY
         1pKP0xLIbccsHvhdNgYl9NTERD1kuZ9SzQtvUItrCjVapvKhm+/KkJU1lrXX3Hhwcw+K
         s1z24ztMXPqwro8WMN+tyWmg8GZMU5UBYt7LXZVFc0IVaKMxiZ+T5cIhFxY8yyyUZiWC
         j61PXP6U7YeY4vFIXU515gPENXBNf5BGF3/CwUrsDpQltMlkCxU8bxXwM/kKlx4EcppE
         VBjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339048; x=1796943848;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vnbmc4VjAU1eoy6CQvZTiT+ZHSO/R3n84QD3WbSiQac=;
        b=Obd26vZae+QKUaHLeCEcM4JI9IhhDyfZlV3SMe1TDqxiaNS1zVmBcthjzjFO/uenL+
         KnzhVdt9gAnBqjfg3bpG+UGxDktGfatHIQYEWHvG/JTbsob4xPnSozNuHLf1wr/HBr7m
         5Ar8ep9Y9kK6eE0TBBFj+oqq00XasX4SswfjwseCBaB+9M1RiBJDE8MPSpoSzdXQk79l
         pu7YO3kKTokx26U+rKwwHpmdFt2sjx8iQejbOKX/x9DSv/JhObOxRLtWGpzFDEd8lPkk
         ejs2+gt3Mmla3UrmI7X/I8/amyO2YnzihO1DTHflGWnrM4K8T16TC3afgBJcRuFUc8OQ
         f3aA==
X-Forwarded-Encrypted: i=1; AL+hErF/BrZKUDjvi/ArYg0uS5CLDOxQtRApHqRcsmx8GK4HjuQchyaHjMX8exZtP4+sLVgiJoRVlKEY/N/LgJc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/E7TC4y6zkOrp2ENWSa8WByqv65WN77HapmrQet88yy7mEgMc
	TO3JfhdrVQeNxMYCGLSCagg0RhCyiBixBlCD7VXjxFE9/DPfS8IrmXnfs2xBPht2Epb0IVoH0Jz
	EXqi+AaPeeyjG9WArEcJu2AJxlwWVNsfqpUAs4WqJl02oArMAoJTjSpdfV7M=
X-Gm-Gg: AZFdTZcxfeE9O0OmyTyAKKf8yfL9dChtuklk3Ska//QitYIUTfs1hGAYbmpefquNYRs
	STqupVQt61RNDhHjgPHtMr5AIr3dyBpyH5twKmVDX16tovPHGMzCP6nurRceKyhLKK6tQbtRXnI
	yPYjyiyeJ7E74RWnzKS8r0BFkCz2Qb5KKSaNhMm097DcWwpWnf2JUwPiQXRzF8W3Inv3rBr32Tx
	aYWN3Z91kADcvr2VWwHe9AthfBJxQ2Ij+eCJAgQzx7WqVKgCnHjZqkg9yal64joDWkszS9MlBHD
	DL7M7MdRgRuIP7Mp///H7J56wOQXxOq+9AATK+3Eb2hSmd6ZO7QMAT82dHBTP02+QpIaJIxN67E
	Vm/M+jwFzRtNek052LxPC1JfK16UXqPyJdQjvTdgYnm2huRAj8Gsw9O6Zbt7tV01RJNVK
X-Received: by 2002:a05:622a:c09:b0:55e:36f7:edc3 with SMTP id
 d75a77b69052e-55e36f7ef33mr1462731cf.30.1796339047645; Thu, 03 Dec 2026
 15:04:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261103070407.1211071-1-robertpang@google.com> <axGGeIf7cRdA8eAT@studio.local>
In-Reply-To: <axGGeIf7cRdA8eAT@studio.local>
From: Robert Pang <robertpang@google.com>
Date: Thu, 3 Dec 2026 15:03:56 -0800
X-Gm-Features: Aa3M54rk6LaH7D64k2iRXlVFnZtcgTM0ZvagILSTIbJN2qCAl-A4JMDx189py38
Message-ID: <CAJhEC04w6tODJ4ddVSmvHijkrkzFQ9_o2GFqeWaqLpkqUauq6g@mail.gmail.com>
Subject: Re: [PATCH] bcache: fix available bucket accounting in bucket allocation
To: Coly Li <colyli@fygo.io>
Cc: kent.overstreet@linux.dev, linux-bcache@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Coly

Thank you for your review. Please see my comments and question below.

On Thu, Dec 3, 2026 at 7:15=E2=80=AFAM Coly Li <colyli@fygo.io> wrote:
>
> Hi Robert,
>
> NACK this patch. Let me explain inline.
>
> On Mon, Nov 02, 2026 at 11:04:06PM +0800, Robert Pang wrote:
> > In bch_bucket_alloc(), a cache set's avail_nbuckets is decremented when=
ever a
> > bucket is allocated, assuming that the bucket becomes unavailable once
> > allocated. However, when a bucket is allocated but the GC mark is unset=
 or
> > reclaimable, it is available still. This false counter decrement leads =
to an
> > inflated in-use measurement, which triggers cache bypasses once CUTOFF_=
CACHE_ADD
> > is reached, persisting until the next garbage collection cycle.
> >
> > Fix this by ensuring avail_nbuckets is only decremented when the alloca=
ted
> > bucket is already marked and not in the GC_MARK_RECLAIMABLE state.
> >
> > Signed-off-by: Robert Pang <robertpang@google.com>
> > ---
> >  drivers/md/bcache/alloc.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/md/bcache/alloc.c b/drivers/md/bcache/alloc.c
> > index 3ec240ec685d..2d0cb9b414ac 100644
> > --- a/drivers/md/bcache/alloc.c
> > +++ b/drivers/md/bcache/alloc.c
> > @@ -446,7 +446,8 @@ long bch_bucket_alloc(struct cache *ca, unsigned in=
t reserve, bool wait)
> >               b->prio =3D INITIAL_PRIO;
> >       }
> >
> > -     if (ca->set->avail_nbuckets > 0) {
> > +     if (ca->set->avail_nbuckets > 0 &&
> > +         GC_MARK(b) && GC_MARK(b) !=3D GC_MARK_RECLAIMABLE) {
>               ca->set->avail_nbuckets--;
>               bch_update_bucket_in_use(ca->set, &ca->set->gc_stats);
>       }
>
> An allocated bucket can still have GC_MARK(b) as GC_MARK_RECLAIMABLE.
> Because current bcache code permits a bucket to be reused (if b->pin
> is 0) before gc thread finishes whole garbage collection procedure.
> In this case, the condition
>         'GC_MARK(b) && GC_MARK(b) !=3D GC_MARK_RECLAIMABLE)'
> will be false, so a bucket allocated but avail_nbuckets counter isn't
> decreased.

I've been digging into the bcache allocation path and noticed we don't
have any explicit documentation on avail_nbuckets in bcache.h.

To map out its actual behavior, I traced how the field is handled
across different functions. Below, I see it is reset and rebuilt like
this:

bch_btree_gc_finish():

c->avail_nbuckets =3D 0;
for_each_bucket(b, ca) {
  if (atomic_read(&b->pin))
    continue;

  BUG_ON(!GC_MARK(b) && GC_SECTORS_USED(b));
  if (!GC_MARK(b) || GC_MARK(b) =3D=3D GC_MARK_RECLAIMABLE)
    c->avail_nbuckets++;
}

And below, it is used to calculate dirty buckets:

__update_writeback_rate():

int64_t dirty_buckets =3D c->nbuckets - c->avail_nbuckets;

Looking at these two pieces together, my takeaway is that
avail_nbuckets is meant to track buckets that are materially
available=E2=80=94meaning both completely free buckets (!GC_MARK) and those
that are allocated but reclaimable (not dirty and not holding
metadata).

The issue I'm seeing is that the way we decrement avail_nbuckets in
bch_bucket_alloc() can drift and get out of sync with this definition.
I wanted to run my analysis by you. Does this interpretation of
avail_nbuckets and therefore the proposed patch match its intent?

> >               ca->set->avail_nbuckets--;
> >               bch_update_bucket_in_use(ca->set, &ca->set->gc_stats);
> >       }

Best regards
Robert Pang
