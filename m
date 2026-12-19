Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669564;
	b=IecEQ7dTjwn1N2/mxsxdQfaKradyW6ROlkUpfIFZOGlt5czqPaj9fAQCMPY5TmNpzYYa
	 jG6jWBksUpMeH3a/VY1iARDQwl1jLQKizSKBPZkvIL6jPaiH6SCzJbgRoI0b2TFsH+LCu
	 pNX4E6IIvJAvlSbpXXaHUwmt95srmCZnSaQAzNcYWQwiAmV4uSJtKIPPFpaYzfvzWvUAk
	 DUNtrT0n4+AcXder0K8XCUtkBQ0FiEYQmZT7/HAdEoZBoua0G+4ivKD2aMImiZAodRiBA
	 EwhSy9SYdfCd3bMLHgqIZ83ZWH68kvuYF329a1MrWXt+glbhEzCF8Zal/HmCJzdJDFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669564;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9L2KXpTpasxFXewEaqjqiKOyH6dFu86+TGoX9RKjmnA=;
	b=LaMG0leVZyf2zHfz4K5X87Tlkg8QLi/JaXu0gzE/Djqz5wItCUyzCRiPb3MfMwGug2C3
	 0sQSsAnAMli/sFwVv9WzqQZlwrRUCBCUpc/PGDpyZ+44xGqjGrqyyAXYLKGICnULDq2yu
	 p/hctDsi+LiFwyaRRxPro0DNG+PWq8ihTjuO11w3sCaOX+wxikxD/F9QrkTBpF4dG9sSY
	 6pavSHjPh0SUcDX3QBzEpPSfTOzqBPTmYOoLOoldIuO4Z1qEedOvYm11LTCe3563g/Kn1
	 jqnLwFy0qUZoT1e1/3mBBA8226EWIosuNH8p1iadrGkZcS1yUwqfWQWeFmStz69Ke1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPZSWcBr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7403C606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPZSWcBr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E42D1F000D9;
	Sat, 19 Dec 2026 08:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797669564;
	bh=9L2KXpTpasxFXewEaqjqiKOyH6dFu86+TGoX9RKjmnA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mPZSWcBrFh4+CeCBtKomAVgD9ShBA3xl3Mu9RDI6vjH9Hk/spf3y0CGymIhKeCeWk
	 yayJCTKXWZ4oN/urFyaHNwztyZh7Z9z8MuGxlfnWQ6bfOSY5g5AV0r5VwX/AL0KBEq
	 gscICoB0G5tYEx/5Ot5P72tIjhDN0AQwYJQZFcXqw/lcr3z7B53EgUKsLw+8UaJEqV
	 wcsL7+Qch0vuRdJAdRyDlx5VotFBWgyCs1kWf9gvWccN0N4Iodn8PsSYEa2PLOk8/2
	 bImv5X7VK0WQOU0HlUG03EjZd0pzqQ5b1Zmfe03cYgQs68edhOzKlqjyuPr5XKGfY+
	 ZbvhloDGfl6CQ==
Message-ID: <7cdeaad0-df2e-4f92-82d0-4e048dd6dd82@kernel.org>
Date: Sat, 19 Dec 2026 17:39:21 +0900
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] nvmet: pci-epf: bound the SGL segment walk
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261218182803.61372-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261218182803.61372-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/19/26 03:28, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> A PCI host can send an SGL segment containing only a descriptor that
> points back to the segment itself. The parser keeps fetching the same
> segment with no limit. Limit the number of segments the parser can
> process per command to one per byte of the controller's MDTS. Commands
> with longer chains now fail with status 0x400e.
> 
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>

Allowing up to one segment per sector would probably be enough, but since that
is only a limit for gracefully handling broken requests, I think this is fine.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
