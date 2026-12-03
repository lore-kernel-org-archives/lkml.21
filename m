Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309343;
	b=EPrmjv28sXH3nT4+adBMOKmDdf64SD/2Rh2XBrynL6DAH26SHpHVprNjfnOoeMvwQeJL
	 Dijje1Pk+Rb8OQgNDj1gxUFosUAwpUzZ77qGB3R89C4ud5x25bvyG8XGdJlmcdznlIiSk
	 XhawoFjraPo2ErrzOYzPZKN5T2Jfr90gaJYdfxGs1qrtqA6cBJlYS8OOFsIUQeBEgOfAs
	 e49CbPnGyZpIw7bsW07DhrF7Ty8W/4MMjix/bXYxwU7L0FWtPjCLZIBkvg9TmQXLRkA2N
	 Q5IGxmIBbPREpAOca5KvKZouKZtqXhlFAlrs1kF7RrkiV7PLFQXkU40UqJiJZGbG9tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309343;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=QTqIe0vOKWiYu3cd8HNTcXvHyrBdYCVhlmRkfB5e5vc=;
	b=ovQiNm3dbHvX67PQj31boKEWtNSdWeh+Nx5sd/yVs3FS85Dyqn7zUc/CAh47lvE50ZnO
	 TlZuzDhkoWDjI4O9DU18i41bTxqyNl33BGlD2igE/7P++nMlxuiP1T4FZLQrrzDWBf9vO
	 SK1wOQp1EQq3a407hgaPw01pKMs7i/iVKD5leIZ87Cyw+J/9MwM7QXJvd8atY6vg2n1jK
	 2YJNrCo/btXznGK33TsEidxkuJslBgQtrCzWBmr1hdJBz0tL/0/1QtjpECtr+5PKx/4n6
	 yN5GfVRFTNHiBeNX/eEA0HMIAx46GW+U/f/6iDUBpoltuqCmllTZofHQOWpNLtX8L1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmq8MnCl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD45B606A32C;
	Thu,  3 Dec 2026 14:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmq8MnCl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFF3E1F00893;
	Thu,  3 Dec 2026 14:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309343;
	bh=QTqIe0vOKWiYu3cd8HNTcXvHyrBdYCVhlmRkfB5e5vc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lmq8MnClczoPxf5Gin8nn3ZqiMMsmhoEUr3s2BOm1pRuaY/ngfDuQ6TYLdfe0cJh3
	 A3ikerUcsqXrkTNNNI6FvGZyh59OwnS2hHBjVphZb5EBmA/El33MlqsvrdpWhNHE+b
	 p4TJwWRvFT54VqEJoyMl3wjYl3EGN3JpvuyCxSXP2EkCGM329F0XoA6NEHMenzAU1o
	 2RzS+dMkzKCrgLSmNlySIyTLoKzyLMHpKv8smIU/O6wlB5uWnasnDVQ2BEk1lZD51/
	 1+6EzKadkF6CmYVrniV1WhXSO4haR1E5t1JOWwHbBK4GqMlAphFopnuI0EELX+wPf0
	 xV0YgHb7cww8Q==
Date: Thu, 3 Dec 2026 14:48:57 +0000
From: Simon Horman <horms@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: srinivas.neeli@amd.com, radhey.shyam.pandey@amd.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, michal.simek@amd.com,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, git@amd.com
Subject: Re: [PATCH net-next v2] net: xilinx: axienet: Derive RX frame length
 from residue in dmaengine path
Message-ID: <20261203144857.GA154626@horms.kernel.org>
References: <20261123164251.48234-1-srinivas.neeli@amd.com>
 <179553877690.3135.3125454257939180385@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179553877690.3135.3125454257939180385@kernel.org>

On Tue, Nov 24, 2026 at 04:46:16PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The commit message says the residue-based length is "correct
>   across all designs, including multi-descriptor frames".
> - [Medium] The commit message says that summing the residue over the
>   chain gives the correct length for multi-descriptor frames.
> - [Low] This patch fixes a real, user-visible RX failure in the dmaengine
>   path of axienet_dma_rx_cb()…

These do look like legitimate concerns.
Please take a look.

-- 
pw-bot: changes-requested
