Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798175540;
	b=kMU1KGYirxTLVhpGNY4asYvGCEl2OxGEvDP7DKGUnGSFq4y3BGyfpvUexKFfoSWzxHMW
	 gPvpMoDSHOIpn/Ir8+a3QdB2NeuGaTWnwj0X8yGVSvn/yqGtKzWgK+tYz5m2CMo1Lk8Po
	 cOGdoEE6Oy5OD5NfiNXImPV/T5ZwN7crApEtDNYkvoCFAD4JOks9RNWNveIOE6uhaYdF9
	 NRb8I7Ap1RbQ9ciXpUTr+GKmhYYwYwr+LR8x89lihrp8dfNpE0zMwbMNDl1tqobw6M8WO
	 3LibhUEHmYxLKUhSmg7TqOXEs8c9TSdAHh8uapczD5JItLckMjlPEHBslYUxuBZmjcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ryw9roiNFR8JVQ+rBLKeDEnf274eo5EU91Ivfl5PkG4=;
	b=QF4zOT06fan+tOluAHno6SSAm+eU5/c6cyTgtQlqjr9SoHBxtujZQ8QR/epH9WXkwQMC
	 tZyH6OPcqOz02D8kwwo8DQ5+ZYKQ+sP8CYj9hB7gU8Au9yChx5D2sKi88cpnNtj0lPSTn
	 Yt0JbKwgzJS2xqFRPL+ReoHjoy0H9Tyr3eLFZFXwLqfFuhv5V0ZGZ+3ajUjIdKkGhRXZF
	 BAlB5tvtkaBngnuHjkhK+2gReXeBmHxMjg5ee+3qjhFEoe+IIw19JZT/gfcjYis9AW6RC
	 cU64HeweKFphh3F6zdyPW9xYA8dYOyGnGzk81xNv9z820FyZH/kI7fZV9hvzkEX6deg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=kolivas.org;
	spf=none smtp.mailfrom=kolivas.org;
	dkim=pass header.d=kolivas-org.20260707.gappssmtp.com header.i=@kolivas-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g2vqZa8G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC379606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 05:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC379606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kolivas.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kolivas.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kolivas-org.20260707.gappssmtp.com header.i=@kolivas-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g2vqZa8G
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-586d85fe10dso1914882b6e.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 21:12:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798175538; cv=none;
        d=google.com; s=arc-20260327;
        b=CcBzNMhL7ruU6qRh1Pi7ppOZynkRv1SsHCFifrj+ejYtXTJqW34Md2+s7r3J/GfZS5
         8C5A8alqxUcCYMtZV6YX9Vywu9PKM+UijUyhoW0cQAeqzvpT/rSClU/2oqYN7G5iwaEi
         0NA6qrt8DeCRUIJqtbAaEvyxLIfTZQ+CHTuWwrM67BMzIAv/o66JOuKKKQtsn5hVvNO4
         MMIqnxMIQzx34uZUnqlW8p4ztsRamFjoVLB8tq/vTukeQvURVVDf3zQgtWCkfQpEj3lY
         Ap2KLx0NQwteYykbymtMVsq40VrFkV77HtKdzZ7K+A+4+0W47qCVsfQX7M5N4g2Fia7j
         1U7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=ryw9roiNFR8JVQ+rBLKeDEnf274eo5EU91Ivfl5PkG4=;
        fh=B474tINvBy4U6CIGna0t8Sx/4wgBHL3wFMHQqyNiStM=;
        b=UnZDzYyChZ7OXi0mXX01Ee/G+TZ8SXrvw82IJY1vkftDeQrTkTpZxHe7I3jn2hoaE3
         GIwl1Cj5PbvP6pUCfm6WEDsq/ULNqWlV83CmlSqhb7l+Wacj0O96mwKFMbLihsIgEzuG
         jweMdqlNpoiYCKaf3HDQaN52W6+UbqrPP+wU6nWTC6UL2Z05syCkjv6lx7TM+BQF8+/z
         ueCaiTxtGfhKWmgmy4UU79XVwEoerbEtsxFcUygL9cL/lWpGkXLC2+i73dP+d1mjvjdh
         Q95mDOpxst9liMt6TuanBjF3BuTGrgIySihJvbW0FGPyr7CMln84LdGIeTtCc/h4En2g
         9hLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kolivas-org.20260707.gappssmtp.com; s=20260707; t=1798175538; x=1798780338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ryw9roiNFR8JVQ+rBLKeDEnf274eo5EU91Ivfl5PkG4=;
        b=g2vqZa8G+rQKzQxPnCeHciIEmAxysGeDvrNecCrCWalzsCuwCRkJkru2lG4dMjW2mP
         HtZY2rBN8ByymgAjjKbG9j+Mp8ZBD7YUKGYolx5mBPcxnFeHQMXpvvTd5tVhwlbgq/3S
         MVDdMSJBHWJGNjXEVnfsqQoJMqu6fkiQ7g1115+AjNNDOn+ibb6+WoJZ0INW0dsAktxs
         K1Dp6uZB01z+TVCtFOx1Z7UY80yDdGn9LHIuZweMPYEjn3Rx6nK/KaOAXGJjniQOMRkr
         p4ARaedp82U2AMnWh5rP4ucQGQj//Yajkct5yl1idEP2yEa/sohQG7QH2hbVTMtNDTlC
         BDXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798175538; x=1798780338;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ryw9roiNFR8JVQ+rBLKeDEnf274eo5EU91Ivfl5PkG4=;
        b=CSahoFhmeV04z3D0FIf/R3TZcjoEopFDOwJq6MflKh/nLjLUbF2QZrZeYlWQU59qfV
         DKfNnXx/rvxDxUjUBoVOdDum5wEERRxcchBNUAH3a7WlTHyi/swhK1eCw4/S1iSb72h7
         hBXXws1bY33d2a/M9aJ+h0ZLeJzMJ6vNDaq3fyZPPu8+TNR3Pq7m95Ay8/ZQDGFi020i
         /3EjLh0qtc6f4vTTqqC9uwvArohHep5k6AvQkjJzBvu+cbqrybEuE9VE0winsHPkA9pj
         /kJogvuXl9yru1CGHBBnssbHow5UFjt1c58C7KCzJbCErMVgN7nqPAyQqiHIaevFP2/x
         5GnQ==
X-Gm-Message-State: AB4q+uFIm4RC18L/s1ONnqpAprWe8h3eG5oYF09oEZceG1d79EPXn3O8
	B0xaIHWtQD6W2Eneazfh4d3pzILFS8d0Dn3w3tKjuGa/jMRL5JpP0+FIo2ZnKfpz80dunDTNqLA
	M3mjFuubFFotjqOo1DGK/YB+6+OtU69X4gyvLd7ARTZJY7bsDf/gAjOD5
X-Gm-Gg: AZFdTZelW87ElJKRAlEu4h9qNmPIyaHF2SXunMHVQGd63cnma3wp+FFyuno5tnM5cS/
	YKuuemBVEv8hCa3RnRODZSxh/Kpg8toPF9U1D+M9dCv+DGLCq1HvafQvoHcJHXahBQrErkmSJeN
	aTyTOxDNMYPZ79QW886+jc5SLaz9jB78S83Z3Vkl8TeSQ8dF0oomTCDPv81uae67KxmPU6oK4zd
	s+Bw8SgPwFEihzAh0SLQLOu2NBb6485cVbsGlXOY6CQKWPIEgKFi7usptLfCXwb2V8LyXgU6mwg
	kKSPhBwDWTRauvmFoakOT4tDLB5EiNaJ5sOSo7pGpES+sUUz9TXMIvharIL40xV3k7vPglKw/uF
	T3wJb2I1VsuqgmV+4ehlXWXzkQoqM6kYmWImblo+sXEYquhOMkJDj39M87an9tgzfirjY7WGY/a
	uiPmMRH4Kin0TDpXPmp8H1Ef42FC4TXoiuGWXWvCJz1M3Y8bIA9tCAYb//lasB7admJJBxcQc4t
	PeaGxKQGtrtkstaqwqLlBIWTbRFMH2byQ==
X-Received: by 2002:a05:6808:4f5f:b0:583:61d6:cf30 with SMTP id
 5614622812f47-589a2d3c4c1mr8376766b6e.33.1798175538531; Thu, 24 Dec 2026
 21:12:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Con Kolivas <kernel@kolivas.org>
Date: Fri, 25 Dec 2026 16:12:07 +1100
X-Gm-Features: Aa3M54rfjflpIu-q5Oyc6yQ0QhsSBDXUR76vNNBHaxO6zH0VARXz2Ajnc70dpVY
Message-ID: <CABqErrHaFAzM8d8h+p0NwHJUYCdAK+j6YuOPPB0twhAf1Hegxw@mail.gmail.com>
Subject: [ANNOUNCE] linux-7.4-ck1, MUltiQueue Skiplist Scheduler for linux-7.4
To: linux-kernel <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

These are patches designed to improve desktop and mobile device
interactivity and responsiveness, mostly by replacing the CPU
scheduler en-bloc with the MuQSS CPU scheduler.

Resync with linux-7.4 porting new changes and bugfixes.

Scheduling policies

    SCHED_ISO (4): pseudo-realtime for unprivileged users.
        It ranks just below real-time and above normal tasks. Once it
uses up its CPU allowance (iso_cpu), it runs as SCHED_NORMAL until
usage drops.
        Ordinary users who ask for SCHED_FIFO or SCHED_RR without the
rights get SCHED_ISO instead of an error.
    SCHED_IDLEPRIO (5): another name for SCHED_IDLE, but it only runs
when nothing else wants the CPU.
        It's temporarily treated as a normal task when starving it
could block others, such as while exiting or with a signal pending.
        Unprivileged tasks can't switch back out of it.
    Not supported: SCHED_DEADLINE and SCHED_EXT.

Scheduler sysctls (/proc/sys/kernel/)

    rr_interval (6): timeslice in ms, 1=E2=80=931000. Lower favours latency=
;
higher favours throughput.
    interactive (1): 1 favours latency; 0 favours throughput.
    iso_cpu (70): percentage of CPU that SCHED_ISO tasks can use as
pseudo-realtime, over a rolling 5 seconds. 0=E2=80=93100.
    yield_type (1): what sched_yield() does.
        0: nothing.
        1: yields only to tasks with better priority or an earlier deadline=
.
        2: also ends the timeslice and resets the deadline.

Timer sysctls (/proc/sys/kernel/)

    hrtimer_granularity_us (100): shortest microsecond timeout the -ck
minimum-timeout code will arm, 1=E2=80=9310000. It also caps how far the
kernel can raise a clock device's minimum delta.
    hrtimeout_min_us (500, was 100 in 7.3-ck): length of the minimum
timeout that replaces one-tick sleeps, 1=E2=80=9310000.

Boot parameter

    rqshare=3D (mc): which CPUs share a runqueue: none, smt, mc, llc, smp o=
r all.

Build options

    CONFIG_SCHED_MUQSS (y): enables MuQSS on x86 and ARM64.
    CONFIG_RQ_* (RQ_MC): sets the default for rqshare=3D.
    CONFIG_SMT_NICE (y): applies nice levels and policies across
hyperthread siblings.
    CONFIG_MUQSS_IOTIME (y): charges tasks for the disk time and
kworker CPU time used on their behalf. Totals are in
/proc/<pid>/iotime; there's nothing to tune at runtime.
    CONFIG_PREEMPT_NODEF (default choice): full preemption, even if an
old config selected another model.

---

Enjoy!
=E3=81=8A=E6=A5=BD=E3=81=97=E3=81=BF=E3=81=8F=E3=81=A0=E3=81=95=E3=81=84\

-ck
