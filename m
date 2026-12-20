Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797767796;
	b=UiBbaLbrYJmXVSyzR0xOAOrlmY/R5568YJvzGg6gjhHmdD5oyuqLlTJb2yLaV+Tkyewr
	 VkJVSTDxgLctZU82kWpRKaQgAL4xCHG4GTzXEQc6U/OmM4KpQXyrRmc+jhC1drdYPHqnG
	 1k0fK0/JWzmo3NzHOQJf9v+7T+pFgNcgpprvFQ15iqK94JiL7tYLHSCVpfntK44TpoVwX
	 2mzHdiqYfq4uh81C1Fgx04FaNfcdrdvNzR8wBpbUbabUDIxT/iRk0+vtx1iIrwIrr1f46
	 bbzc8zpBVPWqJZUZXR7odqWu5CfIoi/tJlrEeZEMTeEm5YUFgmF7OOOMB7KlHSbDAdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797767796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=i2SmXJYWGRz9LUn/WEHBFwZoUERhdgcXhqRG6MtPSEc=;
	b=Rc5iOj3l6xk5bosafea3IuGFX5cRws/YJ5ngAR/3DoEMkcr+ZAPfnmUy4kV/1uKD3uj3
	 tcdolwnZJGgvX2HtWGcvmIN4tVM2O1KI2dlNaRBC1DUr+mDhFnMkY31nt9QZC2HHsKjIF
	 DuaJFeA2LPFRj7+4Nh/ekIcRU8Yh+a/Z2eMPnoHrNIwcC+tOTj340od5tXK4d/xPgZ71E
	 UhaDbfG7F8Viey8t4PO/Wi+0VFWnNpxUqmRfLf8mIZI/rK3JgqmnFZq2H/jwmQsruYzuz
	 iH/IiI3eWorAKMMsyqyU7GqeZb+dvkpaJ/2g9064xCb3R2q8iMVFadJmkcZ8lzRC/8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZ2N3RaG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B62606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B62606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZ2N3RaG
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so1725757a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 03:56:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797767795; cv=none;
        d=google.com; s=arc-20260327;
        b=AoGq8uCtFYGnBiEK4Xp4KWujTx7HKVeY/bGgTQ+/EjMQ0oemogM4UaXYp35K60LRvV
         TqlBl2eBOLb7FBEW8Jms5U8VOVZ3u1BYao4MOXT+/eR1+Nha5mlsQPCUsu+ZaL499Pnj
         tgZ9uoci3XZDlO3jpIZdUl3A9c4wL1XN3BUXjzr8NYf00smCALe1LNPucX8eu35G0Qy0
         pkgnlT1NarpkEMIGf5rJ/dYIisBBPyVPG+A8v/hHYn5oLF6cs4GtYF+ElA0hQaGu3QK5
         mz90hxGzhnk8P8f6P3quMiBBvLvEDAqIkc/rz1JpBB9cl77WbumcipaU5irCbEH4PiIk
         3R3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=i2SmXJYWGRz9LUn/WEHBFwZoUERhdgcXhqRG6MtPSEc=;
        fh=ftppXEDqZR7uKdeP/vqTx4prKQ+XChbi1io2kSoeDVw=;
        b=CSPVMoOFo56PvMwLZxunCNmtPVwMoZAkeDZOMm+VEm+nyGZT+746oOFDc+EMhDfaRB
         9ngjd7EkVySpjOFCuWEds22rGsQrSJre4t6uFXznHtZEhEYlnjtRyqn/wbW+ePVhgUSF
         59VZjcZSoN3EdWBZBmBV8iLTHjzo0UrHDvVMS3SCci7S19nU1N3dMljQDuNcdvklsCWK
         Bj80h2BAq9VtX8lxKORDnt52Ho3kjvGLYvwNYMvW25xSFP22CGjv+txmPBCorZr26ZYo
         2myfIr1vNh9xDC/47VXRE80lFgvRSzWYzMZdKshd8RrA3k1cnKwaIwlgH7+FUsRKqv0R
         uRbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797767795; x=1798372595; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2SmXJYWGRz9LUn/WEHBFwZoUERhdgcXhqRG6MtPSEc=;
        b=TZ2N3RaGT8ASKZKvcKWVhCf1U5ggme5Ezn7pW/0NNKi/3cp5hbdrjgObrTkwq1pC4M
         /2oI7nh1nHF5XG1oLWR/K1N3c2GcuVspZdjDGg/UpwReLNiwNLlY0k+q9Dhl3r3zoNj0
         i1KS55LISyQpKRL3g26OXhE59EeZN5AQkEHvE3sUIUnJ4GRVUeljXaTrdZzFjufgVXBK
         ret5l7mKLHjj0rfa0x35NYLaihT5qm8vHJE3d4cCrwR6h8mSRM6O6jH5jU2+VnfkWIya
         W/tSCsBdt2gvggzXK2C223Yr9Re44ZYzNWKUNFgvvzW5iIDIDyLsph1UwEi9mQ5olnAv
         bnCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797767795; x=1798372595;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2SmXJYWGRz9LUn/WEHBFwZoUERhdgcXhqRG6MtPSEc=;
        b=HPsHS1HdrBfj4bS5KB9a8Tv1HuEo1rnpf5PEn1Lk4d9xN8uEsqUqUJ9jEs+0kEBNCX
         sGVaGVi4W5txFL7A8bVo1IK8es7nPywAy3dERg9ZbgXq3Ez/ZNBciA5Mcf2Wo+D9Nrx9
         9Nd3Xz+xSyYZKbWUs+P4O34l569KM6ORi4H31WR/gTx+GHVQ4VQOpUI10rDqJ7L71nHr
         Smj2/h0YSZHRk+30EQgPfB79Ln9zPKbwEgPJwL7DV3iNRxoQdfuD7hDylahai/w7P6j4
         B4cPfs7yNk6BaGHKk/81W8ZVi9RNN9vHKbqoi7h0+t/tyEE/SrWn/TAXypvctohJCqZH
         m4jA==
X-Gm-Message-State: AB4q+uGjP+MOyClX2VbJZK/6lIKTDjkj8lzxMuhL7F33DqThDtHwh8vU
	oVm/JztrmaTEIjKMuF+fXZQt7pu2OYQwBo+w+ODMMsVNJtnuisG8BMAg+8JuHNS+S1f13o2+0a9
	Tv3bgz9DXnDfJGAySAs4SqsXeWRVY6dQ=
X-Gm-Gg: AZFdTZeG2mQhvJ5UUMHLel0LbB83wREJHrJe/ImeyEkwsxZ5nJFDPgncw5k7IIyoaAm
	f6NoJyDRmmcFMWC/xcAypGOg7wu0avFL1072tv37nOtfpg+0UbLm6RosaS4x5EtUEWh83rHoWZi
	H4c5ziucnNPEh47tXXsTlsutvPSuv3SaG1KSMT0vSdgv64s1cuAABMvD19moQDMfHO7LFAI20kJ
	5zYAfr+6cIFkIDVodaANWs9ixdK9aD9Z64wnFqorxW0Kb6QIrMT7h/dP6wval7C+U8NBVRDghmZ
	Go/hD4FO6Ap7uywwk6dguj/zXHFPlPWCriMWuxrkl1HseBqD4pU9jWQElip0UEvLB4JkVTJ+wYY
	5j6gA+xyAAFLHF9xIy6EN1YvM/ihPrmP6qM48DVDPpLUpOtygXKMfypHrGqP6
X-Received: by 2002:a05:6a00:9284:b0:8e1:3062:d2b1 with SMTP id
 d2e1a72fcca58-8f246d51ee2mr3048196b3a.11.1797767795462; Sun, 20 Dec 2026
 03:56:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122122014.2194208-1-unsung0317@gmail.com>
In-Reply-To: <20261122122014.2194208-1-unsung0317@gmail.com>
From: us l <unsung0317@gmail.com>
Date: Sun, 20 Dec 2026 20:56:24 +0900
X-Gm-Features: Aa3M54qVylUgQxs4DxTn_wiztRaPfAklY1Ik9GepDoZBOJTB9dql_9O0K3BH-8Q
Message-ID: <CAKKLb66bUTXGQNLRhVzxbO4VXB7=1_-=C5LQdV_EQrR+tRfsqQ@mail.gmail.com>
Subject: Re: [PATCH] cxl/port: Do not queue a memdev detach when the memdev
 unbinds itself
To: linux-cxl@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Davidlohr Bueso <dave@stgolabs.net>, 
	Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dan Williams <djbw@kernel.org>, Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

A gentle ping on this patch from Nov 22. The question below the
"---" line is still open: is the detach meant to be queued on a
cxl_mem unbind too? Any guidance would be appreciated. I am happy to
rebase it on the latest tag from Linus' tree and resend if that helps.

Thanks,
Unsung
