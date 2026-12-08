Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796728289;
	b=4x5Y+ZxKCfEAcSV5QTElqgvBOctD4W2tZMaxYx3mwVMVvDHNe4NXqNd9JT+XqBdIrMB2
	 nJvvcOGH93taE/tPLEFgVAh2sGKUCClpkhZk8dQWZipTh2PW2qI19vq+cYblMf6k2UjWS
	 K7D+MlW8YfRpwJ8lRUtgILvoYHOslxO22dCAecEOiXZqobUz4GWxNNvOIeUiXBYNmJy0I
	 dQeHs3yBtUF2U1N7B21rpjHfoLGET+hA4Hv7txtb9J212yJ9WZj98rlOUy7abZ8logQQl
	 kZ8NgUU5/8D4RA9eJMzPPIwQF7Ki/U9gYhoyZnExujnh8ytLWr62bZqHFAqcrA1B21Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FxkbhMdZYp4xBLd8ltYgpSRbS3ELNP6XP+SSS/wc2fs=;
	b=lRzW3oXEv5+OO1qDGN8IpzZWNcvjO37v4TXTL3Es9z+h+zp0f2Lq9+CCm0nj8F5kclSn
	 z7z0bIw9pHlZCMwIJWLeuua4QBa6LhZrtjhpnGamwjIeU1Xxsk12blBl0u7duzlGQZtFg
	 uHHE2TEyrYqiyOC6WfpuS2z2BYSMgZ69bZ5PFoLGPUbKQqn7YXgbRg9vOa4JtCvyMN7jT
	 cmph2qWCyG/FTgGCXUEJA/pil0EEAAKmxO0s23wWh9GunYrADRSl+wM1S0y6AZLtBsBen
	 aqbr6ZwVQD50be+mEZOf0OAFVIVHwMTASdF48ahKhWrLzXjIj4ng2wVanbO+HG2PErA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FS0Z33R5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42591606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42591606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FS0Z33R5
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f12565so3039587c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:11:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728288; cv=none;
        d=google.com; s=arc-20260327;
        b=rWAWc0bI6zXb8c2qXAMuVQ/CuseQ9+ipETC1kXDUOKer77jCbspkbxLABzfC9bbLuH
         Xk7eay7Wc9BmKCx5c7K6p7owuc0mdOgu16vj0/hdf4AQzJk4m8AOI/rhvNF/Cbi7n0M0
         nlbMdro5Wba1SLjqY47PHclZS+gcNTdJ9osBgWqENU4hZPlcur6oSl8I82Q/ft4CjUAl
         9T7DmvR5cd4HVeneakNKxooKIahxo3uDUErnPvX3xg07gPVQmEegQO8wUlxOeSuSGP82
         aZ/JqtiGS47+qekS7lrEO2K6Ade9YJqu76fYjFfisqY862//JgfW4hR3WSm+n5clJXgD
         So5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FxkbhMdZYp4xBLd8ltYgpSRbS3ELNP6XP+SSS/wc2fs=;
        fh=9qJEBtJHj1mTkZQKIdPIvCGxS81nFXjEC9heF6E9l1w=;
        b=lfVOlmjOsVHqQTCCJNiPEJ/gywIKivYP5dmnRzJ7ONvdQgfC5Cg7NIqO90BMAuUoM4
         BKwsOcliK6//r3U5dNwfn2Se7A+56iXngtUlCnfpBTkQjUjt+hWwgUSMAYyyVgmgOfjD
         qXfk8ZoEeVgFix39fuZmt1wN3ySyggscjW4iA8XZu0nhaGE+SN6qxR+sKlvpWdxZKKEU
         K9W9aayVMudGQq+/aZY0k/5LKLYpX/3Y+XYtKjlhO3AoIsonRLwbDowpZhzPswhlme3a
         7Hb0ISoaYV7NxlDn0ajg7kRjdjRf4XDNnh9XncD3iEWATLaiIULg7uwUVnZatWs08uIJ
         xJRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728288; x=1797333088; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FxkbhMdZYp4xBLd8ltYgpSRbS3ELNP6XP+SSS/wc2fs=;
        b=FS0Z33R52ixvGcurwAipFJWslfGj2OAKxMvdL3ahBxGolKba1lLdpXB1kw5AkrIS7W
         cB4x9aWU3IACehH6KrJII/029+gmnayxEj2WKuYjAbhcjbkNrvvqIjkdlOEM3E9jcma4
         IVcSR4xxQD+7UBY9sOUoHliXiZ/3yO5jO4NQjFEH/v9AnIv8OJhgmDK+xSt1RrZQZVX/
         2s0dpR6E9FrTAzQ3dmRKxLx2hM6no5aRv7C6F8AVvZEkUs3zOkmimXnFa2n92YChM/I7
         nAvTv9YAMnMCI0yBy6gD0e2FuNiBKj7yeP93ENxufduj/bfpE9pHvbwFSPLaRXOQ8qD2
         B6dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728288; x=1797333088;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FxkbhMdZYp4xBLd8ltYgpSRbS3ELNP6XP+SSS/wc2fs=;
        b=0VFu6v2wQdShVb6fprkQ8bP+pHhwaOZKrAAV1R/9Sl+0NFqekG5qeZZEg/1RR0B+7F
         EUHS+jx3ichVeb7cWUQymzXLuL1z8wnpGoOSQuFd8qoFAw6FP6ZIxBgt3B0b1cf5GjqT
         edwh0DhWPPomCTkt+Ty5UPLwPXnlJFXBMrEgmC8OUmAvVz++4CnDq5IdiSZ4cutxMJJQ
         ZuFm3sK2f9DwdYQAE07+C8wmnPPgrkQqJkOsZLqPnxsRfcounI8mMJWSfvxdpMP/YiLD
         nCngmm/e4+8TnED/b05ONMiBbVBgR6cLM8bgrHCG3EV8M++WIK7kK/kB+ncsQ93ck8R0
         LXaw==
X-Forwarded-Encrypted: i=1; AL+hErFxIrI9Q3drLcezox0jhnKeddQXvV7ohSvc4P8k6RIdHO/NysLNPUjdAaW9TmIolHklw8s5gtFo5AXXg5M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HGaY9HGFixCskYeDWk3+b/b3NObra/q9UU0ua/hSUCo4Q5QJc
	9F5REcK/oAuH7A/rTux3kWRq/JFpon5Rk2IYxCwJ58v1wZorbrSTlxWvgRdsZkLo5yf9XHop8K+
	DdzeW7jNBv5weXdqBhXairPo2P5w0mF4=
X-Gm-Gg: AZFdTZfFZfIBeW1smpvTHcWJf5IgLQWIUpKt8jO3cZpLbmWlNuDyWpjMDjQlwre/lPC
	Jw6bw7k45TbKgkOneH+2rCfPPt5jwkBXnO8LWBE7lJtJZRzASWP3R9cEybeTDjMndJzDErhVS+e
	tWTxFG74xyu9IU0DcYVj1mI3B7sgT1jT8e3makJFfEt/ozTLVMa5Z1ljF78LYQnz22oh/HavKqD
	SEgku55Zss04BawtznKbic7RvdL23VLRCfoe+U4raf1ex2e9UFySq893SMqfuxOzJ+5R0351QYo
	DYlUYV+cwOL8qySxfnGnLY0SQ764kVwkBVQBKlqnMg+/pIfXJv3MxritEvCWvSNtNMmhmkmyMzo
	LXkbZyPOWhc5oXjFblAkN7GUZHgjTDKRJBMxn
X-Received: by 2002:a05:7022:b1d4:10b0:14d:c53a:f6a0 with SMTP id
 a92af1059eb24-1b5d7104ff5mr12812566c88.13.1796728288402; Tue, 08 Dec 2026
 03:11:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261001171556.57548-1-rounakdas2025@gmail.com>
In-Reply-To: <20261001171556.57548-1-rounakdas2025@gmail.com>
From: Rounak Das <rounakdas2025@gmail.com>
Date: Tue, 8 Dec 2026 15:11:15 +0400
X-Gm-Features: Aa3M54r2PRXd05112FP8h50GfS2kMuYsma1RgdVVfwRx1GlIZWacWXWOTOv2Ncc
Message-ID: <CAPYTKoNj+-Kq17XWWFL84yd8KYzCkYmD5E2aj3=SkGnGyE_Nqw@mail.gmail.com>
Subject: Re: [PATCH] EDAC/altera: Refactor exit paths in altr_portb_setup()
To: Borislav Petkov <bp@alien8.de>
Cc: Dinh Nguyen <dinguyen@kernel.org>, Tony Luck <tony.luck@intel.com>, linux-edac@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Boris,

Just pinging you on this patch, Dinh has acked it.
Any updates?

Thanks,
Rounak
