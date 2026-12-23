Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798020198;
	b=tOUS9sLaU7nAxMOKZbgeg+XZ3jeDL3IoN84IgQ1fss7Z1rXPR5ikhssOaBKKnTM1/C6Y
	 zuvhKpzMqyvBspqVmCcnkCsPuKw1ByYiaF9a4h40tbwDSqhsmkXMMABl0Uu8s/aeNGaqQ
	 JLqXkNK8Qiel1Co/8mqsZF0Zj380wUdFOzaL9xI7pWhP6FPKxzuGrtJgMcsLdWtnbprUG
	 g18KYTF9UXO880qYhL+fcGzqeCfrHenQSqw+oJeIY9KajTRnIJ9kFpIB1dVpX0SzlKoEs
	 CwgZM9ApplJD8/CNF17w9jlR0q3yBBK54Nghjne7Eykp/EE7ejqaplIRvMlVy2NyQ4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TkRtphf2h9WBVvdP2D5k317kUNhpW9mX/pVVcTQKuWo=;
	b=zH5SAith/1DdnrLO/3j7M+yaS9IdrDhzbXzGYef8lhhDM/2RdCTS/NyXKx7ZdBT0RMBM
	 /bJkdYWzqwAfSdxdUZcZ/RAhzhmuCSvliODIwsXp5QTOa3gxipC0cdWBf52xoYCyyJhsf
	 MNqVxsQvBmmFUzO3UxGb9wqq5X5CEAllllDdTzsRHV25pXB/YIiBBxc2OAi7/Q5J99vcp
	 nIzmhU2WfUe/B0eSuhF5HBsSg7jb/5q90Un6cZyVZiJwHn5MLa5N/920eKeaLEcwZKl56
	 jqcvZLxp1DXYehqdIpguVtDaPl9YhzHDUoqApUhOZ4ZeF/a/q5UAjn95JGa2sRpLWRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EE1Asf2b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C6B606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92C6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EE1Asf2b
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6cf97531cb3so25994a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798020196; cv=none;
        d=google.com; s=arc-20260327;
        b=kFe36pEv7vZ7e9AMd1k/KjHDAIohQBxk1h+SoWtVW/mVHLhnXPmOsJ49Da4weMky0b
         J023//PQl/wIJTRRygKDTaAgwR3GJa2rqrekySlnToh80GpE01aMW6hwZaTrkPPM90nX
         4gtd7VIXvbltKot9FPcZie4eNadYdNoVmKA2uq6rM4Ia92reg5JTns/6oe5OWo/Ta2cb
         /I4DfPi8n2CtIFsJVGqIj9xySpqCnEBNR3bGUpQhXTGnWJp4Fh9Ms1eER6vYkn34afhW
         VlGn79GdT/ojsU4N4jMYlpfAO/jFudjuXtkpuZuNHRzSGNw5EQnD1g3CACLGfs4HSWsM
         lk2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TkRtphf2h9WBVvdP2D5k317kUNhpW9mX/pVVcTQKuWo=;
        fh=+dEJ7mFMQ9r1VY/QAYKAO8Lx2SUXp/xUniD88iuCc7w=;
        b=FZ1WZBsvfSSOEaU/mlj9grflY99cjHRtBMRNilqk/Q8MudaGVL7UhZXcIY97wRN86A
         NhYADr4J93jThjqjgtjWxyY6MWz9sYsisQCOLXqepoIq0cmhJUDZvH9GU9Z9Xhime8HN
         b6jLHF8Zxp+WVBLyKAH3vogvZ94LmJPlIxvwwipmy/zvBIN+T8HCArNqnUUkxISboiMz
         /J7JPUn4whOkelIsNTxM7R6U6uJrJckBodIHZUkO1YSdtMWMROUg4bPqjKQcvRVUZxa1
         nGn+cb1Dmz5ME+qcNSAQP+e3lsNsUQ4WWKenOOag8J4vuP4ltcu44CDwuSQDSH2HrLjN
         zEfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798020196; x=1798624996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TkRtphf2h9WBVvdP2D5k317kUNhpW9mX/pVVcTQKuWo=;
        b=EE1Asf2bnolIcsy8jV4HtVq0NMqyXys/YGz1NBuwrgPx1wfArisr8yYXvXqk8ceKUJ
         61twXdLYaVnGZoqhAewVZlulGwOPThZNp8hybup8YMH/SnHvl4qgMLNib3rx4BJLzzJz
         ooDts++c6tx7hQJQ92aW10LSXqWxpk/qa3CY2G9sGCflME+U2Scw5XPWGkyv3QgOz0W8
         ehzzpOB2oU9REJSWusjj4IfMsLHzc/u64SMZFtGyMHSWj4hFf0m5EbivdqGaVVlcg1DG
         lvbZ8WuPwYuizuX6CQ5Fg3sL3otM9I2z1PAzuU9gOH/CE3eS7+UQXsj0AVFFGIxefEQ+
         uHvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020196; x=1798624996;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TkRtphf2h9WBVvdP2D5k317kUNhpW9mX/pVVcTQKuWo=;
        b=uexo1QBdkysI8gyURrDzvNMkROxR6S/UjWe8fdhr6XDTcw4OPkS4IkhIhWXotEihNH
         lBXJucLt4G42dyz0vLcLxpAlC22JpTfqPiayeu35yFvRa+n9W+zsPVhwF2DhOL02Nkvy
         Gt8/iY4Z+mHWrR7HntSOolJP/qyMDca9hBCnGPhwtbIQohpE+IGG1GZ5yFIAW6sQCDA7
         1UVh217Oi6Kp+zmRBO4C6lGdDnJPXAh79spXdiGv8GRczHNqjHK0UQOMMxTrnCganni+
         z/9SaSAnCUoilnTNHJ84T4pREgu3/Obc0K6levMCHwuEcO/CCtlroAy7bjXilomeJPZS
         Tnfw==
X-Forwarded-Encrypted: i=1; AL+hErEDqCnxSKyxylUDhRAIuqhqQqtFkSCflRzYTnmv1S1aFHNuboY2eoQrmTiFSBytWDFHAEhqAtRGduRq220=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGIJf7GZmKuy+DDsZKXSN8UJyN3WLkr8JEJ8cqnm4MIp90foUZ
	qaSEkJyYEqHCG7TDZdZt22z02VjgG7t+0TjB4wO4VweOYlvFBOMmQWrv0jwDGOQE61uxlZ0X26i
	JuR55ShVXMW8sYD4vNLODs0kL5GdpzbLXfD+F6z/5XLmCbxhXrQGbj4qUH18=
X-Gm-Gg: AZFdTZcVRbJ6qKaB9QmxwasQ+eU5v/TZiIwk3j2vRCv+gn+xK5n0C+b2mIPwEKcTGim
	2WvhcMxGNEPgUux5/2kK3qcwuWW3fFQ9h/1TyPLZobS1PM2TfncoqD+BRZEIH753HVs6WLBSm2F
	vDynqYp08kbKpXKS/osBbLLjzB9RJYgqMjrkkkuwwGfYPDwnWikRE+B1hcOuqanx3BnE0Anm3ks
	vB10zXONE6TRWw28aUqL2JO1ORm2mvGD9eBgOdgsIVBjwqw5aqun9diOlnpA47jlCVEa5lrwNmY
	NBJxoMlybtZRr4nTldAVkmo0opb3eqnUDXqI4sGwpCPzWdTQ0as6Y/+0oZnluNyjY8pHPiu57z/
	RjlUdLmLa3+5lret/bfYfiDJUy+6iD4RBL+k/bL6MMyqBh6B7dWIkj7SGY2YzDXOHe1EaAq/aHz
	zv0IFhOraBuhOLjinuc3ifIlszNJLRiWWc62uQ3H419A==
X-Received: by 2002:aa7:c4eb:0:b0:6ca:81fe:4803 with SMTP id
 4fb4d7f45d1cf-6d2909db351mr100140a12.9.1798020195468; Wed, 23 Dec 2026
 02:03:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261103163101.1696520-1-mclapinski@google.com>
 <20261103163101.1696520-3-mclapinski@google.com> <DNCCOZQVWA7E.336UCT8YKTMM8@google.com>
In-Reply-To: <DNCCOZQVWA7E.336UCT8YKTMM8@google.com>
From: =?UTF-8?B?TWljaGHFgiBDxYJhcGnFhHNraQ==?= <mclapinski@google.com>
Date: Wed, 23 Dec 2026 11:03:04 +0100
X-Gm-Features: Aa3M54qVJve9olKoW2Ey39afbnkwnbkZTkRnDksgUridqdFhm6PkvTm2EplMglA
Message-ID: <CAAi7L5cBh3jrrzFBZ3J6FzQ0kdG9MvVZc2=bULnnOxuN7uDsXA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] PCI/DOE: Poll briefly for a response before sleeping
To: David Matlack <dmatlack@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	Lukas Wunner <lukas@wunner.de>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 12:52=E2=80=AFAM David Matlack <dmatlack@google.com>=
 wrote:
>
> On Tue Nov 3, 2026 at 8:31 AM PST, Michal Clapinski wrote:
> > +static int pci_doe_wait(struct pci_doe_mb *doe_mb, unsigned int *delay=
_us)
> >  {
> > +     if (test_bit(PCI_DOE_FLAG_CANCEL, &doe_mb->flags))
> > +             return -EIO;
> > +
> > +     if (*delay_us <=3D PCI_DOE_POLL_SPIN_MAX_US &&
> > +         !hrtimer_highres_enabled()) {
> > +             udelay(*delay_us);
> > +             *delay_us *=3D 2;
> > +             return 0;
> > +     }
> > +
> > +     if (*delay_us < jiffies_to_usecs(PCI_DOE_POLL_INTERVAL)) {
> > +             fsleep(*delay_us);
> > +             *delay_us *=3D 2;
> > +             return 0;
> > +     }
> > +
> >       if (wait_event_timeout(doe_mb->wq,
> >                              test_bit(PCI_DOE_FLAG_CANCEL, &doe_mb->fla=
gs),
> > -                            timeout))
> > +                            PCI_DOE_POLL_INTERVAL))
> >               return -EIO;
> >       return 0;
> >  }
>
> I think this could be simplified to a fixed busy-poll followed by the
> existing wait_event_timeout():
>
>  - Backing off exponentially doesn't buy much while we're spinning,
>    since the CPU time is spent either way, and it means a response can
>    sit unnoticed for longer. Instead, re-poll the DOE Status register
>    every couple of microseconds for a fixed budget (e.g. ~250 us), which
>    notices a response almost as soon as it's ready.
>
>  - Do this unconditionally rather than only until high resolution
>    timers are enabled. That bounds the wasted CPU time to the same
>    budget per wait, behaves the same at boot and at runtime (including
>    with CONFIG_HIGH_RES_TIMERS=3Dn, where hrtimer_highres_enabled() is
>    always false), and avoids depending on hrtimer_highres_enabled(),
>    which as far as I can tell has no other users outside of kernel/time.
>
>  - After the budget, fall back to the existing wait_event_timeout()
>    with PCI_DOE_POLL_INTERVAL. Operations that take longer than the
>    budget behave the same as they do today, so there's no regression
>    for slower devices, and this keeps the change small. A finer-grained
>    sleep between the two could always be added later if a device needs
>    it.
>
> Something like this (untested):
>
>         static int pci_doe_wait(struct pci_doe_mb *doe_mb, unsigned int *=
polls)
>         {
>                 if (test_bit(PCI_DOE_FLAG_CANCEL, &doe_mb->flags))
>                         return -EIO;
>
>                 if ((*polls)++ < PCI_DOE_POLL_SPIN_COUNT) {
>                         udelay(PCI_DOE_POLL_SPIN_US);
>                         return 0;
>                 }
>
>                 if (wait_event_timeout(doe_mb->wq,
>                                        test_bit(PCI_DOE_FLAG_CANCEL, &doe=
_mb->flags),
>                                        PCI_DOE_POLL_INTERVAL))
>                         return -EIO;
>                 return 0;
>         }
>
> where callers start with polls =3D 0, so they don't need to know about a
> minimum delay.

I agree with dropping !hrtimer_highres_enabled() and fsleep().

> One thing to watch out for is that this does more config reads during
> the busy-poll. On devices where the DOE mailbox is handled by the same
> firmware that services config requests, polling too aggressively could
> slow down the response. Could you measure a couple of step sizes (e.g. 2
> us vs 5 us) on the B200 and see if it affects the response time?

I measured fixed udelay() step sizes vs. exponential backoff on B200
with a 250 us spin budget (3 of 672 discovery exchanges, ~0.4%, didn't
finish within 250 us and fell back to wait_event_timeout()). Medians
for abort, discovery, and pci_device_add():

  mode           abort (reads)   disc (reads)   pci_device_add
  ------------   -------------   ------------   --------------
  baseline       7840 us (1.0)   7856 us (2.0)  45.3 ms
  fixed 1 us       60 us (4.0)    116 us (4.7)   6.5 ms
  fixed 2 us       62 us (4.0)    113 us (4.4)   6.4 ms
  fixed 5 us       70 us (3.7)    111 us (3.9)   6.4 ms
  fixed 10 us      66 us (3.0)    109 us (3.0)   6.4 ms
  fixed 20 us      62 us (2.0)    125 us (2.9)   6.5 ms
  fixed 50 us      61 us (1.1)    124 us (2.0)   6.5 ms
  exp (1..128)     70 us (3.8)    109 us (4.0)   6.5 ms

There's very little difference between the step sizes. However, each
pci_read_config_dword() takes ~11-25 us on its own, so a poll-count
budget sized for 2-5 us delays (50-125 polls) will spin for >1-2 ms on
slow operations instead of ~250 us and we can't use ktime_get() to
bound it during early boot PCI enumeration since refined-jiffies is
still active before tsc-early switches in.

Therefore, how about going with a 10 us udelay() (25 polls max) or
keeping the 1..128 us exponential backoff (8 polls max)?
