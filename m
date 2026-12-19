Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669220;
	b=3ekimQ2TKpV+EdiXBGPET6JI3ZMgYuVNlcxy1AJ6Ova9wB9NaZnEE08o/agAaycTuyRP
	 Cp/nUvPbPFNr8ZNMptTQHVPNE9oO7K7DOyuCprwosZg/LFEwjPKyr7sHBL18H43eVskBm
	 DWDBjKSEqHadIMNyGb1I9CqYvTHf6LIbcBxaK3ovlVx9XM6F0EezLusbTY1wOkUBlV1CI
	 CdR+PEQSUAo2H8KoXOFPcpoJ+CgI5GJxirBIPlozV0HBEd2rit+PQn04G0/ovOrg+t7fX
	 7+VUUzc6C+nhm4p2wm7rdbKRMiRIgp7xjAP0hETDcZtb5sdl5yBVSTWMhw/5xUxH5gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669220;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=t1ZYswjrmGy6rsjblLVTw8NWMzS/OD92OYOtPdcHd/Y=;
	b=jUoqpFtK2KlbTfCNvr5ldJYaTlUzIS+z000b0qKYp/w97C7CpSFvfSbeJ1pF5vvPeEGl
	 idr1+hPxvATDkkn2r5VkdFJTMRVH9DnzAh5JnbjruOAp0MUDefaRsy9rBgNlYvRkkosHJ
	 WpYQnHEQJX+v6XyvWH2h/35Y2gauWzoiYh3F0BbUhPJ9FTCW3BvCKAGMoWAsMQ91fq3LI
	 7Pqt90eZS/CLqVRgC0AoADaZyzACb52BxcY2M8PHXAQtv9BFS0vyrIEl1N19gXrPAn35n
	 /AzLvyoWMheKS0qJZDEOBFNsWk1MDnOo2dm35ylwY/Z1CsLdjhMfm73HIYH7A2Nrb4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCccQkrg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304D5606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCccQkrg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C00FD1F000D9;
	Sat, 19 Dec 2026 08:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797669219;
	bh=t1ZYswjrmGy6rsjblLVTw8NWMzS/OD92OYOtPdcHd/Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=PCccQkrgaid5C618QYvm2s/PBucmhko4w5pp9ALy1xMS4lXyYxWx9X4aXHGssS0vP
	 Qi6XgoOQUWasJ8O8t0i9DiRso1VAvJzBVi/TYrqVa4sGVJbc8V2cphS2kcH4SeDxpz
	 Yy8ErXEiQ/5X6wFhcqrBZwjjGP9SVTGu8qsHqV7GltkiGJ84HtSeQYUhTCrEZDIt4b
	 687iJgsugeETNNIWNl7BDlJYyda3ZD9ov7LcU46wJrrngFo4hoXAtgjeikCk7fqaoF
	 avjB/Vx9f2JWTlXdTfPeAZm6VxnETQq93tvpqvaBNB2moSdBDIi41S+K7OUchLaUgp
	 5R9v74Biw0Q5A==
Message-ID: <38a020ad-b9d2-48b6-8f6f-99433a3d9d5f@kernel.org>
Date: Sat, 19 Dec 2026 17:33:37 +0900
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
Subject: Re: [PATCH v2] nvmet: pci-epf: complete commands on the SQ's bound CQ
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261218182801.61350-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261218182801.61350-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/19/26 03:28, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> The endpoint records which CQ an SQ is bound to but uses the SQ ID to
> select the CQ when allocating an IOD. If SQ 2 is bound to CQ 1, the IOD
> ends up on CQ 2 instead of CQ 1. Use the CQ bound to the SQ when
> allocating the IOD.
> 
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> Fixes: 94ee8708c91f ("nvmet: support completion queue sharing")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> Reviewed-by: Christoph Hellwig <hch@lst.de>

(I think Christoph sent a review on v1, not this V2).

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
