Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157156;
	b=pDGKqlyFjVzTbp/CQWTZPnpYWviOcwUmZ8jpLi3lvQcSy9otOIt+ZkPD1QzzR6oCKq0U
	 uNnNoub1JrsPly9fkpx3QrSrtusJv4m9dOvXNYeeqCvlKaLP3237k0eO2ilBHPdKvpqJe
	 YQEuGlgfhgR2QSJ67gj1UOidKjibHEKgyl1fuSBJihU9ahSTEqKPtJQ4YM+UEutCJ3WIc
	 n7URO3Ga0v2OdR7TpswH+j4Gz/0UoM52RzEmW7v1LKQbhH6ZhC6DPpT7jcwjBIN79bBHq
	 3qDecCpki84PWfP9d4hNFiVrz1q7XyqHE9R42LloTceuqFCR1QkxlmgG9LTAnFPy/vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157156;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BkvvfYWdztbDEZ34MSWmJEN7wqNHBUq9DlCTmbbI7m8=;
	b=YpZrjLkQiQPkVOa+4XUqSrulzW34dlPVauYwKXfZlXY6N+t+ZhfaiesRVY14ok6xb05t
	 VpPTxLZ0PDcMn2nytoSOezBKaeXkTV9m/YTdZx6kco0uYfj+y4s5lV3hr/iPPj9rTK0oB
	 sA4EKlwX+ohUlzBoYYrC0idqFD2nj9FH550AEA5TV8YIaYXCfk833GLQkDlaONpZgDrNN
	 gAlFRVl8gdzuQAMprMn8/wJJF8fy0iqphK+OvuWQxHF8tXrngzoQzk9J+m+cwZFNzwzcM
	 7dHxmegeO5Al1sHJqlDOqDhi0AflWICkqrIH2BwfTgmmgyomLdBLt4UoQTjNdXrxC7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jg5qZLH3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D14606A31A;
	Tue,  1 Dec 2026 20:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jg5qZLH3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80CAA1F0089A;
	Tue,  1 Dec 2026 20:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157155;
	bh=BkvvfYWdztbDEZ34MSWmJEN7wqNHBUq9DlCTmbbI7m8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jg5qZLH3pqywPg5rEDSX0kb8v/LjrT3NIacwJHPXu+VH31nUz5MOntk8FJwR4CPlQ
	 aNh/Z4rM7mawkYBbPJHvyK4kz0cAIGLpWsZlQbue8kBafrTa5ltjUXsB2+oHliTRtl
	 nTFsB66m3yIDaBfkIUronLLclVlu54SeRnWZeA5TCKaGNCBjN1lhJRhyiUpbocHQDK
	 BXizA+9qTBm6aaRwTVvZ/NAJqLnHzIPM8GSwML0FCDSZh4Y9qG1muHoV/2I7XAhOOq
	 sr1DVD4vxjsDvllrv4QRjcS5R+FE8/qcWzg11CiVwHSPvDkVJrfo93PgXqurQUkkEk
	 SejBL3bm582WA==
Date: Tue, 1 Dec 2026 14:32:33 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: James Clark <jjc@jclark.com>
Cc: Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Robert Nelson <robertcnelson@gmail.com>,
	Richard Cochran <richardcochran@gmail.com>,
	devicetree@vger.kernel.org, Nishanth Menon <nm@ti.com>,
	Rahul Sharma <r-sharma3@ti.com>, netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	linux-arm-kernel@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Roger Quadros <rogerq@kernel.org>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Vignesh Raghavendra <vigneshr@ti.com>, linux-kernel@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net-next v2 1/2] dt-bindings: net: ti,k3-am654-cpts: add
 ti,gtc-push
Message-ID: <179615715270.3754409.2517844007230404686.robh@kernel.org>
References: <cover.1795143925.git.jjc@jclark.com>
 <753a575720fa88245d12b19081741687271f6c2c.1795143925.git.jjc@jclark.com>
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
In-Reply-To: <753a575720fa88245d12b19081741687271f6c2c.1795143925.git.jjc@jclark.com>


On Fri, 20 Nov 2026 10:47:00 +0700, James Clark wrote:
> The Global Timebase Counter (GTC) of TI K3 SoCs is the system counter,
> the one the Arm cores read as the architected counter. It can export one
> of its counter bits, selected by GTC_CFG0_PUSHEVT, as a push event
> output, and the Time Sync Router can route that output to one of the
> CPTS hardware timestamp push inputs (HWx_TS_PUSH). The CPTS then
> timestamps edges that fall at known counter values, which gives pairs of
> CPTS and system counter values.
> 
> Add an optional ti,gtc-push property giving the GTC CFG0 syscon and the
> HWx_TS_PUSH input the push event is routed to. The CPTS driver uses this
> to write GTC_CFG0_PUSHEVT. The router itself is configured separately, as
> it is for ti,pps.
> 
> Signed-off-by: James Clark <jjc@jclark.com>
> ---
>  .../bindings/net/ti,k3-am654-cpts.yaml          | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

