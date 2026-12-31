Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744420;
	b=xuNBulx7nzIcBp/4Siv6KL5KGRNyv8oSnN4bN6tiJO8EdXWuC/a+C9SuhC7BIgtnocBE
	 Tj8XeMe8/KFvcdGZoN26cjiyXdqz7OLLar4WQJWXxjVlBdc29MSuDx9kjQg7xcCEUeMQZ
	 TmNhB/Vni/VDnnQUnT0yfIUIOzy9zzQKKyDYHhjIhRUSu9H+38ZBHo70BlXPWTAkl3txx
	 Ub0WzoZZEbrxr9hnQS+QYlkH+vID5V5qv9GkiGDHmvu+LBGuXqIRJneR7jIPDxr6bdJKR
	 p/JqeTOoWBH8ifKcTaQUPFGsQBOXlGp5dfThu3Gwqqw8TiFlecBbJZErfPkTT4VfwpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744420;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hNUlEuV4afVLlJCCSryzFytYZtLd8QwRhVhq4q+SvMY=;
	b=W0A7R0QZIOGEcRrkfUYX0uN4q+5ZsIePPdQx4mTo7dWNTHyPoz5yI4KQoPPmYUv+BMRm
	 P1lmncs2P0OIDeTSpDyO+w3FXDckr+4qclM2txoM/vqRp7Eos0HWWnR0NvyXDdbNwCEUG
	 dGE0AP0+7VCPfzoVGahP+Tc/llew5Su31L5Z64+4sUjv1ZEIDTK+m33Rw/btwBbA0HZGl
	 sJBy+Rag7MQilVUEvi3VzywnIDN05yMRAkAShz9zgBshzbkBxdLNtAt5csj+/enKkDFsV
	 jqbjmLo2zk0wN1n6XWVuSZYeVi4M1g+kFF8JiwA/IcpXzOxcMtXk6vzCNznXgPcSOjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2CffcVz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BDF606A31F;
	Thu, 31 Dec 2026 19:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2CffcVz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC3BE1F000C4;
	Thu, 31 Dec 2026 19:13:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744420;
	bh=hNUlEuV4afVLlJCCSryzFytYZtLd8QwRhVhq4q+SvMY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=n2CffcVzsK0zzUXmORRLW4ZQYdumJWPEcXD8/4brzTVmbhoSuQfHDpt0t3ESQqXqS
	 I4M6N8eZAlLZzrMrBxHNIW6FCaAGkBlFR2gdahVFjQV0kxZF6G0NgoB+tvEVxQBAjX
	 w6zpZZlKbG1Nvjnsqytn0OKfuPlaVDc5wHgs3HRPPBim10bCrnJmDhbDSekI5x6vU6
	 s+FchswLd76ieIRttjoHUuzt0QFSleEeAblHbPTYQC5eiLrFSJPk66LC4Zxf7F4fc+
	 SJRioqK14nhbsEv1csRkoTyYG4dty1ewWnB3LrU+AdKglbthZ8QyFsUNKso2OizPcr
	 UGnOtsJ9pJ2tw==
Date: Thu, 31 Dec 2026 11:13:39 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Fan Gong <gongfan1@huawei.com>
Cc: Wu Di <wudi234@huawei.com>, Teng Peisen <tengpeisen@huawei.com>, Mingfa
 Kang <kangmingfa1@huawei.com>, <netdev@vger.kernel.org>, "David S. Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@google.com>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Ioana Ciornei <ioana.ciornei@nxp.com>, "Maxime
 Chevallier" <maxime.chevallier@bootlin.com>, Mohsin Bashir
 <mohsin.bashr@gmail.com>, Dimitri Daskalakis
 <dimitri.daskalakis1@gmail.com>, Harshitha Ramamurthy
 <hramamurthy@google.com>, Larysa Zaremba <larysa.zaremba@intel.com>, Vadim
 Fedorenko <vadim.fedorenko@linux.dev>, <linux-kernel@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, Zhou Shuai <zhoushuai28@huawei.com>, Wu Like
 <wulike1@huawei.com>
Subject: Re: [PATCH net-next v02 0/3] net: hinic3: Fix resource leak on
 close and port state locking
Message-ID: <20261231111339.11c8dc35@kernel.org>
In-Reply-To: <cover.1798280541.git.gongfan1@huawei.com>
References: <cover.1798280541.git.gongfan1@huawei.com>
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

On Sat, 26 Dec 2026 18:15:17 +0800 Fan Gong wrote:
> hinic3_open() allocates the NIC I/O resources through
> hinic3_init_nicio_res() and hinic3_setup_num_qps(): the CI table, the
> SQ/RQ doorbell addresses and the per-queue MSI-X entry array.
> hinic3_close() only releases the channel resources, so every open/close
> cycle leaks these allocations and the per-queue MSI-X vectors are never
> returned to the per-function vector pool.

net-next is closed until Jan 4th. But the first 2 patches are close
enough to being fixes to apply to net during the merge window.
I will take them and please repost patch 3 next week truly for
net-next.
