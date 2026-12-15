Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345322;
	b=kEadG3L0XzIl4I/SkrXXPldd/kM5MUjNBaDcM9EB5AvCCh5UyHXg3dNDWAM8PfDslxbP
	 vGAZBQ7jhBdFjczrE4pRamWs8IDXWvLoHBxbkLc9P3gp5BRNaV9DDywihJYhnApk283+a
	 +0GX60iw+el9UuSupqXvvQxRO3wVWwL45iyXFUgfhEWn7gGk3K/pOke1UccBP2dNsWKGC
	 Km66/43Zyl9zIuO1HKI/F5CDXYiXF3ZrcEGtvnGHcsSQPqtnfk/l4PpX5fjN1vVr5rJmP
	 WDclJu5SLAr7B/NqeX3l5ma9OZIZ0e+m4E8flTtzX2qaImsUNSNTToeXG8cb2PjjrbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+AEoK2Gm0GbSXVgVjZxrwiKSEybcNxQhf5mqdkUFxJk=;
	b=cvCjvqR/sExVJUD4c8liUdXE9M9U5cb+teQaMuSMpjh1QkkACg1+vIlkCIl36DDdu84a
	 i8oTm+MEaRi0ry8E35p13ZDfpUUFdniw3hrusJz+YPd5F4L9A7Z0+zdmz2zFPi7vbwYkR
	 S5dE7XKIYHSmBVrArOW4FazIFYyWjsKIYRQ9NbJJdFPrx2oSWeeauuDYHb7KhilLacCQX
	 BHD9qrEyRnbVLJg5P7EbVg3BsARFR4RJsSrShD/KPSPAw3V3eLVNGCIzg35X9F9ZN3tZ5
	 crEkWkd+flEJIQZCyUt0p2rw6sJ6zY0HRk/QU04fXDrndpCxz3a9tDlvJ3r6DGD7AYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YVoPpuxS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E3D606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20E3D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YVoPpuxS
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1aefd1bf74aso611378c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:35:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797345321; cv=none;
        d=google.com; s=arc-20260327;
        b=lQj+2hykwWHbiDs8gJYh5J0pf1g7VEVcNz0+ETxdONaLKQJYNMoYqyHTubiEeM/rw6
         qJK/ztWNZfw3IUUC274cx4Rriv8dAthV8kJdmKmB+eMLO6KCfxtblUc4EON6ZWbd3+TV
         eUZf01sLhYgQUSsPHtRQoNUn4bYqh1j4qbse/VuuWGoNFc91QtJeUgSCm0z8YGmktP5u
         9bvPY23haIpa6mFU3wsEd04u1p3h0X8JgybT4OL+LWSG9XpJbiLGE4THy8+xBDUkBvYn
         L2C5VEw18CeV6xjoOT8GSfKJk2MwrqZEi/U+J5oAft1yObaZcKr7Y3ZuXMazIkA1mxSi
         QDMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+AEoK2Gm0GbSXVgVjZxrwiKSEybcNxQhf5mqdkUFxJk=;
        fh=MD9cooderw4ANn5//w9CBW6MjJ4oFyeo7nVZqpEOFoA=;
        b=jxflWBR+e6UlmYxRjxvwSVOzt/mjSWfM2Vt7qgz+hGeNj2Ayzl6XaTeUYPsxQJlohk
         N0aFtUDXQ6p4wKxsgY8S8dJizTLuqdy8L08jtuLtUXRGdte+PATpn1ms738+ZRAxKIcj
         e3KTSNECxvRHLMnxgAzjoDt9x2ogs+3SU/Kb4J25AtoSdbFW03gJ4Hs0JC8n78OLZrZO
         foJsWei807TK+g4dqPJzAZ8DGvFX2RnYHiNLXdECGw3zDs+VGALlI8R5/jDQh+FD/Xvu
         +2Je0gBeTG640ByOw17bv4e1RRPGIBoTmRwY/QsjZhjfpRotGxTixgA6BSLPp0z8T0MK
         iC6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797345321; x=1797950121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+AEoK2Gm0GbSXVgVjZxrwiKSEybcNxQhf5mqdkUFxJk=;
        b=YVoPpuxS3jTI7GX1FumHgsdY+VHxEMGrFdr2M0E38X/uAjcuhyl2jQdLXpu/EOye1N
         xw6dWLDl0EolzCRIL6+AbO55aEeEmuz+FQOnoRQv0aQFeKTUqIH7Uu/AcSYSUOrUagbo
         g6RjrEcOWumclm8hWwcLEQzSCcF1ydHMtxQpJjsKF5dLNv5svm4K9vTjtAo1tS6f/+eh
         bHYI//nd1IXSi4VJc33q8jVIJ5hKB9HSJ72WKsuKSIUsLZtPlJ91pcLViBdR5DpQCjGW
         rrcl3ssJ5cGtvJIPcIKYsu1u/ELAsH0gVIBmnhREI8ao/Sb5rFRqBhzeuWmYeM8t/v8D
         2WrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345321; x=1797950121;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+AEoK2Gm0GbSXVgVjZxrwiKSEybcNxQhf5mqdkUFxJk=;
        b=eAB2gDHHuEu8WsEFPEA6cwkSUBi9fJOXufLCKasYb4RT6R787uWmEcwXcnQRm2BUbJ
         QqGWXS7IHXLsx8z4Geen5wFWOUeuZd59OT63KH4B0qDyNpbZcDKKAp5hufe3qG04V+P5
         GXU5yS+d9IfRXva3eT+NRSc60MQACoyjcaaPjoQiN6C/gOk3Gdn6338UFiHE4obKpYTr
         n6loAcJRznI2zgmWOAS5g/3IYYvSw8fulflcDTgACrlxTXy4ra2sNw16wWgmvL4sl+ZV
         Q+LJ5qvMjGa9aNJObAFv0FBdlnQo9HbgWKIP0golGLAXgkcUo0QXc96vu7fYH/ILiWxn
         LE7w==
X-Forwarded-Encrypted: i=1; AL+hErFAI37DBG/oqUHXA5D8a4oHxImMyrWz/fVrPcV0kQpyTDk0jj3F+h0239/Pw9aejhKaFl2n8DHrAliEZkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqmWGi5DLBTtYjtBFci0J6FCG1JYevGLsmgHVBrabCZQPodCz8
	wLn23kHsbN462Q9nu53B4zxfx1Zeapuj7wEiNHL+crbMByN8Daplzw17gjpo6h2IqJze0O+6lue
	udl3nUD81QRyeT34/oarjkO4aGw7yLwVwlD9TSCtp
X-Gm-Gg: AZFdTZczn6yUsaegS9wG8y1+wee+yWqw6+pdqAVjwLQ2cbUi3zHYcO0ug+8rndnSI6b
	vig2cKjJ8Qteh7u2GE/Dj6OPxRUqfhp5yKzSKhBWYs6T4fYMwriME9in+X+5YnnNxN2yP5QY8hZ
	kcpbA/JswKgpmulF9oYsf3kMJIJlxcFzyKmh7vX8BONkVlQgkxqABjODcRaB166lYas/88YXeAb
	asA9sxE+fpoEVYfyd4/Rh/hhDXpXwUtL6EqzepiP5UMfqghNket0q68iRvw3z8bwPVQHv9z6unv
	Mjfz2C75UHy8nydFEAk27VP1cfDlmlBdp+eDD+JI1X7eZigCOTAULtzWEzwCQQ0Y7+RfpjW7PdS
	MV36DDyt71z5zsCPq+4XDXTzGoiwWn7u8ZjMDOdBjUOeNma5zAcBFsvB87Ea6BECiruEwfC3oHX
	SQdaQKhVrKGaM8
X-Received: by 2002:a05:701b:430a:b0:1b6:1917:4c98 with SMTP id
 a92af1059eb24-1b7860037f6mr1799693c88.11.1797345320265; Tue, 15 Dec 2026
 06:35:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207133807.3175503-1-matt@readmodwrite.com> <20261207133807.3175503-3-matt@readmodwrite.com>
In-Reply-To: <20261207133807.3175503-3-matt@readmodwrite.com>
From: Alexander Potapenko <glider@google.com>
Date: Tue, 15 Dec 2026 15:34:43 +0100
X-Gm-Features: Aa3M54phCh2u7D2sTbK8r9j_9ZT7UdCaf1jEEckiyYyyfOsp51MMxqszJKj2Shc
Message-ID: <CAG_fn=U+4jFkDWbr5bcY3vUCR=VetGF+wdFSTd+yvoUNoPxARA@mail.gmail.com>
Subject: Re: [PATCH v5 02/10] stackdepot: add caller-owned stack trace fetching
To: Matt Fleming <matt@readmodwrite.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Oscar Salvador <osalvador@suse.de>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jani Nikula <jani.nikula@intel.com>, Jan Kiszka <jan.kiszka@siemens.com>, 
	Kieran Bingham <kbingham@kernel.org>, Omar Sandoval <osandov@osandov.com>, 
	Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
	kernel-team@cloudflare.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 2:38=E2=80=AFPM Matt Fleming <matt@readmodwrite.com>=
 wrote:
>
> From: Caleb Kan <ckan@cloudflare.com>
>
> stack_depot_fetch() returns a pointer to contiguous storage owned by stac=
k
> depot. That cannot work once a later patch stores compressed frames, so
> callers need an interface that copies the trace.
>
> Add stack_depot_fetch_into() to copy a complete trace into caller-owned
> storage. Leave the destination unchanged when it is too small, keep a zer=
o
> handle as a no-op, and document that callers must keep the handle valid
> while copying it. Warn and return 0 if a caller passes a NULL buffer, zer=
o
> capacity or a buffer that is too small for a valid handle.
>
> Unpoison the copied entries before returning them because
> lib/stackdepot.c is not instrumented by KMSAN. Add built-in KUnit tests f=
or
> exact and oversized destinations and zero handles.
> Later patches add tests for stack depot internals.
>
> Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> [mfleming: reworded for compressed frames, WARN on undersized buffers]
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>

Reviewed-by: Alexander Potapenko <glider@google.com>

But Sashiko is right, the tests are worth skipping when stack_depot_disable=
=3Don
