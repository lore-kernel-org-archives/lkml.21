Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796954806;
	b=TXEanhf57R/nORUpVJe39g1j/X4pfcpvReMC700o8nSgSgGx4bz5dUzRfAAkDe/dglU3
	 XlOiX4WnNfaElMJVwB6zhu5ceCgTekOQDSook8DGZnvx0r4w0CbCaFDvBjFuKKxCGST/+
	 1R46/WHsori/m0uotHPUpsCa4ulxsas1G+EafqchftLD83dOSgMJMe/+EWVxbY737rCU+
	 /Vin/thSRbruh2JWKbuCcOAWKq5yXZqOaRcU715GeMZqzFIHfsCi7yiiCSIK6KIh2Bic+
	 rE30OWNbQWZKkHF8zDuinDZFI3FoLC1aFQDxnL3RYoKiApLXNfRGNM0ZwJi7SVivNdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=JE2ny9DyqkwF5sfleZecjPoG/dqt6EjGqwveDX0i6co=;
	b=LEsQ05OtDBBWZIA7b9esFcWSPq8Q1ufwJ7AUuI9vX0RfM5+p30QMqzKADgQSZN8i4ZLc
	 cRMLVK4qBMjgT5Fzj2ZkButtX4VSVxd1QheZ7BNdc7h44fL8v2QeKTvGg9Hux0nbA+Sze
	 HyNWb4G30+AYy0vvYZys+FmfDZnOhnURp08uzu+CPnDQs8Q7KVXC6BBbCp0TD9CYAeAxt
	 5I/ZG4IicKh+4n7eR2pSNPBGzaIRg3zjBoqcLwPf+qLoZTE0v5j4jgPh/eM9bgUgu8Rj0
	 t0dQYJ67l8nWgJTPB8CR5nORkiZ/0DxshsOIE1Kn1T55zA3Og8+4j7LgYFMWnRv14Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YW2psAgq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DBB606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2DBB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YW2psAgq
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4ae5a7c2df9so231732fac.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:06:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796954805; cv=none;
        d=google.com; s=arc-20260327;
        b=oTNOOqSOM23QpdU8TPjiqf2zOUMGeHdUesVR5fnire8V2hxpsKQb+YfM7RIJtJV5Bp
         rxeYW6YL7DMYOGUNpUn8tgZym0wphwx9Pj1Iz0E93iDW+plZhnRumIQWCM3/lP57tWiW
         IMt3GX/XEfBTBjowkMG4lzAqevPqbHHNxfVhnAdzDL3n0mAxwHW+HYG3m0kDOipYpoqh
         mIwpKy5MsKFf7Ix1RvalKgSiMw0UAwuY0lqdSDCdthWs3OkXRRA8ZKx5Bh6FNJ/sYljK
         T7GC4DFEMbYeYpTkhaeVN/ILq1gEbQx/3XY9W6qXMWx0ceDLUzQztut0pXCUHVX/hY8G
         3c4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=JE2ny9DyqkwF5sfleZecjPoG/dqt6EjGqwveDX0i6co=;
        fh=1fFjgVIg4WeuZLWZVjGRB+jmbsuEnQ835UWttYwzCzc=;
        b=WmwTryKDO9wYeFCqm6j5FLYPxfpjlGZIqn3UYO6mI8DzxyivIc/nna/uJ0vhooWwCd
         /KTQuBNTqdDRw3KPpAXOzoQ/CW+AxG7MpYImVJA4HHF8cXNTDWNn/EoWifAfpxUW1pTV
         uguaLEv3Bw6rlQtHx2MSZkLtFIIHFf1EXA8BXVDtsNuLdAw0JEiUVjXuLXqq+qoKSIKB
         G8VW1wkwD1nm69ISRlpiEQXjG4UBZUT2Ria4jsu4XD5JEFngG21UR7E4+PKSfTtivd1Y
         iQNlksHfOMeTXIJ3gNlkjcvYQ1voL6WO36pybvKDv3W49x7ltXUo+Xd1eYkOh//0hRVf
         F5BQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954805; x=1797559605; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE2ny9DyqkwF5sfleZecjPoG/dqt6EjGqwveDX0i6co=;
        b=YW2psAgqAlR1N5jYb5QVXp3mTJKUhGSnRrcZdggd1FkZiu1IQZkcvEGNFQMxoI8Wb7
         bq25leq5E7FmRLLtGj5uTkWJDwtgG1l6VCcC4KEMYLIpT/YmOk/9OO1m76hLQcP4WEb0
         Kqbnnqxju3cT7t5EbVmiKZn34C29PHNnj7uVAkEijNxDk0ZjBm0BZKA8VT6x1jZyW9XC
         lbrHSc11pp+nDA701r6tHtR8S5aB8Xl7rYzFV3jx2uHC7QsspYVOUBbl30fx98ZwT1Du
         iqzm5zGtD5BmDah2u4E/+7Bjh6vqwL25pGBsE38YpDBPCx2rlaWATHI7iwftNXgsojH1
         3LWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954805; x=1797559605;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JE2ny9DyqkwF5sfleZecjPoG/dqt6EjGqwveDX0i6co=;
        b=l75OpvGXEJT605MKXHdqTVZ/pTzWXyz4xmWX5wCrDgoOPUGnfOZZkjtKs/W25jgmxX
         7scSxs1JY0M+1kTFTLEA5BzYMFr9ABvmK24S0cmNMMFHiKSKKpGdPDT7cC0+F60qmbGr
         a85p/pJO1e/jBJJcGVUJnHXlvQxcoxdTPbBBkU+A2RLHQKFlHYKH+3yOmR13h2lWkfph
         L2zBsOo5o/rUmIyjKvZaBpMoFHhmDPceZy8uMldF7dEb2qNAhF/17Nx9xFwAWMZX3OId
         RfBsurchMXyr2DnKxv9pWIuMkhSrr47CFgRRNpQx43AT8hnTCeS99j51XcRLtASwUwxM
         gi8w==
X-Forwarded-Encrypted: i=1; AL+hErE3oPHo9a7nS3+w3hbM9J4Y1BiaYWSbSYAC88RtqvFz4uCnyHR2VX+IpSVF8QJlEYC3hlVScxaUJ6vzCgQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGV6qVd/nvdp6F1m1qDufZ2ypUqBKJyKIkoHVBNcsJduqYS5TEW
	TqmjEF83/MnjvN6YlpJNPN1i5X5yWeh+WVx67F10fDL6Qy0aBmc/zngAtMvahf8p9SmmETfkN7y
	VCW2uBcI2CR+AUQHxotptt/VG9iLtF+6PEA0Y561ESQ==
X-Gm-Gg: AZFdTZcqNhnbQ4EFKXck1iwYBKzoVNNm+S9mEwagmt4xToke/6bz/U6UEztPOoSnleU
	a8/VWYv765SutrPA5hY8UMmLje+rZWTu59CxOWCTvzRzvfG+/HErz+3TFnPmfAdSwMu7LQ2zFWA
	RGm/NzOy2zEzc5QRBRk4rB/K3Wq1u/1X9phPzEiabBCBcN0qs6pfz3JyWAhNLG0oRKqo1N/nnIu
	6zHeTKNK/kHRvs+YiCyuJZ95aDqUvH7xBE0U3Av3tm6XRofZyK9w4rdeVa5HS8PWgDTcEm2SrPf
	Ak7g4MWbQhHT6aQ3gKBhibyQQdKGRMxH+vePXICRfOxshWtHslxInuNSIIQLtWJ+5LLfYsVkmE3
	Msx0ffzwBPZiQocVZzcPB6ad3yU8erv1pVVItcBZ489PUTZ3pUEtl6UlHXEj3UF0TlgnPePJmlH
	+ugGyesrgSHs4+9yJNgZj2zznxYyNbKjqIz7ggaD479ADFaUaCOfb6
X-Received: by 2002:a05:6808:1789:b0:4fb:bfc2:1a64 with SMTP id
 5614622812f47-57fc6283560mr1777965b6e.31.1796954804673; Thu, 10 Dec 2026
 18:06:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 10 Dec 2026 18:06:33 -0800
X-Gm-Features: Aa3M54q6tEyuYUXfJKohETkXFOS45mZ2Dh3aGRoz5FDsqRgbpzBaBSUy6d_kL_I
Message-ID: <CAGEkeHccVutRC0k0J_whpx4e-sO+1CesJvS0RUQc=ZrnjRuU_g@mail.gmail.com>
Subject: Re: [PATCH v3 RESEND] kernfs: fix race to increment for nr_mmapped in kernfs_fop_mmap()
To: Kevin Mitchell <kevmitch@arista.com>
Cc: Tejun Heo <tj@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Chengming Zhou <zhouchengming@bytedance.com>, driver-core@lists.linux.dev, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Fri, 04 Dec 2026 12:18:19 -0800, Kevin Mitchell <kevmitch@arista.com> wrote:
> Counts of files to be released (nr_to_release) and mmapped (nr_mmapped)
> files were added to kernfs_open_node in commit bdb2fd7fc56e ("kernfs:
> Skip kernfs_drain_open_files() more aggressively") to optimize
> kernfs_drain_open_files(). A WARN_ON_ONCE sanity check was also added in
> kernfs_drain_open_files() to ensure that these counters were brought to
> zero once all files had been drained.
>
> [...]

Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>
