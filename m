Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797169517;
	b=1ksPZDUHm2jHSAthpfBni5K7dJHJPpXpQMYA1yqhOWUAQFT0hgDYpk1aJFdvYslumtLM
	 Nu4sU8F7nwpVTO9t+Ov2JQ+thdw7RrBFeqGNjbetB5mEnWQwUr/dCTrT6VQ5rnEYTOyB6
	 Vpv+h02nUDjMUVMTROR+jPkQJg0UmT2Mb0lu1wC+NSSMo/j2s1/1SeXtI3jqwgUcBnA/K
	 s0/pVvCnP2tUtpizBCHePfKvyXGtXlM5LjKAOFYpaSL+Ji7ALSbmzguceCQefBjBthNlb
	 LLbIjw8L3F+qv/tMVPJl/f/NiMgmrUuKp4S8QbgaTr6SAio22knAjsem+l4iUC8/0gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3RGsy8l7CRGJPm0zXSDp1cDdhJMNRyuyNCXrCQwti1o=;
	b=yy49Kx82GtOslEAj05iA2uZbscoWQ5NxrwPVJJSG+A+2nuPMuwKsLmFcuWz3hU3CmDM4
	 yI8CPXSKm1Kq+84HvKb99AFbvaGlky+VYgWl+wajVfhRyelfdDu8m+AcXf5nVpglF7dGe
	 ZaEkag/AvUNoOak26x5n/7GXXHx2TFonp735C2xeEjO0I7sLxMKmCXuUqijydSSO57suL
	 s9EGILggxkzPGB8W10iv4Ov+gl/lT2X5kR2TA4bwsETOZ3u7NehI+M+jH8Lv1AyKbXS1Y
	 LSt0r02wldX6lLU5Cs17eDpuuBKYmppgcPntopHqwjFB6JjJ5yUUbDOkhpWAs0CJdaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrmWXjSV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C877A606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C877A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrmWXjSV
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5273da69b9so451594666b.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:45:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797169515; cv=none;
        d=google.com; s=arc-20260327;
        b=YrepVnRpRVF7wwMQngiHqCaHpTuSHrcUI2TIi/1fdM+QYedqNy/8TtszfTX/3QGSYD
         sLifI3Bt1vNdygTt4VWnX6mgab4YjJ68mkYMSO7be4kqEAAa0q6svee6AmiC++hDyu1E
         IGr/rmtVgByMDHKIC0AEPgeVuLD34oO0tkz4kKp3pN54aB4xvsqAVvh9XeZYrrV+apqa
         NcnyHY2luslnWX6wTz4Z1Be2YvYkuQzSekzOq7VFfZAZJ1lsBQuV7rI2smxhCzZmeY/P
         VxyKzWp3VaiBVrdlmkNRDrz4mRCo2LKNeBX2wGg4UAXMe3OU5rERDreNiVfj9Yqxn8rq
         hdEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=3RGsy8l7CRGJPm0zXSDp1cDdhJMNRyuyNCXrCQwti1o=;
        fh=gSNCiT8FLYRQzewKPkc3umCvsu/324/SOXsRJTynZ+U=;
        b=ME+sG8gaMSt+VMlJ8s7ONH0UozhVIVlyeA6D9Ee0tLxhl1iH20XwmnFLB8l7tiQWki
         zLUZFyJYJ0bXEzcJvWlmNeWLTJb0HzvcDNq+J7QoOovvQqgQKKZcJ2kX0d93IjzoZGwm
         4r5v6sw7/J1xLwQYEbuu1kn6CNp9cR0VGiQKg7ORdM63/1nqBHwNabcBRsvaJQiw20Pv
         Lfn/8FRp1/cuBiBfHJhQDNGyrK3a4qu7oS5rjCoAGlQ1AaOltNk96ehqGkSnfrQFW8mS
         jDTdQhq62HHJm6lveNSPy7/Nu2g8MlJ6UVJNG5DyFENPQ9wkdBV+iKLcmSqYZyqDqpns
         eAnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797169515; x=1797774315; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3RGsy8l7CRGJPm0zXSDp1cDdhJMNRyuyNCXrCQwti1o=;
        b=zrmWXjSVo6oLmSdvNwl2Co45JkYJCx3iuF1z/l3Xn1a7a1/2fJttc9eYs+afnmUPOf
         xu//uKZnpG0Z1gBKQyIbARslEzpJSJEg2tsOIG+Zf5qWGPVf5y5XUNnWbJI0sQY/Map6
         TmC/7ZFyI6PyyjheQQ+UCOhkfAO/peg2zzrydzXoyDIVdNGQPO250EfKDqhunCb6Uz3E
         u43ntf9+0NzGhttFliEeGM1jpkFFjOOCWvaTRW2E7N6N7O5B9oB/xu0tPdSJaqAEkUYK
         5K7STK71/IeyhlwpDWN8oeCCXK4npRPy3I0GqgTFLwos7qK/3I+qO9QgX47bPh9Jhi77
         sOlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797169515; x=1797774315;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3RGsy8l7CRGJPm0zXSDp1cDdhJMNRyuyNCXrCQwti1o=;
        b=Qqyz7xZNDDdzTgTwHYfRbGXPX2stnnthXPFySUHpKdB0xEM5Yz9PWuq148/on1PD7a
         fZuI9Rgxoe0mSFrJxjIx9+BBzg9XRYEJEVx3BbsOCzbmmJnj+vsX7F2eUzlSm8eLpWze
         aitk4dP9UFkHKH5od8dvePRaec9JTPKxcLoNAzOXLbknR3Z0V4pGirObJYtqhRS/an0I
         Ol67d4tUkoXYPrlC1XjG23d7AToR/k4MC/6SXh0ret2t4AtJhnoPisd7CIUO2JtIiMVX
         oGLP7Y2MEISlaVLYZ9uyg1dfv9tYq+ipELFIsSWxVX1rjogkf4zorhqjkVaRfUBiWMCl
         PZXg==
X-Forwarded-Encrypted: i=1; AL+hErEeV6wFZheCu5n6gudsIf7DIBNT8g1KrjZMLNJeamDLLmHQZik24g5tD4D1w3aukH8Yb0lyJ/WDxNfjK+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOGUCchrbbkFolTKPccnzXWZvYQlyitVKAX8DNkbbffLvqdYCK
	vFG6Z4j8Eo6x4x5J/gdnG3qO4xllUbi9BvokiF6ALcNuqGeNKfOYvC9LVxVpfGD5bhqekGexXR8
	HoPcxk4+mrSJz09Vu+C87IGzUMa7L53k=
X-Gm-Gg: AZFdTZeAFIrQbKkeJua1xot3FymeEcGFJCO2Ubs+OLxILWm7l5v7z8Yo1e6Lt21OkAY
	IP4qu6mQnwY/MXJdJBv9MyFw6QAzHGASXNZAD1JGUtEn/9esekdHJ2toMSi7AUBbG5Aj6/PfAOh
	TK0nUkvviF0kEOdKQvUOEVIDp8lmBYuagtSzyGk8hHo37sAd67XqjjM55h1SoN6Qbhhl0Nji8W8
	49opLK24imjYMdgagjKbs1Jw6cByvIhgVN+7edO6PibW77uNKTq5hsMt9dNkH0H6H5KExLgB7JM
	06KVh5A0WkNo8YZv7KcobfMMEbfARv4xWaMPQhMjykXHtuWkpCeSCYi0HFsh7YWR7juJQi2acd8
	XrOM6ILXMNVIXf44iSQ4lWljmDfww48mE
X-Received: by 2002:a17:907:2d22:b0:c55:4d56:2283 with SMTP id
 a640c23a62f3a-c55f39b310cmr218888166b.28.1797169515036; Sun, 13 Dec 2026
 05:45:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 05:45:14 -0800
From: lxldev.contact@gmail.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 05:45:14 -0800
X-Gm-Features: Aa3M54pRn7f7h5Pj8Y7NPd-pDU7qssU8c4zbA-iFqutK3iWg64PEiU7wnFb_Dis
Message-ID: <CAN0v7AqSyUwVsOdmUEEMNqPQLOaGwX6B5WvADo_tKeu3223tbw@mail.gmail.com>
Subject: [BUG] PCI: vmd: Panther Lake 8086:b07f managed function fails probe
 with -ENOMEM
To: nirmal.patel@linux.intel.com
Cc: jonathan.derrick@linux.dev, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I am reporting a reproducible VMD probe failure on an ASUS Zenbook S14
with an Intel Panther Lake processor.

System information

- Laptop: ASUS Zenbook S14 UX5406AA
- CPU: Intel Core Ultra 9 386H
- Distribution: Arch Linux
- Kernel: 7.3.8-arch1-1
- BIOS: UX5406AA.310

Problem

The following error occurs during every observed boot:

vmd 0000:00:1c.0: probe with driver vmd failed with error -12

The system boots successfully, and the NVMe SSD operates through the
functional VMD controller.

PCI devices

0000:00:1c.0 System peripheral [0880]:
  Intel Corporation Device [8086:b07f]
  Subsystem: ASUSTeK [1043:1464]
  Kernel modules: vmd

0000:00:0e.0 RAID bus controller [0104]:
  Intel Corporation Device [8086:b06f]
  Region 0: 32M
  Region 2: 16M
  Region 4: 16M
  Kernel driver in use: vmd

All resource entries in /sys/bus/pci/devices/0000:00:1c.0/resource are zero.

Relevant kernel messages

vmd 0000:00:0e.0: PCI host bridge to bus 10000:e0
vmd 0000:00:0e.0: Bound to PCI domain 10000
vmd 0000:00:1c.0: probe with driver vmd failed with error -12

Possible cause

Both B06F and B07F are matched by the VMD driver's PCI device ID table
with VMD_FEATS_CLIENT.

However, Intel's Windows RST driver INF (version 21.1.0.1006)
distinguishes these devices:

B07F: VMD_dummy_function_inst
B06F: VMD_inst

Reference:
https://github.com/arakium/IRST-VMD-Drivers/blob/main/IRST-Ultra-Series-3/iaStorVD21.inf

The absence of PCI BAR resources on B07F appears consistent with a
dummy or managed function. The configuration BAR size check in
vmd_probe() likely explains the -ENOMEM return value.

Could you confirm whether B07F is intended to be handled as a dummy
function, and whether the Linux VMD driver should avoid probing it as
a functional VMD controller under these conditions?

Expected behavior

The functional B06F controller should continue operating normally
without an erroneous probe failure for the B07F managed function.

I have not yet tested an unmodified upstream mainline kernel.
Additional diagnostic information can be provided if required.

Best regards,
Eser Kubali
