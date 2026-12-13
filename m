Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193054;
	b=3HqaZpN0526Cn5ex2V8ITkTUkfLa9MWZylA9ycoQf+n1HjDLnYm01I/nlLPs9DcFSDnR
	 k8zb1pYFbXb95cFrpju+ja/zLjCJRI+yfzfdMGl9sdu5IS0WiFBh27cudEx0VuEgb5LkQ
	 1zZtGOUKCPZc1vOPWjv79VRLIGuFgxnpVA72tu/1mPpAu6tuGK0HBwRetLErxdsOMJoJT
	 hcZAlH4rOCXn2I431ZEY1kmlDxHrNA60kKjLxVdTjWUsacBbAZ4iTZcF0SQ79t9YC8aM7
	 Yt1QVrbrQnQ+9MEysc2Pedkq3k/2ZhojQ95x2lEhmBMs2zlkOsR/Ci4AlmFnsc1gBow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193054;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=nRVrcsp/e26mAoE9Xg4WuTphKhoJPF12tuGBfDdDU54=;
	b=n7foE1WQU3pFznRYNb8WW+1kweu7AGTyFLzDJSK6Pyf2fQagY6E1TfMdP0mB2XDxywAy
	 3FJDt5PLsgk87bmtfMnRCL0VvK35dLFIosrtDkFAlF7mlvj35GG7ZPOKyBEoxXwTXK8Xj
	 MxZC1+gwz/0FURp37Pm6crj1j+F5MydNujCd9y1g+TXOOX2WAttHSACj3u5qIszzoPKtz
	 cMXZ5A/BphmudRRxYjLyh61ih0058SyQS05FX7N7nbbfWkIDCu2Y4PHS3SfgyffJKvEQC
	 4N3xq2g7TrTpY92JwBJjaDxQ1/SZxy0i29qu+hqK73cfW9mD5l66oucrCYu3WEUoOpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOkyRuHw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EE8606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOkyRuHw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC5521F01565;
	Sun, 13 Dec 2026 20:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193054;
	bh=nRVrcsp/e26mAoE9Xg4WuTphKhoJPF12tuGBfDdDU54=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bOkyRuHwoM/flr6eZLY3A73wInnfhFjqSBcFuh8nbP3E88ZnTnu+PQA9N8ujl5o4X
	 8ZCiim+kWSXeaZrQLtiFYv6R3Z5RauOhfgU5uB66cTdTLoQgZUxKxmwcJHyWQ/HJrZ
	 OEkvvFnnadFYcE5Z7Gj6alfWYG7RPZ3ULB71XY3d3dYAf5+cRf1hVu4mV7iGqj5o6o
	 h5gjjGtKqrv3UpKoK97TU6oXT+cnDoE1hsqbQVfBCt5ixTOvJSes/xrXru8puxkoBq
	 JsB3v2EQ2dRC2nnzP6pzZgpfIDt0rBUgdk6cbrQIVGgHeensRs9h5wbgGNV1Ra1hKj
	 HnkJQbNmC2DIw==
Date: Sun, 13 Dec 2026 20:17:29 +0000
From: Will Deacon <will@kernel.org>
To: =?iso-8859-1?Q?Pierre-Cl=E9ment?= Tosi <ptosi@google.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Peter Collingbourne <peter@pcc.me.uk>
Subject: Re: [PATCH 1/8] arm64: Clear PSTATE.TCO when enabling user MTE
Message-ID: <ax79WYTauqjMj790@willie-the-truck>
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
 <20261208-mte-better-tco-v1-1-58c53f87610a@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261208-mte-better-tco-v1-1-58c53f87610a@google.com>

On Tue, Dec 08, 2026 at 03:56:47PM +0100, Pierre-Clément Tosi wrote:
> On kernel entry from EL0 with HW KASAN inactive and user MTE disabled or
> in async mode, mte_disable_tco_entry() leaves PSTATE.TCO set to avoid an
> expensive write, as it assumes that EL1 tag checks are not needed.
> 
> However, if the thread is in the process of enabling sync or asymm MTE,
> set_mte_ctrl() updates SCTLR_EL1.TCF0 without clearing PSTATE.TCO! As a
> result, kernel uaccesses miss tag faults until the next context switch
> or another syscall i.e. the only potential missed tag accesses after the
> prctl() is a signal frame write.
> 
> Clear TCO in set_mte_ctrl() immediately after setting the task's SCTLR.
> 
> Cc: Peter Collingbourne <peter@pcc.me.uk>
> Fixes: 38ddf7dafaea ("arm64: mte: avoid clearing PSTATE.TCO on entry unless necessary")
> Signed-off-by: Pierre-Clément Tosi <ptosi@google.com>
> Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>

Can you link to that review please? I can't find it in my inbox.

Will
