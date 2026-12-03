Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263629;
	b=Hv1q81jBtqqn7NcyP873A6ZLkQ1EIEahMczXEpJJKZAwFuVWSgpma9li0yy8CAmnzhmC
	 aQp8nVjrqGP2lCxzlpTaUFEmMpJwECEs98pMnk5zGkoJ4NQBf8jWNN8qg5GcuWEqcsac7
	 dzsI9uLvQxMAXAFfluvYrTqd3k9a3uxRx7OImmrADPhW92010zFfZpb7IEp+QNGGJ9NyP
	 a9xRb5QqeODaU32WTiRX6UEuN06WGxtmeWyd9G6rrQDZ01ZpBttIlHF7wn0vWxjs5ikEF
	 XHd21Uw7RW8ek3gqGKG0bNdTgASsA4eCFeEj6pZ8n/r+AhKh8JUJCFmCiO1KKVdSc+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263629;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DpUZIRCVb57f0CPrKccHz0Go7ycSgcHUqObm51WBnHs=;
	b=MbKV2V+opmoMNsaxIN+e+x2sH+GM96ClmRlHupWIG1pJr9bm59fOjy6CIxfMj1CE9wDZ
	 6TjfMhpUS49EJjA1JiTbqikPXfkHAUQJCb+v2NJF9YyFM6szhN9xCoPGVtFqPqNB4qR1F
	 O1ZJi9KUSyqRrsVWmwSPcP769Ggjf2efQZnvEGzoPxBwgGiDc3tL868Jj7VE+ZLvuy2m/
	 fq8V5+zSinCREbWAfQVXiwfEyhw6FxKkJeUhEz0JPGiM49H4aQwxnyBKM39wNGUeYQY5g
	 NMe2DDfiSlANq5hMt0kPBNGz0fxbfM2OqbFUMzkmI4zDvLhyKjeEz3EznubAgwGM8Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+u96osi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BA7606A322;
	Thu,  3 Dec 2026 02:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+u96osi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A7011F00896;
	Thu,  3 Dec 2026 02:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796263628;
	bh=DpUZIRCVb57f0CPrKccHz0Go7ycSgcHUqObm51WBnHs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O+u96osiPLgb0tSrFcrPOFnswRQMide1sO8rLbxiQzo+QaWYMh8QUfvd3spmF9V/x
	 5vEicbrmdYvLmlpSoqaZktHEN9aziP9oj3xi3varKc7d6PkO+ekD1W8FpK+DPDvQhZ
	 9vb2clb113SuRwBM/L7IjyO7yWpX0H9WQXUqpC2KM4tIPq5R06UV4VL26gRTX+U9gj
	 ENpkNfwPI+3wYSerBL5WwDqqajGs8MMtRZA4jrg+svYzixMhYQ5HWU1nBK6BUges8n
	 fQzTLvci6flq+a0uB3ye/azwlV8nN2aFj7DN6LFeRjA0yFqmtbbs7tn+O8tcOvWfsG
	 EgjBY5guH04gw==
From: Yixun Lan <dlan@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Sandie Cao <sandie.cao@deepcomputing.io>
Cc: Yixun Lan <dlan@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/3] Enable USB and SD for Deepcomputing FML13V05 board
Date: Thu,  3 Dec 2026 02:07:02 +0000
Message-ID: <179626343260.1495621.4156333199166387085.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261117054324.1048767-1-sandie.cao@deepcomputing.io>
References: <20261117054324.1048767-1-sandie.cao@deepcomputing.io>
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
Content-Transfer-Encoding: 8bit

On Tue, 17 Nov 2026 13:43:24 +0800, Sandie Cao wrote:
> This series updates Deepcomputing FML13V05 Device Tree: Add P1 PMIC
> regulator tree, add USB controller and USB phy, Enable SD card.
> 
> This series is rebased on next-20261116.

Applied to SpacemiT SoC tree at 'dt-for-next' branch, thanks!

[1/3] riscv: dts: spacemit: k3-deepcomputing-fml13v05: add P1 PMIC regulator tree
      commit eefefe2fbae8f84f023f77e69026894f08a5b6b9
[2/3] riscv: dts: spacemit: k3-deepcomputing-fml13v05: add USB controller and USB phy support
      commit 019be69ebeb5e52f2a98522b7941ae281710721d
[3/3] riscv: dts: spacemit: k3-deepcomputing-fml13v05: Enable SD card support
      commit 7b981cdebdf658387f03632b343b78702b606167

https://git.kernel.org/pub/scm/linux/kernel/git/spacemit/linux.git

Best regards,
-- 
Yixun Lan <dlan@kernel.org>
