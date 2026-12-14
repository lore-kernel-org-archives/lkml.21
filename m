Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274589;
	b=o3XU8sUvc70AR98f+39QqnA47FqQPt1wjNLri5JH/bi7ybFJB/QiLvIkBlRZoWFpy6PI
	 RlIRbCqGzDI+52sbH7wxI3K5cPK04aRqZmkrKPR41SC8ZpEk1WXGRyOToyfr4vBdsZPgV
	 4hJ6yW9BaxN6dqkjeHiU5JbDU22UeycXv/Q6tKpnhFBHeimAegBbiRcRzA3qso+xSlEDq
	 H2IJBlaJ9aerxQ3xSpJ9FFrjnvNI9KDf4kJ3UYuU+/ATjWhFgAGc/J9boPhOpSLZJJnMZ
	 df9tspNobOUjoh1fnz1ljjv45OTBTosLXn9G427rkqm4n7tpNuotoIGEpopo/ZAJrsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274589;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2qCd5HcHgmqQSuvI1H1+HmQxjhQ8JN4dsd1Y3pq3+00=;
	b=wY8LzB5jRF98TsMy5XLD+psl0QvroqpnpwFkjfP0Do+9stOKGV6nE/Rnr/ka9ZZMjjCl
	 B/vOxtrfNhGneghMofRU2fAT3fn3YtuI3LX151qTMeutJQdgQclgs80Pu4Kuu04QFezoP
	 PszbxOrxhJeftYRAXB88/WBLEsvI7JZzAxz8yuHy8yjofOM58SNMH2jYF5vK02k/JHtAv
	 qofm6K+W5QTBcsK8YHvhdIX7fvG53I3l0++TsHbOUlBfhpgfCZjAZSnEtYCQl/XUhzyLr
	 3dFRBgy6xEGFb011NrJ3v+ubWNZh7rRKPw/5jHciijSwB8hzdldZzgbGgBzKT6DhUgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9saR94a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9A0606A33B;
	Mon, 14 Dec 2026 18:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9saR94a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B9BB1F00936;
	Mon, 14 Dec 2026 18:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274588;
	bh=2qCd5HcHgmqQSuvI1H1+HmQxjhQ8JN4dsd1Y3pq3+00=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E9saR94aDTiN7CDsULP5RjL5ee1lZq06Djuhn0LIRqwMp8oKeNtooV+dxORAIJaqY
	 ObyLYSFzNlAAbckJImtTqDqnjlZ+rxAxZ+W2mLDzAQQmwrPy3/ClzFj2sYjVcnH1mb
	 +888VjXGFyLX4/0tYS5uHZRsYEy3LRnfnLH9ZUJE/AXi4sp2CRckomGAqRW1w1nBqO
	 h76DkXated6A9JvaICbPkNdQTLkhjybz592PplIyno9zNEVZavZrxb0b7FF9RJTc44
	 D0AkJrhfQCIZCuUfcYIa28gM3LXHqfYdzXsyIfFf7paW6uITKHYtD7r1CsK0RnD9dr
	 Cra3bgrF8ViFQ==
Date: Mon, 14 Dec 2026 12:56:26 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: "Drew Fustini (Tenstorrent)" <fustini@kernel.org>
Cc: Albert Ou <aou@eecs.berkeley.edu>, Zeng Heng <zengheng@picoheart.com>,
	Adrien Ricciardi <aricciardi@baylibre.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	Catalin Marinas <catalin.marinas@arm.com>, x86@kernel.org,
	Gong Shuai <gsh517@gmail.com>, liu.qingtao2@zte.com.cn,
	yunhui cui <cuiyunhui@bytedance.com>,
	linux-riscv@lists.infradead.org,
	Gong Shuai <gong.shuai@sanechips.com.cn>,
	Peter Newman <peternewman@google.com>,
	Fenghua Yu <fenghuay@nvidia.com>, guo.wenjia23@zte.com.cn,
	Reinette Chatre <reinette.chatre@intel.com>,
	linux-doc@vger.kernel.org, Weiwei Li <liwei1518@gmail.com>,
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Tony Luck <tony.luck@intel.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Radim =?utf-8?B?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	James Morse <james.morse@arm.com>, Ben Horgan <ben.horgan@arm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Atish Patra <atish.patra@linux.dev>,
	Sunil V L <sunilvl@oss.qualcomm.com>, devicetree@vger.kernel.org,
	Conor Dooley <conor@kernel.org>, Babu Moger <babu.moger@amd.com>,
	Dave Martin <Dave.Martin@arm.com>, linux-kernel@vger.kernel.org,
	Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
	Borislav Petkov <bp@alien8.de>,
	Kornel =?utf-8?Q?Dul=C4=99ba?= <mindal@semihalf.com>,
	Palmer Dabbelt <palmer@dabbelt.com>
Subject: Re: [PATCH v14 4/5] dt-bindings: cache: Add Tenstorrent Ascalon
 Shared Cache
Message-ID: <179727458570.1477561.13975790814068843616.robh@kernel.org>
References: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
 <20261211-dfustini-atl-sc-cbqri-dt-v14-4-bd3fd85c9eff@kernel.org>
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
In-Reply-To: <20261211-dfustini-atl-sc-cbqri-dt-v14-4-bd3fd85c9eff@kernel.org>


On Fri, 11 Dec 2026 19:13:19 -0800, Drew Fustini (Tenstorrent) wrote:
> Document the Tenstorrent Ascalon Shared Cache, the L2 cache shared by
> harts in an Ascalon cluster. Its register space contains a RISC-V CBQRI
> capacity controller, so the cache node carries the registers and lists
> riscv,cbqri-capacity-controller after its own compatible.
> 
> Describe the properties that CBQRI controllers have in common in
> riscv,cbqri.yaml for device bindings to reference. These are the reg
> entry named cbqri, riscv,cbqri-rcid and riscv,cbqri-mcid.
> 
> Co-developed-by: Adrien Ricciardi <aricciardi@baylibre.com>
> Signed-off-by: Adrien Ricciardi <aricciardi@baylibre.com>
> Signed-off-by: Drew Fustini (Tenstorrent) <fustini@kernel.org>
> ---
> Dropped the Reviewed-by tags from Conor and Zeng Heng in v14,
> since the binding was reworked.
> ---
>  .../cache/tenstorrent,ascalon-shared-cache.yaml    | 76 ++++++++++++++++++++++
>  .../devicetree/bindings/riscv/riscv,cbqri.yaml     | 58 +++++++++++++++++
>  MAINTAINERS                                        |  2 +
>  3 files changed, 136 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

