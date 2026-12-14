Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226144;
	b=uc3UUHT0UKeypSIRFccYRJVMdYSUDJUttgUgHdKYocsDAWoRLy8zbBJSqHVCuBJDJrM+
	 jgkbd8GuSbBFQeNUa2kK0of1sM5SA8tr1dO60aokoMVhWI7DuRv/jo97Ws1XBLDye/Hhw
	 kOBjYGmK8Kqjz51xqFl0nl0y71m2RYviX0hEOSUsUbsdxqPXzl+upBKmlsOUKwm+rm02y
	 aBrgNBF1VR+kOppbtnuJ8F5sYoFsvJXMjxNJ+D13cF6dCCvawP+aLFK3M0fGy+jh+ynuC
	 qsJyb6rA1Jg5RYqa6Yna/Mscz1ILUn8PDmDR0mZiLPfwSXewj/wu/SyrO3ncu+hFW5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226144;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZRrs4QdkMgMApEAU7eG/krL4K+RZnoBojsVVRb7TfBM=;
	b=EX+LONNEkID2+eK4WHsErcQrLlDci0Y1xQqyqe5EuZ3IKjDX7wUQFcDO8YiHW5QU7qjT
	 dfOkvFAQPxBwAU+EmrqPQd60HRWkn8B++JzKdvCEW05nUTDDxLEg+Q6yJ/Wvp5+husWrY
	 JT1pANi7FKm4nqGKCM8kRHPiP6fk9tvzMlyKr3FQwPiTdefxcxr69+SNBU9o2EQJOHVc5
	 S086h+uJlsL1nMDU/VXepSODx55QfKrHsP32HjFaRGxwepaGxityG1jLsjeUivQP0Z9RB
	 HVXNp5iAfE2xrcc9L427Ffwyk/FcJqnvpXMWKmS+kxPd3Mw/3uYtdBFbdb7jCZqdFPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2A6o2ZS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0279606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2A6o2ZS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40A891F00936;
	Mon, 14 Dec 2026 05:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797226144;
	bh=ZRrs4QdkMgMApEAU7eG/krL4K+RZnoBojsVVRb7TfBM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=d2A6o2ZSfWNLVePC7n04Vg2a9a87JEEdXoRrjOwwAzCQpB+JALjYWYE+dpACYdUJY
	 jobweBmaMBmbr7fzhxwxR5Y+Qp0eISL4i4rFxAyWnPJLzEYCEgSGrVrrrO7CYxbMg9
	 0NvD4I6YDsIYJwlR04uWQ2iPLXoMgVXghD2eZVHsVNEkHTJFM4qaBfi7Cir5qdAXq2
	 lPTHx0gWMADeQrV6L354xBIIjtE1LrHO5NszqoneY2An8a3OZBwUPuCFfjOMCdKpLa
	 Qufjm5CoPz0qmLfUbQaJRSzobdsymaviL2ng8NKyTnMm3PmFydDM8sJTruFYu7s2+5
	 zZz0NSOlZl6UQ==
Message-ID: <7f6f71d8-a2ba-4396-aa0e-580d1ff7c3ce@kernel.org>
Date: Mon, 14 Dec 2026 14:29:01 +0900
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
Subject: Re: [PATCH] nvmet: pci-epf: cap queue IDs to the allocated queues
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261211184454.74089-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211184454.74089-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 03:44, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> nvmet_pci_epf_create_ctrl() allocates min(max_qid + 1, max_nr_queues)
> queues, but nvmet_check_sqid() and nvmet_check_io_cqid() accept IDs up
> to max_qid. A host can then send a Create I/O SQ or CQ command that
> indexes past ctrl->sq or ctrl->cq. Set max_qid to nr_queues - 1, which
> also lowers the Number of Queues reported to the host to the number of
> I/O queues allocated.
> 
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; I reviewed both of them.
> 
> Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
