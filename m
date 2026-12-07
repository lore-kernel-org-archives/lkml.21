Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654443;
	b=SzwcbWMjtCPn2piu4+NPqsAfk+/4G6YH594GDN3SLb7n0ZSX35kv40tKcDs/+t5dCSXE
	 XIHx9KgJQFEn1qs4F66qPXmNhfMly7qhKM8/7P95jnXJO/9+9ecYLrurRoq3pmfrEENXq
	 ncvDVFeZymneMZ3W0qhJiP7GpKlbNTRj+x2yM5RvWeAW37vBJHzNBZduHD7c38NmI07I8
	 Kd/kvvjKUSIw7Z+MM+y4UrpI3/5L30CaJp8BxpyW5yAetVdpE/1LTKtbj9lHlStdy8HSK
	 aK9rmA2AT5KBRuUCFipuYlOVPN79DJ8LodGEyobXfuGrczIGfvIDSmKenmDwqXhRaug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
	b=aHxNgkJ6TB1nz/zyNDW/xngTdk9Ivzqh6UJ3U3MDK0SnuH2/Sw5idEb31ELBIU51O9Tt
	 Lh8Hx0nype7VkiB4l7kHtAr0FWZnxlUkzYxrM6hQP6jR8dHqBi4JYkifwL1Y7dFSHfHBx
	 TEQhMWwrhz00oKAok9Cm33wMxLe1m8/3yCIzgoRDSLHouwSXQyX3dWyQZP9+h1P97bcUC
	 nUm0N5kI4ltak6A4pexWfwsw+ejs64k3Hl+Js8+NPS19Sf3B2+dvbQA1RjloJ13M1ZIeH
	 pHfckiN7AaiCZHRshVi5OYO1U4i5fnKsg208EuKg7rTkyuQnsJceSbBzSrhf1UX6eHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g+esxEV7;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D645606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D645606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g+esxEV7
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1535a5474so793808a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654442; x=1797259242; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
        b=g+esxEV7sRslI95qi5riE++0rg7EvZV/Fn63ell3h60b1hpep1CrEi7YJ7JXBYYl/T
         yadqKTM7CafNAyxOm3qPe6AKmP2RqHWuXQz9CICn8O0+fjTemtF6PK9OY/UVoEfmNFpw
         6LvRtMOj5Iz5ivhK2dkXX7g1aZMV5tm2P037qpGCTYtmbPM8OfudOiBweRhK86lFvOoH
         VR4DUYsWMARgIfvt+/PUMYIWhICIW5D6hNSdMIvJGYpTzmPKCVkLsflOrEWX4ennVK2X
         HKnsaDz3etdIGU1PkA8SOjozd1PoJKVaVDnll4cQARxQ1X4iRX75VzCFJEy3upzQz/NS
         qsiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654442; x=1797259242;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
        b=KNIT9rBDbeCqo56XbUjl6JhJTTd1fuMpmzvPcJzg19JwX5eyuEGxoNYBW4GU2RyVkT
         teCoSQkCs7ti6B4l8JOqmyGRs3ChvIfhDpq4nVuFbmSdHvHE0I4bKcwTcbgQOAJoxm8g
         S4q3//2ZAXG+e5AlRUc7Q8dAXKzVzv7AIm6b3fO4eY/K96+n20J0/8Y2PRhnUpWgWa9k
         Ltm456qw97yleZElzch5zp+x7/YVfMdnoWMWnCCWz5w/g8gSU4HNQMQPyyUEqQsC9F+K
         jD+g79oedJ15KVaH2g2MdI/uOiW6fCqSYCR4Wsxj+uMDNdMYieeGRp0TPwTzzPLSZV5Y
         6Vbg==
X-Forwarded-Encrypted: i=1; AL+hErFXr27QQCsugRk9qgv+AbRflQCjKcL+xGWGXxuv5rWBTR7FxcvrdW6akuV3sSpjRzmkXmqxkaKwPOy1Hvk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5SJZXwBXbXe55w/cP8Ngh2myGrnHuRY1UDis0GzGnOiRWc0wl
	c9aDuyqplWZmKDxUia9eAIGcUoSJ/S2Xv1maeneAK3sEabq2TcSjTpuOqqeAYKgcNtgetUifFyk
	GZFPgZ59dDDxHxLRQ5V3vJjBUvQ==
X-Received: from pgcjt10-n2.prod.google.com ([2002:a05:6a02:8b0a:20b0:cd8:baff:81d8])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:9684:b0:417:df56:5b7c with SMTP id adf61e73a8af0-417df565c68mr3864505637.16.1796654442213;
 Mon, 07 Dec 2026 06:40:42 -0800 (PST)
Date: Mon,  7 Dec 2026 14:40:35 +0000
In-Reply-To: <axMgXKkaFfD7OKoG@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-2-suseendranb@google.com> <axMgXKkaFfD7OKoG@chrisdown.name>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207144037.2079479-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 01/11] mm/cma: clamp multi-range search to 4G and
 honor memblock flags
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
	Alison Schofield <alison.schofield@intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Changyuan Lyu <changyuanl@google.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>, 
	Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Chris,

Thanks for testing this, catching Mike's 4 GiB fix in mm-new, and
carrying the pared-down flags fix in your series [1].

I'll drop this from v1 of the extmem series.

[1] https://lore.kernel.org/all/d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name/

Thanks,
Suseendran
