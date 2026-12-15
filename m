Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797355018;
	b=SS0+P6oWhwyC7pxxdNhcSTqwwMVtaR0g2BId7p1AcBDYv06HQoYIrlqwW8jH4X+c6LG9
	 a7TcmmBnK2qe7u2MmNhUTqij1UufcjELINa8WgMTHWgesvBb+GRX2HPzSrv3/f/ttF1T9
	 xlskPFntIuo3eCob2wc2ng/iinD8HY0BUJOr0EvtBlqPlksWhiIxD/owAfc8ooIV9KaAl
	 kv4jyOwT0J+h4JsqUh9YUn8hhS/VSLo2xMrB4zSRxGo0BeTG/Xo+x/oxWJL4Hcnrpv5Im
	 dsqu9mPfNrAWambDpgstJcFI/aZ2OHP3AW3wAFVJseR8WWpFpENJ1b5nPjjDL2bKSew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Y2oBUcVz2nb39f2FHfcygXAm029JJTzY9C57OyxXwqc=;
	b=FzzNkrxVn42vI6aImaBPLMwFC3k1m1cJEOI0fh45N8DXm3nmCvrGJfqLwAGHkdci4PKu
	 2bHwswSNDvqgSw+wsASphHphXfxn6hKrEgCp4IYejhCltVRNsJqKsh7CDLr0NjnT1DMmL
	 FLvuOPvnJdyAbTu08m3f5gcrsWjsWfkrzvyTS+QwxBWdr9f1ZM6X5CPEM+x0YEtPZNawO
	 fOOYCwd9Sih4Pc9ubpQUMWTu+KVDvaT9YR/LKyTz+bnD6ARMkeaQuEeapcINSYYAftESZ
	 5oAzTLw0LwPCvbToVllAPFo7HVPWZ12/+Ay0kjg6odvq6ygHFsHdk4zS72tLVYxba1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eA2ikqVO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5655A606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5655A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eA2ikqVO
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b589050416so1323326c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:16:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797355017; cv=none;
        d=google.com; s=arc-20260327;
        b=XnOr5ZCDSvKP9pOeQeOvXrLjvAaq1RXb0+NtMxwxtiDnCGNLXEZarzNidnx9K9FJfO
         4CG88UzNfXhkwj5sJEpYm9RfE/StiUeGVdJ7Mer2W0Xh9xa5bQnntSZ5XSWXpMl+2gIk
         g1E+0Dquop88+TS9qKN3pJPlKbVHs6WAdJ7JNKQpGjEdB9z1xr7jWfhGmfQGfjqJzVgD
         A+6MtDjG1VU3sw9C9l8qPUlyxUVKhZjSxeqR+f43yM2yewU7o5iB/bBddE7SgdQnK/ih
         UxbEHHff0O7Uh8Kb+G5GINuQUwKaRCCPWeBQ22eeX/Pkz7mvmysrweLwcQrNs/UrP5dK
         wElg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Y2oBUcVz2nb39f2FHfcygXAm029JJTzY9C57OyxXwqc=;
        fh=i51L64Ra4W4X97byRogjLj4EcehK7q7PRC9rx2xdEwc=;
        b=J9EZ+K57apMS+sNMt4vIWIsef4NuJ95NjQM2WYOK+HXIQ3I6RZc7j9XMzisremfdRN
         2h2m1iji3CQ8jsRym/TAljiYZwKTmFZUxTHKP73BFQII6juvJwWV0aN8c48HrI0Nt8HW
         fq79CQigBdrute+JyDQNx937XwS3N2kKyzoiU34yrSqCT1yCy7aG3uSMpDt/sD8i5D/e
         ZAiY8AILevN+d9tinxCNHQdpgUJocpVx7VrZyLVUhDzewTRMzOOWGWavCP7AnNLbC/mk
         QuSVfKQwoxMCwfItrO4sjXHdh2WgAJVGYISQVTb6t5qwEvWehUnj6RLBvRlQ4kqjt2nX
         jGUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797355017; x=1797959817; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y2oBUcVz2nb39f2FHfcygXAm029JJTzY9C57OyxXwqc=;
        b=eA2ikqVO6kWl1N6q6fIaFgBeGR+CRStt78QDNJ43AKI5eAXM1EsyQDfcgrNFs755Ya
         owUiks3D6K3JxfV1ZTNDKJppMti80d8plw076QmwbCCwBonmf5TMcO4LX5PqOrx0RQBU
         KCK4RoagGEOl6CmSrNePVE5AA6QL/rtsBf/rACilfO0o+UWWwme13cbzjfKh4XITp+Cm
         vrVEYvnXpM9P9Oh6it+TH3hZLjdcNAyDmcJBc785hwnpMiPVJHEURX0BfClVpejGbL7K
         Shoc32upFOAkNfm0XaMcYej4wCDzU/zkZp8CLN/xU6wprzwmeCDfYMCjQ8NBG+DzqTUO
         6wLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355017; x=1797959817;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y2oBUcVz2nb39f2FHfcygXAm029JJTzY9C57OyxXwqc=;
        b=aWNetVBLvBqlCBgHxjCE8XOpXtOcSIn9uW/+iHLNLYATVEl8AMwOrl6xqJLvvljYn3
         7JjnDXxPgjHKWm2zFmrQvotndzyTCFRs9qsSyVtoYBNvTxDxR0cwzgQK8s88oFmziVWV
         aZtor/jVPgwvCl4hq9kwKq/zkKhE4y024hNcOoqWZJ8LnQCl+6k3sPzorfHK9aps6R8w
         +jQkmN7eLxvmYL7QPxANeqQ+Awgrxoh7dyYK/nw2NwQo+QtjoIP0QDPqchaBzDY62H1q
         htiLwwApx8Gic3m6NRxsG5tO4awuh8dwYTAE9jPL/sn6+xCDJme6Y9Bwt2YSfpDj1HDS
         iGHw==
X-Forwarded-Encrypted: i=1; AL+hErEvszlF5c0gMmJYghDiXkEgQu0TGgaN1O9PWZXb4WCEIpjZ72gpJTJ3K7Y1kl83UkzfqLr25xSgNfJe5Ac=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfc/PeyAhN9AqNN+wuu6U/FvMfo4hT4OkJdBw0P2XtWFCmQb7c
	Ktp/mnXDqe0rVGjmVc23CsrgCkw1m8W5WYVGYaKSKfU5pn2KHCxphv6vFdAtYEee6NaB6Tkrc2E
	1yQa3OFRTitm/yB2G3XMvKTzXXzuh1lxegsF7+ACD
X-Gm-Gg: AZFdTZdhJPlgZKG6z3cab7hqUFxcMdu0t5XmnzQIoHctNit/axbqV4hjopS5D8KkycR
	t2tWvO7vLR61ojjrVS6d/ykUgavUrYo69CRxb5vx+QZftBs0m5+xjPS15rwkj/wUT7GN3r74F9p
	ITVQm9ILG1qJDCAmSJiqPrfZ39vBSW/H1TAWnfmAVdXwH8xmk261JdKLRUuggaY2bW5K3FwbmEH
	2+PxVC90w+O/OrqJkvb7ysDwjZeypHxflp60lMZkCgZ+UE6G0y8gzIB3hNVAqKb8gLXa/XNNsBS
	0KnzBdpaR68t5HUgawKC3QwAQMREW+uYf3uwWgUhHvN4exdCzf31pC5ostmxIRY30ppWvWhwnMR
	Nl5aGonAVvMLJrdFZC2rrxg1RDPLyfippaTlhkGPg1fDvtMw47uNcNVVyrtZEvfTpmMvrWno5jn
	8SXU5w17p7nKr8
X-Received: by 2002:a05:7022:b19f:20b0:189:d6bf:7eaa with SMTP id
 a92af1059eb24-1b85bfa2359mr100901c88.16.1797355016504; Tue, 15 Dec 2026
 09:16:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207133807.3175503-1-matt@readmodwrite.com> <20261207133807.3175503-5-matt@readmodwrite.com>
In-Reply-To: <20261207133807.3175503-5-matt@readmodwrite.com>
From: Alexander Potapenko <glider@google.com>
Date: Tue, 15 Dec 2026 18:16:19 +0100
X-Gm-Features: Aa3M54r3dfo7-MvqmdLYREZjOG4QDMtpksyO75Lw2xdVD_7NYVG9AX8e4Q7dLuw
Message-ID: <CAG_fn=X-3GqCjG0F56BxtjOyZ9iY4ZYc22SN7n5kMksD+WyGSg@mail.gmail.com>
Subject: Re: [PATCH v5 04/10] kmsan: use stack_depot_fetch_into() for origin reports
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

>
> Update test_stackdepot_roundtrip() to use caller-owned storage while
> retaining its frame-count and kmsan_check_memory() checks. This verifies
> that the copy-out API returns initialized entries to instrumented callers.
>
> Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> [mfleming: reworded for compressed frames]
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>

Reviewed-by: Alexander Potapenko <glider@google.com>


> -void kmsan_print_origin(depot_stack_handle_t origin)
> +static void kmsan_print_origin_with_buf(depot_stack_handle_t origin,
> +                                       unsigned long *entries)

Would it make sense to explicitly pass the number of entries here?
