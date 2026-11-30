Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053285;
	b=iRIum0M1O/SMcM3rYzpYvyKOqzQTnQ7mYwi4euQvsyYshBRyZ0vQ5UPshQNCYGPMKVwr
	 5T0JhFuv4p3DviB/7/qgXquFASRB/7TQKLco1QkGRNJ+LB0GOG22gBdMOKxzbbmZM5QX0
	 M1EgGt+6I2QdGta3MmQOGJm1698WZ92FbVZja9etCmQ+zqM43CuqlDbAGA59zVX91u+Z/
	 UURi6RTeCv3A3EDt8O2mU0/YQl/Ph1rwk4qH5ytcOWMEhkn5EY/tTP1em+lvKdMmqbVOZ
	 X2msszMRsJWm5ZTTDUFlRpS4RINZdArsXXXyFlTbvYM00yrXn96qrf5fqmujJmw09mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=9ZNDKBZlw9bz1NStBivadp81PPd8VfS1+WzzV9JZC2A=;
	b=CmTUn1hqn8QTs8xQndHLkKfgjgZE9ZNVYWidLzact5eNKkBXWIfHLcSgq4OxjmVpBvCV
	 iq44vQEtrqQk4nOF4dyAMwiE+HdL4MuCEKjS7GwSEhSoLI2X5IbAXnBhKJUNZ/MSfjAgw
	 0n385xhGAg1tbZBregvsYnPWVZLC4wTzDZp3TsXBjRXnsMCSqQTdvgdD7k0rQsDcOLLK2
	 Ie0YbBQmTxLPwnifaL36aSjCObHlUgtyUQgjK2PKjaYAF2G/0PydaAjJTVckj8LCZJpV6
	 Luydips1LAp9Vl4e1QY9eMH+XvBK2td+eCUTDUAb2UTuE/vujKwSFwQqU8iXS5SVenQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaEPs0ZK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88195606A32F;
	Mon, 30 Nov 2026 15:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaEPs0ZK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E2F11F00925;
	Mon, 30 Nov 2026 15:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053285;
	bh=9ZNDKBZlw9bz1NStBivadp81PPd8VfS1+WzzV9JZC2A=;
	h=Date:From:To:Cc:Subject;
	b=HaEPs0ZK47UZiPjFaxSVw8k7CCDLuuHU4ldRtHWAYQLl502O+YTi8jsW/zex2Mlgo
	 zYMM53+5NjFsjri4MLvYW4Xg9u7+N2Ujs9sPZ6x2/nLV44158lWFvicpUvsyWXHKeA
	 8fz5GpNzpug0wCp88Ztnw+SWmDDBeiydoxqwim7YgmECDSo+LVZIQaK83O0LSu6+EK
	 gZOgGoh0s39KUJdliZmg/bQ1pO6tH4Dl/gMH3hVQHOssfwB68m4voUwLnwXvQ+qcUF
	 HgfGeadmn4OJRQoNOVW7nkwqolfmSuJaQFZ0U6ieFRMwxKTWZcJNdcWkGwgR4mdk8+
	 aEGSTOeftCW6g==
Date: Mon, 30 Nov 2026 15:41:20 +0000
From: Mark Brown <broonie@kernel.org>
To: Jason Gunthorpe <jgg@nvidia.com>, Leon Romanovsky <leonro@nvidia.com>
Cc: Akiva Goldberger <agoldberger@nvidia.com>,
	Edward Srouji <edwards@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Shay Drory <shayd@nvidia.com>
Subject: linux-next: manual merge of the rdma tree with the origin tree
Message-ID: <aw2ZIBy1yfvSJVmr@sirena.org.uk>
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

Hi all,

Today's linux-next merge of the rdma tree got a conflict in:

  drivers/infiniband/hw/mlx5/ib_rep.c

between commit:

  da0c7b9ba5e91 ("RDMA/mlx5: Add missing error flow in mlx5_ib_set_vport_rep")

from the origin tree and commit:

  147f90e88ca22 ("RDMA/mlx5: Enforce dev/mdev naming for device pointers")

from the rdma tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

