Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370622;
	b=WWvYN0c5BEdU05B5jviOz57LNIISw+YjbUmnWDDPtNHjtMHVfDno9exvKEFzsXZ6/bPc
	 qoDkzL6wRwa4rfWzd4toYasnQXkX5lOBzY9f+QCvG9hLfdR/MyxdY0iEE4OBLu32yZc2f
	 4mBLAF8ir78alRRSGJunavyAM/OpPiDfAqs7W/I9qYdzS904hWdqZHr7HznrtFFDpr4ru
	 JITGp5wL//cn/R1FCOG0Vg8xlCYqI4QfsPUsUa/N3N763ITsZse3UseDDgqhx/V2/VMHb
	 ucP4OYh/byL/L7hK3SJ7Ngw/yl6uUmGZZIRHTbHufnJFPg951BZBDSISBb8E7zrbpFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370622;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dQJh3V5S3TxrxWiVmrrLTMBlrCyc7WzBNfDUXx0vQV4=;
	b=J2+7wZ9cz3ZlaWw/5I2oMScby0cMRT+FOrH89y3GEF/BUbhc+5XcA80SzknTvDsth2So
	 pKiTQdD5bkhklhhr7s5chLzXjIUMPEWWR3xJ9ZhDCwRYzEonJ/5ibpAREW9HNuZTziRvD
	 tOXvAFJ9AGYyqBKcZM3yEtMdUoqOkVOH3qgWVH0wydwqCgZKSPfCqy1jVg6rvqA7SLiHJ
	 rnLBotVQxgiXxnGJNcsLOnkA3Oo+KAgU4gTaSBFSL0FG8xdZCh4qV3KZl7zpPm3pESbmp
	 oqOja1iNbQMDE3zEFkCWYd/SGu1Q0xhnWkbtRqUlhDO4GCiTWIlnmgvEKJhjsXzMljw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNOA9B1L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9239C606A31D;
	Tue, 15 Dec 2026 21:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNOA9B1L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 806621F00936;
	Tue, 15 Dec 2026 21:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797370622;
	bh=dQJh3V5S3TxrxWiVmrrLTMBlrCyc7WzBNfDUXx0vQV4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YNOA9B1L2jtR8h/ljhaiz+495FGEYvIEDuJaWBVotn8eYm7fKys1WmlKYQcB29uue
	 Ukxp6Hvay1NYRN//37KHciUx5mw1JRAHAWC1osmkqoKUNDUGL42nDKL5pcQkKAZxr+
	 7mxy4/rBtX0sFTRUZseJn2HD/y3Xc6U7vR9bjq0aTmp2WmC+yD5+9dFHZoSH6HFxqL
	 HrFRu5FyJigpfJRy2yEkeuIppBSRM/gfofAV92Z6KdmDAGI3c9mVcz+9AOpZ8/J3m8
	 XnvvWOkBopUdRFFp3A0spdrFEPavJvSxhNmdL1x48RcqxBo+YxToeLkCoInUbL40tU
	 MHTC+AuZ+6NqQ==
Date: Tue, 15 Dec 2026 13:37:00 -0800
From: Drew Fustini <fustini@kernel.org>
To: "Rob Herring (Arm)" <robh@kernel.org>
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
Message-ID: <ayGy/AR86stztWK5@x1>
References: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
 <20261211-dfustini-atl-sc-cbqri-dt-v14-4-bd3fd85c9eff@kernel.org>
 <179727458570.1477561.13975790814068843616.robh@kernel.org>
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
In-Reply-To: <179727458570.1477561.13975790814068843616.robh@kernel.org>

On Mon, Dec 14, 2026 at 12:56:26PM -0600, Rob Herring (Arm) wrote:
> 
> On Fri, 11 Dec 2026 19:13:19 -0800, Drew Fustini (Tenstorrent) wrote:
> > Document the Tenstorrent Ascalon Shared Cache, the L2 cache shared by
> > harts in an Ascalon cluster. Its register space contains a RISC-V CBQRI
> > capacity controller, so the cache node carries the registers and lists
> > riscv,cbqri-capacity-controller after its own compatible.
> > 
> > Describe the properties that CBQRI controllers have in common in
> > riscv,cbqri.yaml for device bindings to reference. These are the reg
> > entry named cbqri, riscv,cbqri-rcid and riscv,cbqri-mcid.
> > 
> > Co-developed-by: Adrien Ricciardi <aricciardi@baylibre.com>
> > Signed-off-by: Adrien Ricciardi <aricciardi@baylibre.com>
> > Signed-off-by: Drew Fustini (Tenstorrent) <fustini@kernel.org>
> > ---
> > Dropped the Reviewed-by tags from Conor and Zeng Heng in v14,
> > since the binding was reworked.
> > ---
> >  .../cache/tenstorrent,ascalon-shared-cache.yaml    | 76 ++++++++++++++++++++++
> >  .../devicetree/bindings/riscv/riscv,cbqri.yaml     | 58 +++++++++++++++++
> >  MAINTAINERS                                        |  2 +
> >  3 files changed, 136 insertions(+)
> > 
> 
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Thanks! Your suggestions were very helpful.

Drew
