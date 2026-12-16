Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458898;
	b=qz2gZdSOfCGB1TkGdqLgj6QkS7+HNKkJjcY5oo/W0byggvTmK5MlcB+/G29BUv/D10Bs
	 b5BCNjvDdzaIZbGXTGAyKYey2xhPQ2kr3Db+CTIX98/fYM2AVU2wjnB0uI44NTdmjLOgC
	 EDbl1HJD5EqswPUDefZggk9n7zK4wVnxKGFkh7ln34EM8v/oJW01SSj3t8eoVJyBWREXS
	 Uv/NgQXIL24WW7+4f2HTFDixs7wD25+iiHQFmepMtsMje67eO11j8E4d3AFu8is8TCtka
	 2grXTgzN5AZ2R06zvh/Q58t5KtAZpaJokeNHH+/tqiDkQQKXM4W9sike1odLO/NUkMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=WsFdoj955IZxsDsV/aAG/wwCkg50KqFq3lXFdkk4lps=;
	b=y6NuOcIQRQPpgVf+XKG7Z7BTqssnuA9cFdcmr4LxBW0xdMSJWor4T1rpfXhmOHepMwfF
	 Nx9eza9SajHA+izLjP/pxwCjEPAgvIJgASOSXkEEVrdKWLUJ+5GbBkgHx7b9NCT31ytBX
	 1S7Yzpt227B81fM/kWI7qNKDD6PO0IvLSz9GZaeuPnwKTfVk8i6uCvFym/K0P6Ff/B2DE
	 ECPmJqSZPOWWNx4om+UYBS6nYYaUsR36Z5uk7uU4nmLstIgifrnysk2Z5QtAfQ1MV6+AD
	 mpDA70HIQrFjEv5aFwLEl+tGnGU7HKb5HXiUuYgicDpwqJ4iZ2CwiEElVnv4cQO12oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCNKsD7K;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F217606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F217606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCNKsD7K
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f037541aefso11902e0c.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458897; x=1798063697; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WsFdoj955IZxsDsV/aAG/wwCkg50KqFq3lXFdkk4lps=;
        b=rCNKsD7KkOPdNGHeoFoNF7Ruv+KkcfiJoVDINGw2odplNW6wwsFCd+eb253rsxS+Bk
         XyzQ5dY+AhpAS+NKrgC2VlJ2phveTDiO4L7R4/JZj8YOEN8KGumTg7yLSEW1FCsvuxOG
         kb8a1petCytJR21AzALMQ5eh21gSeJt053NKyyBKequIioc+vzLJRAM0AbH5WRvyKdpw
         XEXIxFqxNVLNi+FTQ4oeEY9V4h9Ju1BD+nDhFYStHhRmUy06sN3ZglUGA7BPp+COXhdV
         sg8v2aMKbjCcgW7odQxqaUCItqaMsJxzLxrsAw9h0/dQyPMvZHa9qGO2gz5GNsMcFJ2Y
         4t4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458897; x=1798063697;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WsFdoj955IZxsDsV/aAG/wwCkg50KqFq3lXFdkk4lps=;
        b=bhUh1Yro6mc0nN8zuHGGgRhcN3v+JfsayX7Dl9miTwh7TdgahhtdxMLgMWJ2U586ao
         WJy2Nr78dqw6obBEDt3YOKT7FkXS0gwKaaKLNOIxwVU8L8mI9VpZT5hn/NcJs0/+H7+f
         gcIBWQoO4lvoEvVQBRHdrDeIDUG8LTZXIO8zjnZwBpfetyykV9LhwgUEhCJUI8DnIT+Z
         KTx0D+OrxMzJ+ScurmUV561IHjhnlPA9KZJIX5hbXxQNzyDdpPTLtk0npv30EbgTraIl
         hIq7vYYvNp8OTL4AMU/L6EFFG5m0KmjOv1dfTwoUPQqoU92nwEO4dhybKYFG1djQEopm
         JHDg==
X-Forwarded-Encrypted: i=1; AL+hErFVFwMX6MWMzIPyUq6HRgpwztQibCbZ7rOL1oufO1zPfhOGMsXFpiaE7tStVkihRbcN2UCC14p+ule4a28=@vger.kernel.org
X-Gm-Message-State: AB4q+uH69Qpu5Hmn9EY9EFevQA9VulNuvFHg59ymVtgjiJAas0NefEnX
	5rF0U9kCbKb/QnS9Sd13WUF5i792O5SeqBCvlfNpYhcISalMuq1CwTFy
X-Gm-Gg: AZFdTZfd6vIq5LxQz3BkNv649yDEoWdZYDYnKbblWs7JMnwHXv29mzIun/Ro0S8Avxi
	jH1qX7Z0/qh/+4q8ShOY9ZOX+YIEHZ8kilpfDqxUWomkOsxiWfuiJQ+BkvBJENrQaoG1cn/42/u
	YKwQiWvuX2ScFR9vMuRlJBAg/D2VDBQ1Vwu9wmq5hKPJLmn3iytkxpTSkcQ8iMwhTJwNotamho5
	OJUT9bXF4Q4za3my28xrHHnP9Yer5dViw5Jd9Rctl3hI7RTg7eqSHeQyjzwmMTaxrsUhFXPRVf5
	Q9QFrOJkD6veV9ICjxH03E0L2Oi/qMUnMChj89C6dYEIBiN2i4o/CXtPuLzJ4j0w4VRQaypvzjy
	S4Y41+bF1Pw4IiUmd+U4HU4LOGlXgdl9yiNB0XZpvz3OGWdlxSWBikCnMC1GejF+7v47AUqQRex
	NXcYFCXYBsNrNH0uQir4bhjT3bCXBU7u+H6lEfuiZiYmZji6qPrssl1ouZoXRyIwcNzECL8dtgq
	+5zdjGAJS0iyeYuDXz1a/uOGW/WOB+9+I7r6mzPA7l+EX9I3K/MyKTA26nqyeq6mog6o/IMdM79
	Jh4TVVGf+Bdl5AQPIDOrAjGi0LDkzkzUqRe5mJiJ+YCIDLzW0uyirmfwzfXO9jF2Vn7gB3PRLG3
	z9RRUX7CdVuDD2pjdLN86eDvadsgZA8SlbENJzGesz7SOpiGhLT9RfXnJyxZ8W4Y9oF5R0oYUQA
	lf
X-Received: by 2002:a05:6122:1c84:b0:5f0:4b92:93ff with SMTP id 71dfb90a1353d-5f1ab6d506bmr2248340e0c.20.1797458896949;
        Wed, 16 Dec 2026 14:08:16 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b013fbsm1766006e0c.8.2026.12.16.14.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:08:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 14:08:13 -0800
Message-Id: <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
To: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>, <bpf@vger.kernel.org>,
 <daniel@iogearbox.net>, <andrii@kernel.org>, <oleg@redhat.com>,
 <peterz@infradead.org>, <ljs@kernel.org>, <jannh@google.com>
Cc: <eddyz87@gmail.com>, <memxor@gmail.com>, <mhiramat@kernel.org>,
 <jolsa@kernel.org>, <akpm@linux-foundation.org>, <liam@infradead.org>,
 <surenb@google.com>, <david@kernel.org>, <vbabka@kernel.org>,
 <hughd@google.com>, <kees@kernel.org>, <mingo@redhat.com>,
 <tglx@kernel.org>, <x86@kernel.org>, <gourry@gourry.net>,
 <martin.kelly@crowdstrike.com>, <andrey.grodzovsky@crowdstrike.com>,
 <linux-open-source@crowdstrike.com>, <linux-trace-kernel@vger.kernel.org>,
 <linux-mm@kvack.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261216034126.786115-1-jp.kobryn@linux.dev>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
> I can rebase onto another tree if preferred.

Once you respin the patches 1-3 should probably go via tip tree.
Later selftest/bpf can be applied via bpf-next.
