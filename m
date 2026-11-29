Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795928511;
	b=JznOB8Z53rCWp9352JrgQ6/TRlXdP9wGphISoEXjrsDpJiMquJT+HCHbE+Nc+JO3T8z+
	 gn1TqJyUAJGCLJ6i0AwBWDmx5mkmsIjcEe6Z8vuyXMSOvYIa184SVJ5pTTRgXahr+4oKD
	 aZtPsbIci9uGHs9GzXwPVhhcLYnuv15rJqYuln6LxdbcW/DZnXLZVBH5WgZXju2grM2iB
	 vczKxC5D+m6x9ez79rvcT5+rUt2eL+5pz7BlhAFkCd0WlCe11Onv/4xxV88etdkswk0YE
	 YPFGNGTyWZXvFqoakG5mqbgdVlNU+nhbCiIfnIk7GlkeW0BogtrA4tbPDNJGqCETSZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795928511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=lTcTf8QlBZFdLO8asxsqyWuFSo+zKaveNiDf46qGM2g=;
	b=Uy2ZFxFbaHu6rBBLl6BYIkbaKx/fVk1hCIB6NpTdWZ2y+UYK7UKlcidkJCh09rPqmrRw
	 haniORRADkM/C6joqT+loPEsX02Nywp3fplDqMPEUxTe+iAxOLa3ntGIDihDIIRXV5ZDM
	 7s1PSZ6EbzFKBm5p0jsjH1k4gR7Oo3T362n9YCj1jMlDuZDjQ4S+hy69cp+HL65Kn0DFF
	 cwFQWgkhqkI3o9zNNnr1gsaoB426qfT3mfW2iYJle0ugfSpAg3STgqgLN8RK5dJXEAgqI
	 cuTQvkNTV8H7/AztrAVCiuUk673pQqBAAglgwP0sWAHwE66r2uIL3a2RQpNcjZFc+ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NmrmXsqX;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB4B606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB4B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NmrmXsqX
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4d543b6b6so53980467b3.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 21:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795928510; x=1796533310; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lTcTf8QlBZFdLO8asxsqyWuFSo+zKaveNiDf46qGM2g=;
        b=NmrmXsqXk4elMrhP2tR4Ga5g+uhWAxA8IwALlBxINqzfeewm+IQFpdSA5wFfr+5nFC
         MVAuR0QrRSJDIXkUDwmEg6kJ47bamIOizKPz00zw4leH+uazNQDWWhiYjduFqhcW8mCL
         nJM6W1Sek419PukMrNeSORGgMGLUnmX77lYBs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795928510; x=1796533310;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lTcTf8QlBZFdLO8asxsqyWuFSo+zKaveNiDf46qGM2g=;
        b=TgGpxUWEHukSAtlNuhgwhTH4axcEEma8IW7q6IajPEehbhd0wotVxYxctOdcHPC85X
         Y7nmfC7DCwcwgh17Ht6K/u37VH3Fe4Gc6JPOvA8cwFji4Bg1/GKW2NyX2PJZtMUzyLbm
         oEAB784+aD8hQcq0GdWws6asmlXFT+CBbb2yskqRtjfitEAMSN7tO5Tt7lXYOmEn5MHX
         W6eCK8SGpE/abvELEV1Mk1cOE7tH8RoTiDrt0mSSb4yiEowQ6Ik9Wz4nlQ9iA5IGvZ0k
         IIPCfeXzxbaIblMaEJ2MpqglfJWxzUSsxxo6m5h9C7DuKt2EaPitVbXR3DWY7VXNSR1F
         8j2w==
X-Forwarded-Encrypted: i=1; AL+hErHEX2w+y7QTMzDE4p4WoMLs6hH3SDYVnnadcf3mWaVcUP7kySpVOeIe0uTYZZAvPYHXqIWujwjTaMhWl44=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lxS1Kqob8wcmYLW6P9NGqp6QudqCr2tpIbQfb8zbEihsdX4Um
	IsCjDCMBR61CkAfYtRKhDlZUiJdNYLXqqRkma6a/Qhryg73AVZuvwOjeVRLSFxZWiTI=
X-Gm-Gg: AZFdTZclhn0P3LhPWo7wWVQCbBApqf8nN7LP3d0XDU2phv0K5j/guNQ2C+Frl4iURG4
	aUIZQBMDZZ3G1nvDvLsepbF6s4lUn6+1Qj2zklMeWLLhb/Mr7qG9Avvp6W6oK3wpWQdOtJDsIHY
	GXzPzwhs6Jd0mA2rsFIkvrU0ZvlQuc6iGy6xcGD7AE4UWh2rpFfuqMm1LjXp/Yx2UwboACF6JXv
	UYYETd6RHgHxCpfk5lVSyjKn8mSaJkJruPdlrnII2tqVaqNl2afnQn7aygdhZ3GSdvQcwzojo7e
	Zi7uhOTEfjXI90vawUc/IXVYAs+rD7gYKxUpLn4sHeA5TL9ljvMasnZJn35K9RGMQEKFxAPwfH2
	6Pt4Q+9fqqxzJLxacXyBRsC9RDyqYyeEVWeJbqynGMDfy+jzQjOqSqb7iXjQB//CvK6d8OE1JMc
	lCE0YeEB7MME3XgIyj24AmMlmegZVjPk0KEEaHwZtBSwpKlsjO9vsvnD9Q3z4oerD46QobXJ+wt
	xjMPY1YCkVsWnpYLJr1q6ppwRZYh9vLiEpWIPLe2tuTc0O9eV03n69J9Pc7wNrUwVqw85G7wyMl
	7ZNZ4c4EM17rCJSaamZ3tlWvbY7Ive0TPLix+zY+nprKp2xPIaWmEBA/JbkuMFMDw49CHJseQqC
	enw8hKWmoW8IXYMzNXJjIsKhkRkBCSv0/88UCk9bcG02nqVJhMi+RhCVfD/DKiuW9tCnel0bUeG
	6HdQmSALePmtqTkSaUZtMhNEEAUarnXluYHaDsl0Y7RQXcUKSS8LuUSCy8syLmd0RD/FuZOLVL3
	JZ4s3qALw0iJPLhBsWrWt/0
X-Received: by 2002:a05:690c:698c:b0:8b0:acc6:8e81 with SMTP id 00721157ae682-8b52031d1c0mr107810327b3.1.1795928510088;
        Sat, 28 Nov 2026 21:01:50 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b56fc6131fsm51652787b3.34.2026.11.28.21.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:01:49 -0800 (PST)
Date: Sat, 28 Nov 2026 21:01:46 -0800
Message-ID: <cover.1795928397.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] mm, kho: count KHO bootmem in CmaTotal and in zoneinfo's
	cma
To: Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Hildenbrand <david@kernel.org>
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

KHO bootmem is handed to the buddy allocator in MIGRATE_CMA pageblocks,
so its free pages show up in CmaFree, but two of the CMA counters leave
it out. CmaTotal in /proc/meminfo never includes it, and the cma line in
/proc/zoneinfo includes it after a cold boot but goes to 0 after a KHO
kexec.

Patch 1 counts bootmem in zone->cma_pages after a KHO kexec, as
kho_init() already does on a cold boot. Patch 2 then adds bootmem to
totalcma_pages after both kinds of boot.

After a KHO kexec, part of bootmem is still held by early boot, like the
kernel image and initrd that kexec loaded there and some of the memmap.
Those pages are counted too, because they're still in MIGRATE_CMA
pageblocks and some of them come back as free CMA pages later on, such
as the init sections and memmap pages freed by hugetlb vmemmap
optimisation. Leaving them out would let CmaFree overtake CmaTotal
again.

The bootmem added to both counters comes from kho_init(), which runs long
after mem_init_print_info(), so the "Memory:" boot line doesn't change.

This came up in the thread about making bootmem visible to monitoring
[0].

[0]: https://lore.kernel.org/r/2vxz4id3wgu7.fsf@kernel.org

Chris Down (2):
  kho: count bootmem in zoneinfo's cma after a KHO kexec
  kho: count bootmem in CmaTotal

 kernel/liveupdate/kexec_handover.c | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)


base-commit: a8d435799f3c87231bca0c245fd9e60f31e45135
-- 
2.56.1

