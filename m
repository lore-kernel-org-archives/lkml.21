Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691647;
	b=ZqoTYlGznHm7dnBzTHNpVaW6shfVjmicQo8KfK7byF4L5Vv1845upoDU9rIXxsrLs5q7
	 +N0EA5VXWiC1a3dRAXBZL9nvXQzUxzRev7ILJbrdXpjlcPHEMz1Zsh//+vqcomt9bGH/j
	 cIFAOwPlr8aAZFP1ONRLAdYsbkABDLHk6K82KG68NGtkFfcYpAsCKUwRI+nPHbhcCFvvb
	 dUsGWSbiLOvSfRW3FpSPe+JKmc9UIh/TfAXpWtOBC0GNod4RD+3vC276K2+xdMuxI0sU3
	 NXthR3t2GcBlJCuij11ec/SQQxn/iIziFa83ZgtQ63QQ8v54odLfEL4RaUiF1UN4hYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691647;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=klnCCYycg71LoTEeTeNtC3sxYymlDJisfV1ITp5zHe0=;
	b=qOxHoeHRKp7f11ykOjRBAEQW17M8nVM5ipQP/F6/MbTq4qdtTvT+v/JtUCMnU8xZVZG2
	 BOTFhgn40O0i3M2ifMara3RyNA18sLopn3vMb27XgU+PfWmfKyboDxkyTsBXtSrGhY8FU
	 eSBTMnoWB1VddfblIU3NdNDiWc/kVp9t0e+nObTzLvDWsEGyPKam5a8GGDsyrWoLjQeHF
	 YH7gdK07wokDjviz0iYfyMm+j5cI+smxpG/3G6JtKI5D6d0Wb0TNvrD9f3UZo/tFsrUx5
	 f4JxDXBFKtQ8zOQjEi6O3Qmjjr50PsZGJzP1Lm3pQ3hARWSrPEqIv1xyvgFVco4Rtvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLFD0xBE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05274606A32F;
	Sat, 19 Dec 2026 14:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLFD0xBE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5D271F000D9;
	Sat, 19 Dec 2026 14:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691646;
	bh=klnCCYycg71LoTEeTeNtC3sxYymlDJisfV1ITp5zHe0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eLFD0xBExvqVf3YYlJjljc8IS/Q+4ObNjBrq42yOLqpIAlqfR9ixTfuuj/UeWjRkc
	 yXrJBlWkGNO+P+LBJcq9X8xcow14aTrCElZEVz/cpSTyjOtoLGEDNrP/9LlcTEK7cf
	 5eJP1sG6lJ01S9FkhTczGLA4zc+S+IzzBcofp65jggX2A+pGP9weGJFche0CTlIrBr
	 39a+4W4JD8TXSjqpKyD3qYrAMdF6zcKJ6vJQ76GKD2XPyvQxmpRfNV1IiM6y/db9Rq
	 2itZmOIQNvQ3FKXD8FiBA24UbS7E2YqJ1LHnyvGOSZP0zq1OIlmBfp7lStgh2PGKEG
	 fStB8LFFyuNxw==
Date: Sat, 19 Dec 2026 06:47:25 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Ali Rouhi <arouhi@sitime.com>
Cc: "jiri@resnulli.us" <jiri@resnulli.us>, "ivecera@redhat.com"
 <ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
 <vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
 <arkadiusz.kubalewski@intel.com>, "pabeni@redhat.com" <pabeni@redhat.com>,
 "davem@davemloft.net" <davem@davemloft.net>, "edumazet@kernel.org"
 <edumazet@kernel.org>, "horms@kernel.org" <horms@kernel.org>,
 "willemb@google.com" <willemb@google.com>, "robh@kernel.org"
 <robh@kernel.org>, "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
 "conor+dt@kernel.org" <conor+dt@kernel.org>, "corbet@lwn.net"
 <corbet@lwn.net>, "skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
 "rdunlap@infradead.org" <rdunlap@infradead.org>, "donald.hunter@gmail.com"
 <donald.hunter@gmail.com>, "lgirdwood@gmail.com" <lgirdwood@gmail.com>,
 "broonie@kernel.org" <broonie@kernel.org>,
 "prabhakar.mahadev-lad.rj@bp.renesas.com"
 <prabhakar.mahadev-lad.rj@bp.renesas.com>, "cjubran@nvidia.com"
 <cjubran@nvidia.com>, "Oleg.Zadorozhnyi@devoxsoftware.com"
 <Oleg.Zadorozhnyi@devoxsoftware.com>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>, "devicetree@vger.kernel.org"
 <devicetree@vger.kernel.org>, "linux-doc@vger.kernel.org"
 <linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v19 00/13] dpll: add SiTime SiT9531x DPLL clock
 driver
Message-ID: <20261219064725.4fb97bfa@kernel.org>
In-Reply-To: <20261218225925.63198-1-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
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

On Fri, 18 Dec 2026 22:59:26 +0000 Ali Rouhi wrote:
> This series adds a DPLL subsystem driver for the SiTime SiT95316 and
> SiT95317 I2C clock generators. Each device integrates four PLLs with
> automatic reference selection and on-chip TDC phase-offset measurement,
> and is used for synchronization in telecom, networking, and data-center
> timing.

Sorry but net-next is closed already:
https://lore.kernel.org/all/20261218131216.75238d79@kernel.org/
-- 
pw-bot: defer
