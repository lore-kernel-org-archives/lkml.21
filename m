Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765894;
	b=CU2uRssc5PwoHGBsifpBQtNGNFgAejog/59xE4de83JQ2ODsxQx35IptJNayWJwLB8+0
	 g/a1dYKX6ab62MASUMisYPYZ1fjnCOxW5A3M5+zrGJEkdgAurDYR0WolLBDCmKOOYGjuo
	 EMJc6dGC+5b8LwyKy7SLOV2nMEaFJ3HYFHrqkB0UXqT9AqSeflt/NYvkh38C78tq+NfSn
	 4AXvAR+kjp9xsSg6ns6y++8cQNo5xeDH5DB0Kx1Q45EEGau2XO4sUUbKNMeJ9Reol9ajG
	 EXsqJeOYCso0xfK1vBESVobHlB/9WMLOzBu0eT/+t0ccpN7uqDHGWQb17e8V3cE+EGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=xB5k5Uf7YXkrq6cocFp3t6oGB490uRx2AXJtmmdhJ7E=;
	b=sid2W8VuEaCgk65RsPzKGjL39pqBVn4xonpbb/S7eiwHiFjVk2etXKjJMQ0q5deubFyG
	 K/Kido93s0wmBGi/49zK8h79SJwphsDq9RYRRykTLuklrqkHz3j9CT1bCAQVzUCH3DAOi
	 106dKz062XCq8zvB3vkxD/3Hg34iemSp82P2hWlY5f1yROgmvi5+T6oSwgOHHPYH1TlOW
	 b3FO043GrOeCgEIGDBmCrHirdm2Enfi2MYtwefK5avFe+U74a/LykGuDU/NY2yLNcP4Ay
	 3iQbN2EKJBuJAiambSSkHkSn7WPTipsQD4rGZ9gp1vBff7bmuTowMWrX6qwZfvsZ+WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pWNVeidy;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2517606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2517606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pWNVeidy
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4f4095a7aso3614827b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765893; x=1797370693; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xB5k5Uf7YXkrq6cocFp3t6oGB490uRx2AXJtmmdhJ7E=;
        b=pWNVeidyf9qbAR497FHhYdDLFRrbH9dt3noC1R/xqRiSOeD8VeoMB34spgxT5bgxLk
         kQao/cUm/GWnL1LaYqN2JBon3tGD08cB4jQgpST6Qpyf+A7+42qOntHeJkMZvzQE6n4e
         0oQG765Y2cev+NlQ8XaVbZWqrlq68rrjlaCGA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765893; x=1797370693;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xB5k5Uf7YXkrq6cocFp3t6oGB490uRx2AXJtmmdhJ7E=;
        b=ahB1QFwBWFun/VtTxTncXuI22yNIetFSjhfJf38U6mN/CpxH2IlonkCFVVg6vMywg6
         7F0gRyq9UZ8REoHX8dGlzT3EtsjhDbNBlziBy7w9PuKPwcNAG194V7CgQS3XC0VrlhMD
         M/DU6WOxSiAYqo86DsfPjXTZtaqTKNkO88OIPFbEEwfpM5PMe8AAxZWGoOGIIr0RpxUq
         FXpQCt7Udz2dkUKF19kKjj9yAB8Ei7CImXY/TBCDefxXdjjA+CMT1buMKVmYePxZNWjq
         sfUtXsycTzQTQ5Na8lhU9ZImBoRl61RTNYy69tOlklRpaoTwXitEeeghQLjX1puAGOSY
         9c7w==
X-Forwarded-Encrypted: i=1; AL+hErHPhbps9zBTXETQOYTXARZvkDR707CimZgYxMDkGcLBes0gEfmCiTUwOWuBynRYECcrct+2Jqdj+F5M1Z8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU2FrwTgcn+YJ9L0vXYHkE4Q2o5EJAMYNWXUjPhfhwrBKIzx4H
	c++a/T2u3sS79sUl+KUURdQhyGFixpz7PkmQ4mCs+6aKZbdZxMkV0TG72dx8TiZ69IE=
X-Gm-Gg: AZFdTZePht3Cit3aY9l+d37qeutfDwSihSlcvIBDVIaUjydbgugajCuhcno6kH0da6P
	++W6OKX+wo4o0l4GUB+SfSfrrpR621sbUSOw6kqc6zQiiEDbRXI58HbykmQbuMuHV8v1AveOxa8
	5+OCFYkNxnsfnUcmNHEWZF4L2BmSDIRedjeFiqd0ai4wOkdnuHNlT+XqJi1Xl6sR02uIZ+6ns9P
	zYN0vkwXhflylXHf381QYXLZOedgXIhImlV157L46sZyxqwlXRSEuu4TuGL7lLo/SoryS5mylxM
	zIX7eKVmxZDIUI91Jy/AhsCP+9/4aWP2hpRINl7lUXp0DD3ucGp9F2wZTTetPIIBwkyQMspXnf/
	kM3imVI3S2R/3yUXh3ZBzDSTfkWyawXU+ZcET3v7H4gHQAduZrTCBWLPalOgkdpd0/uv4OqvkeY
	vZR8mABM3exVoJdbD6X1tuwHUBXxPIVc2PuK4tUUcPQf2PisznyXn9+5XFPTQd1g3YneECoYrGx
	Vc4sttzQBw2CPtfS2606ftudJq2GxyHnOcby/m1muYroJDLfoqMCnIevZX10cVpMZ037XNElDG6
	YTZNnwn8SlHtQopHi/+a9QsPn22bJd1WIQXvTGiukZlt0WfaxNtcyjMlFmk5hv+QhsPuOs8uXUi
	2n7RRqnt+W6k7uPOoIXdLDj4eygOWaFr4NBaxuzDuq46WgteQEu/ClmAwDcLACSWTZW3SlyVZIX
	2DGgJkmJIZ6vdIolOJlvegyoK2I8Kk0KSro+ylkdtgj7qyduCzv4lxorRGPNXOOv5/ygWyPSybf
	JCYJxf67K5CpBBLhaU=
X-Received: by 2002:a05:690c:12:b0:8b4:d621:8849 with SMTP id 00721157ae682-8b7359e56cbmr3726257b3.15.1796765892647;
        Tue, 08 Dec 2026 13:38:12 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364e957csm1733217b3.1.2026.12.08.13.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:11 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:10 -0500
Message-ID: <cover.1796764253.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 0/3] crash: Restore 1M crashkernel offsets on x86 and
 report misaligned ones
To: Andrew Morton <akpm@linux-foundation.org>,
    Baoquan He <baoquan.he@linux.dev>,
    Mike Rapoport <rppt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    x86@kernel.org,
    "H. Peter Anvin" <hpa@zytor.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Since v6.7, crashkernel=size@offset on x86 only reserves anything when
offset is a multiple of 16M, and the kernel just says that the memory is
in use otherwise. Before that, any 1M-aligned offset worked. The result
is that unfortunately, some existing crashkernel configs stopped working.
Of course, they are in the minority, since usually most sensible people
would set it to powers of two above 16M... but anyway.

Patch 1 fixes that by asking for 1M alignment again for an explicit
offset on x86. This is the one that probably should go to stable, given
this is a somewhat unintended behaviour change.

Patch 2 reports misalignment, since previously we just write that it
failed, with no docs or message to really help the user understand why.
The new message gives the alignment the offset has to meet, instead of
claiming that the memory is in use.

Patch 3 documents the alignment. kdump.rst currently says that a
misaligned offset only wastes the memory below the alignment point, but
on x86, arm64, riscv and loongarch nothing is reserved at all.

For context, I ran into this in practice when testing kexec/KHO code,
and was rather bemused by the error given.

Patches 2 and 3 build on patch 1, but don't need to go to stable.

v3:

- Move how I ran into this from patch 1 to the cover letter (Baoquan)
- Explain in patch 1 why x86 is the only architecture that needs it
  (Baoquan)
- Use plainer English in the docs and changelogs (Randy, Baoquan)

v2:

- Fix the s390 note in kdump.rst (Sashiko)

v1: https://lore.kernel.org/r/cover.1796416344.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1796675686.git.chris@chrisdown.name

Chris Down (3):
  x86/crash: Reserve crashkernel=size@offset at 1M-aligned offsets again
  crash: Don't report a misaligned crashkernel offset as memory in use
  Documentation: kdump: Mention that the crashkernel offset must be
    aligned

 Documentation/admin-guide/kdump/kdump.rst       | 15 ++++++++++-----
 Documentation/admin-guide/kernel-parameters.txt |  4 +++-
 arch/x86/include/asm/crash_reserve.h            |  2 ++
 include/linux/crash_reserve.h                   |  3 +++
 kernel/crash_reserve.c                          |  9 ++++++++-
 5 files changed, 26 insertions(+), 7 deletions(-)


base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.56.1

