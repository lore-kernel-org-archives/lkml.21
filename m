Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797777034;
	b=HLhuzFf/KmKMNh2GskwrqodQkqr+jKvTb4HMkuWsURo8nj602FEGEvH2Lt37wRBdEXR0
	 lfPr31Fh1itNnDXlZcvYFn/dJ+45BttMch+JVk3xxLhjL7CgBEIJfRccVrjfjmSpyBd+Y
	 ZyXSS3nSwlT6PEcQEvILWKhY4zymGRPyVnf3MLRQQ5vHv6cSoWCg1r/9dVQBbRTWDujGK
	 8nEw5ZV7t9jYX3fv9OJ2wA/zBuYUmwhCI36LEn/aBNbF0PQpPfuL1kudee4mL9RT3Y67k
	 wzWpUU4iSwRQiFg6nL+1RbH20ExRdICauKl8wty+AOGjbH2dPBmF04uLaf7wdyhSWsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=A+5CK+wYSLMqOqhQEZlJeKgOnelO5w7HsbdauwR501Q=;
	b=joS2aDG9Df/y1az3O15SEzjSImd5dGcNBaxg74xwtjbKVU+qjifE+24/V9nFVPMSQ9xM
	 yOAQslsni/90+wKjac8bzWdWMJ6Z2ZNYsrVIjS8q4n+p7CcaH2oe6OymHhlIKSa+Y15CY
	 SI/hGybrzOYSrp0Piiq5dpa9pl1RZJshu3voALpLBxIlE18tDW0a07s6WRpT9P1cqk5OM
	 WoIfsTbPfMsPADVVFl8h1GOokGKvgrsX+7GDkAmN+0i/e9TPkCi1T6Dx9gpcVKK4ipbQp
	 RiAt7MdA9qJ7/o4wf6XlrfGzUVo0TeuLZ6spe3FfbeLjkpFPMdjWOIpfaU5nCPoSJCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=znqcZxqc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A73606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=znqcZxqc
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-5135716de3bso578372fac.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:30:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797777033; cv=none;
        d=google.com; s=arc-20260327;
        b=s+YktjV38r38HrZD0AhY9+zbRcxiiWN+mOvQNRi1g786b8eyPKRlu/HaMe3Py52Lha
         4cpfv76Xq1TE6eNHDn/0Pl4Q8hQP3HxI2Pew4tTvK7pjca6HHgxPoA2q25lEoUP6t3ql
         j1+O4km8+nnP7ust2EhxSY3VN4RxoDdinFoMfBYXU/99E4tRB6tjhRvGlnJiKrYxJxgJ
         n3A5AXMj+AWUQp9obtTJmHGMMpGZduLg2zbpwjML3y2zTIWBt46VCnC81JOrQUYwKyyP
         QkizERfJl0u4UsGNt+rJbIJjwFIeBkYOAl5WZ8Cy/TpTQm3hhsjNfyvxAh4SnGeC+iCh
         ls5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=A+5CK+wYSLMqOqhQEZlJeKgOnelO5w7HsbdauwR501Q=;
        fh=qvicPtpWTcYRSbOClSfwgAACQbq4uEt0gHDbHccJPoU=;
        b=nnT1VWVH4ECe5erNkOYufgJz6NCeXHHgu25H/UlnAcHlTkbeKz2BFXc7SEDtnybIQU
         CwGpfZhNzul7Xl617A7rd0lRLuhmc3r0mGtQm55ojc2+dOddHiF5xtKZDWOMOp1CiNrV
         QQzXPkttPghUfnmxlM2FVn2qOs4j9oKVJHozWSnJHAVtUdNhGTuRf8Xj6egdOHnr1LaS
         bmec9DWKUJ6TDXCdFJWd6qAyJH7IjrvL4hvd6Nd3IZIuyzdlQ1YQPndDIdxfcSNDz+a1
         VxSO+wvixybAcfeP6h5yj1EztlL0OE0KkmQmsYNp4joilNSlU6uTDCC80tXogkZ/NWhE
         oPNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777033; x=1798381833; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A+5CK+wYSLMqOqhQEZlJeKgOnelO5w7HsbdauwR501Q=;
        b=znqcZxqc4TEnjfFkmxSik/W4eOgFLXFyl9dyNBxmfFNlrixEuK8k9cvtShQMeEdplC
         qkFBHAreFZrjjD9dJ2Obh6gslpw10jj0VzIP8ZqrWt8DEYPZdBJqE97OHY1PKiwCggE3
         7TOJHLgL0s6RgQhiehr7r6ioqEBw9WomSk9eBjcUZx1jpcfbySoyDBZ04nIpBcUIy1gl
         j/y4KJziyKU2idI8SVGCmY2Mk6RaNaYUUHYsYIp5FAWWgf3olyJyV+K6E2PSAqrtOnKQ
         bJj0kg+tnhYi34LqJF9IpcKLR6bt6BE6qRoBRi4JgbdPmP6c9t67jMWngcKVj823S0OI
         m/Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777033; x=1798381833;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A+5CK+wYSLMqOqhQEZlJeKgOnelO5w7HsbdauwR501Q=;
        b=TNL2crc+vcZdA8UkvUXK73ipIrdYmlbhkzWgmaNe6JSd7hwGDlTDii/6EHpxO3O0gA
         rFqhTPE+RjzEhb1Kj66wpWuk1OLh84QrvRKFgLn5uR1xp1kWAukEwFz48qTnC07B7DYp
         ISr97Ff4buaKlUh67cizjRDPW9NB/ptNVHqVIRLW/6jkJ+nOueLznJhEBtsNBymWfmiE
         q0Cd0pgujAORLzJHl6y+PwHY0VcoqWhi2oYoyVWx8XYKINArMVat8kNO2fcU8uMl3Anp
         oPxaJHcCYdpggKYqfvrOqe+L6P4YsN+BG6jDUPH4OpWkRgJswxcRsuj7Xh4QPBup6ATj
         y3Og==
X-Gm-Message-State: AB4q+uEfd6Z1LbDRAYbGHLmghORUghtqH7SB2lxspkdsI9QoDy8hcK2d
	a2TlLtDZjU2UKULHU6q8RS+2zhWRGsFbUSKPXdaFI9DfaG2iV/ik4wYmhNsmjdZVafnTPtvEp5d
	xTThP1Cv5mA+B7LRVEI4RUcl8tLP+PCw=
X-Gm-Gg: AZFdTZeMqwmS/NU14lJgCg9HqnByKANDcyI1goXreWXT1RhHDxncdMyyLcS1YqyBxUf
	kHJHkPtwCNbofT10ljVFyRAB1FlO1MCT/rgqcp6SAuc556gelZ7lTfKhlQWqrBWMc3tdoaUkEos
	vc7t//tfvvEyQJTEie5mfMZVKRn/TmQbemijsMxKeEDnx43IbUCIyR/zDypYZhE5BdZR1pULy6J
	9ArJ0y88B/Ba2E5RwA+HH/BzZOpLhVAQnrwGQdAPPqtY73bTnwKfEiAN4D5gtW4lw5bZzAtU2r6
	pgxAHsRItdJDhIwW5r9thbPkcMQqlDDzE2gfaWn7jvuCVQhNstl/EUR/DWtWEGGqP2CygueHuj8
	XKpZqv1RoQxIAv9Yri+jKFYDAovoulOxhf/p1SB+UP8w+OHGkWXomf5mK
X-Received: by 2002:a05:6870:c6a8:b0:4a7:2342:e65b with SMTP id
 586e51a60fabf-5126f3cc932mr3445703fac.60.1797777032831; Sun, 20 Dec 2026
 06:30:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 20 Dec 2026 09:30:32 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: aakashyaduwanshi0470@gmail.com
Date: Sun, 20 Dec 2026 09:30:32 -0500
X-Gm-Features: Aa3M54p08IGsn8uYFAXJVzUwnfZe30xaZ-z8ChMj-awu_k4mAHcoQcEyvQZya1M
Message-ID: <CA+RYKYS7j3X8oqw9KvTuwadEYm=81HLNVXrOL7WDzLt-JHsKqQ@mail.gmail.com>
Subject: [RFC] Measuring base-delta page compression against zram
To: Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Minchan and Sergey,

I'm looking for feedback on an experiment before proposing any zram
changes. Stratum is an out-of-tree compressed-memory prototype.
Its BaseZero path adapts Base-Delta-Immediate ideas to 4 KiB pages.
It encodes zero words, repeated base values, signed 16-bit deltas and
literals. The harness can disable that path without changing the
other engine settings.

In five userspace trials on a synthetic sparse, delta-friendly
workload, median payload ratios were 5.02x with BaseZero, 2.20x in
the same engine with BaseZero disabled, and 2.15x with standalone
LZ4. Median random-read p50 values were 0.51, 3.05 and 4.34 us,
respectively. On Canterbury Large, standalone LZ4 wrote at
246 MB/s versus 219 MB/s for Stratum, with payload ratios of
1.47x for both. These are userspace codec/engine measurements.
A native zram comparison at equal total memory remains open.

For the next experiment I plan to use held-out anonymous-memory
workloads and stock zram LZ4 and Zstd baselines on the same machine.
I would measure the fraction of pages eligible for BaseZero beyond
zram's existing same-filled path, total memory including allocator
backing and metadata, CPU, swap traffic and application wall time.

Which publicly reproducible workloads would you recommend? If that
test shows an end-to-end benefit, would an opt-in zcomp prototype be
a reasonable way to evaluate the idea upstream?

Source and reproduction
https://github.com/unshakensoul17/stratum/tree/3703b7c5f42e3b8fa96f046f58a2105ff297c30e/research

Original Base-Delta-Immediate paper
https://doi.org/10.1145/2370816.2370870

Thanks,
Aakash
