Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797244834;
	b=ecKEDovoNtTACQ83gW0GiLG3IflNZG6rfAgQrDCUe7yxvK6JleB7U6Wu3g85EH6oMR51
	 n8WSwc/bznbItjfLkhjLTLHxn2nE8omckjNDMrm1ba+wpdykFp/egUbjTrUMGkABUbz9u
	 5VvDNGPdo978/yVRl7oHl9QSyF5yJTOu/HUwqsBxJEDPP3BBFP4zfb20wGABcVUVnWMoj
	 qFjPr1FQWEIxGlu5qx2slbT2Di81KwbtBzG8K39s/gTAkSbRaqQXL4OQxXBM05Cmcq/4d
	 /jLlxsOPnGPfOmAMV2EY9Bp8QFqigZXZXuYwfzk7EJyTOpJZxW8FiXN62pm27NTsfrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ur5coUvphmu30smayD7wCz15ZNg2bT7PcH9OWVK9ma8=;
	b=4/hQxpRBK+fLnmwb2CLnZL9fJ9tu3PkrnEURsiHRqRwnR5KJgq1tfvaytvwVWMFCMMnJ
	 8VvMi2RIHYxYXRrLjYMZoRSAl1LofmWNTo25KvgzrNBj3oKa2shhdoH9JWkxM2RJ2oj3n
	 +E8JblmV9CGpsDnlev7xzzF/Hi28NUbdliCgj3bpYFhD6lJJJ2XvKjjq4d0F+gqACR6y5
	 +7V6o8y0ZDbSrS6rD6RT26p4YIlvsC7YgP4ewivn1DYVqvcSEzZM8y5VWgDjZ5bVVmYm8
	 v08wDXV9VrgfO33fKiaec2PDosqK2TrlaHYGLZNdsJ/5q+SqsPIrYfnnZQxgafCKFGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=TuyhzK97;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31CE606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A31CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=TuyhzK97
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b6202bd026so408186c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:40:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797244833; cv=none;
        d=google.com; s=arc-20260327;
        b=lyY51D+JRI/dUqMq+oskKSZYrzTBlFkTbcXZHAldmCPMEs2yyhbd4wOrsrRP6ndSnu
         JeRJ375FyQ4UBmuL6ECfm16lMGZ4FpNIFm4AgQPjpElZDYgKYRrxLmMJTcdYTtNOZ1P1
         QS4jHJHMt/bD1wyoWcBTyHZH2KnJq87ZlpUP9QNruyRBzcKBTUFA3Ot7KVZ9jSxLDCe7
         P8giGIhgmZkSOAuNpO56h8zVf63jOUuboKhe4BwCZ9oUaFvI60J8AFB6h/hHCfqEW066
         RkIzizPesytKsgZ+E25fAu4NPNDLYTNGtDBkFY6lNCi5KwTO3npPQE4UzDwgb3meGTTO
         zuIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ur5coUvphmu30smayD7wCz15ZNg2bT7PcH9OWVK9ma8=;
        fh=3PQPmVSWpMpKAUxBrjEg4jCjJWTCI+0ygyEYxBs4VwE=;
        b=dWEXrCaN04w601hlST4liJlevJcnYtGG/lS1mLMTm3BM4ygFsHO3rWxLnDUAiQJjty
         ggnlNCqlJx6rCoZSd8uaN/QNnskQUAQvBir5WOxNoSuzthHZb71JEx3isMalpqoXF/xY
         pLTgLHJmmDN9fz3TEL3waEBSg/DIgSeUv9XGAsDDY0skrIG497wXT0u8MMIlTCazlC88
         Y2UWwDSo142YrqveX7YPoE+GbCMz8Opw0IBFRjGJTF6PYNohA0xeXROHAaxZ+klkGSFT
         EfSMUnPKLzGU6y03vfpeJC/9wy+w+D4hkuBs1iQdB4/9OueeXCOqVe2nNwgy7+yk0Txn
         Fkxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797244833; x=1797849633; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ur5coUvphmu30smayD7wCz15ZNg2bT7PcH9OWVK9ma8=;
        b=TuyhzK97FFsJCPkT+8SCh9CofZdGw44WrxMKNK/7jOQmDsoT5asA4zKrpZNuGGWxxB
         iFny+7vDcKz82BFXb5tomYXSmg6CRTOG5senb36tRnaqo0gg3NMpQK9xeO4amuBh2u66
         biYPxioNjf6h2bvdmRwpReDXq39D0pCH3Ilew=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244833; x=1797849633;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ur5coUvphmu30smayD7wCz15ZNg2bT7PcH9OWVK9ma8=;
        b=bO3DIw0RTwUoVZILHCeGKGrhoRt2Vo+jEGbA6Tof/yed3TgwtelcMCvyIlXMFvRABE
         ySj0dZvMLQ3ppN4LWSBzxmg9P6GZBZyWCBMqIzCoMy815uhJH/vNItG4j7G752j6h3qJ
         yONu6LhnvTcNxk58oL1kMsuYEN4K6ZVy/OIRpnULykzhnlgizlNuYpfwLUirIaynq5F+
         ILXZON5faVuVDwy45HhmEkl6QRItZDj+CK7srZVG/D2itvaIpBAoO+58NTAPh+0Kxk9d
         gs2H8shOcRM9RlfGtWuqTrjiHuo8RL+nxLUIGa5ZG97lQqJywA0fLB3qTXm6jwuMbN61
         B0dA==
X-Forwarded-Encrypted: i=1; AL+hErGE5Ua5lFX2vhvwMaVNe8hziyICUBdC2U5kPGKU5n6sBgnRCrgWU/ad3Z7Z0256d63TJIe5yNPwmVtIjOc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+q6BtWnRUeaAt+C+NmoSuLVXP6n/D0yNUXDitWBPIAp3L/+Sf3
	lcfijFWPfFm3CIEPFqogaM+EQqlQMuApcWaLiYUaBHejmj2dQG9vUH3czQwsyeDHh+I4MW1lN/8
	abVzvSV5zIUu6veJYUYSBhLpQTaBUqkWPr7SyavDJ0A==
X-Gm-Gg: AZFdTZeqUjZ9REsQDzFJuR1dhAQJDpHZ7aazLIFSFddyqqKDfW/j2DQInLBmjen3LnN
	8D6/T7EEluoo8NykM13Q05MC12xCCCNkS4rZ1qlkkdFG9InSoDlXO8VpIxSziQcU6X9x7VIQk/r
	9QzdLk5f0aPYra2wXgWAM+StEK63BvK+e3SrvCDzcc3eB62/XUkIs6emOQ1cqn347G0/FN5GivQ
	EIzOrx7c9AMmU2aDyFcCv179cOcVrZrqhlEoamxWNqhBGyGcLGotOySDim+sPFtMJnG/F16pu/T
	2Fsk3J43tDxFxN+8cczozrriNNbuZhBe3gX7YmLllfUuNZVALKi3CirQubUpYczfZZ13SVuauyx
	3ZY/rhbyEyq4EFE1E7tgpzCHg5UjDenbLSO2jog4PP/SeCEuIrKcMUkzwmV9I
X-Received: by 2002:a05:7022:6a3:b0:1b6:1dbb:59cc with SMTP id
 a92af1059eb24-1b621461e09mr9187265c88.20.1797244832647; Mon, 14 Dec 2026
 02:40:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213072819.2694518-1-shingekinocore@gmail.com>
In-Reply-To: <20261213072819.2694518-1-shingekinocore@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Mon, 14 Dec 2026 19:40:20 +0900
X-Gm-Features: Aa3M54qhNKDWux4Ohp6Xvhf-WQtj23XeaZXJkfmZhSE0FuRc_ag_WNXR71JHiFc
Message-ID: <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com>
Subject: Re: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
To: Tzu-Ching Yang <shingekinocore@gmail.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
	Finn Thain <fthain@linux-m68k.org>, Yury Norov <yury.norov@gmail.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, 
	Greg Ungerer <gerg@linux-m68k.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tzu-Ching,

On Sun, 13 Dec 2026 at 16:28, Tzu-Ching Yang <shingekinocore@gmail.com> wrote:

> I have no 68020+ hardware. The ffs and bitops KUnit tests pass under
> QEMU with GCC 8 to 16. Finn, could you run them and find_bit_benchmark
> before and after on one of your Macs?

I boot tested this on 68030/68040/68060 and it seems to work.
It is a tiny bit slower (measured on 68060):

Before:
  [   66.040000] find_last_bit:               129455001 ns, 163993 iterations

After:
  [   65.960000] find_last_bit:               131886874 ns, 163324 iterations

(I did this a few times, all of the runs were close to these numbers)

For "does it still boot":

Tested-by: Daniel Palmer <daniel@thingy.jp> # MVME147 (030), LC475
(040), Amiga 4000 (060)


Cheers,

Daniel
