Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384935;
	b=cuUpPWVvCQ3P42Vick5C4OPE46n6eEhy5l4U0cGzl+sZ5aUXCNSsqBnT86GL9G5orDd+
	 yBVY+tav8Lu2fzI69H9vZxQywDyT3LFFLX7MfPLIw/0oT/kK/PN6jBSNt3MiiXjtXME7R
	 VFUnrmbKKPz1z7PYZP1y0KsXH2lgdJOHQU6jTgRhm6iB3Ok5Twru1zPFvh0J+CU9YvxFY
	 Yl/RDiz8FYjMA6LGi6Iyn142oenRFkLOZsdwAzc1NLV9ANf/Qd9APAgzyrB3SDPK/bJBx
	 pbaTuUOVCq4rAasSt2go1at/5CO9ZzMetJXoGJrnEKoHiOAWhf8PLHtzCDLNcEFiRyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/fTnpjJw8ThAFh3DKn0mmGYwS8FMZbeAXPxqzYeCx1o=;
	b=eE14HGbf09Y4BFzZ0BHY7jcCPscXzd/GcdAbLeN58ZzRSCDGHJsmuj09NDMUURRQ9z2A
	 wyQK8h3MqIFsxRCZ5aw7eRrrcAF5xuL0dSFzh4fVNyffsooWmqdTeUH0qASwkzEAcPscx
	 dzwnBOsHQaJ6Rfk3hfC6IH5gfVlrptcuaoDs0PF1Q/oliMw2dBtQsAej75tsBYRCbX8Wv
	 YUrQzitgLr5lkBX+DdjZaGvUybyH74eGORDGo14EhAGaJykFBD1r8+DBUmamzEZlQqlZa
	 1bAtzeG1lg7Mw1/QSvtnlu9mijuLxF65s04MRcNdFDs3CuoMPIRnqCrTqov9ke/uMbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrqF73W4;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315D7606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 315D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrqF73W4
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso36112075e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384933; x=1798989733; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/fTnpjJw8ThAFh3DKn0mmGYwS8FMZbeAXPxqzYeCx1o=;
        b=CrqF73W4pvueJve4Rya22vMChCQXyKmcK+wl9dLDhk3nECyVac3zB/x3tzlYsy6QZF
         qNkkx/toC16j+Z6xUbCkOtkYH3yVuwFSgujSlS01RkhG4hrsFP96l2tRH0gqQporUIwt
         MAwEVseR2yr30SxGen1Hazqy/o4gr6N83hTIhEyTm1bz3eBVXZ1RzNtlMfzjro7P05lc
         qecJSTiOQ0zsX/K135Po4XE2yGEsJPh//NMsMmcqzlgbRJOUbADuGyvvZAYGL1ijGyk1
         VrqFQOas3QzC2X/gDspcxgykJl6Y+Z+yI0H50u0po/oQuh5Av7+848w6UyXcp7tacl1W
         TB2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384933; x=1798989733;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fTnpjJw8ThAFh3DKn0mmGYwS8FMZbeAXPxqzYeCx1o=;
        b=WMZ/Jhbl/+9v4tS1vaIEnAtCqh5VOdF8rolAetcvPoSNORmhxc1FObrmT8VIAT9AID
         2ggz7fbd9fYwOtgWOZolzOT7MZxJD+5rUcAvCyEr40fpXzbYugANw/ViMeoPfCoh38+X
         O/6fF/jVxNvm6reP5BgrhGdEZM3FB3qayEOjymeW31uQqPEAV8+U6Xx4rOQDqdrCgyft
         yIVqncgFeEzAtU195gWJ/NN94SMNrJe9gP2onWDMgZpMhnKZSt8g/BWMDeSS9CFdwcIj
         MnwDgpo7av8btYTyw6NEu3WsvtRe42juDHN0k7mV9uP/p7fgCgMLt+NOMEDXJqkE4Ixp
         xd5A==
X-Forwarded-Encrypted: i=1; AL+hErHei4trj0MrgsAyt4ECAJ7QSWC3eOJgMEcIoXV+rOFxnBLCYvC0tksg4GJtwGYnZFx/8wHKisA3BDfKFo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3hsj5v/YBHZfCJJJ5vpSqmPKQ+hfZJMEOviwBDlzQ0+JtW7TH
	YE3WJnBUUmwxJyhO9VS20uFQdMSZh+qAhUX+9qglYeYemaj+F6OSVT34
X-Gm-Gg: AZFdTZdXl/qOvyzojaaK7zmd0dptuokpJUpbh+bhTob5OI70ZAhYBw6gzb6ymLtp6qe
	5WL2+bWDfOhfcRSZjTmDjBvi+ub8Ntei2hXvufnYJi4ODTMQxvovts6e4GG4JP+Y8IjTMhZhXS3
	ame7zH1B929xO+jCVicYcZLu4BhiKizsAZ88eIXQWiK5nj9Z4o+kHZp54t0zN09LBgE4xNVH92h
	DyVBPUySgZ+XAyaO6S8CAtaEVtOQMJt+k8JVIdo51Woe8ISCwxvLEuIQuDWF+Eg+4g1j0ojyAir
	JpEoFzwFsZ5tGYARz56EkQpyG21RUHjPqp+vVHUthCySVaDgbm3P/mtGNSQnfIswafuY8Hgmjrm
	3kqDD4NlngSwitFlHGN//0Bza1JlaZX8IIrSBaxkYXWvjH7pCRJuqNOyOXY9kopppwp0Zs+7sla
	4qsXaRPgit4ehRdiiJw4qvpR5Omo0CvNljmmw5eF0PkAGVWw6jRj+Iem66Me5yT6oWwDioWHJwD
	m+/oI+Yx7qHZJGLZwpmjb48OJSdHIytVOcA1NyTuHFnOJNm6x5iL+t7lgjbsfS/lwgWIzZdwPqB
	enjHZEqFefjXNX3tAqE+7VdNWXOnXc60AxTNEyOOu4EdzWIgDlwwYamqc7ztCfDZfhyiFU6oW1/
	hsFsX1rCuC1CUl4MLbstw5Vqp6lmJUnA8+OWQYg5KP+9ldN5GlpUbTGIu1ko0oQtLfg9B0VvEox
	UwdslfVL0adFzy07eX23NSKldLuTz/0D+0OlXDuVT9j/bSE4ThUMhQwI9304+JGwojzjYRxrB4M
	g==
X-Received: by 2002:a05:600c:c107:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdcf85bd45mr220551925e9.1.1798384933324;
        Sun, 27 Dec 2026 07:22:13 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm621942025e9.9.2026.12.27.07.22.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 07:22:13 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] powerpc/64e: Make KUAP work again
Date: Sun, 27 Dec 2026 16:22:10 +0100
Message-ID: <20261227152212.24084-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

KUAP has been off on 64-bit Book3E since v6.6, and the TLB miss handler
of the e6500 never had the check for it.

The order matters. With only the second patch, an access that KUAP
should refuse leaves a TLB entry on the e6500 that is valid for every
process.

Tested in QEMU with corenet64_smp_defconfig on e5500 and e6500: LKDTM,
the usercopy KUnit tests, huge pages, two CPUs and nosmap. QEMU does not
emulate the hardware tablewalk of the e6500, so I added that locally for
the test. I do not have the hardware.

I also have a small test program and can send it to the maintainers in
private.

Josef Schlehofer (2):
  powerpc/64e: Check for KUAP faults on e6500
  powerpc/64e: Enable KUAP again

 arch/powerpc/kernel/cputable.c       |  7 +++++--
 arch/powerpc/mm/nohash/tlb_low_64e.S | 13 +++++++++++--
 2 files changed, 16 insertions(+), 4 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)

