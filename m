Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797878195;
	b=vy+uoMJ8Rc1F9ROBBDNayy1bYFFkz4SKNgQfXbGMgb30KKySEKLOgBOxLKdY5gCigYvT
	 wCuLmqi01c5u1avJEGOwYE8RTYuONwQidbdDK2em3ZykNjCGpojRu1p/mINUn9Q+2Kn7I
	 qoGoqnvzs1dxR+eRUw7yq1aCeR/KvZNXS11dRNU0r4Dz+0cr/UW00Ak556sYYHzllHHMa
	 XYhF2EnJrmaggCecZf9KexJqujJZx/sGKoc36PhwIPppagLdv+PugduJ4csCT9tzXIlvM
	 cXtyq1AndwT0dtArO2DH45S3efyKndn3P0AyBkDpTe0Wxw0lNVqgP4tcdxLoZE0oa1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gzr3Z9tsQftLlgsPsdt19S54Llf3ypOnGhdp8QrnWyA=;
	b=xK67SoSTi2N05PDrsh42bKEeZaLiHL5ZomZvqE2sSdzHU8Jvy+6jEiavivo0MLfk6TKI
	 bi5YAeRIc4tNhNzAOASMRGWseP/dEb2lo2lbkQKkm0AYiQ7ZHfLOkQ6zEZ3iIZJMOJ8Ew
	 NyIGlGUS7PNOVI7Sp3PUu8VI2ChK7il6NElY2H8hrHeomJikF0eY2NoQkFCQ1OsEenPxj
	 1OehWb02A4acPf/RvRMLFMjpf8XKcEW683K9FKfSWIbK6aovi22VmXDN9vvMe/IqZGCFx
	 LxUniAUbkTm2vbCemtqHpWZXormu/wEc7AGyUanXpbidS/RZzeO51H/bVy+oDD/huFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=As8OzaHK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D327606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D327606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=As8OzaHK
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so4965369a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:36:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797878193; cv=none;
        d=google.com; s=arc-20260327;
        b=EjF2ztb30eVN7bRECwLyJoi80B6qwXVDpU6E6fxvrvCroh+kzCACUZbAMMQ7UklPTL
         qbnyFw1z7AHX3vki5K+AOzk4+LRE3zvI0M2vSUlUhbT6m3HetHtqCQzvWkjno98nielg
         AbT6T/xEfzaXkxVoGlAWwtIjvPNt+FB5Lbgiz5SnpWMqizBrMIRcKZ74lKyB5Dufnz3E
         loXHyRnV3JiwTdsuMPCgBu47D69XK2ChkHJ8LtO3ZpmQYMPBxqLEx+4eWzR+2V8oqQfd
         ZvCR4xpcfvmW9fjKFSy2duXVLBWHqKKk3Hr8EMPlmLQ5SQ4icr5SNKV73Zm9di3xlAYK
         foqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gzr3Z9tsQftLlgsPsdt19S54Llf3ypOnGhdp8QrnWyA=;
        fh=5t4gX2ppcTwZjW6McVD+YSZhNVTSr1fAw3G9PCv2ijA=;
        b=fyOEH1hXYCGkhGjKJmcfBUI7mGlfiSbx3tZsvyNJvgajaYGZv1wsfdxyl7wT9dA6Aa
         SJUuWzxqqB+0M0FgQBKT++hsNgIbB/crB4MYFmDOmJc9TpNL78+6z9KD3knyMHo/eBxF
         tvS6+q9oztyJTdioRrodx7QaOf3h3X9ECMHCuFpV3osDeu1S8Kfi0fNPU3Y7CZW/SEem
         H+YGirvtBF2mB3thySWZUsx++5fCbfIysVdY2qrd4HBRcURKu7KKZcKb57Ptnjgyyahz
         WXIoSZhQvxcpujv5ega9yhoqupoiuTxVtuMVe5LDQEGgelxIM4K6aeAEh5QXAp372ODy
         lPQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797878193; x=1798482993; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gzr3Z9tsQftLlgsPsdt19S54Llf3ypOnGhdp8QrnWyA=;
        b=As8OzaHKA4sWHRQ0ZElUarXqbtQYS6Vwr5IfIvPAyxufp86GANYfHYFbL1b8Z1W+p0
         IfjSWRA0kTZbvZdtAnFH2BcydH4jhWvSWKVtBuweY/Wdgl7eN+osjMzPi0fVOjqJ+FeR
         tRIbwh1LK0xQBDr2o7E1bIOsuVH6WC8AIDCdhLJJOIGNYTqBgBVObfa77P9m3ls3tDid
         8WU/x+cVbwEWXzsvDIjIG9MQ2xxZj2NPjod+Mn5vRFlYPLRkrxz5kcApiTpL3kL19iGQ
         VHz0ZE5pflGHXrQpAm9Q0OkCcW/Wdt+gHHSD7olFn4o6dQnAWrK2c2zWK+JYA8suontS
         SGGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878193; x=1798482993;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gzr3Z9tsQftLlgsPsdt19S54Llf3ypOnGhdp8QrnWyA=;
        b=tSmjaMn83A62x126NDqykO3xWaCiYDhDLYv2NcvEGGtflra7T2/OjqAvJV1puAOnOs
         7omt2ye9kcr6HBA9rOI8aBc26z8u1Nf7gC9vomtBFT0PpaN1QmQvFhISQgjSiHJUMAIO
         K0EZqJUb+y+fv/2IsYf9KlsjTmwxeTSOlo9JTAIS3q1nWTCtMCJ9UOVvd1WtQbItfcrU
         StBxVbLH3wyJpsVj0uKsKGF6HCNsyMZj2cVDLyzgiItiC1p7fK0AKKVp+VcW8YgskmfQ
         djfR6DnIVNwXAhFIv/bIxpW1d8RF+NTZirfHu6txDFWEyRUYlImvXvw0+px0nKbVD277
         MfYQ==
X-Forwarded-Encrypted: i=1; AL+hErEt9sowHmHAgK8Hg7iwtDjEYm21RRyTyFyiyogUC/ArzKWN+ggEyogNJPau53nUDQwskaT6VldflcLNdYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB8wSwaZkPRFA066az0INtDPe9V0gsp+4pDeDg9hU8Ls9ddhAx
	wzlEv2bkeHIpJ3rcqF6PmIRbzjmBbOvyShvOyARma0CQZkUn4bWMD/Uiw+C93aM6tlrxcY5+Sdb
	8BXZ6V4mhfYYVXQN+4OnYLetCn9hRS+Y=
X-Gm-Gg: AZFdTZcI/tPxfKOoxn8c2mfjuZOwDcjl3JObB+ylsP4oKEV3r8vfTG5AYV+lMC/8emf
	IrtVrTZQHTzw/F2OWRIEka0zupeQu2B/tcAtCNBWcwxrUXOKy6tuWlup3b5xRVN5QdlqgD98/ru
	+wIMfjKUWb7tM0UMgIYb8cE3W5E+J8lp6IUJecbXpqO+FccjaMHtEdR7mojilj90rxIKsqE97aU
	GBvMuzR2gYBYGbZRLMOie0EqB8uLdk9AkvjOEAA0S+orwzI+xX/PH/ogXRF9pWw1PTx6kVimxjM
	9xFxKmnKZFrix9xb3jYIzfxu3uWU3mYdAKPUdnYvLYrlCYWX5sqpG8VVR6hy5ge9ggDuijgdb+V
	EK+d0TKcH1NJ2UUebb5DXz7CytjBADToAF7i5gbfAn3IN/zm7FU+KyGGYCg==
X-Received: by 2002:a05:6402:c6d0:20b0:6bc:4a26:9982 with SMTP id
 4fb4d7f45d1cf-6ce6543ad9emr2871145a12.37.1797878193221; Mon, 21 Dec 2026
 10:36:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221160058.4581-1-matjss3346@gmail.com> <20261221172118.2870898-1-rabenda.cn@gmail.com>
In-Reply-To: <20261221172118.2870898-1-rabenda.cn@gmail.com>
From: Mateusz <matjss3346@gmail.com>
Date: Mon, 21 Dec 2026 19:36:21 +0100
X-Gm-Features: Aa3M54oCMzd2To7b9mVFbQD4eu9rra6_JuD8MZih8lOkp-Mvz3fSd-1e7VE0jyo
Message-ID: <CAHuHQG1D67164cJDRgmC0QoGSgK9B-XBfJ+kLnO=is1+kSLoyg@mail.gmail.com>
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
To: Han Gao <rabenda.cn@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	guoren@kernel.org, qingfang.deng@linux.dev, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Han,

Thanks a lot for the careful test. That settles it for the A210. I will
send a v4 that only does this for the mimpid of the SF21H8898, 0x8a000,
so nothing changes on your boards.

I will wait a little in case Guo Ren knows what differs between these
cores.

Thanks,
Mateusz
