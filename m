Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389406;
	b=U2l6qLpXDHZMCQ8cWAaYa4uS4zKG7KqLenfBbwH4l5fBQlrhgzKlLQX/NlRoUUk4BEUo
	 tGud5yUvKRtxQfWLLWBlidAG0Q4Q4NsuyGwSHe/m2XdJ890DTQ0x+lqgfxS56COFcKoLw
	 IhXR/u8vDyRKOHcprEOpM4rwgUznBelYF2on3QCgA+9nEY96woa/NLrev5E2jPe4+ydbB
	 a9a6nHYJJHuVqZYvvkG7TubvRF6viYfU9lmc4Roh6JpOf9oduWtNihW9aOFcQXeip/VxY
	 suCPdWsVDv27DZXOhZIgqklXIAfDyxELPvZPL3hnpr3K1AzP3jnNLbYlm0HBIyw9pQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389406;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6g68b/+415O4KelTD/OIZtcZOsIZCsZqXqcAQzpo3+I=;
	b=Zr8rJzHa+iFf+oPAAwpIDH4/s9JBW8uHhA8zQPhdtsFtpCUCsmOMSaQha0d7XeXtomM+
	 mxw1ByZCYemX6pIDlN/icrDir2hyKhtUOz6SmZwiL0Wcvih0yPLJ1zfflHHRp8mlSFk0B
	 fwmb+3VoHR2PjPtGIDBkKQFaeBblbJ8bP+qE4b2/UKhbR5SkOlUxEyWNSWN8sLuyMtK0X
	 9xN+xHyhWbeJbL/xx27xKsQFUgfurKlD3yuIQ8zxbLps5nzaQbWLCRocm+udRavuLRjXl
	 RHacwEfsjr/503OgKuoBC9uYQdHiw7zCOWD1F/DY5cfql0BMfZrSk6VnG6nTbsDQWsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pibki9L4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877B4606A31D;
	Wed, 16 Dec 2026 02:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pibki9L4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27F2B1F01562;
	Wed, 16 Dec 2026 02:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389406;
	bh=6g68b/+415O4KelTD/OIZtcZOsIZCsZqXqcAQzpo3+I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Pibki9L4gDkgjw1Uh2aN+yLcVvAR+32z0oxsXWPcajx3ztNta682VMKxNHfJZjmar
	 9ajSFgcyNfzaZyLt6fDcqNIXAmExlrXdaXRA+W2cE60OqRBkoPGCltWo6qa01MfbBo
	 eSldVfWy0MJmE15DhFjvDCdClXwJBR7K0aHbR/QyCtIabTGrxoZFLM6EuY/UBjMI4/
	 Jwbz05oC/ClWTgw7Ui/Z+wmjZWDQmK5ldPXXlPKS+IwuMyJP/S292bkmq4PQM/vLke
	 Shg0klZxdYCIau1drYPwaK6mRgbUdVBAWtWuvKNcJgBe+Mn6L0r/JaA5UODLTLL03n
	 DY8Q33i5tvdVw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB35392ED3E;
	Wed, 16 Dec 2026 02:50:06 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3] ptp: ocp: add support for the ADVA TimeCard
 X2
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179738940490.815513.7088126338313821603.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 02:50:04 +0000
References: <20261210145804.58126-1-maimon.sagi@gmail.com>
In-Reply-To: <20261210145804.58126-1-maimon.sagi@gmail.com>
To: Sagi Maimon <maimon.sagi@gmail.com>
Cc: netdev@vger.kernel.org, vadim.fedorenko@linux.dev,
 richardcochran@gmail.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 16:58:04 +0200 you wrote:
> The ADVA TimeCard X2 (PCI ID ad5a:0420) keeps the PPS timestamper, the
> I2C controller with the board EEPROMs and the TAP CPLD of the X1, and
> adds an NMEA serial port.  It has no signal generators or frequency
> counters, its firmware rather than the host keeps the clock's time of
> day on GNSS, its FPGA image is not updated from the host, and its two
> SMA connectors are internal to the card, out of the user's reach.
> 
> [...]

Here is the summary with links:
  - [net-next,v3] ptp: ocp: add support for the ADVA TimeCard X2
    https://git.kernel.org/netdev/net-next/c/f38f7c969e9a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


