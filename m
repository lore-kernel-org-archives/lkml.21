Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798096842;
	b=Ytd1iEarvCinMbCadwv/bDPn4OOwQtHeEvdg7/t14NI8dIZ5xv05rfXhB+pNQHBBOT/z
	 /MVQGjs2HMMRFGadiWIFNZAiusUDyjk8NVwcQitnW9HL11W1wD2oquvN6JNvHOMWbs0D9
	 1kJAGAVomwDE/Ij3XnciNl9PteITT4w//MQvvyBIcEeEc+RjppuB//jI0h5yzhTPnLU81
	 Y1BGMyCr9ivcikNiYVyuD8QgHtO589pQ5APF2+hQ25jNEJ46DvVMQmvAzE04CUUYVAVM6
	 y62mcvQ0kCkL7wzrtzwzEDkn7zcA4d6TwJ2/wRvn8YjyZh4MHuY4ZKKP2Rdq6ydl0dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mUvx5tRLaE4Qyl6Ki9iUaP/293nWvm2l7lrfzcgFR9U=;
	b=pGrDFYEUjWwqAR2317bAHuxYE0DlH5jX2ZqEiysT6m0mKTnCN3m6y/lNNScwxMF3OiIU
	 wi7vKHlhuc5Q/twYuq+eoh6Wuc7YGA8mQxGC9Je7EX3iEYAwRBs5MSmREFPLgsPpysgry
	 oCJg8Stqx/hPQCj86M2CseOOC6VLx/aMMjYo7mku3Rdkf+yJQoEmxSZ8kCourof1GIWeB
	 QUXkXzo0gsXxGKFwQ5DHfGQeovQ8IDMEueqyBfiPf6julFh9muAG/fg7nmH/6l9FdW5JW
	 JVtF35bdB5RlAzkO0T7rbUCiijyuajEE0j6okRep/Tuq9RUv9Xr2WNUg+xYzVqB0ZEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRdWMgu8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7E5606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F7E5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRdWMgu8
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so1618905a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:20:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798096841; cv=none;
        d=google.com; s=arc-20260327;
        b=XqAKXaXyh6R/rcMmEt2LRbObx2JphTp2rVJzvdhuq4e7UPgsppE5YfAIdLU80RX4lE
         xRQpR8rf5Oaf/Zr8l55U61v9OftkKYnQ0812h3r7H4NVVNCChQcdWDYikoGy0YE76CTw
         UJgmYh77yKwqdFUJVAe5qa2dtGSccp6X73zVo2dVNFv4mtRYiykUbfxXK1bxrmPhrcoS
         JNUSMFr2ont3fXXEA8hGGmvm2MFYRD2c42r983WQMLsiQPsOHN4C6poKsMtGQUW6rZDC
         EXk7ofGQbKwOVPp1v8/fBarGKz51UloACXBT7A5DJ72UkcY2/WlWVHhz/bxF2Mhkw6zI
         UmwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mUvx5tRLaE4Qyl6Ki9iUaP/293nWvm2l7lrfzcgFR9U=;
        fh=uCzVPd/C66EVJyDZ9YQ5lbYb1dMtIL7DnwQyxOTB5is=;
        b=CSJJlrhDMiQ03YINuHi9TcMO/WktBq0S1xR2NEvzOiy1hRk0uk63/RdbdUhB+vcFyL
         L0hZUklfVmXzOMV5/toONr0u7iKvG9HXsZbstahpgteBzKMByk8nlTNhrVWlkWZDNEDB
         PJtve3ehNHSY0/w+RqAlFagF48Fu5jXwZzqJPXyIH0a4V9aal3sxucNajtrEnAIvTvXs
         1kNQjaUn7zgKj2H0KjpC5waWJwxBDfY+UN00QvTxPxVtbwd8mX+4KU9uxgl3fp1JHPyH
         idU6jyd3Y3RMHUXfwAGGSH9Q7Jup55cAh8IQldwAbmbzrIuO0zlFkN/SD/bSRW+fHBtY
         glAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798096841; x=1798701641; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mUvx5tRLaE4Qyl6Ki9iUaP/293nWvm2l7lrfzcgFR9U=;
        b=qRdWMgu8Tv2PhuzPl8KKOmnhrZZXoK9XFxVtm1wG9R6qRJkYgcRybwlhz4ySwsHixo
         la7FB1mtSsOoLhwOuI/M2J6hhTwv8rtxe1LGkjVXn/FkDwnABA8DkLALUXgIslDH7e1a
         QwAo1Jv49/SnMu5igqR5TDmjtbUbGrSUg6fhEscBShskPJ5DJkFnPoaeG/Tyzc1VBC3I
         aO6Ot96/I7vpIecee2t6uS+/zIvg9GfVEk8zLGYMMcBso+R65xlnFCCmYXlZ0hAQ+VRK
         ufTEyV/ZaMOm5uoyKqEjtvretBZyOQXZkBUlWQr1JlxqbJ3DNVZV/ATdnSMCcxNVPDXo
         iAng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798096841; x=1798701641;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mUvx5tRLaE4Qyl6Ki9iUaP/293nWvm2l7lrfzcgFR9U=;
        b=nakLZk6LGLcw8ty+ksoZjcy2IRoGOjsArF1rZRwE3iQRF2/3u5HOjsbECF3VTlKtPQ
         2apXkWYl9iBzaTCSlql8XjnPseO0WeTnm8hR2vk+SOhTakDd6K5ijLJumg1YZsRIokqM
         qWSuslGnr3xg0L2WSuajlTWB0pVCfLmJcs3UWvutdcK7QVhWP/xD+1g8ulvj3zfdtJLq
         IQbwrHwFiBriPYEQq4vDDzhCscbnaKfLw3thetFBO35aLcZolZhPAgxL8c4YyaiuOo9M
         mE/Ob/blxVJPB4yT/aXRVWNusof4ff2KYpvzR9IdAVR1RkbPNo9MvixrqWxY9U4qSpFO
         Vz+A==
X-Forwarded-Encrypted: i=1; AL+hErGiIw4BB3PJorJcjcdkTPYsPPyB5w7Am8V0Cj0ELUSKEUsNU5rXKow3RWDAfqAJ04PK8cg5fcgh1X8Ca7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp2xpUuWZZANUCiM/ktxkpv8o4CZDxlGjQcc+TqSfKG4sbrdSi
	/smy6I1oBkBTI7YI3UeYDTLEz3iUaBp9QSmnSbgGRNgKkYAbRVfCN8DNbUMNG4SmxTlS/bbqKnX
	dAzM/9JBx05rPVJB8mAafzlMUu5mx9VjHc0w=
X-Gm-Gg: AZFdTZfxD+vEgBG9m68hr/PNkALqTwwOI3Lo/HauzBksy+vYmqYbtK/jSNDpfqrl5Ml
	+SspQYuoyIOo6N0sKmKPtJFdMxJLWU50i4lVUbt5VWjfD7yH9yLfY3sRlppHM2GrHj7TK4J4lJg
	IvIj2cVLXYAKsVM5PmE8xvga9mJojhkvVJPz/BuLCnlBW2J3VfgO+BfNAHRUzVwQ6AnDMKDldQi
	QBWu5IXGPSMo4NuF7Y+a2HXkmXLjgEG/kd9M6QneRvl32xm1KhfThGWOaBpvWZPsTJtKaHIGQ/M
	0T9VJTiCHL2K0EsonYQClimBTeM5tKCq7K2lEN8FWS3C5nOZGf8hgqX0W+5YxPhgDVQcwstzW8K
	xtTL66KjJ2W0sku7lgRAzF14Kc9/8IJAtZ1HDqzkS9z3onVwRVFq5YVpIhy7cVkf1yjnsvwqzmL
	S0RXhUa/fpRpCj22o=
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id
 98e67ed59e1d1-3bbbb7dc4e1mr7959462a91.49.1798096841569; Wed, 23 Dec 2026
 23:20:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?7KGw7KSA7Z2s?= <amuro.june@gmail.com>
Date: Thu, 24 Dec 2026 16:20:30 +0900
X-Gm-Features: Aa3M54owwotWDoZF7J6RuvAotbnb-2Ww_vcYL4favnN-MeXEekMJIJ2poynVXcc
Message-ID: <CAGxXo9p99VDdFSBCk4iHC6g+vRAJ5msZu1zy9LSfQ9Vi2rZo5A@mail.gmail.com>
Subject: eventpoll: ~69% stress-epoll throughput drop on arm64 PREEMPT_RT
 after 0c43094f8cc9
To: "namcao@linutronix.de" <namcao@linutronix.de>
Cc: "linux-fsdevel@vger.kernel.org" <linux-fsdevel@vger.kernel.org>, 
	"linux-rt-users@vger.kernel.org" <linux-rt-users@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Nam,

We backported commit 0c43094f8cc9 ("eventpoll: Replace rwlock with
spinlock") to a vendor 6.6.65-rt47 kernel (PREEMPT_RT, arm64,
8x Cortex-A78C). It fixes a real problem for us: stalls caused by a
circular wait between ep->lock readers, a blocked writer and CFS
bandwidth throttling. They no longer reproduce with the patch.

However, stress-epoll shows a larger drop than the commit message
reports (-30% to -47% on 12 x86 CPUs, -4% to -11% on 4 riscv CPUs):

  threads   before    after    diff
        8     5338     1657    -69%
       16     5888     1708    -71%
       32     6110     1722    -72%
       64     5997     1668    -72%
      128     6018     1667    -72%
  (events/ms, average of 3 runs)

Both are debug builds, but the patched kernel is similarly slow
without the debug options (1753-1903 events/ms).

During the test only about 2 of the 8 CPUs are busy, and most producer
threads are in D state in ep_poll_callback(). So it looks like they
now mostly sleep on the rt_mutex-based ep->lock, while they used to
enter concurrently as readers. We have not tested mainline or a
!PREEMPT_RT kernel, so we cannot confirm that PREEMPT_RT is the cause.

We understand that this is a worst-case microbenchmark, and we are not
asking for a revert.

1. Were the numbers in the commit message measured with PREEMPT_RT? If
   not, is a drop of this size expected there?

2. Are there any plans or ideas to reduce ep->lock contention on
   PREEMPT_RT without bringing back the priority inversion?
   We tried commit 8fab552f0185 ("eventpoll: check the event mask
   before taking ep->lock"), but it did not help in our test.

We are happy to test patches or share more data.

Thanks,
Junhee
