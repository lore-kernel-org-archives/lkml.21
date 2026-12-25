Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798175632;
	b=QrxP85jG9KAoBN5PLuPAMiGuBdE09JUjV6pssoiv+SnKqmsggCp5DWegDwPQxCTOQ6SJ
	 DWrfjppuE4Ny3u7yPnDKDQCJHadIjKUU77eN7tvQ+7QAMkgfcVqB7Wpi+qY3Fjg37cV7D
	 iwExr21t998Pt+u81/COSc4tun0DXlKrJm1NwATv0QSrd2S8qlVO0ofiaK3aZqsjrLqMP
	 SqjLTNjUhnj40l9E8roEPS6HDqAmw/tTLgUOSYXDa06+8yUiFBUqiGf+voZrAh+n0rQ+q
	 6sBqkLUOjU5bLzyYUbltcDHAqwxltYLRge7j2cQJE4gs7ZZKbOw2hd7lm1hX5G1vQ7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UPBy2sQYiFN7uN/IPmNgLJX3/9jUgXZF8w81qPX0sVI=;
	b=hpLp87rMIiWXTqB5g/BZpX6I54SsWIRyGeHLfavsx3N6IdncmNrP+BqIM3JXl9VlviR0
	 2Bq5ff5pocm1EBXEuvcrF9G2Www8uZAYq8NVjZ5QVvxTXJJuMMw76u3JeDs7su2q0tVfh
	 j5MncI6Rz4l26A/qv/rD8EeSBJSFA1mAxhOyMy2DnQSVgNPPdC2th4pd/32ChzvTQsUjv
	 H6yvE2DUqEIBwuc9UxBbNUJWLloQHY14NjqYfSYTBU433kv4SU4pvML+6aFxQF+H/arYM
	 nk7Rl2jw3l2SsD2ty5sHZjtMBU/CqNK5B/b3lngPjJQgFBm3dM1avx1A+U8DmAwytGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=kolivas.org;
	spf=none smtp.mailfrom=kolivas.org;
	dkim=pass header.d=kolivas-org.20260707.gappssmtp.com header.i=@kolivas-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ju5hHYxA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AF1606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 05:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53AF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kolivas.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kolivas.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kolivas-org.20260707.gappssmtp.com header.i=@kolivas-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ju5hHYxA
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4b190cdc9feso1907444b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 21:13:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798175631; cv=none;
        d=google.com; s=arc-20260327;
        b=STQA8IJ9g18t5TpCbBG794f1qCuc2R26sudpDHAXC6BOLljTwfcBnxvGYTW7kdqMSQ
         kC/vfZbgKFHCIJmA1eok47Cy7+ZwsybaNQVbUO5q/tjFpsMfJcoJZXUclEaN2xEIuBBz
         62UvBYIsheCuYyJHNwP3ZWzimCL5WszbrQbb5SrFnfS7Zrcrw5iIWKB+RUj7bugEICxv
         QPi2B8MxJbCKmeimQTT1RKoHfkapSX3xc6IKhNudljw8GBwChFOS5VEiff+h5aZBrst1
         Lv5vn6veUHS6iYU+Y3V5btQrEYQ+Y8ZEU+nuHSX6XaI7DAzkLa7h13WhsYmlnGeouo19
         W5fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UPBy2sQYiFN7uN/IPmNgLJX3/9jUgXZF8w81qPX0sVI=;
        fh=B474tINvBy4U6CIGna0t8Sx/4wgBHL3wFMHQqyNiStM=;
        b=afpZaIJpPmTqAWMNUPEUftxxnQ5+Y6JT0BJKewDHvyaOlgL2V3hNhm+z+5V0HCsYYz
         vTpU1jGUmgK9fTG7K3rp164lSjQu8paTooLH8azmu4c913N1emCmYM1MVMDm/L8SFdYl
         NmUd7mWqgRAae92R414gP90zdEcdGEOf5ViJAn8l/Iscc20O2grFnK4kn/KBKWJKQZ/B
         NAsvvIVge8MMPVhLaTnzXReaYj/ki3nDdKFsRWFpnT4d9NHji77pCKVBNz88Y4S8MSAl
         N7+3Flqo1F8DbYql85aSZCTvEhOsLwA+CZ1if+SNbHHYC8jJ/O6h52HhCOvY9v6wrFhe
         sDwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kolivas-org.20260707.gappssmtp.com; s=20260707; t=1798175631; x=1798780431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UPBy2sQYiFN7uN/IPmNgLJX3/9jUgXZF8w81qPX0sVI=;
        b=Ju5hHYxASPXp1w6nl/waXmPGzjP+XN1sncSIBQnQp7HD/hY6YlSnH+VYgiufkrnlvn
         SQhi2DtTZQLauvUlRFvlOfvUP9Ek73ZcKpldmRsA6zxkwXaqj0wczWWVcyWfiXFi/m6v
         Mq0uvbV+9hxxBCmLlXPEaP4yIx0qzTRq8eujoLP/39bAy1jR4JfyMDGPpfVUuu8J3XGl
         IounZsNeWtGoJRez57oZ6wNx8ltlmefqafDFBtVlghYQv/YWLMlHOMqJL0pYy84b0k6u
         D6IkUDrNhAE1u9IeK/T/CT2e6RlEt+jxhI9NXKB3pGRAffrgxdghRWg88yHm+IG8FsLA
         XuoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798175631; x=1798780431;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UPBy2sQYiFN7uN/IPmNgLJX3/9jUgXZF8w81qPX0sVI=;
        b=fygUAssFelvzMbtALrA3HhG1XBtbtlt00RnFiSnxnlhVPh++CMVukzfRs7Q3lc8rI3
         /RBCdMyd7WrwYffyan5QEqzCmMm8+xJRwJjssyUZFqCuZl0p5zA+m9ukM3UPmvTpT0CW
         hh028f9EiAVFbhJj8U5T/H6f+Ufu2HM9tXsqlJTy+mQDtpDGOHGWJLgVoyL09DRNkhub
         7w1PmU2v6j/QRykHXmD77uUqaPPEIzVt76I0nsEkZiylaj2iYLcgiSD3kLZOlFQ9n07W
         1gNlBN+zNCAa5nLhWpEBo8VAUunR+vd1X5tdE/tCVhczlW/K8EqtFbBcABib3O8mIdSW
         psmw==
X-Gm-Message-State: AB4q+uGBHth2p/Ypexy99hSya5EtKJWXsiZ6DxmMgkIQBm3foBfhpI64
	PTZW6axV94yJC3UGUT8zK01v/MxJJbrfculDv3vD56zinNLJM9NoSJfxP+7bFh6NlcH7VcyVQGc
	tpNP+IKS7dP0VUgnnH0Mj5JklQD3psaFrlblWAQsYOBpOpuyMuqIK5TxI
X-Gm-Gg: AZFdTZd1zLgBR1W4eY8s+MIMFzQ7RLdPO4mK02CFW9usI87BPaTgueR6ZtRv+MlBvYx
	h/NVs1DwJCDirG2ntooMeZpYl+bUiXQFBSZXgiwoUUCY49uvBJKrI3hgE4BzOxNPyIMHErIjNKr
	8f7d9KLZ/mK8MVcQVzISImflkfly2qEPLe+cT5ZxBoWVbiWvT9S5gaAtdttGnJSIomJr4Oun9Z2
	umCZo7oa13vYSbi2zD1iw9bfO9NySKqbo1zvyu7PXiIY9w4W2HCVtyj3LYzQY3q4Er/p/VGpxSE
	WAUIqrmLFpMG6wKUOUcwLl0eXNUmFnRFg5VK+U7ReOWHTQRN+KaAcJ664FOBeBR1A2EqS7kCk20
	GF3hjTVEHm1zxd5Nz2bckrOK8/s+XgMaCHyHgNno7V9CbsYdWC6R02a9ntH3m+gIy9/kSTF5mju
	IZNQgVIoETvhcIGO4vDCuCf7U47KImAvV9ZjmY2lluRKVX5eiNYVj9Oc0KfXH9F90P2hV+Seanf
	IZVBCHG+GQRKIuDeMm8+XwUMuVnLnSQKr+FMtKEHJ0DJ73gRGBBcAM=
X-Received: by 2002:a05:6808:10ca:b0:587:ee90:1970 with SMTP id
 5614622812f47-589a37540ecmr10842208b6e.38.1798175631183; Thu, 24 Dec 2026
 21:13:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABqErrHaFAzM8d8h+p0NwHJUYCdAK+j6YuOPPB0twhAf1Hegxw@mail.gmail.com>
In-Reply-To: <CABqErrHaFAzM8d8h+p0NwHJUYCdAK+j6YuOPPB0twhAf1Hegxw@mail.gmail.com>
From: Con Kolivas <kernel@kolivas.org>
Date: Fri, 25 Dec 2026 16:13:40 +1100
X-Gm-Features: Aa3M54p1B6uOEXL2enW4UVMkIfkr_vZNLuP8UfklOkRMflQHkrVwlPNnE_R05lU
Message-ID: <CABqErrEZYXQ4cjenc2ruqo1McVjrMSL5MTB=9QxJ2w=YugpRRw@mail.gmail.com>
Subject: Re: [ANNOUNCE] linux-7.4-ck1, MUltiQueue Skiplist Scheduler for linux-7.4
To: linux-kernel <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Forgot the link to the release!

https://github.com/ckolivas/linux/releases/tag/v7.4-ck1

-ck

On Fri, 25 Dec 2026 at 16:12, Con Kolivas <kernel@kolivas.org> wrote:
>
> These are patches designed to improve desktop and mobile device
> interactivity and responsiveness, mostly by replacing the CPU
> scheduler en-bloc with the MuQSS CPU scheduler.
>
> Resync with linux-7.4 porting new changes and bugfixes.
>
> Scheduling policies
>
>     SCHED_ISO (4): pseudo-realtime for unprivileged users.
>         It ranks just below real-time and above normal tasks. Once it
> uses up its CPU allowance (iso_cpu), it runs as SCHED_NORMAL until
> usage drops.
>         Ordinary users who ask for SCHED_FIFO or SCHED_RR without the
> rights get SCHED_ISO instead of an error.
>     SCHED_IDLEPRIO (5): another name for SCHED_IDLE, but it only runs
> when nothing else wants the CPU.
>         It's temporarily treated as a normal task when starving it
> could block others, such as while exiting or with a signal pending.
>         Unprivileged tasks can't switch back out of it.
>     Not supported: SCHED_DEADLINE and SCHED_EXT.
>
> Scheduler sysctls (/proc/sys/kernel/)
>
>     rr_interval (6): timeslice in ms, 1=E2=80=931000. Lower favours laten=
cy;
> higher favours throughput.
>     interactive (1): 1 favours latency; 0 favours throughput.
>     iso_cpu (70): percentage of CPU that SCHED_ISO tasks can use as
> pseudo-realtime, over a rolling 5 seconds. 0=E2=80=93100.
>     yield_type (1): what sched_yield() does.
>         0: nothing.
>         1: yields only to tasks with better priority or an earlier deadli=
ne.
>         2: also ends the timeslice and resets the deadline.
>
> Timer sysctls (/proc/sys/kernel/)
>
>     hrtimer_granularity_us (100): shortest microsecond timeout the -ck
> minimum-timeout code will arm, 1=E2=80=9310000. It also caps how far the
> kernel can raise a clock device's minimum delta.
>     hrtimeout_min_us (500, was 100 in 7.3-ck): length of the minimum
> timeout that replaces one-tick sleeps, 1=E2=80=9310000.
>
> Boot parameter
>
>     rqshare=3D (mc): which CPUs share a runqueue: none, smt, mc, llc, smp=
 or all.
>
> Build options
>
>     CONFIG_SCHED_MUQSS (y): enables MuQSS on x86 and ARM64.
>     CONFIG_RQ_* (RQ_MC): sets the default for rqshare=3D.
>     CONFIG_SMT_NICE (y): applies nice levels and policies across
> hyperthread siblings.
>     CONFIG_MUQSS_IOTIME (y): charges tasks for the disk time and
> kworker CPU time used on their behalf. Totals are in
> /proc/<pid>/iotime; there's nothing to tune at runtime.
>     CONFIG_PREEMPT_NODEF (default choice): full preemption, even if an
> old config selected another model.
>
> ---
>
> Enjoy!
> =E3=81=8A=E6=A5=BD=E3=81=97=E3=81=BF=E3=81=8F=E3=81=A0=E3=81=95=E3=81=84\
>
> -ck
