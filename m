Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783399;
	b=1lSHNAFYNssdf4DMM9MesX+ub+pPfdL/SLX8s27Xc1JGRWCVXqu4QwKQ+tCAdd5HIwJh
	 p/MQgkPwHJkmuy6rj1I1OqEjTvZq1t3gc09/CCYHoJb+px+sYCGxVbA/MHZVzeaZg67EH
	 EzoFk7/m9cv4WDJesUviDxOlgtf/ZLSODJ2Faq9tQITXAU2QdRq/tlkEX2OXfy9Q95RDc
	 bwcFxpdKvYhJBRMXg4rFe9wRsWFxihn2ZhuhufH0OtKkEALVuMAe/QxGmDKftZSH55CZg
	 5FTNkTqcM434ItnBmIX8CalogrDY6SmXrSnMaJVkl6M3OYOCnco/q9osLlcDke/48Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783399;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ob6nfGLVj4sh+J/bbOA9+jjnndzrTplcXDAW43Q93AQ=;
	b=Bl6NACIR6iF7pt0Nn2uqq6z9DUiPrhwmf2jHn6jD4uOcnQVYSi4eMAOOj84PWpepK8Mg
	 GNc3Dk4XRDHusUI/JDcNg0pgchbeuKD0NE0OM0ALy0zuTiOh/F9F4C7l3F690GltNUfE7
	 4MrlwLY9CORxf59sdtQbLs4nJQaGMDYByVyrTsnEgQ7MWuGpKk9eHGxbfJWBbDYVGpPFJ
	 1TQda5W79dLO+Iwz9xoV9/5O57RhWPxpI/dgGf4pwP3YYPdtIRVsY529TGRdlKt2volzQ
	 3n0ZR9pkoVptMHPT+K7/RwTr4V6hNQvFaImi/IE20SCs/qEmRFd1DgPDG+ELkBDnlig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANFGgfKn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7335B606A31A;
	Sun, 20 Dec 2026 16:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANFGgfKn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A40C71F000D9;
	Sun, 20 Dec 2026 16:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783399;
	bh=Ob6nfGLVj4sh+J/bbOA9+jjnndzrTplcXDAW43Q93AQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ANFGgfKn4O2UYrkAukzjxHXUf6QXGJHDZkrh+9d+84UQsD03M5zZzKOpkakLW6qeL
	 ZUoplZaYZ/DaPyflg3gbuGloqK3rcS3jWaPd3AKurexVYR+swwPknjA2Go/1JxsulD
	 7w7fq1b5WYogXiI+mvP+23FY4DghJOiuhioSGfHeSq9qom58BZw4Bm0xDGOUnE6I/R
	 9WGRIXymWNiOQ19KLF8AouNtkvzilrNBQjszAnonKfAMTHY+0MGuQig2OF/GAMJGfq
	 4KmJiB10MmzIIhlU8gzWyqoONtLZ/85St4PNjHbFdaUDN5J9Ol9XIyPNa7wjfN7prx
	 FmWMLoiXNmc8g==
Date: Sun, 20 Dec 2026 08:16:38 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Herman Semenoff <germanaizek0@gmail.com>
Cc: netdev@vger.kernel.org, manishc@marvell.com, rahulv@marvell.com,
 GR-Linux-NIC-Dev@marvell.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, Herman Semenoff <GermanAizek@yandex.ru>
Subject: Re: [PATCH net-next v2 0/6] netxen_nic: performance optimizations
 for NX3031 (HP NC375T)
Message-ID: <20261220081638.4697060c@kernel.org>
In-Reply-To: <20261218032916.44339-1-GermanAizek@yandex.ru>
References: <20261218032916.44339-1-GermanAizek@yandex.ru>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 06:29:10 +0300 Herman Semenoff wrote:
> This independent series optimizes TX/RX datapath CPU overhead, lock
> contention, and NUMA/cache locality on QLogic/NetXen NX3031 adapters
> (tested on a quad-port PCIe HP NC375T, PCI IDs 81:00.0-81:00.3,
> firmware 4.0.596).

Looks like we got no reviews in time for 7.5 please repost in 3 weeks.
In the meantime you can extract the fix from patch 2 (per Sashiko)
and post it for net.
-- 
pw-bot: defer
