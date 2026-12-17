Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509057;
	b=DJk50CmQVX7c/nievzeTrA4ioCYxhzazoGohgZ7+8k527jtp1XY7aMP/drGplSn66VNS
	 ckhuODJXSulZRGIzJqukt6HsE8tp34O5D9Z1MXQyBdKc7dokiZ2nGbvpbBKS4Q2pXawgl
	 4zUHjfKazZgP/rjl5J2H6iM4HYphQtZs+zw4wTau5atxWciiKcri0fcaAinrcFtFLskeT
	 sO3pdS4KMOMEQ/RMc0OE1d8NlKrgvgmspRqHODqySJnVafw7smCL0654/WdWh+BNqTGbF
	 x1N1cC1n9e8q47etCijQAO4tm5G4SGaQVclJPQT0+BB15rgFH6xr6gLOeqAz3FV4aQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509057;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mEvm+FshtJdvPwEKDdkbHbz3u3Jstm5iJVhvpB0w/Bk=;
	b=qkxKhDqDW89m3RkHRMk2LePcIy5gZ7/0u8+imTAnvZjFhXEDR0/YG6p9DcQs7HnBMnpt
	 56nhhDdwtT1veGrK0OCn5IyqBIw9fCxl2AzlBkFwmd6kXhAC19CyYNfirGLMBDbppDZwf
	 uUjRm7UHoh/A1MOZ+GS42PJzy5kXX5UsU8bl1gG8ps6EUDeUW55n0CoaacRCIN8bURFAI
	 ZBUijHHDx1BkoVcDcf8Ck68AQzZt5ZD/tt655w/DgnpD2CR2S0bjJgyh7/IUOQuq2F3dd
	 z6pmQve57e8IgDUleerMoyfjcf4ppB+2gj0KmnqZfnO/Rhju8wkcVrcj4Q/CGxBEOnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Il1ljScC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E92C1606A31D;
	Thu, 17 Dec 2026 12:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Il1ljScC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C72B1F00936;
	Thu, 17 Dec 2026 12:04:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797509056;
	bh=mEvm+FshtJdvPwEKDdkbHbz3u3Jstm5iJVhvpB0w/Bk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Il1ljScCkU/FFFj04kLsxAUbDB2rt4fQ/ktPG3wLk7rFYsZIpsY14rGVFej/DwOO6
	 VO8foa6pTvSlldyJjKE2GEbHU8iXIrcsFN3qZux+MPnC2n0LORPCjvy71ypuD0dydQ
	 FRcaMWStMHHm5cUEcgCpzsLGJlDu8gYlSWb0TqUOkbh1QWcNdihmQ9C4d8WbvXHCyM
	 meUmqIFqh5hwoQvu018SXcQXxWnU/T+n7xocj2uoK65wsAcFkQHJ77JQaAtkeOKxT4
	 qBlN3VL2E9EM7l8KXiuwJ/0oMDS5i1BxmXqaYSMxmEEqeh3kmOQy86tKLVvsMqKMil
	 h4SX/ui1v+KCQ==
Date: Thu, 17 Dec 2026 12:04:11 +0000
From: Simon Horman <horms@kernel.org>
To: Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
	pabeni@redhat.com, andrew+netdev@lunn.ch, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, vsrama-krishna.nemani@broadcom.com,
	vikas.gupta@broadcom.com, bhargava.marreddy@broadcom.com,
	ajit.khaparde@broadcom.com, mkubecek@suse.cz
Subject: Re: [PATCH net-next v2 0/3] bnge: Add ethtool register dump support
Message-ID: <20261217120411.GS192805@horms.kernel.org>
References: <20261211043201.170957-1-ramakrishna.koduri@broadcom.com>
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
In-Reply-To: <20261211043201.170957-1-ramakrishna.koduri@broadcom.com>

On Thu, Dec 10, 2026 at 10:31:58PM -0600, Ramakrishna Koduri wrote:
> Hi,
> 
> This patch series adds ethtool register dump support (`ethtool -d`) for
> the Broadcom BNGE Ethernet driver by implementing the `.get_regs` and
> `.get_regs_len` ethtool callbacks.
> 
> Patch 1 adds the HSI definitions. Patch 2 dumps the PXP registers and
> the extended PCIe statistics. Patch 3 adds the adaptive QoS RX/TX MBUF
> counters.
> 
> The dump buffer is laid out as follows:
> 
>   Dump offset         Size   Content
>   0x0000 - 0x310f   0x3110   PXP registers
>   0x3110 - 0x3347    0x238   PCIe statistics
>   0x3800 - 0x3877     0x78   Adaptive QoS RX MBUF info
>   0x3878 - 0x38db     0x64   reserved, not written
>   0x38dc - 0x392b     0x50   Adaptive QoS TX MBUF info
> 
> ethtool_regs.version tells userspace which data is present, and each
> version includes the data of the previous one: 0 is PXP registers only,
> 1 to 3 add the PCIe statistics (96 bytes, up to 567 bytes, and the full
> 568 bytes), and 4 adds the MBUF blocks.
> 
> A decoder for the bnge driver is being added to ethtool community separately.
> 
> v2:
>    Addressed comments from Sashiko
>    https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261124100751.179270-1-ramakrishna.koduri%40broadcom.com
>    - Split the register dump patches into three: HSI definitions,
>      PXP and PCIe statistics, and the MBUF counters.
>    - Report version 4 only when the complete PCIe statistics (version 3)
>      were collected, so a version 4 dump always carries valid PCIe data.
>    - Copy the PCIe equalization time as one 64-bit little endian value,
>      as it is defined in the firmware interface.
>    - Describe the dump layout, the version rules and the reserved gap in
>      the commit messages.
> 
> v1: 
>    https://lore.kernel.org/netdev/20261124100751.179270-1-ramakrishna.koduri@broadcom.com/
> 
> Ramakrishna Koduri (3):
>   bnge: Add HSI definitions for register dump
>   bnge: Register dump support for extended PCIe statistics
>   bnge: Register dump support for adaptive QoS TX/RX MBUF counters

For the series:

Reviewed-by: Simon Horman <horms@kernel.org>

