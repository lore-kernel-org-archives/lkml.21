Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989268;
	b=h/pgVq64j0AdwZhH3czSQgMVAhgI/jgq6750DhqyALAul+QRUyiUqxxMwMgiSY2Ja13+
	 1hhuZIHzOGNBLPrPmHdT4aJdJ16ytP00+OFFlAmgB5x7qRBBRSjJrEaaar0l3787Le0Xs
	 UXwsS/tK4dKK+JSxhr7yMxLBLy0wpKSbILbXIrys1PAa5h5CUp5K4CAsiNu39K2+ok5pg
	 nJ19LTvD7/H3Er26PGdpCxgiCJQJyJX2m2wOYb+jUy9fbcLNaxnGbwaDU5DLxwdJv6/Hy
	 bVFCDo9m43Jm2Q0TDLdKzQCPAYbNltnqIIFASxaRHAzeOAy58vLbIbV2D4iSNVUzktQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tImmFBGuznighNMMOFecDbytSYoWnxdFvMVc394rNQg=;
	b=wEThmhIqO0F0LhPVQbZd7qFerj8Fxw+FjvGGitRI4MsfY0VxW1+8KFk8F/Q3Z28p1iiL
	 W7ZHBteUuWHn2Y1a4aFlQNDdZsV9tqy+s6VhNXMnIhLFwhFiBtMB5HNXKG2dvKBDA6txz
	 qM+PJ3Tw/DNMEXniua8ZtN8VLMjrtM1bqPQuJRj1d3BibB0nxzDKy15mDhhcQ87BeUXed
	 +NYmKbgy8dpMPir9nrneCvkYKJYe7HqYTFQ31/5RdsyzEb97/F8SIhgKiNcR+dsApAmBA
	 ZogJbwTNXPxD02vkZZ6RUg3Fy5LwfJSmWRzEyba41g9smz1zIN2Wg/dtdTayYr0pOPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qob2gfKK;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A73606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13A73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qob2gfKK
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2e1bbb7dso2967395e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989266; x=1797594066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tImmFBGuznighNMMOFecDbytSYoWnxdFvMVc394rNQg=;
        b=Qob2gfKKMdMXb6B8lu0fgFA2PLkGeI/y/xC7gYlO4G7I7wUqzDLiXsMy4J+c33CVPo
         6M3kDGX/5Dl2Z5SzTjA7MOlkwlBxQ2koM31WkzNuHfseVUrmw4hK+NgDLEcbZFvefr2o
         Xnqz+oo9PCf6dNRwsjtPGP0ozzpsRNvh7/O7ChAyElBI+Rsl0MaTuA0D8JB604t29ZfJ
         mjUYDC9NuiZO7JsrpWhY0xZhBzQ0gXGUOw6035wUp64LwBdAKry0jUjw7xdCDZ0X/a0h
         NeDx3K4VYy8plG6HY6L3SdER+PTYbYaQV7xV3cIjKGKcNQ5nV1947Hhp2RcsLjlETfr7
         8yiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989266; x=1797594066;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tImmFBGuznighNMMOFecDbytSYoWnxdFvMVc394rNQg=;
        b=snPuSscKokyeclVbQjlWhyPaO+RlP/RLrX6xGpyYYtNflSHYP/kHn6BY8Gmi0VIMGl
         UTHt+VVgKv7begBqK3OzAI1c2mWb9mdB1nfd5l1qLpWig9BvIfKuxjesNFTXjU6Ia5WW
         sMawysNDNHu2eJ54amn2RMqEPtqBPp6S8Z23QFt9hku2ejZOPRk5sU5xhMMHs4y8xFN6
         AAxTkFsyxlEnzUcaPpdMIYZ2tnxO2LHmljusECYOXJEBfw19HJ3xJ3WZ6nAYOUEPoGWH
         dbjwXymPqyGDXP+LelgWsb24kYMYR0BrYkWqzSys/zLjt3Q9IkE02sTtkrYDBPJQp2gb
         5AVg==
X-Forwarded-Encrypted: i=1; AL+hErEgjTyImUQIIocLliymwBgrUgXRwzMqp8z3CJm+Q7kOPDk5kO/mqs1gjRg3Mq1oy/Uw5hC/yxq6JcpR3io=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5XD7PM5DfcP5djMHWWCpzfzyu7hpOTNvOUxrTQGubwCdn51Jo
	LTiulVDeB0Cvw3xl1j4eTk24nyfcPDbMwOPKjPnlZX1SJAwymAKWEZhe
X-Gm-Gg: AZFdTZc1Y+Z6SyWF2VJbthwTKoFzXWcudI7ehBNC00Jpl2Lf5QO/IJ+0q0kRqbC50/S
	0hEP4vM8KFpENjJ3FcbLlYYufDAuPpJHR1ujPEJ/lIxa9ZgxFTnfkgf+j4jvW+JmBCUWtRuDKfE
	Iw7vK8Y0A9HA5i/LyrvseL4fkSHLWPd45GTou5Uc+gaWV/pUfnPCY0vpFgNauTYNngY88D8ayCP
	fIdkidBAEnvf0buKPTYF+qNqohfOuk5a+fU59Mg1G7VOKNqvWOQovAPBwGhhn8vTF3j2WqwehyJ
	lQwaEegtX6cN7dNL/BQ+k0p3VwB6SpiYLcBc3LdTsq/AUhecOZBYjKzR4vknZiByJ2T5e8L+FBA
	Gre+d3JNqDg1gGxcU2ns9QqNUrSre1wGcQrW1xV7CRQGFTu7Z28tTuLFq1DUfodHfUjtQSRUOiH
	Z/Mywvn7mZjBg7OqmsLtKHzMXVOS18DTa10asitkCAkTgQAKwPQBWHhHTZt54eChzfBm9dLCEtz
	cfnWF8dlWxgFlb2qI5AnwNulaorI5CyNKDyE2YBZZ8EZZCOB1iiVGVNEDUv7623IQGtHlRv+I5S
	tx47wxTuhKuARvvbiEWbNbGrqGHsR+PVm2TYWdEH0PMkjGJrw63Rpm9YfpM3AHtcnw==
X-Received: by 2002:a05:600d:15:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bc27a30da0mr40548815e9.26.1796989266340;
        Fri, 11 Dec 2026 03:41:06 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm35119875e9.3.2026.12.11.03.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:41:05 -0800 (PST)
Date: Fri, 11 Dec 2026 11:41:04 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Ard Biesheuvel" <ardb@kernel.org>
Cc: "Eric Biggers" <ebiggers@kernel.org>, "Saurabh Singh Sengar"
 <ssengar@linux.microsoft.com>, "Jason A . Donenfeld" <Jason@zx2c4.com>,
 linux-crypto@vger.kernel.org, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen"
 <dave.hansen@linux.intel.com>, x86@kernel.org, "H . Peter Anvin"
 <hpa@zytor.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Petr Pavlu"
 <petr.pavlu@suse.com>, "Daniel Gomez" <da.gomez@kernel.org>, "Sami
 Tolvanen" <samitolvanen@google.com>, "Aaron Tomlin" <atomlin@atomlin.com>,
 linux-modules@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>,
 "Mark Rutland" <mark.rutland@arm.com>, linux-kernel@vger.kernel.org,
 ssengar@microsoft.com, srivatsa@csail.mit.edu, jloeser@linux.microsoft.com
Subject: Re: [RFC PATCH] lib/crypto, lib/crc: Select optimized code before
 SMP bringup on x86
Message-ID: <20261211114104.5941e346@pumpkin>
In-Reply-To: <8010a7e2-4ae4-41bb-9c20-637187a482b6@app.fastmail.com>
References: <20261210163806.1246348-2-ssengar@linux.microsoft.com>
	<20261210183100.GA1623288@google.com>
	<axrzOgmhllba6ahx@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
	<9e2aa4dc-0bfd-4491-94e9-45b8823352a6@app.fastmail.com>
	<20261210192427.GC1623288@google.com>
	<8010a7e2-4ae4-41bb-9c20-637187a482b6@app.fastmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 21:59:06 +0100
"Ard Biesheuvel" <ardb@kernel.org> wrote:

> Yeah that goes a bit beyond what I was anticipating.
> 
> I do wonder if the codegen really suffers that much from simply using
> more complex cpu_feature() expressions, especially when they are all
> ANDed together. _static_cpu_has() resolves to a NOP for the 'yes' case,
> and a JMP for the 'no' case, and so there would just be a sequence of
> NOPs rather than a single one.

Could the cpu_feature() logic manage to support a logical AND of multiple
feature flags provided they are in the same flag word?
Seems like an exercise on getting the pre-processor to turn a list of
bit numbers into a bitmask?
(Which I did for the nolibc printf code.)

David
 
