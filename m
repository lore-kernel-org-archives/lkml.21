Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375660;
	b=B24T6ew9RdU2Cqb2cVZEGHEx5SQqHhPh/rh0NEe0hKH5tC2VAa/ACh+HzJCogt167leW
	 PS1ii6AE1HTevA1rTmfYgIuc3juLCdT/ckot9UXm/Ij/TteOszO3PzD47XW0NQowO33QO
	 YaHZSURNsf3Ff7dDiNiAECI2+ZzpnvD/L8yvTG9kKa0RNq+ZiZumShfNRgdAKq2rxPuvG
	 aNeqVo8Cq5l8AaHegbj6i8YA5lAl40nHmHRhj+NkVpFK8Cu8vGf9p/QpsaczH46JBwf/Q
	 wV69o4G74Is7mahxuoGq+qikPM/6cRoC57hW5S3YT3AePk5u68GUJdqyVDjjnxHdklg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=SGRAbY0qtt4B/SIR3p5NB3tb/5wWc8AuGvCJz1fxZM8=;
	b=GwnBNoyTuiMJb1gzQ2C029+pCxQWBcETlib8P/YWOSY5jSwdSRGeoR5jozFy/+4Texck
	 sRpYHNa1eYe7iw31cjlKoDdAoLCkjMEtij4vdzMqzjYEuVlQMOMBk5tYH9El79wf3VkX1
	 OUhtPM5Y0K2spviRq4f1dLaGthEkJob6LCaWvj0VCU+tJ8pvCRfTHDLxV8JbzpxEJFufr
	 wTnkG3rj9OKY3vbz6be8nNmryrfC/dhbkpnpJQc+/8B1W93sIeM6eLvTCnW88sEI/KgvC
	 Y56B0/ugQ86CFKd7ORaIdg+VB4tIadpuFVRTjDkCVzFdprunsYYZy5qyddW2ezlfuBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WP30dgG2;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F8C606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F8C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WP30dgG2
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso4259735e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796375658; x=1796980458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SGRAbY0qtt4B/SIR3p5NB3tb/5wWc8AuGvCJz1fxZM8=;
        b=WP30dgG2k9ZGRUMHzMj0SbuFHOHKsF22iedvPPYLJwMKtUVTb57koR/TqAzmgD7/ja
         OOjCbXrTND2O1fEr5iWnruGo2H90uxPrHsFsXQ9I9enCcjqLLns0YJ6Z6v3gJ8SQHwgW
         p6RWZeXwuokMr+5Zg0auOUOT1HKmCPFIxchYmJ+sBwGmg557SOoGPZwXBEBN8heJJSx/
         uaJqkWZ1S2hF4JG5ygk43U5S9Z4Pbr55karhEm5/0oIRgT11gTRh4J7uITnSF6Opz0gm
         A920VwsI8s9iAiH90zperAmxnnego833jnFEghC6Kl2iYYXyzud6O5YxpCQ1i87APpgJ
         rZDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375658; x=1796980458;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SGRAbY0qtt4B/SIR3p5NB3tb/5wWc8AuGvCJz1fxZM8=;
        b=S7ViQqTcoCh5VIraH5t2k669NJFw1smcP+YtJUlv5MbEUMNIKrGAP7BG9Ys/Mt7kgx
         XIyugpFWdu5MSb85/Yx60nTQ1UZyTN4j2kdWZll4shCU+qlmu7vxlFFPOjk3cvyTRZSc
         Ut6FbuTNqxp/zJWRg2jTmRbdl/as6u3ViXrv19Qwu0wAm83Q473gC42kgsRWIyQbSG4n
         28pLS/aLYSHUt4UGU1LIhvslYDdhQE8c3sc+mNBUMJNb5VuaqQ1kWLLH2jX6bnfWtplv
         5qE0Nhe7zVkFw45k6/zum5AwdAWe0EVw+q9RYMLVbUrb28n6/U2ARRH5rUO3N/0SGJSg
         bVKg==
X-Gm-Message-State: APuU4Z/th0ueEHxhEH8Xx7FFtXQpJhk23o18aHs8C8llPbhWFf5TTTmp
	UBqb3r4smYZamL6kIWXi0F9DsleFO/WkMTHj+wOSKhtvbyheaSY+CehYdOgpNTT9W24=
X-Gm-Gg: AZFdTZezR1A4Hf9z6FpgtvbQIHrBO8ceAls0qo2e2mMtq44+3sCALzRcnJsk5MgKAAn
	ICqLkNv93XhlVPcnD4WSnDrDUrnYsEzId7eTy+TQ0/sZSCxNPoAjHfM7V1K66IUHYluUpLESFlF
	bTTbBC2DAvvT3YG9tuPfrNVUUwJlwWF4uewUzNoTquehh2T4DWORBxXGAJNyQnBkk44JyG04Pf+
	Nadk6hFCNj7DVrKxWyAyKYChY8tic1iQntL/TDlmjb5PZlxDZi0RGYWkp4fxxExeth7CdTZtph7
	/0y9GD2AoOrfuBdCJgTZ/qjqqWh8DxpU4F6Gq/tq1W80PD09SYZ/pxYu/tkNqx+VVJKSNubJo7Q
	wgCsrDtI7auYIYHI1JgYrDrCB4DR18YgMIEjzv/TVf84nuXEIiIBkp9gRcOCPsQCVspnSebw3bP
	4Ft29iIZxIvo6fn131ZLtcCqrEQXR1p3tWfjOKeE4XRPliHWcvTdtt6AHfNByHc0aJt3aeD3ToY
	z9973SgVs7s8nZo7fPP/IAOXiG14TarKXAuZekykOraERCEn9lrAG0TtHykKJwp4oBTt6aQjHES
	ldBocNedNZiMgQMx5t1K2ve477EzK+N6Vd/hELECcJqk2dAk
X-Received: by 2002:a05:600c:45c3:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bbeb876ff4mr22482685e9.7.1796375658559;
        Fri, 04 Dec 2026 01:14:18 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm161182875e9.0.2026.12.04.01.14.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:14:18 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Santosh Shilimkar <ssantosh@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Nishanth Menon <nm@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Andrew Davis <afd@ti.com>
Cc: linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261203224910.861331-1-afd@ti.com>
References: <20261203224910.861331-1-afd@ti.com>
Subject: Re: [PATCH] clk: keystone: sci-clk: Remove firmware based clock ID
 detection
Message-Id: <179637565302.3916230.17049823675789612274.b4-ty@b4>
Date: Fri, 04 Dec 2026 10:14:13 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=204; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=9LCZ9maUwG66kjUYhEb3uPGZr+b7e/oFtfFsO2OCU0E=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlCLZkXuFb1CRxRztYua1y+9cFrmeKN+sp7ojSdlbm7F
 POP3LnVUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIn0pDD8z9yx/Vqp7653C04e
 frXZ6tvhFapKfjLrmiVbfl6V2vLex4Lhv7veIvl7CtOSX2+bqmrhcfvz1VKLFTMfLynNTzZS33K
 qnxUA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Applied to clk/linux.git (clk-pile), thanks!

[1/1] clk: keystone: sci-clk: Remove firmware based clock ID detection
      https://git.kernel.org/clk/linux/c/d44c6130fbac

Best regards,
--
Jerome

