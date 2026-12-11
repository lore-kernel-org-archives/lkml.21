Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951407;
	b=rKyawa15/tu9gM3qeeS2ZKM3TQ8kdcO0Gg+SsZ3RUcQVaOGLXjPXQlWqCg5NqOdW+DmE
	 oMohQZaRMMb3Slci3OmrMGNh7BaXJrfVRfEHA5vwhP4AWPrn/TDR2Ee0vOGfQGwu9N+Zw
	 +DGT7KMONFj9xEoJRcBnfvDmQ3U36kgfjadkiA+gUYBPn4sdvDJX3moaCxv2Qis9Y2Whr
	 tvUWqcA9OoVI7950cAUbzsgS9dfHP28lK5SuQZGlAlxxQ1dTFRFyECg5Oc/t1qaQNSQUv
	 PRIgnus1sRL276KQ2OIHK5GdRZpKGv0oPBqiHTYgG83F0ZpDL0nflgl+WgecfRiHnUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=XnBhp3Wk8zVa6UsS7OEExQEJ1ssCTx+8oJD+LhdRYts=;
	b=VIeOKHGMsQXbEXX4aTHU9G3xgsNKy7cCC269ZkDy72Xr4lp/Rf2YiHYu/23qDsEUGoSg
	 GmPV0N2Z15Xoq44X2vT/ihXOq5nW3RD/j242IqAb3kGexsJ8V+3CySziHIjej1+IXH6aR
	 RCRI+XYvvDs67wR7aUR4vi581CUU81w7PcAy+OcqQAUhOqk5okrcltPz3hyes/BJR6t/a
	 LcDrdpR+18+TuPRGVWL4kYEIF4vaTYLy0Es8umcsqQip5ZXeJ9hjCbP3LsFWsoI8xhaVG
	 RwPolRozdvrqtRTso7QuuxNTTC+qBLX0sCgV9rojgVrGdVHF0FcMr3+cEegZuWVIXbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diaOhQJF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 066C5606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diaOhQJF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F6171F0092B;
	Fri, 11 Dec 2026 01:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951406;
	bh=XnBhp3Wk8zVa6UsS7OEExQEJ1ssCTx+8oJD+LhdRYts=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=diaOhQJFeWYQ3vZZCMSsWOI14d4sQf2YhXfncLrZkiW1OOwkahAhJ0hFBKmZ/+z/Z
	 zVQyfCe3iUQJg7yG3bkHVFwRdaSUVHvvoUIOJ6CF54ciGxyzrKrn6SL61RmqIIYiIQ
	 wZXLNoy9uSZQlyKIcI3e+/sjwGhjzkkjB6MyjNyPjubIMWvkpGMbGXJPHt/LZ6EtrW
	 Obxu+h/XIURy1mk+kgToPVAe4q5C1ZpvCLXuYALgVK/GhgmJQ1VfejHEsO0FH/7SBu
	 HoyQ7P+eOE8wb1lrnOTEex+pkb6yuTKWCRW1T0PYxBxwpmujjO23+j7dU9JqXgl804
	 wcf+/WKEiynag==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AEE3804CB8;
	Fri, 11 Dec 2026 01:10:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH v2] cache: sifive_ccache: skip disabled device tree nodes
From: patchwork-bot+linux-riscv@kernel.org
Message-Id: 
 <179695140515.3979165.3316284054689516803.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 01:10:05 +0000
References: <20261117142317.1679285-2-thnkslprpt@gmail.com>
In-Reply-To: <20261117142317.1679285-2-thnkslprpt@gmail.com>
To: Avi Weiss <thnkslprpt@gmail.com>
Cc: linux-riscv@lists.infradead.org, conor@kernel.org, jic23@kernel.org,
 pjw@kernel.org, samuel.holland@sifive.com, linux-kernel@vger.kernel.org

Hello:

This patch was applied to riscv/linux.git (for-next)
by Paul Walmsley <pjw@kernel.org>:

On Tue, 17 Nov 2026 16:23:17 +0200 you wrote:
> sifive_ccache_init() uses of_find_matching_node_and_match(), which may
> return a device tree node marked disabled. The driver can then map and
> access registers of a cache controller that the device tree marks
> unavailable.
> 
> Check the selected node's availability before accessing its registers.
> Return -ENODEV for a disabled node, releasing the reference through the
> existing error path.
> 
> [...]

Here is the summary with links:
  - [v2] cache: sifive_ccache: skip disabled device tree nodes
    https://git.kernel.org/riscv/c/e0d7b913e59b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


