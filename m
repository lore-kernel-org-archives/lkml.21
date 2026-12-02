Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226843;
	b=f2SOC8DRXdZQ4J0BlvkBCTSpj30dulfelh27JDkipEGIVkB3k8avjrRmlhdSzkqcwrCk
	 I4NfX63IzyoEYV4+SV51n+PdGba7T+uuLpZFM7OyD3Gzw4IMr1ZnHlZrCjVoTwctP1bwT
	 5/hOsrfQT8xf6NteeuqtiC/IniXvIhRHf31nW5rh/g5LxFDpZ6+ZchU9HESie59NTFWvs
	 V/sqi8m+WSox0dH2lykRl4n2+ZtVapqDxTSvPdF1tBzqTSeaka8xWHaVWbEOk8URzgdkY
	 +8zycVEpJeS7KSzfN26tDyRKCt7tWavE6/UDYWGJ/nqrXjhfnGS+nWci17pKbgqRliQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226843;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DNkkAYFr/iH9S8PispWGnJz35+DpY42VKpFa89AfOxs=;
	b=Qf7AzeceFp/KOqC5frhAFIWtB17Hy0I+LuHO5zkuOT5j25TYMDMG8VOQw/QWuy9KfdOU
	 +sNk07/Jw/OZECce6UEDFY7xqVaF4pAJczE1ZZpeaCFpNlSPnT9/G3+g3ZfoPmehpnPDo
	 ZUmlCiLiBi0SitnxqOjoPbgThjI73weMSMnvK1ree8a16K0Xd3hNDorv9zehRFV9tRhAf
	 bNDx2PEAlvYygPmpkd+InNimTDNmSA2N5YKgIPmtac+V30BdBHp4SEK7p9BKjU/4U5R3o
	 sJQNNlmXYvH8D6NsjCCboCzHbItZATevRKsvVK8lVB3XTtGoTaS27ivPzDRdXyHFKtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njmjiWKN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F94606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njmjiWKN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D581F00893;
	Wed,  2 Dec 2026 15:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796226842;
	bh=DNkkAYFr/iH9S8PispWGnJz35+DpY42VKpFa89AfOxs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=njmjiWKNpDWMiNqmuv7kQulyu0NasMiar66LFm6k0ttc6JtBsspnNiVi8Y9PSqBzv
	 dsQV7nGYFXZptz9spvmtH1SbiHHfVK4SalqkGRlC8LgdeMSWJlNpzFkOX6fmRn+vqm
	 HGgjtQ8Wia3XMl49OvsLl9+N7peo4JH+PvwENDOTWK5XuU7r8vl7Q9A4DgvUVmT/pP
	 V3JEikE0kyehMetrZ/omy6378cl9GRmrOT3P6FBZRO+gniy5AASiBFM4xOzNr1fDmr
	 vn1RhS669VdLjBgmD2fQi91onsDS/DevMqc+pfdss9tk5TygfTyJimd3LhryoIW7Lx
	 worVTMVLXo6pg==
Date: Wed, 2 Dec 2026 09:53:56 -0600
From: Rob Herring <robh@kernel.org>
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS, mailmap: update my email address
Message-ID: <20261202155356.GA2976898-robh@kernel.org>
References: <20261130144201.1018037-1-hugo@hugovil.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130144201.1018037-1-hugo@hugovil.com>

On Mon, Nov 30, 2026 at 09:41:57AM -0500, Hugo Villeneuve wrote:
> I no longer work for dimonoff, hvilleneuve@dimonoff.com corporate address
> will be deactivated on november 27, so switch to my private address.
> 
> Signed-off-by: Hugo Villeneuve <hugo@hugovil.com>
> ---
>  .mailmap    | 1 +
>  MAINTAINERS | 4 ++--
>  2 files changed, 3 insertions(+), 2 deletions(-)

Applied this one too since it was listed as a dependency.

I updated the subject on both with your name as 'update my email' is not 
too specific.

Rob
