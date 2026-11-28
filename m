Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795890523;
	b=UB3WSeeymqegkxK+vdSEtRrQEAj5m2EoKbQrXu9l/zVcv2Py8qBtnr+0TyK2l91TisCR
	 C0hpG+zshF+Xtz2SNsUwBFNvowgy3w/GgVces5XuhW8/Vr9roZRkhoUj92jpUGcRw08oX
	 ZZT59xOGrgkDcUXqSs/1pBx62OGUmuvHhj5D1eWEilkeAHHoAHhrBnU32JU5+4j3qZweh
	 /LMQvlkHEreek3X2yOx8pheZb5RMwMod7W8hLOlj8QuG20CVYgVmUUX12IvoX/IG+aEfs
	 ZgW3UqqBB4sNcFON519e/ztDggYleRFAFSwwhMS12Sq+NBi1FpWy9jts7QJk15E4Qbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H5KDlshZO6k8zli7g0nQDjEZH6UyTaQrsaLykwKCups=;
	b=TcW3lJaDX9IUsDpJIcVC1ntlAl+wVQ4ji5f2TMKZQKo0WDXRj5tIcWPNfbLCHG0m/QUA
	 IMvv8/SgOydxdIGbgw8k7b9Ky/3WqpBtu0noKdEzr9bfPGT4cA3NAw21duvzVeKDkV0PG
	 /13DVGpdOtwR36nJpw+TO7c3K4X4jzMIoxQPO5Pvl9o/05GFNuGRHIOnTAqp1LWNF0o7E
	 prvHy9POdSJKaiKJgFixdPFto4B9nMnrmi/pjpXUnKjQsDuw/VPGAk5WMrF22Cbedxibu
	 8fvPe9RfgzE9y/+DQXpg13w7lKLi9Pwuu3IudKuCbgLbWO7aQ8uPg1sVT1k5QeeFEWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.tenstorrent.com;
	spf=pass smtp.mailfrom=tenstorrent.com;
	dkim=pass header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=QGSQe0st;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98FC606A323
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E98FC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oss.tenstorrent.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tenstorrent.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=QGSQe0st
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67da62357acso11899744d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:28:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795890522; cv=none;
        d=google.com; s=arc-20260327;
        b=hhoNBbzB8zuZbAwjzAfH+iivjQUBRMO9u+9MBdcNsTdWeE3D4vajMpkqggRonim274
         bdYyULdsLwsL4NiH6qk5RTGFzrHROPpPi5b+S1I85Zr3vJpX2zFdUp9fvyzZibhpZ8Ud
         ma8RKoJx3rStRvke357n8XYaX1kbN+BC2RBlqh4jlszk1c/G5jbfYDnpJD8cuUxmkTf8
         7wimgcieqX5bSTJlzEzoqXf8nI2hJRN+LVXuKCh8IJ9jdsWkHX7jXWtXluCjeoQq9H8c
         AupZXqAdy2kWrEc0i7khKVW3Zl7lHgLoK2xqBPcdMhSz1kz95uPd1w62mrSwURg7kHEq
         5V9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H5KDlshZO6k8zli7g0nQDjEZH6UyTaQrsaLykwKCups=;
        fh=a31nl0H8m+JgTtsuRCQb7CG8QxwWH1VqleR87JFIxOo=;
        b=NfJatYNwPgn2dslAuxB/aAZ2WkyJQA7gZJrZMdBBkgESsvoAxawkWL1TVk6gABRdfW
         UWPAKZHo22slstYTp5h/j7HMgmZgdzwR4LJs78SJEhqK54UxSTv6eLtNbgC7HAdvmdLB
         L7xNwHDl3ju6COeB1tWU7ZpSm17/K3cE11RzmggtNiS4MeLuIQghrJt1yMUNy6apZsZn
         eb9lDYQ+HU6WJM36yoGOxrczQmwDN6lZ0pru1TpS2Q/DsPkTB46O/w3V1z71IiVSLdWA
         gt+rTs71mCCi/D6JwV4x8UoVvEaHcqCSbdLoDKKoJYHyRhr0AoiuALx7qBnGIz1ryeeI
         4wVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tenstorrent.com; s=google; t=1795890522; x=1796495322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H5KDlshZO6k8zli7g0nQDjEZH6UyTaQrsaLykwKCups=;
        b=QGSQe0stvKDF81xmNZprrubBauOHFkvGuED7xREr3io27eVMW6FPMr5wDqVegg6Dd7
         FmTFp130tXSKGMZ5kRYtrzQIYjdmW1tqR1mr9RISxJjWoL/tHPoz4dqiFd+fghLizpOr
         5qFaYsw28/ZeU5qBleAfVtF+mF4XjnZGTco0F2WkdIwUJFa/+iUM1Dgd1RmaNqzOhHRg
         a9qnhnGGD7qhro2/TrYB0og96UYap3ETnsD029MzpSa+YxMRRkmPnTCCgPGmGpnYRift
         djUnoWoa38uFrPXk3iAUKKWbmbhBuBdq6U2RfYMa8lrPYJ/4NZWDWBcrBDbYOR+9igvG
         gGug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890522; x=1796495322;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H5KDlshZO6k8zli7g0nQDjEZH6UyTaQrsaLykwKCups=;
        b=igrufkgZ2kxtn/bVJZW372Y6MsenCWyUvRGze1+eZAi6MOVWYTYrT7HKhAz0fxtZv7
         PatEcignhz0M6RnKtyY9I5Mdbxlw1gFwQqe+NtOXkPFHuhKfZmPaDzH9qEniwG8UDSpo
         NVtbckoYNlP7POIicur9JSr05dTphUKD8q6cd/vCg32eadfVYZwWosGVAUfWUgoNu4bN
         1rgxPk8AlCkVzmyG704wY2ntmd8VT05dpFVHIpBkN3N5Hm887cdyOVoOPe86P6LIh/6j
         eP0KsdM7NrYvfB10zPOeUEkcCxlFKWnPaXZGcZ/a9xH4QR7B4ySMllN+yWICsrZiYk0N
         180w==
X-Forwarded-Encrypted: i=1; AL+hErGdgbFnlmqgKvdJ/Is96cxb1eIyFpR0kidFX6bGrpuEYpa1s6b/Y1FpLTF6qy6AP2SIl74wR3xAcplZqHg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WGzPe/roe4rSwGi+aZpnlIw8lzQQnDqUgUHAdokarg2TqMaLt
	LPyW9DosfR+p0i38y+vR3HNbSbxLxJ4HQiZqBCEsqD/7u7FvVsRCs8eRMsCErHkqdwHwVx8eUTa
	KG+YO2mQ9STymxN8lRZ6N7hR7ln2bTZ4I5En/NWgvnA==
X-Gm-Gg: AZFdTZfZz3K+QF+EJ4krA6idvCW63JMBh9hX6YJO/Q99Ov5mCxRDJLMUKq5tS8ck+6F
	2hHrUz6+noCd4ijsWgJ7o18QA2K1yC3sI6fF8u8Uag4nwT0ESeYgqZcf11+1YJ5bJ9WYi+gp2Ja
	CV+bfUHKhEKsqdbj/ZDlEZwHCJtcnyR5HSuMvIAMkPBq6Zu4K2NPek5nTiYkRudqiBiu2fd0Uvp
	xcaRaf1ZRXRqUHtzzZJn9hfqu3lQcpmREuXYkE6DQgTKWly8ftsIeCRLGyEcXfgzNXHwmTOyzYc
	yJBg7hsrU/zeNGsxit7r8iE4ohEeypPhLAAePCqHB2N5pXRRDQ6EtzffnOOZFpv4z10R7h15mbH
	zLM/6cftd06p9Pdvq/HecrRPbKrq4+r9lmGdCo58mJupXdcooH1a59hLaZHCASeMnEFPRPDPw1Q
	a2/BfjB6LaATLwpEEr4g+8eFshnQ==
X-Received: by 2002:a05:690e:4891:10b0:67d:be3c:9582 with SMTP id
 956f58d0204a3-67df449824cmr9371427d50.74.1795890522147; Sat, 28 Nov 2026
 10:28:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127132958.2714501-1-lee@kernel.org>
In-Reply-To: <20261127132958.2714501-1-lee@kernel.org>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Sat, 28 Nov 2026 12:28:31 -0600
X-Gm-Features: Aa3M54oQdM03MJf4PgL0Ruo6EP2JNZQRLh_LJ7oypx9cVxd1wyP_7u-WnMa9NlU
Message-ID: <CAEev2e9aYuRtYg=W=+PNi+bfhxUv8JHn=yJBzgZTDdT8Cy3STg@mail.gmail.com>
Subject: Re: [PATCH v2] clk: tenstorrent: Use prepare/unprepare ops for
 Atlantis PLL
To: Lee Jones <lee@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Joel Stanley <jms@oss.tenstorrent.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-riscv@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Fri, Nov 27, 2026 at 7:30=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> The Common Clock Framework invokes .enable callbacks in atomic context
> with interrupts disabled and enable_lock held.  In atlantis_clk_pll_ops,
> atlantis_clk_pll_enable() is registered as the .enable callback yet
> waits for PLL lock using regmap_read_poll_timeout() with a 500 us sleep
> interval, triggering a sleep-in-atomic bug via usleep_range().
>
> Convert atlantis_clk_pll_ops to use .prepare, .unprepare, and
> .is_prepared instead of .enable, .disable, and .is_enabled so that the
> PLL lock wait executes under the sleeping prepare_lock rather than
> atomic enable_lock.
>
> Fixes: 23c8ebc95284 ("clk: tenstorrent: Add Atlantis clock controller dri=
ver")
> Closes: https://sashiko.dev/#/bug/linux-980395a6-f282-478a-bf18-b5695a725=
735
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> v1 =3D> v2:
>  - Switch from .enable/.disable/.is_enabled to .prepare/.unprepare/.is_pr=
epared so PLL lock polling runs under the sleeping prepare_lock instead of =
enable_lock, per Brian Masney's review.
>  - Keep regmap_read_poll_timeout() rather than switching to the atomic va=
riant.
>  - Drop Anirudh Srinivasan's v1 Reviewed-by tag due to the implementation=
 change.
>  - Drop the other patches from v1 that were already applied or superseded=
.
>
>  drivers/clk/tenstorrent/atlantis-prcm.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)

This patch fixes the follow error reported by enabling
CONFIG_DEBUG_ATOMIC_SLEEP.

[    0.295960] BUG: sleeping function called from invalid context at
drivers/clk/tenstorrent/atlantis-prcm.c:329
[    0.296056] in_atomic(): 1, irqs_disabled(): 1, non_block: 0, pid:
1, name: swapper/0
[    0.296089] preempt_count: 1, expected: 0
[    0.296484] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Not tainted
7.2.0-00071-g9a0518d4d70d #2 PREEMPTLAZY
[    0.296651] Hardware name: Tenstorrent Atlantis RISC-V Machine (DT)

Reviewed-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
