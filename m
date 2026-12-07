Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664100;
	b=hqAJ53p7llIbBKaYdYGHS/CjoCBn9JnMbPxCf0naii9BN71jUuEyUVD0UCJoO6SXWNQm
	 vBqsDjMQB4gInMx2pNqS74yayCOlnSebY6QQDgeNiv6gFycsWtNHEBy3Y17vQXRyDETOm
	 LRX9mvI9y5UyE28TAmVkombjHRCcI//8L9fSWpYm/Dt88Dl+wQ36OIs94QoJvvncJVuwO
	 GE1ZH5qXcU7KUZMHWuEoJ16c34/r98vk4I1eGvSX9QpZ0Ved+sWFGqsw3DgWuyhkiSvFC
	 +IvXdoaR5mnflOZTphiIp77hESbo5Dnf4YYcjPhv/HG0+2xVVE5pfcV7fGb703xVS2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664100;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uched74t/s922ftIfzzywBZbkszYm9aEjFoIyDzr+Qs=;
	b=h2BY7LSuniAjxTpCSiJ+oZv3Wk6D69N+SfUCScI0apWsrboU27WfxqXZLnyzFJg5S8PP
	 5eP5aciYmLaAVCvP3IRVeWGpghZW+HRC07ojwFTEgOGCBGJg+SUzCZsqA2wg/fVEGE0q8
	 olWbCwfjosutNCWMq57WTkHXHemxI8BbXIaC0rEiQcRWm4SAtJpE16fmaLxcO32Zms5lu
	 QJf4BhW7reqCK7/jZsEEMxwQQRAUFZcmSVMDW74JypnayBG7tWWlTJX1X+d0dK2pCYaH1
	 c2QsvAjzZtoJq2+scix6A7rZEEdadD5jYROLAj1CyLBPNBlj9ORbnrm/yJjp/qF7KaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxFF1kBd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3D9606A31D;
	Mon,  7 Dec 2026 17:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxFF1kBd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BC761F00936;
	Mon,  7 Dec 2026 17:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664099;
	bh=uched74t/s922ftIfzzywBZbkszYm9aEjFoIyDzr+Qs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NxFF1kBdhnAUgfG3YCoJyMpwZcUIQnZ5xxHFxliZu3aeo7wnAuXxXR7xdWSnvUWLY
	 y5wT6efUtoOcsiM0A0YzXE/7oZehofovHYk8ojHdlJ95b5uM32BjsuGAFnLBizkCEH
	 RTHx2mKIigk87OI6AGmiej08eekk8p0oeCUt3qoZnVeaXVGoWOel5dUBbNSla2euP9
	 +c7lNG9BJFSNyfJvzSym6vT1TLMMHzSWvvnorB151Yw7U6ZzEuPjtYTlsZj+Sfxwu3
	 vfF4lYgQvHqhliXW26UUuijkWl5EhPf2OO9U35DJYWiqkAChygfdCz834ymHuD3IS7
	 /3iBP2Aa6czyw==
Date: Mon, 7 Dec 2026 17:21:35 +0000
From: Simon Horman <horms@kernel.org>
To: Ahmad Byagowi <ahmadexp@gmail.com>
Cc: netdev@vger.kernel.org, andrew@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, linux-kernel@vger.kernel.org,
	olteanv@gmail.com, pabeni@redhat.com, richardcochran@gmail.com
Subject: Re: [PATCH net v7 1/7] net: dsa: sja1105: keep pin function on EXTTS
 disable
Message-ID: <20261207172135.GM192805@horms.kernel.org>
References: <20261127-timecard-driver-v7-0-ahmadexp@gmail.com>
 <20261127-timecard-driver-v7-1-ahmadexp@gmail.com>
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
In-Reply-To: <20261127-timecard-driver-v7-1-ahmadexp@gmail.com>

On Fri, Nov 27, 2026 at 11:22:56AM -0800, Ahmad Byagowi wrote:
> An EXTTS disable request programs the shared PTP_CLK pin as an input
> even if the pin is driving periodic output. Select input mode only
> when enabling EXTTS. Keep the existing disable and timer drain.
> 
> Developed with coding-assistant support during review and validation.
> 
> Fixes: 747e5eb31d59 ("net: dsa: sja1105: configure the PTP_CLK pin as EXT_TS or PER_OUT")
> Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>

Reviewed-by: Simon Horman <horms@kernel.org>

FWIIW, you may want to consider splitting patch 1/2 and 2/7 into
a separate patch-set. They do not seem strictly related to
the other patches in this patch-set. And that would allow them
to land in net independently.

