Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655235;
	b=ijXnegt0suMp6UYBnJ6FrfuynjdfczKma4ZSGlI02fYVEc4bl4cfBH7bUdkxmt9slU1b
	 UR14jyGS3tGea3etF+YMUKqYBb1LyIw8a0QEpKIWC6mGed7PcPLrichSA6ywjBu70EMdY
	 SfvDGh+K04TvYbS/Mb5o8a89y2fHlOjxiJxaQHzgvW6M73UC/gcvnZj/tl8WBWLGehXSQ
	 ZK20JyU/tm5wz2W0QuOoWBaSVhKFN2Hvmur0d9x6vTfZ2mZsitcBvC4GBfTHEIqrQn2By
	 m8IlaJEZkhi1OV2UBMhf5NThHw1pGZVqTC0U4lZf+hpgpw+3MoQshyOVAWh94F4uVvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655235;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HbPpv0cymktIPhlj7kKw+0pj+qNm2IHSbhKxls7esSk=;
	b=fU2nUbEidtgW1k7zHaIOPldD62oXLmqolcWAkVuNYDk7eYGkECRnjr0AkYZxZ8AN5fXx
	 g7GdEuyJIt+6eVqOs5/mmRJLRe4+pB4o3FkudBwYAwMfL6HwBiFzIAV3zQQDmeYeTY2+F
	 SvbB4/MjzAbRdasg3hDOWomLH/o0RplPSBfwWaTk/OIdGbEk/tJRHTJBC/UZ6BBqxk1Zi
	 Kok3xuXLOfBmkhhdxC0MXU7cl2sxog6BVfVZNwwrPGyvgV27ULAwT6vfumoZmrxKLF52l
	 D2iTJg6IcgwDUe8OFnQ7s+uOeJlW+5m+buT3IxiFWxbJSlkjA1nPtLS8NdSTOvC0YIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJcotQ12;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7152606A31D;
	Mon,  7 Dec 2026 14:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJcotQ12
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27F781F00936;
	Mon,  7 Dec 2026 14:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655235;
	bh=HbPpv0cymktIPhlj7kKw+0pj+qNm2IHSbhKxls7esSk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WJcotQ12MpSuCzFj3o6jKyMqSYCopvMCJZE83LUoj70pwpsR4nDKq1CARkxiJAYjV
	 eVG0L6rluj0gd/AHnpqIZJmAhaNInpxrRouj32DIDpVFJyByuLo+XjVipku1PuS093
	 iwZA6mSVZtIaWNNGLZc1ByzVtasufEUppXP17mk7U4PNmgoXOYWvZ/30/USLinyvox
	 BWbBokF3maIgDV6LuAVVY8dcnVQLu0DTPocnYt8Zu8Ip8aLcwrVW6roIe7coZkV680
	 0tHExpFqJvEXcJPlp8fexzbKQNPK915Z5HED7LeE//98hzshCAok5r/uCrbSyLRmnG
	 FSH+kly7iqdxg==
Date: Mon, 7 Dec 2026 08:53:53 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Inochi Amaoto <inochiama@gmail.com>
Cc: Paul Walmsley <pjw@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>, Yixun Lan <dlan@gentoo.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>, Hangfan Li <lihangfan@iscas.ac.cn>,
	sophgo@lists.linux.dev, linux-riscv@lists.infradead.org,
	Longbin Li <looong.bin@gmail.com>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Chen Wang <chen.wang@linux.dev>
Subject: Re: [PATCH v2 1/3] dt-bindings: nvmem: Add SG2044 eFuse controller
Message-ID: <179665523288.4052792.13219133263002258240.robh@kernel.org>
References: <20261124072924.556678-1-inochiama@gmail.com>
 <20261124072924.556678-2-inochiama@gmail.com>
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
In-Reply-To: <20261124072924.556678-2-inochiama@gmail.com>


On Tue, 24 Nov 2026 15:29:21 +0800, Inochi Amaoto wrote:
> Sophgo SG2044 uses eFuses used to store factory-programmed data
> such as ROM patch, public keys and other factory information.
> 
> Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
> ---
>  .../bindings/nvmem/sophgo,sg2044-efuse.yaml   | 59 +++++++++++++++++++
>  1 file changed, 59 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/nvmem/sophgo,sg2044-efuse.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

