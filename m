Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131990;
	b=wRT8R+YZ2oI2yhXcHcLVsdI07NoHss+q2tT3tiPJ+slo/JX7TNOye9oRQ6EKmp5VxknF
	 TXjbsiN/I7p+C+TUnVAyxODl2Ud1bxUVpoU0zyvxBhGMlDB/WtFaIJFnuwVbWwJBHzGql
	 1zpS9IUy+tD+yi3XFMD6MdLhk2bK1WQErnOm2V6cP4HVpB7K+swrPQswN8UIqa12t18PJ
	 Qm0tSPcV9sgSSXbrtkm/5uv/g/HWsN60lA2mw+entVxBnXZ11otnTy4s1cUuV9u4tpZHk
	 TOkv8Cm8sdLengWimH6A5FzbP93vwPTI9lp1kHTLa18Sj3Rcjg7vVRzWB5s9ZpsnSxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JRRgB7zfTIcWX7HCgC422yprlLfplEAeiJhhYKGDyps=;
	b=GC+gf5CtlWbxmfGP/rimL40rfTa8SCDw3cGtxUCR7zJf2J+PxK63eVR+tDMLk+p+u8Z9
	 wIbZ2rzQYwxwX+dvvlzf6ERiQkqAcLDiZIv/E44aJxY43+3tlR9g44koqHNMXKc+k9WKZ
	 Hcp+Ni3jP+eYLrqSiTJu/SkQf7waIc7TyR7nFr1MTx58PlXjCZeP6IUB6I8MsskGm4RnZ
	 l071VG3DyX5BrjQCxM/qqRd+gXo3m33Rg7aRs2wigfwr6tdaoZ8rL6P9OB2G+zYn4WgLK
	 4B8XhTSuzc9SaXuU9nNqV0EOkmnrkkiJthheUGhMggZYGEmWukVvXJV6IITSk6n+dLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woT7OPEG;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6FC606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D6FC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woT7OPEG
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso5426315a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796131989; x=1796736789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JRRgB7zfTIcWX7HCgC422yprlLfplEAeiJhhYKGDyps=;
        b=woT7OPEG6KJAmmwThqOscpWZROHTyFDv5by9l/xi5J+ZjRgz/6eXaa59MQb+45Xx+G
         n2xYGtriD0iOQ/ZAlhD5dHvHAM02Ca0ppA6uTr+dpD6mJsX/Cr9znePLFwMOQqWQfeeO
         Q2mf4lFnzQsfu0xPtmaiV/6DIKp8ZapvsIZt1NIDBTocbC3ZBld7gwb62nwSshEoHYps
         iWvGMvRtE6SKwf7puekYzXvIJOgx1HxrJzwev+I4eQSGpY2Q/m2wYwzaSz6go0x3up9t
         OUjB2A7Esd0Nyt/SRMYVLuExWwt0bnmyJNSPD2enF8SW0r8O/HNPX6SOKUNBjK5n7u2U
         hTkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131989; x=1796736789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JRRgB7zfTIcWX7HCgC422yprlLfplEAeiJhhYKGDyps=;
        b=RiW4GxyXYEy7PLfpS6s5255eWmg9uj3JsOcmblY1FPp+rM7J0xfDv2eB4QndHq/KaQ
         VQSMtEs4zwrNeKkpwetKieTjyjv/HlI2ydkJLB2YztC8fI9bD2Unc+Bquj+oNld31p2u
         G+WnN2XRVLUgD1KoVKizTWvIQmjCu5CfLyCoVKg3aczkfyOAn3SEehBwbXE3A3vRqMo+
         L/wjY5SCSKiSUGKPYABnNUjMizQ+eHHX4OCE3jsB/8mI2M/FX84I+RE3yTj9nhYVdmog
         R/6q7znkUS0OsGDOlf15L0ZkzanRW5Q62VdFIuXFyZZqqNaFRG0OURS4yiCrkHChz+GP
         4csw==
X-Forwarded-Encrypted: i=1; AL+hErH7YeJYx2Ml20sRLAOQjLZ+qKjjGRqUhYwzf3Pg3Q1WsT15Y7QluIYpIfnbnP95UDiMciIt/yTFE0KFL2s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Qsa6x5yfPLviSBQP8UILPEF6Us9uUR61Fhhx03F/Zr8yNxBkC
	wueukDBRp/kFBq92EAyjYrBXzwoh0wDQaEco5/+/nLK/JH+YSI+3yxcV
X-Gm-Gg: AZFdTZfmrN6UwCHYnyCfaM15DAE8aQ6BvVQN6S38ImXSmBrg1Fgxdd8NjVVgKlvAEW/
	eFgGsUEx64h0otY9tzbcXszXRrcPP3Rnh4gQwQA7L84JkXiAR/goOGN0QFk9tRVsEVsn02jjaMV
	CKCnOHl24WWdllGmGtFJkPHbc9t1C4ShTadHpMYw4/X6Fgt227AX9Q9O3ZMbXUfHIi4zyPn+VCe
	lKW21E7Y5i7aMT9Vty/16dqikhK0xfItUvEP0AFBzyIdmqmORLQ8DoKE6wrncht4tk9LEN0TRwd
	jm/iVZO3O/Is0x93MUThRHPZH5f/fQ+KyeMuH3UbFAq/V6jqnQNhMVLFeB5gs5FVyQZzHZIXTwI
	Fh5Aj0+Nv3cAiWit8YWW84c08uNuZlIId00VwEhJ1+Rnj/NOaolXgFd60nZdrPGd+87iOVGAGXr
	tX5oMKL6WbNNCoF1mL2ZmXsur4VopBANVxNm4evDY4iU2Xn7TvgN1a4atxsH0h3zgj038XXTcH1
	dKiI4NeG4a6MF0soRMoWqLT17vQg/r24rzshNR7DBAElm5oFmw1867h8iJ+Y/gjDJ5w1Zazjfkb
	RlcUSJ4gqHLzOpJFckwyagPSdzMh6vnEsSiZbQ==
X-Received: by 2002:a17:90a:d607:b0:3b3:bcc2:6f8a with SMTP id 98e67ed59e1d1-3b41c96129amr22845754a91.35.1796131988969;
        Tue, 01 Dec 2026 05:33:08 -0800 (PST)
Received: from localhost.localdomain ([211.76.56.82])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4dfbe54a2sm38952879a91.17.2026.12.01.05.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:33:08 -0800 (PST)
From: Richard Li <r7568436@gmail.com>
To: devnull+git.younes.io@kernel.org
Cc: a.hindborg@kernel.org,
	acourbot@nvidia.com,
	aliceryhl@google.com,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	brendan.higgins@linux.dev,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	david@davidgow.net,
	gary@garyguo.net,
	git@younes.io,
	kunit-dev@googlegroups.com,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	lossin@kernel.org,
	ojeda@kernel.org,
	raemoar63@gmail.com,
	rust-for-linux@vger.kernel.org,
	skhan@linuxfoundation.org,
	tamird@kernel.org,
	tmgross@umich.edu,
	work@onurozkan.dev
Subject: Re: [PATCH v2] rust: doctest: fix line numbers after crate-level attributes
Date: Tue,  1 Dec 2026 21:32:51 +0800
Message-ID: <20261201133251.4088946-1-r7568436@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261107-rust-doctest-line-fix-v2-1-a66528f0a7c3@younes.io>
References: <20261107-rust-doctest-line-fix-v2-1-a66528f0a7c3@younes.io>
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

Hi,

This is my first Tested-by contribution to Rust for Linux. I reproduced the issue and verified the fix on x86_64 using QEMU/KVM. Regression testing also passed with all 363 Rust doctests.

Tested-by: Richard Li <r7568436@gmail.com>

Thanks,
Richard Li
