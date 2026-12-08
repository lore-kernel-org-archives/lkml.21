Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756302;
	b=JUWiS9Q41Xogy2rU1PRDCecNxixjWCADbzxUTjXnKi+UThif/oRfmXmK0Rb3y3KDYHYz
	 ZVzN0Q7J1NCNGCUKPMO/ey1wX9YOdTjxz43dHZQlagsCVe2mDZBloMF+CvIiL5sbpPNRP
	 XMuFfbNvQWxe2q6nIM1sizlra5NWFN2q7KMw3fFGjI/q5HGTYdg9Etytc9zX8MiPgGvkn
	 88xFnQIR4IZrRbfBZ2HhVtWQ0u9cy/wifjDijB/JjQk1EzLeuxHKwXUz6Rgp7DZw4z5YV
	 9O7OQjYonTOrgB6lUJhzbvACX0+v8FbcxKpvGq4VtPH6V5tt2K1EbjEMat0aFbj+mMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756302;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DIGjFkB62RQBLOgD9K6uGim8qGPqIgYsywKjKlr9kKE=;
	b=iZvduSqLbxUNyS/Lw+A4+rVzNGuZUhf5uqDXybIshzGrZH+Gx9V1JfsvqZzOPnMNUcp7
	 5DSWnRUNu/6ULFZpYPMxHtwPBXkUJ9cH33KX3nN4pZxf8AybAgxpZT2mzSSKXENUkDa60
	 Vsn6LlSNfTOVtkjCvKGGqg6X1m8QT7zUUiq6FokqgqkuvDQAGbGRQcEzTcFikwswtOJvn
	 hUTEMPnvMnfH+anynxDIYOjwibuctwQUPqgQtITQWEuh7a4Pmyo5MW3sHyl7EuqQ0mNu3
	 5tJ80mC8L/sRWb0iiTPCj7VJ6MniL42szeSPElfRMha7OOZ6/bmdmtXUYdfePSGHpwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URzOsTxg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22103606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URzOsTxg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C1931F00A04;
	Tue,  8 Dec 2026 18:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756302;
	bh=DIGjFkB62RQBLOgD9K6uGim8qGPqIgYsywKjKlr9kKE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=URzOsTxgXWHkukf9imGLLKd+vlNYaC6DgUSBX+ruUOuxqNTcFwUR8x74hukwk2MIY
	 lgbamta3MMjbyryqoS+fcGjhDtU7Cv3qXwpJ/Okc3jSmKxMmOgobeIqmesFcCiugOr
	 /ZOqNCwicwi3PLkr3I2TJkXigw3UzpCql5jBjng+bzw/dJbcW1lMvbBfLFCw3aAHkT
	 yIL4ozTjZzusSgyl+IkXAb9/ut+wQdf+jd+rZUR3QG6KyD8exXO3JgMl+XDVNgwx8R
	 cqy0Avof/cgKehzcg5wYYkWNQ5I+a/atShTC9gTP752rOe+QqsTXDNWJ4mlZvJkCLk
	 swLQovy8VSLcg==
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, Tuo Li <islituo@gmail.com>
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261208070617.513486-1-islituo@gmail.com>
References: <20261208070617.513486-1-islituo@gmail.com>
Subject: Re: [PATCH] regulator: core: Fix NULL pointer dereference in
 regulator_ena_gpio_request()
Message-Id: <179674746688.6344.62910724085935554.b4-ty@b4>
Date: Tue, 08 Dec 2026 16:31:06 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1174; i=broonie@kernel.org;
 h=from:subject:message-id; bh=6m9/AJb7x/xJHC7WYMiY9UBt13fvX4XCQJ0xOefzSBc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlgr3vdfDMkJL11Vx/Ld3S1kDbadWC8CXXZvzOres7v
 GZZb9akjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEwkkpeRYdnNuN+7Nf97xVVU
 /t155+upc6p6yW8YJF41JZ50ti0+mszI0GjF9PvG/B/hXxdyzgo4tky7/UHwu8in+/VW3b0yYQr
 XIjYA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 08 Dec 2026 15:06:17 +0800, Tuo Li wrote:
> regulator: core: Fix NULL pointer dereference in regulator_ena_gpio_request()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: core: Fix NULL pointer dereference in regulator_ena_gpio_request()
      https://git.kernel.org/broonie/regulator/c/056199e585db

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

