Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796533144;
	b=swdP0oHKK1zJrIvaB+MycN02lUNBKiacxUx54S5R4MpTnMhs1v044RDqAO+z0rcwGVuZ
	 VIigNGUkEBRIGo35bDOWIYnE91TvofnVs6IoaKoxnWEnSgiM22sJjuq1ABM0+fu3v2Q7c
	 zusKswzY9Q6IUDUF0GD0i4uynVlI226CJJKXGqVAUrDNchmsqx6Ogq60TnL8dvp8LQawT
	 0FWwso4BBtrwgXdJ6xggzDWL6cLdHcEdV/U3qIPNRhTPCUsp+kXX7XcNFtbz3eV8P9cN8
	 gkD5NJsmizkkgOjZj01CUsiEgd/ZC5jF1SiJR/fluLYAniqa5Ow9N9P3c02IWYMDtoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796533144;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=weH916IXHdYDhupPKNsQADfS4NMmM7CJV2JyZYJM9fg=;
	b=ICPncfaCGqTngBDUDfP5Hun9pW0u/13RTBNacAIFxYzSdS+JSHavu43TKBCM7A3hIIy7
	 g9VBW3xy6JtZ+t1L3HjewehLTMs2PF34fdvOWe5mwN6Yfx8sDtyaHVvnf9pZKhydipirO
	 UV9ZO9sAGhabRFxH32dfP23G+UjNO2OKnJxJKVWU7V4Qbcq9PjpsZFpMnvESAjwH7mCyw
	 tPIC/fxyzteXIX83h9mzkTvbhK0L5pBqJfUpdxu5RmO/Q8LV4X3yo1LflNjbbNx948jIx
	 jLqfNvic29dFxfHuUNpQmqUgKQ91kaWAYJ3OIQ1JesQiXS4ygEAk6qFVGtCP1q+M20w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBKQ09u2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82FF606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 04:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBKQ09u2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FD771F0092B
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 04:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796533144;
	bh=weH916IXHdYDhupPKNsQADfS4NMmM7CJV2JyZYJM9fg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kBKQ09u2vP940y1cA7FOQv9/r0mTDWiuTHOYe85Sr3/lkmhA8+Lqi1sHRjbCGACBN
	 SMPrIXLlnSIqIER/nO/hAaYqovF/13d4GdGeT6mkcjIZPAzghyWUxcwmqiloMFGSg5
	 W2BIo2hWu1TY3zyKsA1+UvPY7I9yjYR9v/rlehGSFFaPrI9JJhd22X1+V06qjj1DhV
	 vC+K93mH5PoBgNrgSijdUVyXnNgTKkupa/vQ9yEPsKK0+TqTOAbCt2cxp1bHa8P3ip
	 kOqTVnnLS/HzE+VKk8wr8QlDxdalwwd4RWmiPUSf+WR1gFCGXPh2MFfwfJwEGH8AAr
	 xGf44IPIvHuaQ==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9495c633eb5so131993785a.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 20:59:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFFRoQzL1PKgEuxFW7J3T27cVONCugcpHHjms0Up0eRCM6Akh3UpR1B+31d0SikPhkQQhEItR3T1yrlWcU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fU8LOTbXsDIIazwEJi9OtWdqMIZ8W6Ol34oiEkJmZJDZ/7ZHC
	vp9RGTkQLavxJDNMXzYVJTYMvVBwepHv+XoBobdSjekNUJysET4zaalXGnDJEF0NvT4sag6am2C
	+EJDW1GVjOQAoONKqtN8NzK5BR4iWFAQ=
X-Received: by 2002:a05:620a:454c:b0:93e:c12c:fbcd with SMTP id
 af79cd13be357-94a82dfe0e6mr1056545085a.73.1796533143888; Sat, 05 Dec 2026
 20:59:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com> <axTcYGKlBli05jpe@google.com>
In-Reply-To: <axTcYGKlBli05jpe@google.com>
From: Barry Song <baohua@kernel.org>
Date: Sun, 6 Dec 2026 12:58:53 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
X-Gm-Features: Aa3M54pUfpbO6qUiU_eXv1IuJ8h-gqyPS3dXurklMvBa-5xX9jtKL2wul-sSL9E
Message-ID: <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Jens Axboe <axboe@kernel.dk>, linux-mm@kvack.org, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 11:55=E2=80=AFAM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> On (26/12/04 11:56), Hongfeng Chen wrote:
> [..]
> > @@ -106,7 +106,7 @@ static void zram_stat_add(struct zram *zram, enum z=
ram_pcpu_stat item,
> >  {
> >       struct zram_pcpu_stats *stats =3D get_cpu_ptr(zram->pcpu_stats);
> >
> > -     local64_add(amount, &stats->stat[item]);
> > +     WRITE_ONCE(stats->stat[item], stats->stat[item] + amount);
> >       put_cpu_ptr(zram->pcpu_stats);
> >  }
> >
> > @@ -115,7 +115,7 @@ static void zram_stat_sub(struct zram *zram, enum z=
ram_pcpu_stat item,
> >  {
> >       struct zram_pcpu_stats *stats =3D get_cpu_ptr(zram->pcpu_stats);
> >
> > -     local64_sub(amount, &stats->stat[item]);
> > +     WRITE_ONCE(stats->stat[item], stats->stat[item] - amount);
> >       put_cpu_ptr(zram->pcpu_stats);
>
> How about __local64_add() / __local64_sub()?

Makes sense to me, thanks!

> Is {WRITE, READ}_ONCE of s64 is going to work on 32-bit arch?

I don't think so if there are cross-CPU reads. get_cpu_ptr()
only disables preemption on the local CPU and doesn't prevent
other CPUs from concurrently reading the counter. A remote
CPU could still observe a torn 64-bit value on a 32-bit
architecture.

Indeed, we do have cross-CPU reads:

static u64 zram_stat_read(struct zram *zram, enum zram_pcpu_stat item)
{
        struct zram_pcpu_stats *stats;
        s64 sum =3D 0;
        int cpu;

        for_each_possible_cpu(cpu) {
                stats =3D per_cpu_ptr(zram->pcpu_stats, cpu);
                sum +=3D local64_read(&stats->stat[item]);
        }

        return sum < 0 ? 0 : sum;
}

Thanks,
Barry
