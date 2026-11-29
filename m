Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980965;
	b=q2nJVEP/lPLQUajjUZGapEPYW+gE4/ecdjRP+Q0+Ek4BSa/IraD2VGFqfhkxp2xEg+03
	 vo9KcgNoWdEv7Jt9xK3lMqwvsB0WPQvEglqHPCNWvBdyD1Om12zcls+tDtrl3HVVOD4eL
	 /fFNgQDqUaD3yT/tgZ0c1pDbe1WyurUSNlEr63tDh6J1OE6SDApxpJnZfv/c6jaBht1f+
	 VVrcPUhpnaA9iSxJ9aEDuiAsa8X57BuCGrcmZXMYAsbZYq94m2Xw/Kkk+0yde+Wz6aqhh
	 YaHQuR8KOw87ckBBVcToBMqRmMXVhLZNqVMdItUKRz2csuMjOgNT34Im3d+Yvfzj5LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980965;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=08CGRL9FfOOAeF5neVoaqLyqKTV9TuCv19Skz4yI0kw=;
	b=Or77GqjXG5Nse3YjYgw40RbqYAvrIJw9fgkRFQcVgzdNiVao7I03jGRfhN5zFY6d8eyQ
	 a0NA9WqemM+BIWJN36RUN5pN9nOLIBjMemOcPrlP7yCUPPt0qXwI839m79AJGuxutjQdz
	 mqDMIaa8w4vTfzsMpc6GgSij+6fspz+/9iQT4hpXpfDEUw6vbVw/+eqwZxUU1UsnnsFge
	 kJxFys4cUrNapnsFhWTijyTxH/YgOoahmV2I134CnJ/qt3UMYDtidT0zHuI0odczjxpM6
	 g52iJXuamUE1grjEuOc96GUFQAQqF9KQWDSqkNDQS9fFkwQXPr+STlIe5qLrh50mvsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfutfnTl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A440606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfutfnTl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C10E61F00899;
	Sun, 29 Nov 2026 19:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795980965;
	bh=08CGRL9FfOOAeF5neVoaqLyqKTV9TuCv19Skz4yI0kw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HfutfnTlMbIZovnbgXAjwevBdIg2/GbR/CC/DBrEo7MZWYpVZh/yEqcozUwzhFxZp
	 1nztPCisR6LdWxfpxtgB18cWD3JLcGSDUo9c4ztzUmd8neOa9v7fL21h7oNiBtyKx2
	 BiucH0IGszRsui+OZ7VtuDSJ9H04Y/LIUCT4lGH+QqHbn7JAxE4hnHXJPRtVcRAe9y
	 jZ/UnUy4SJ13hPlmjhhhWEXGmE/C527dbFDOV7qvOImgY8lvJyCIBaUzsewHlF+Iv7
	 VYxfE/x+7wRbdAzTB8dWJnhBTz1Fe3RPAsIiD59y91P5SuIGFev+RLk+yAeFe9PQOL
	 wZaOAsMS7HCRQ==
From: Mike Rapoport <rppt@kernel.org>
To: pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH v2 0/2] kho: fixes for kho_init() failures
Date: Sun, 29 Nov 2026 21:35:58 +0200
Message-ID: <179598094813.133688.15106133797591477834.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795835884.git.chris@chrisdown.name>
References: <cover.1795835884.git.chris@chrisdown.name>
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

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Sat, 28 Nov 2026 01:21:46 -0800, Chris Down wrote:
> When kho_init() fails on a KHO boot, its error path frees the bootmem
> areas that were inherited from the previous kernel, even though the
> running kernel was loaded into them and is still using them. The new
> kernel then oopses in kho_init() and panics.
> 
> The easiest way to get there turned out to be debugfs=off. With
> CONFIG_KEXEC_HANDOVER_DEBUGFS=y, kho_init() fails when it can't create
> its debugfs entries, so a KHO kexec into a kernel with debugfs disabled
> is enough to hit the panic. That's a bug in its own right, because it
> means KHO and LUO can't be used at all on a kernel that has debugfs
> disabled, although nothing in KHO needs debugfs any more.
> 
> [...]

Applied to next branch of liveupdate/linux.git tree, thanks!

[1/2] kho: don't release incoming bootmem areas when kho_init() fails
      commit: 0e88c65680e2d0afd0abc557d138aed52ed43593
[2/2] kho: don't fail kho_init() when debugfs is disabled
      commit: 5b8a3f8fc1e81bf5ae4c77e8b644a5e6883466a0

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: next

--
Sincerely yours,
Mike.

