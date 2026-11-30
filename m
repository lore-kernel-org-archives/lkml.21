Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058629;
	b=OepPlOtjO2qVbr+4Dqh14npnZFqfO01MOzGcAbuIoejI5ccAIGtE8/KtrjnyovEc1U3+
	 TV+ZcCVEASHJm+bekb8PZfqD9Td0f1XFmVCASP+2B5i0RcvF53U3minhrmuxW5u1TOc4H
	 m02KBUN3/kvxKxZcCpJiRQC4CA1rkCVJ45E3Pd8U5mP+HrrIZiDLVJYKd3Cp7+bdZDjVQ
	 otyAmamQjzewNF/jZWpGETEboDEWWw62x0PiUS1t8d03oTQRFvniImKhJVsP2i+XlDlve
	 088jD/9PfIWoHKZlicdc+Tbr2dbdZV89WRUhEucSku/3LxPPcQKD4q6Y8lZFPC8XJhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vAffCLgT8csX4SMCfdM/b4PWBs+MWn4rUx+d5MvxQ1s=;
	b=cvKhNtT6fBXoIW8B5OhK7BYovPdrYAP/RCpFKhzYEjqkuZH6Xypjv/gouC45/6+K2nWu
	 Ypj8wNSFytN/J51tgxTbTuj6+deeHAxICK9756YGlxSIye/FN7222phJnPjh8gNrZvVeF
	 MxCQuFoXVcByk7qCW1I0wcDuvFaI7bSWS25mvNOssAr/Io4MGrvEv6giYocZ7ekgCIybO
	 ui+xILOkyQm90hABkNhTatieoBQBZw3B3Z8TM/UguRRUJndIKaX8yzTAF6VqClLMCDPmi
	 RXwcpm2H7IuCMAiStm4GdsEK8veGv2hiCqNo4Y9tbfWh+Nbuohuazg9NFp36oH15F8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuBqW8cN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF6E606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF6E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuBqW8cN
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4395d31228so1855789066b.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:10:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058627; cv=none;
        d=google.com; s=arc-20260327;
        b=OBca1ah8QIh4gaoIUBZtPQzl9YTJUxkKhLowoN9n6GnFU0ypSxtq0LtngnvIewhlwh
         FaLv/TytnxAKxWLfGNZluRqu4/k3lF74aPOgjaBLBCFktKxkbGs198dJE981m6sTqJ6d
         y+ORPTxGwivxBLe/7l2SlDapBzGLaN/RD51chWZk9gO4IIkzRne5lXptporRdlYi9Qpl
         q353R0ahTMVoRe+525RFdBos6s8+bMD5fUZUpzpR2oFg727+Av/y044Wxa1ffeiAyKOa
         XfLUTJA4mckJMG/CS7jp4fbwgP/0xkm0Xnoy8VgBFOPoVCNgxXQWY+qBgFqHwyQhlh2X
         P5fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vAffCLgT8csX4SMCfdM/b4PWBs+MWn4rUx+d5MvxQ1s=;
        fh=kQTp2grPaR2RY7q9tSkSeCI0c/OoE9T3o9SI2kvnNhA=;
        b=dpQXmztwc793/EfgowUXR+2T5t4b898FOHSyf17P1epTJHiOQILUS3rYv8ccjH8lai
         4xqbRCTmnrdntxyuCPpfggoBVyFtFiWNncWvNogem9Nyj1Egb1QYLK1Yinca/hz56ZLP
         SSNoPgfA8Haw1lqWCxjGoskQkjImjWtczM9hqsvrYfxCQCbVsvwYQJQSfQx+l+J/Ezdi
         ddPPrRU8s7zJM0K/DTvWCO7cGFBFamAExiWplvpCMyJ65EKS3tvrnxGdgZm3L/7tTEO3
         6WGtc2gkRif4AYcKniT9AbVVFieov4VWzjHbBby6SYJsCz9jl55MggJB8l+uniNOIhWF
         DvKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058627; x=1796663427; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vAffCLgT8csX4SMCfdM/b4PWBs+MWn4rUx+d5MvxQ1s=;
        b=nuBqW8cNRRlBK8HqCW0IzbbSTboyVR6aN5KtKGwBSkyiisTRGw1zndoZlHTYOp3KBE
         11eG1P3qU8jfZU8PJ5gL1GyIO6USUlwwqDHRWyr6/0tMP5gSfrPLuWTcbSuTsCIa/1XH
         6VfPufkLtqvRbn9bFSpDWX4seMENUh0Cai3rHTD4uvxljc+gMfUkV7/fV4vT4/r5Eq7F
         PaDNk2jPaKcnGT9Rwi4Gffw40Mn2JkYnAHLJyag2yaSjVXUS7s9Ri++b6eoMsSNNkajG
         l44re7NuIhctym93LOCG52CiSqOInMOEFw5LuSPiknOnboN7x5V+oVzaoam6Bs6SKvtQ
         Oo6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058627; x=1796663427;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vAffCLgT8csX4SMCfdM/b4PWBs+MWn4rUx+d5MvxQ1s=;
        b=i9dFplybAjZUkKrp1bRfZvUMs/XxYA+aGnAVx072K2WKF9ofFWFs3Fx1aofu89/Beg
         e/t7MnYy1cs/5q49RldAk+lC9hyW9Krb80TB0mO61xVS3dYOpTLslFbhE3dvp3NAUAPx
         8HWh/hCpJfJ+MznKcm9QoGJpEpVh1CiNF6XEqohcEI1mn5Xr/DhF38As3LkIaUatkR3k
         IdrpER1mECD5WThsFQPSC0nbn1ZuRW6hzWjDeJB6dStHN5RZjSXNsOjwcgrHT//1yaOs
         g1fC9EVCq4jxnI0ajI2dDxeEChZo3WzE2/ZELPoUS5JgBYa0qaORLcG9ZeRlp36/MCqo
         bMOw==
X-Forwarded-Encrypted: i=1; AL+hErHSWeUN+/Iqk4xu9Usa24bQVvDkqGlHaM3yRzvcMMIuk2vKZJWhbQY/cecygIVI5AaT5NPv9EDUJQ2XWdM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AIUOCqzkomHVrn0NKdW8CfizLQrQsy1X/EZte4vCOVeO7VjUS
	xyghxZcjk6JI2Mc64c408saa8TzkIlciPMej9UK4wW0Ttrofw++B8luETLz+ysi4apig7hXw/JZ
	RJUq8xuc3Cgzh7fvTIjXBjO5qcy9jYEg=
X-Gm-Gg: AZFdTZctR8Ql7QrIomzyFbWKXp5w2+01Sb7D4fCqppXGvHu0giL9mi18K56xY7M1b+N
	qyLvgEzpZVIoHNcf68ecdnMFvdrtVImmSquQK0XLtSf9o7amEmuAFQpsXfSRCO0J1r/XtjyJK4g
	ot342CyhBgWK8w2xd7gHoMDBEmx3t0KNd+qxABbxUFlYNa2IJGS4Bh/VALntCZ8jC3ur3wIwmTU
	zbxJKEzita3Hepa/3NxX22VcOYSf7cLgzHHId/RKAa53QFZN08UJYVrundF+o/PkB9jM8++NQkX
	Ii/F0aYGi9eoHBZjI0vtJpf/dPa0DR7143Jsl18pt9XgrtCsDiR1Fwg1j6bVFIF7rzTDh+mQXAH
	t2X1kgfGLy5VIcBjNDY6ezG9IPf5Cv8YU1FRd87hhsUbYYv5o7QnmvVtaZAXNqwjVnY4huyU2
X-Received: by 2002:a17:906:9555:b0:c50:52b5:e17 with SMTP id
 a640c23a62f3a-c513a5e1d53mr2339090366b.13.1796058626784; Mon, 30 Nov 2026
 09:10:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016141208.2641974-1-e.velu@criteo.com> <atJXYHJa4jkUWJmP@kbusch-mbp>
 <CAL2Jzuz1qFwLSA=iivp5qLCTL6-4rvKmvFzJbOQzjPu6j_7Y2A@mail.gmail.com>
 <atJeazM_rJ0uj3vt@kbusch-mbp> <CAL2Jzux8v6zCxfcdd=MY5n0zQMVSa-_8Lki9z-fz7bFShNf7vw@mail.gmail.com>
 <atJk_2FmzjUZYO_Z@kbusch-mbp> <f665dc3e-fc5c-4352-8e41-a46b7ae97946@criteo.com>
 <CAL2JzuwuZp0gg1D7wSn7cdgpnhotnuLP6YpPd-SrdVyqhkeiJw@mail.gmail.com>
 <atqZmctbU0siYmVX@kbusch-mbp> <7fec6534-9e57-4041-8699-72c5950c7e2a@criteo.com>
 <auId5RuBhMFGirJ1@kbusch-mbp>
In-Reply-To: <auId5RuBhMFGirJ1@kbusch-mbp>
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Mon, 30 Nov 2026 18:10:14 +0100
X-Gm-Features: Aa3M54pIf5DqfLV1YTMHGCmwZWrjIleOVQteLiYEgN5ZWYw_z28NHGQloXa1u1M
Message-ID: <CAL2JzuzOWqTmNbvk_0NLNPBrTHVN51tXeZX=ktPKLbBbyPrgLg@mail.gmail.com>
Subject: Re: [PATCH] nvme: honor the volatile write cache enable state
To: Keith Busch <kbusch@kernel.org>
Cc: Erwan Velu <e.velu@criteo.com>, linux-nvme@lists.infradead.org, axboe@kernel.dk, 
	hch@lst.de, sagi@grimberg.me, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

[...]
> There's just a gap with the multipath head: if you start up with WCE
> cleared, then turn it on, the head isn't updated to indicate flush
> limits. Let's get that fixed, then I'll queue this up.
Hi Keith,

Back to this, I'll work on a v2.

Before I do, I want to be sure I fix the right gap. With a single
controller, my understanding is that the head does pick up the change:
the Set Features triggers a rescan that we wait for, nvme_update_ns_info()
commits BLK_FEAT_WRITE_CACHE | BLK_FEAT_FUA on the path, then stacks it
on the head with queue_limits_stack_bdev(), and blk_stack_limits()
inherits both flags through BLK_FEAT_INHERIT_MASK.

The gap I can see is with several controllers in the subsystem: the
Set Features only refreshes the controller it was sent to. The other
controllers keep WCE cleared, so their paths stay write-through. The head
is write-back, but a flush or FUA write routed through one of those
paths has REQ_PREFLUSH/REQ_FUA stripped by submit_bio_noacct(), so it
never reaches the device.

There is also the opposite direction: since stacking only ORs the
inherited features, once the head is write-back it stays write-back
after WCE is cleared. It is harmless for data integrity, but the head
keeps reporting a write-back cache.

Is the multi-controller case what you had in mind? If so, for v2 I plan
to refresh the WCE state and rescan every controller of the subsystem
after a successful Set Features, waiting for the rescans when the cache
gets enabled. Should I also recompute the head write cache features from
all the paths, so that clearing WCE is reflected on the head as well?

I'd like to be sure I understand your point before going further.
Erwan,
