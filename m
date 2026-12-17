Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797517545;
	b=t5SEk89w6REqT8WujA6CtEOUVcS93/BO0V2yCQB+c7mpqzza3D17uFrbFY9Uo9rKzeHX
	 D9hbdrcjTIy1QG2Dxz/QErE6Z1gL7FjrEmoXM2e+uLm75z69pNUpC9r2Jx6OI2B5nxw6n
	 jXNhHQeZKlin6IZ8GhrxOCVsj+0cAQ1/HixP8ok26kBj2IhDN/BQUrJR9+1ChK6oqACPD
	 d8iFZZeIwuwGmHs1fYzkuKYvflkjj0YzlzbVgrGAK9uUEc+gP1SQRbOPmcslvHCfSkCx5
	 hhHWILVIHZhmSjaBDps8PeVw5yhVILBRnbF0zyfIpJ73Sja+qJOS907QsPO7CKW+xpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J4O5i+VZf1XI6PoiOxnw2vMlmQS7P6p+bvxfOxmH8gE=;
	b=QMMAgBK8k1PnePXCe9MLoIdMXVChJnjxCEtd5MIVDk32F9dkb5me+XhVhwP9NYY+y24B
	 DglynQYcEXg5BbnHsgvErlBy6VNaoySg5Lr+KijDtSeYvMvQwqe1SviO9PdKCoRmKgYFr
	 RvpS1/WFDMVxYaaIN6L+dCR+qPwmRGSBLS9BieXx7HZvF+1RnLL2IKNLvxIlxrb17CQFk
	 gBxS1rXm4sKvURXqUVPGVekeTcBK1jVkg/ehuJMDeGF1JbM6g9o+PZdX+SzlaA9U0ivjm
	 58ZvkOIT471epS8iFz4nvulmneaj2eTPfzfzHkRZc46QTB+ipn20XPJRTykH6LTYE2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="peH+cXu/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA74606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=peH+cXu/
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b589050416so1029565c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:25:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797517544; cv=none;
        d=google.com; s=arc-20260327;
        b=efJ47qfwKI/9LWhqeLcd8N14baZyO27HhGoe6zVtAbmMOz60zjmXQPnk1wV8mIgu/9
         ILFVj9HfLD9Y3wSIMKanbN0D0w/wuQkhc4Z9EHc8xWMBnrP6CXBGtvP45+sHWsgmgG6F
         ayUcktlukUPRANV9OkYZ3A1Yhkg6WI+xJZTBhWGi19Ljar5R80Ihc+blD1SBb94YTS2b
         B9T6e4mOlggGkcqTvP/4j/lMoZHgedmtP30eQfZZH0Vs0QLeBOs5smr/icgmClzmspt5
         4tHePCiGvuxObcgiF+wKCT3cKfD4EQmjBJeZueib/5PHrkX1ZhnSPbyFAbF4cPjo+cwn
         uBIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J4O5i+VZf1XI6PoiOxnw2vMlmQS7P6p+bvxfOxmH8gE=;
        fh=XaxzhBYEscEU0FQw9A5/iWb/kAhsjLtqea+gJf9Yazk=;
        b=A/84NKlZNtye1teHjM4desG4M2LFFkbvJA/hkpe0xjb6ukSQgDgvcEWk/UpO5Pr+UL
         efroIt40EpmpkcL+ovwgpGg2QXjwW4BlHc+QWQiODuVzYcWhIy8c2koHtbhsE0cRvUrz
         WfJL1+HQLLnMCrFn9cWTPhVWePjgPWUHCmM7avge41ckJnlR3v5tV7zrx5WtWingLrio
         E5/8mvnRjogCJYW+fJK2aa5mEU5CzL0La9DVhzFhqCi/zRyH0ZWk+qqCW0iKcnHFna4z
         4NRGBNoLLkNjc3MqU3iyrmRuKzxBEUD5C7MdwUHy0VD7uURm63TkUzmOcS9YQJ+7eF3G
         OshA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797517544; x=1798122344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J4O5i+VZf1XI6PoiOxnw2vMlmQS7P6p+bvxfOxmH8gE=;
        b=peH+cXu/jUBFaZg+Uqe+HR48kvjB0q7f5FTLr458nvdWuDluopR4WywJpsgFtwnJGy
         UR5XA0jqtsh9qY+JBD/Qut1jmdwC+N64nH75BY+4qbb1UlVYrJb28QQ++izDvi53htYt
         dC4+BITEYqgT+j3eYBLQJ5xzn3iuHoJ5mk/wXcRW97yApbO1S1DUZUMiCOlm3q3Vdb85
         NE2ASpT2pG+DBxHID6jc98hqaf7LGvG9T4A5ySZOM//qTosqy2qHDbmiSdisgqgNq6Y/
         oZdJupi0EyUYh+rm4SzkrWN5doPSFvCiRhQhFgmRU9Mou1BPig5yp0zxFfYJjI6AvMWr
         XsHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517544; x=1798122344;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J4O5i+VZf1XI6PoiOxnw2vMlmQS7P6p+bvxfOxmH8gE=;
        b=PVblMacC5zSCXVnVsft86SRsgxIUZHtQtfseDRBQ8SqbTfzy1CNucvzilD8Qr3X4yB
         Xw0qButA6dw9V9IYHr8nG6Nly40Ez4iOnq33QIxVkDqrmHurHns4WyPtLn5UVMxUFGw1
         k1ti9LU/YfjSp9uCowstuKTuayCP0CzLItfB5e3iNQ0peljdHRrxAx+nNkm0GPeVtJ2U
         dmo9GfKT8WyELFjT14iJdQ2A5qlZcyKAvHBwhFqhEg6lyMuEyJgjuYnW1bVIH2eW8neF
         Iezfpdh9uAmhjhNJTvbAsPh8fBzzBKhDMRAJwFvPr7buYzkpmv0OKYU2wVpRJZnEkKIX
         dzPA==
X-Forwarded-Encrypted: i=1; AL+hErHlx6MrnKWmi5p7q8gUfoZGdjxd3eLbHo74Se1K6RP/KIFLO4nY1Z+emPrfjCG+i3bcNm1roPygnAQa2Cw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNcLO6syKET9P7rNrVN/MH3Nee5+breMILqjfSqx/xRbxuaENt
	4sJ/BRYCEDE0LEIfc+8kgOcnqixIvH/Ylc3SETf0pzgyvhOiuTXHxjFST1F/WnWq8NDLVQ1tOfS
	CN8yakUcUedx/OZOWvn/5uu8WYfkbW4BK4D7+y3HN
X-Gm-Gg: AZFdTZeZJEFWULP3iyt5jASktlWifNZb/MdAONSOhYZxKe9W0FoBRUvL+4YFzJ6b8RM
	yZDbHXXP2PboxhI8UbxY6MRjudUSoDFg5X1woyH87eGa5KTduJJY9P1eYz7E+sl1pgb3w1cIJ2u
	aHx+zj9/y64GSXYnvs3vniDzwuQbGDA6tvBqfvKHKGyJnqhNKUwBx5cAxpez4DKMbvcraptAYSX
	BcDob8qVMINDwQWMSn4PgJlgo6Pghr00uiCmUzOm8fFWoM3Y4HEazQqaYVafmf/gJPEdlPVH19i
	7rE07jKHoc/jgHq87CohJCpOayZ5TdePl2xIWhO8bsy2RxJXt7mx2DkdrfnUQeUAqm0cethpqPC
	2zYjPYXmzW0trebKZWPbIKibKRv9IhEh7+P0mJ9veEFoKcrzxQQbBV2VOtSR+bs6uCCpyy8caZi
	n4JJTSgdP01eCQ
X-Received: by 2002:a05:7022:b191:10b0:1b7:7abc:76f9 with SMTP id
 a92af1059eb24-1bc0a6fae60mr1833215c88.12.1797517543679; Thu, 17 Dec 2026
 06:25:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207133807.3175503-1-matt@readmodwrite.com> <20261207133807.3175503-9-matt@readmodwrite.com>
In-Reply-To: <20261207133807.3175503-9-matt@readmodwrite.com>
From: Alexander Potapenko <glider@google.com>
Date: Thu, 17 Dec 2026 15:25:06 +0100
X-Gm-Features: Aa3M54pbsQdKuwk18uYxzwEA1gF6uoSJocRHjFsJi9VNRXSv1DWzjVuap3rShwE
Message-ID: <CAG_fn=X_Y1B9Te8AftBi678xYxFphs+R9xoEXQMWOGdOT2Gi0w@mail.gmail.com>
Subject: Re: [PATCH v5 08/10] stackdepot: Remove stack_depot_fetch()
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
> From: Matt Fleming <mfleming@cloudflare.com>
>
> All callers now use stack_depot_fetch_into(), stack_depot_print() or
> stack_depot_snprint(). stack_depot_fetch() hands out a pointer into
> depot storage, which leaks how frames are stored internally by
> stackdepot. This will be undesirable when compressed frame support
> lands in a later patch.

The stackdepot changes look good to me.

>
> Add a KUnit test that stack_depot_snprint() output and return value
> match stack_trace_snprint(), including truncation.

Sashiko's finding below makes sense, please consider fixing it.

>
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>


With that KUnit fix:

Reviewed-by: Alexander Potapenko <glider@google.com>
