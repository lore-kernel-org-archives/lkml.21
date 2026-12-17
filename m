Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484036;
	b=T1kVzE82RDZYWttcbWd+DzFRVW3AaLD6fbIP8mR8pKE15qUWJbNpI+q1gJSoYC78IDHV
	 0R+1LNeVInB0uBvCgo1CCEJOia+zvViQJgfya9RMVndBmueojuxmDCSeNppQUSvVjMILb
	 RrhVzPRiRxaZYx+Tg7WzU8HRaY2ZiA4LGbNgnlWnKd364BaWLrLBAOFV+VuBGMTFTMK4M
	 k+iJSXvDIpgl1bBqwN3lp4TfXmqE3NpbsmDE5MSISO11VJSoz7q98xKLl+vrfbnY0HZgK
	 eGhheAy9MDdwhkcCql+LFu+Zo84UZ95FMQcjyqXDBMLKPj3ECSDmf8Rz6VhsM8lEigw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484036;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=nOMUTvpUMwGYv3RQ/l1+EThzwbgx4GrQu2m+WhRrMhk=;
	b=bwEvYIiizkb98IkQtGlCsrDvPBIgyvBLgRjpVr0aHWX7N5LZaqDrSCJMEBBYTUhIHmHu
	 5EFj2x2YRuj7ELalSvKjI+F3PocAUTtR4ZVPINR5y1DlEmdLc6IhsvTW2dpFQmgQyPFfP
	 wryCY/xYHkR0FbGE+0ootzIG4lu3D49Fm9bNpDKuHvVz3t2A8/GN6RBu13hJbi3CkShp4
	 RrQpiYJdQpgcyiOWF5wGW/vNnBOWGpH5xq9qf2xzJSJmYeCnkSS7RuckxLsDhRRPnxerF
	 tiFMBW1g+Ztru+XjohopD80n2MHy2wAQ0UgCuIJjpqYPz+nnuskrzkTUCvBXbDYxC+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZMMHvt4/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE4C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMMHvt4/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC74E1F00936;
	Thu, 17 Dec 2026 05:07:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484035;
	bh=nOMUTvpUMwGYv3RQ/l1+EThzwbgx4GrQu2m+WhRrMhk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZMMHvt4/b/ISBv5nQCzZiT8WiUTBMpZdlFC8X3p66L1H/Em2JEmcf31Izy71kLrFz
	 RMIwnqC8BTVr1yCl2pWICOpCCiKpwFuTjRRNte55XG2atSBqI/d7Rr0B5RgoPpSZcA
	 CVQgChZhUAJUA2opeTEVz9HY8VySGqtBhZsuXMKCG8vlKOFeA6plb1cE484P5ItEsZ
	 tZJotjHDmYLmm1ce4BSoTCluURyDvYViKJ/TwBB/ew8w+wWZ5G5LoEcCg4+OfTbGWT
	 PWXT+znGoyT+dS6SHKIc5tcA8xOvaW3zNN2h6sZxUKR7EZgGFQ/gpIDgKZnfrbpE1I
	 fC56ArEqaY1AQ==
Message-ID: <2804cf78-a59c-4ee7-b525-1a737c9843ca@kernel.org>
Date: Thu, 17 Dec 2026 14:07:12 +0900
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
Subject: Re: [PATCH] nvmet: pci-epf: bound the SGL segment walk
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261216151918.84169-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261216151918.84169-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 00:19, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> A PCI host can send an SGL segment containing only a descriptor that
> points back to the segment itself. The parser keeps fetching the same
> segment with no limit. Limit the number of segments the parser can
> process to 256 per command. Commands with longer chains now fail with
> status 0x400e.
> 
> The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested on nvme-7.5 c39d0347ad6e in arm64 QEMU with KASAN, using a test
> module that builds the pci-epf.c SGL parser; no PCI endpoint hardware.
> 
> A reproducer is available on request.
> 
>  drivers/nvme/target/pci-epf.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
> index 8bc660937a92..f29fbe8d29c1 100644
> --- a/drivers/nvme/target/pci-epf.c
> +++ b/drivers/nvme/target/pci-epf.c
> @@ -32,6 +32,7 @@ static DEFINE_MUTEX(nvmet_pci_epf_ports_mutex);
>   * use 4 times the default (which is completely arbitrary).
>   */
>  #define NVMET_PCI_EPF_MAX_SEGS		128
> +#define NVMET_PCI_EPF_MAX_SGL_SEGMENTS	256

The actual maximum that we can and should support will depend on the mdts set by
the user when setting up the endpoint. So we should not have the maximum number
of sgl segments as a macro and instead...

>  #define NVMET_PCI_EPF_MDTS_KB		\
>  	(NVMET_PCI_EPF_MAX_SEGS << (PAGE_SHIFT - 10))
>  #define NVMET_PCI_EPF_MAX_MDTS_KB	(NVMET_PCI_EPF_MDTS_KB * 4)
> @@ -1020,6 +1021,7 @@ static int nvmet_pci_epf_iod_parse_sgl_segments(struct nvmet_pci_epf_ctrl *ctrl,
>  	struct nvme_sgl_desc seg = cmd->common.dptr.sgl;
>  	struct nvme_sgl_desc *sgls = NULL;
>  	int n = 0, i, nr_sgls;
> +	unsigned int nr_segments = 0;
>  	int ret;

...calculate the maximum here I think.
Or even better, since that maximum does not change at runtime, have it as a
field of struct nvmet_pci_epf_ctrl, initialized in nvmet_pci_epf_create_ctrl()
together with the mdts.

>  
>  	/*
> @@ -1033,6 +1035,12 @@ static int nvmet_pci_epf_iod_parse_sgl_segments(struct nvmet_pci_epf_ctrl *ctrl,
>  	}
>  
>  	while (seg.length) {
> +		if (++nr_segments > NVMET_PCI_EPF_MAX_SGL_SEGMENTS) {
> +			iod->status = NVME_SC_SGL_INVALID_COUNT |
> +				NVME_STATUS_DNR;
> +			return -EIO;
> +		}
> +
>  		sgls = nvmet_pci_epf_get_sgl_segment(ctrl, &seg, &nr_sgls);
>  		if (!sgls) {
>  			iod->status = NVME_SC_INTERNAL | NVME_STATUS_DNR;


-- 
Damien Le Moal
Western Digital Research
