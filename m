Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672024;
	b=ZN9B2UdFd+FPg+Nj+y4wNgAflkDTKB6D3yx18WlQtQ5GcjrQsKvrY9h6bZbC1BY3eX6b
	 dAFyZ2iIQy3H9H58fqCnBEBOwFuwXoPewL9pBaj0vJvkpeIdEeuWOO3nWfyaWiE9FdLM/
	 KGTf0GC15K3W1yGSqVCIbkAEeaI5mPab5EZeD/nKJQKc188dlwPCeB7DSlEh01alALaSu
	 zkA2BUN/SbdwNJXzh0hNEvgBgWEEngsn6AUUGbJUx5oe3KFUIzbolo85jiDdvdyLXCgCE
	 LXnvcY6gkyJcaCvD//K9GrOBRkYcBC6r/rBZqyDwixdH0ZN68Ey4T6VlEgnGzTh0anA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kR7hyw24WK3keGxUdfSDfmWl5367lurjWgr6UpZNJ5M=;
	b=GDbTh1Ycr5kmYI2n23igiKQR+Umtmj3TtERkXHHO1H2RvtpLR4DRCpJY07otsn8dEQ86
	 U4i1S4wTxip4+iH07q7MpCc2saH7+nau/+72JbrVFLuGMSsUivcypnIDLR9yJDbTsrrTt
	 Oa9A1H0y1PwWN/ohFr4BcmV5Jh0iB3FGb0Y0cSyoBhW/EoDv6hs+NRKLbadjAjQlLiEt6
	 lS1r0rBeuWFqHiu/lgbLBjfzrjcURxrOnmtGzQJzzJgYVPqcngCfkutHzUbDZbYFNu3p7
	 vplfKOp/zvvm1IRMCTLv2IFyDgRnCUnZegv75x6C/8u0wD4rzOozYHBDenq/Pse384A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slb50P5t;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CBD606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=slb50P5t
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so26769255e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672022; x=1797276822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kR7hyw24WK3keGxUdfSDfmWl5367lurjWgr6UpZNJ5M=;
        b=slb50P5tuvWBcGUu9FZJMXDoqPCYIRHnGB/eonFvaRR3iSuccZPVkhhrAQCL5aBmhG
         QvvPRWDEGklXQCSZH570eKhye2L4L861ecIkvtLMXI4MXvG5LNYHv8xNGlIkCaZnSe7o
         7hFNPu6jl2kjtpLVr0CaEymRcLodG0v2bzrtYf5pEZn20NNguJCnWjTsFt3bSXzvQxRb
         LvjohYA8EkJkAak2rIe4DOubn3UzELsBMCSHym6xrImk4ZpH5OuJwAL9OmrKOn4P9OVC
         TP3P9umhozSCEhIXzBmD3lwrgOR8vBwH3IJwexY3bPv4vnRSLrCkYGO2mc5daliA0dW7
         JRsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672022; x=1797276822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kR7hyw24WK3keGxUdfSDfmWl5367lurjWgr6UpZNJ5M=;
        b=kxeE/TPDqBLFs1Yvm+XXXc5wY5sf9kkqdlO+456qN1svBUFM7WTvQ5g/d7lohoscEc
         g0qQTGZkwPh7I2sbe6CV27iMOe+zzyaRpHMg9frGx5nFlwXJ9hx0B/Pu+FGTCJxMj5tv
         PzmuBrHKtWZdaYR4PPg095u38xvYsv1r75PCBc2NqZn1++jmnwd9yKDxsOujHqZxGLcT
         AFDQeKAcahJnKZoLZiXDKTeegXjENt4nMm7se2FhOyQvwuwX5aesooZaPq79+81ncrZO
         4NVSMcVA9d+sAF8NtzvlNbliIPRwNqm54gn2B7sT4Tev0eKmuUlKV8F4t4SvBdoe4gks
         qkvA==
X-Forwarded-Encrypted: i=1; AL+hErHXtQcNLC2qM1jQGFKgxLF6oHLMtYNZ/UHjddzLU7sH8S1DeA3Yy4VhlHupYPXPkVktqLYLWCTRWQOQfSo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QkDsbcXbZM/k48ZNssx5eVoplH8k0Rw3vNtlMocn1GV0WjWAt
	BY19bUC+36fLcmSYp0AXf/NTyTxeSAwWpez76AP+v28DP/wwSpGXzGvi
X-Gm-Gg: AZFdTZfJz/hWZlwnj+XXknh9kG9XD6z7s2+kwdXoLceqavOsi6UowTnFhK2pJqgEnmL
	EwSXQ1hcav7tMJZ+cJHMogiE3FJfVcVZcNGPZiOBzYyEngkoRW1I3s0dVuWOYeR956EEcrmY8GE
	Uf5ihxYdpkif68pvAu+riHykcTkLAKnxdMzUEZtKu3Fdj2UdgrSFDS03XPsqRQaohiB/W1tXh6b
	b5f2+aoxYan4up5ncoomPAikqzrrh9dxVRkZEXa3er7OUJ6yRevSH9STRORpLnQiFZ0GgMYix/1
	7PqKg2mbUDW9OpRK0CHKtAaOVk5H5n4SkUBDday2TMvwt9pU0vfSS8ktLO0R+s7G6uRUGEw5uK6
	vnUW7rQ8kJ+KQGoMfdv8kusq3faCxb32+Dqj5g6v4AZeIqGlpDQ4ExahP8YWB6OvDPNY0XyMWC7
	RR84cJyqSM8zOAStyRed7Pe5RIxeum+UfVw7R/V1DbM9oxqdPpxLnaR96dWEJ1jy3f1KgjiW0bg
	3MbG2s1niY2I3ghujZlFa1a5FW3L1d6z/e3sPfEQR/ixyNH3wcMsKNjF/7oHTMyDCuaptaHvyzZ
	h/IL8gANyxPx7Rnk4gnm2QSaoNkLJidcaG06WWdCdgaYWyTqPdFkGqu23bvAhwy+4b6TDzbIZyX
	9W+S3YvkYYkPuEXyQhIIL6Ou27VqWmWLKO+yRgU4=
X-Received: by 2002:a05:600c:354f:b0:4ab:e27d:e241 with SMTP id 5b1f17b1804b1-4bbeb8dc31cmr243875305e9.15.1796672022037;
        Mon, 07 Dec 2026 11:33:42 -0800 (PST)
Received: from beelink0 (host86-181-68-246.range86-181.btcentralplus.com. [86.181.68.246])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06ba1b1bsm11080655e9.1.2026.12.07.11.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:33:41 -0800 (PST)
From: Graeme Harker <graeme.harker@gmail.com>
To: geert@linux-m68k.org
Cc: David Laight <david.laight.linux@gmail.com>,
	Finn Thain <fthain@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] m68k: delay: Fix rounding of short udelay() and ndelay()
Date: Mon,  7 Dec 2026 19:33:40 +0000
Message-ID: <20261207193340.1754503-1-graeme.harker@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207183029.02ba4658@pumpkin>
References: <20261207183029.02ba4658@pumpkin>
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

Hi Geert, David,

On Sun, 06 Dec 2026, Geert Uytterhoeven wrote:
> Taking longer than requested is fine; returning too early is much worse.
> Simplicity (and similarity to other architectures) is IMO more important.
[...]
> Avoiding 64-bit multiplication in short loops is definitely a good
> thing on m68k.

Thanks. Then v2 will be the udelay() fix only, and ndelay() stays as it
is, with its 32-bit multiply. I'll send it shortly.

One thing to be aware of: the current ndelay() rounds loops_per_jiffy
down to a multiple of 2048, so on slow machines it returns early. On
my 68030 (loops_per_jiffy 17792) it counts 1 loop per microsecond
rather than 1.78, so a long ndelay() runs 44% fewer loops than it
should; on Finn's LC040 it counts 10 rather than 10.78. I don't know of anything that calls a long
ndelay() on such machines, so I'll leave that for a separate patch if
it ever matters.

On Mon, 7 Dec 2026, David Laight wrote:
> Can you replace the:
> 	for (d = delay * scale; d > 0; d--);
> with:
> 	for (d = delay << const_1; d > 0; d -= const_2);
> which replaces the multiply by a shift?

The scale here is loops per second, which is only known once
calibrate_delay() has run, so const_2 would have to be worked out from
loops_per_jiffy with a divide after calibration and kept beside it.
The loop itself would be fine (on the 68030 subtracting a register
costs the same as the subq #1 it has now, so the calibration still
holds), but it adds state and an early-boot case for one inline
function, and Geert would rather keep this simple, so I'll leave it.

Graeme
