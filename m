Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797962869;
	b=lSts9C8aEjtf1bDCES3fBe/Eiw2gZ54SR1mZZPKw04iyoNio95VuX4YQcOMCDAxp7ifI
	 KC1EkXBl5lHJFluU8qr2+Hc943MFhW5ZiY3SwJQVPr6XVSg9EjChcxZgOMs2qghHpbYQ6
	 /KpnveIFa7TyPnjyRa/6hyw2E1Z//y9YGMqESxxOQJW3PGj8JRMSOe9EubB02vt3Xf4lv
	 XpPZgJd6JPrduuEnFNZjIsRI/rMoX5QPhjF572Gw0smeMiSoVHoH6YGyCwYmVqBLcfkzB
	 UeF+gWJlP+T8NaAp3nMpto5sVd9w4pqzqaVp9jHBlqeuC3ayI79hDGMHaBKRPpkFNTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=woj+TeEVrF4O3hpntqSgl1YjlYNi4UDwUXzhCaXQCHM=;
	b=vFZD0MgdEuOUTGitP5MYFllixN+Jae6mJHqZV1Mr1le5XD8Or8igX/JcrY01hJXvuBZV
	 uS33aBA1/1Pnpv/F6Uj0aQEgEE7+7kzt6nc0q02ucZgg6TuCPo6mxuGbNDZGEAeVYt0QN
	 6j51YCj4kYjgzE+qtzvq6mG7NALDK00xXADWgmI33en06AwsArEqHtm/MBkiqRrVXEWoA
	 JeGlZllLz4C9GMbBiaLukv3CjAPzPJxmUaKRnCa8gHLTToh2KiiGopPbbOdhdES1swiP8
	 xQ//DaOno0PNbktE6xgyVkysEG15iRlyN5nF6aNExjOKIT0sfVwiBKP9SqCzwyXOdJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSdquRzQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FAE4606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FAE4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSdquRzQ
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7db23484485so285044137.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:07:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797962868; cv=none;
        d=google.com; s=arc-20260327;
        b=rrDl2CS7QSAXBDFBm/zxOixeSKQj3wkymFTsm9fRAy2mVz4PIb7SEp4fBQSzo8qj6H
         c+FwlTIaqb5+5KlGoIp/oONezdQveT+oKUvSc6//yCzTfWEYGxWTtILky29jPGHFa34l
         HZ8ADG2jHamdFohDH08u0lvNTnpJmTkjvauGivmXzxGEe5sijcbIrbzF7Q5V1CGg93DU
         gRWGMTUlUq5MCcn12GEMAXnC8zFSltsV0dT9wKIOLzOOqsC1pV6TZV2zYTCc3ie4PCs0
         qrtyqeWsWIFfnUtRheT9zbz1iefzLz8NvqojVRnj2SBre1p7sC1I1w2J8p/B0MKYY06K
         w3Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=woj+TeEVrF4O3hpntqSgl1YjlYNi4UDwUXzhCaXQCHM=;
        fh=1F02RNfuRXuYH/zDlYaVDeHRe/NA9x4+Bw/tnvDxsuI=;
        b=AcjjnkPGcS8ogzIA9PBQ4gJ0Y8o8UVcrh5hwjDsGqMSDmTx+WwDEDMZHjh83EEInpU
         hnd1TEgIHw4jG165DBrNGYeotEZ+TJPIEgdqsHDGiyNG0ImySPJusIjO6a/TlMeoHLKo
         gU0JJvqaKWIzShvjh+x3Jc/11iD2X3gE897w5HIsqwgNa54JsfLrH1QexWeY0WPAInNE
         /dVHaAdkvooP23ACnWZeYa2oj/+LYPwYba3glVJpyYkNeZ2ec2fPvCemer3OcSI3pnPA
         iEJH9zgJiGQ5OEs3WY3Pn9FKDBYDfOFz/C2JdJYa8k6UGbHrQXVv3wx4cetD8oaEx+7M
         78Pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962868; x=1798567668; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=woj+TeEVrF4O3hpntqSgl1YjlYNi4UDwUXzhCaXQCHM=;
        b=KSdquRzQt6p7eqsbUarWZUMrW+DAu02qi6KajkCRfmT80+GToTd24Dflqa7HvevPyY
         Xkt2ydj37tLTXcG+MLv14Zo0FYIJvjzC0m5lxS5CvhoAoOGT0xtS3gplAsDmpLd3DhiH
         wIFYtUN/PMQ6Urks9Uuo71/j2ojv+asF4+og0UQdjtGfZgAyIKOCV3BBX9V+b62ghBa4
         khE52F5bsmIE6qSNPJ3wHkdiRmNQQZS3bh7QYvpWfNopjhjWbdWQ+QLtZkUEBOnnYSx+
         s+RpD9s5wEzJNKW+CxzhmmyM6mcSWqnP33ujM79K5h+F6kkqxxdPaKUpCIBm2MD9cj6G
         jtUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962868; x=1798567668;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=woj+TeEVrF4O3hpntqSgl1YjlYNi4UDwUXzhCaXQCHM=;
        b=zYV+1hu6wD2r2EGA3m6yqZeVfLJUJunCT/2Hpn3tKpvVAtcVBccks6jOn98rRFeHLy
         tzlYHOuHCBnmLxy7cYDIpflb/dqg1lbkV6RHYUedcImCBo90ImCCsABtkQp1hux9q2KA
         gX+kwyFx2b++1MYv1f93mXiYyH6YaEzyZiniNCNah7hxKsEsSp4tgvht97XYiDKXw8oh
         qRYuwF7NdcbKCm3l87/Cledd3KiEEWMy9gibsKu494t0rNl9n4C0iR7nVcs+rKjV6snU
         WakX8h53fGkQW58vnldI9WC/R0xVMvsWI+MkEL/uUELUchFhXNUpuI6RBrPvHjpNSjTp
         btew==
X-Forwarded-Encrypted: i=1; AL+hErE4YzBtqpxTKME29R14L9/XdTMuPSgzCmc3sux9c19yd1RDJ6X0zW2BNPa76E1VcCnobVt7kc/eO1vph0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtufIuGQk3YfFvKq4INxL607SydzBsgclBUcZFc4otYTdkUkLO
	kvEFWVtOBYrHibhCZVtU4X1KMXUZBJVr9lEvFEVX6tTz1h9rVh8Koe5gRirrcKnfkL4MgEBZ3pz
	fuCCo2dmZ+rRP4gUfIPOAfw+fTVjmy6M=
X-Gm-Gg: AZFdTZfls3ibTrGTv1/2Gt+ZfQedtLbrkncT5zUyHSLLfagQP98jaxUltybwI8ktxhr
	vVe3hSkH4/vfiw5KDpBA9aQkFwogYpr/GeKyaMu22U7LMVnpSZ34IibW0IZ3h8hyNFrIgV7g0XR
	ucJmpS1aNrGkvEyk7XgqL5rKOpoBlbWriKhS7O58YeiLxMPZaJSsmId4My4KZrmq2vaoh2Kw3Fy
	WF9rD9U0vSwbY9KxkkO2b93NmoTY/ONIeLhfmYuvQi6g2R2IYqjgaC8hu9H68ReBO+SNXBzCTdz
	lQB8kjHnvkv2e6/LdluiXKwf9y3bpF4SvDmA2oPZiHNa5MdGBDgZ+WxgXKyLBrNHYNcQ/J+kxjk
	fSD2vEKEpa99DpxKBNfnUQwyP2v77mCdN4aOVxnvHjNp2XQSscCaVRY+uOyRrwUou/jmGvD6rt6
	wLBG+yi9YEydqCHA==
X-Received: by 2002:a05:6102:41a6:b0:7db:6b:d0e5 with SMTP id
 ada2fe7eead31-7ddc0092c06mr1123197137.31.1797962868060; Tue, 22 Dec 2026
 10:07:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev> <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
 <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev> <CAO9r8zP6ibRdzndW5HFm+i48Jekskh8rcQ1aDMG+J9bqQXTNRw@mail.gmail.com>
 <347652fc-1c80-46a3-b9b3-06e98a2bd865@linux.dev>
In-Reply-To: <347652fc-1c80-46a3-b9b3-06e98a2bd865@linux.dev>
From: Kairui Song <ryncsn@gmail.com>
Date: Wed, 23 Dec 2026 02:07:10 +0800
X-Gm-Features: Aa3M54rfwJ_UWSinSgxGEX1iVjAaKed8qk6ttt9lfm4LJMubKq2wOeuxAFQvQrA
Message-ID: <CAMgjq7CBsA5U7tvnpNHwa+FAjiDTQY7mtuigACsgdKW9wPzoag@mail.gmail.com>
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Yosry Ahmed <yosry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, 
	shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 1:49=E2=80=AFAM Usama Arif <usama.arif@linux.dev> w=
rote:
> On 18/12/2026 07:56, Yosry Ahmed wrote:
> >>>>> zswap_pool_reached_full is transient, unlike the rest of the items =
we
> >>>>> check here. It could be a sign that zswap is heavily used, and even=
 if
> >>>>> it goes below the limit it may hit it again soon, but it's all very
> >>>>> hand wavy tbh.
> >>>>>
> >>>>
> >>>> It's transient, but while it's set zswap_store() rejects every folio
> >>>> until usage drops to the accept threshold, so those folios go to the
> >>>> device at swapout, and shrink_worker writes back stored entries at t=
he
> >>>> same time. The flag can stay set after usage drops, but only until t=
he
> >>>> next store rechecks it. In a VM with the pool always full, a cgroup
> >>>> writing 192M to swap needed 244 write requests with free-first and
> >>>> 19,623 without this check. With a small pool that fills and drains,
> >>>> the check removed a third to a half of the extra requests.
> >>>
> >>> But do we often hit the pool limit in practice? I wonder if we should
> >>> just only check the shrinker.
> >>>
> >>
> >> Not often: on a given day about 0.4% of our zswap hosts hit it. But
> >> the ones that do usually hit it thousands of times a day, across a mix
> >> of workloads, and about half of their device swap writes happen while
> >> the pool is full. They run with the shrinker off, so a shrinker-only
> >> check would put those writes in nonfull clusters, which is what
> >> 2ec6ad932675 avoids. That's the 244 vs 19,623 write requests case from
> >> my last mail, so I'd rather keep it, but I can drop it if you feel
> >> strongly.
> >
> > Yeah let's keep it if we have data to back it up. I thought you just
> > included that check for completeness.
> >
> >>>>> I am generally not a big fan of this heuristic, but IIUC this is ju=
st
> >>>>> temporary until vswap lands, so it's probably fine, as long as we c=
ome
> >>>>> up with something reasonable and not too tailed for a specific
> >>>>> situation.
> >>>>
> >>>> Yes, it's meant to hold until vswap. Once that lands, we won't need
> >>>> this.
> >>>>
> >>>> Until then, hosts that only use zswap regress memory usage as soon a=
s
> >>>> they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result in
> >>>> increased memory usage of ~180M without this patch within 2 hours
> >>>> of running one of Meta's big workloads.
> >>>
> >>> I was gonna say let's revert 2ec6ad932675 instead, but apparently tha=
t
> >>> fixes a regression from 9a42aed48421, so we'd need to revert both. No=
t
> >>> sure how people would feel about that.
> >>
> >> Yes, as Alex said, reverting both wouldn't help zswap: before 9a42aed4=
8421
> >> every device was free-first, which is what 2ec6ad932675 gives non-sync=
hronous
> >> devices now, and it would bring back the zram mTHP swapout fallbacks
> >> that 9a42aed48421 reduced. Reverting only 2ec6ad932675 brings back
> >> Alexandre's regression for disk swap. zswap needs nonfull-first for
> >> the folios it keeps, on a device that stays free-first for the ones it
> >> writes.
> >
> > Yeah, it seems like we are stuck between a rock and a hard place, and
> > the heuristic is probably the easiest way out of it. So I am not
> > objecting to that.
> >
> > I am curious though, when did all of this start? The swap table
> > rework? Or were we always doing something similar and it's just that
> > new workloads started hitting that problem?
>
> The swap table rework. Before 6.18, swap_map and the swap cgroup array
> were allocated for the whole device at swapon, so slot placement
> didn't matter. Now the tables are per cluster and freed only when the
> cluster is empty, so spreading slots costs memory: a fully populated
> 256G swapfile needs 640M of tables, against 192M for the old arrays.
>
> 9a42aed48421 made allocation nonfull-first in the same release, so
> free-first and per-cluster tables didn't meet until 2ec6ad932675.

Hmm so if we shrink the metadata down to ~1 byte per slot then we are
also good? I have a series for that (discussed about that many
times... plus the recent objcg_map) but considering the load of
ongoing works in swap I deferred that swap table shrinking series on
propose to avoid more conflict, and pushed on other parts first.

But anyway, having a smarter swap_prefer_free_cluster looks good to me
at the moment, we can always simplify it later.
