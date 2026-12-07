Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683185;
	b=DByWTJGFxibypC3eDu4TqsOY+SHEUTwPIZ/JeOHWgiN1zmghXZo+KAiNs/kLK0fUrYdy
	 uMc9qdOESR3Y613ECKzHMdC6j3GuL94b9l6+W4OhEgGkJn/h9aW6gJPEiQsqUiLN7kcbd
	 9Ae5xihE8ChlxjKJkSOUly+zsjahP097/pd3nbP/nrbLBZfJh6G164jbOTNK3p1hcl7QN
	 oH01ftdPfD6EUXfBIDLGRn+IunbbAUDFLQjySZCZzRDCVjYVlVCkCT8SOGa/BEUxhni+8
	 avfL74EMeNNoYFns6dONNBmPrGlQwuRcxWGgNgUCqkcuEEIePgula8mYfOkpC86iTww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683185;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UZso2IRh8RVNhU3A6NRfqEBqL33PGhh7mziHd5sP+oM=;
	b=2fkhLE+tUOdwdSHFXiiclNSCdvrBQW6a/PNfbpjTsnBT1z743SmyD1bExme/CQRrbuLM
	 t679ROGCuFsKupwfgZKWOp0YfQbz/S2d/GQKE9OJruy0KkXGQupQfbzX1xj1ASYC02r3x
	 HfFBPDsFv1y/6F7B+t+creuxqhyLgl2fIngCsWj/2Fjgjr8arZRvUqN/wSiUqNJc33fol
	 oRRXpwuqNAAsOdDpheh3VfgmREwpdpOaFUicX3oZM1+kjMVlK/ZJXjUkDhPszvGOfJr5h
	 QuHg1QHSMrl0fbpijzE10OYtxCnr3QOl1fvoEB1I/HPHSkoXfIIuybdLN28yIYYgYpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZHtUtyq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D95F606A32D;
	Mon,  7 Dec 2026 22:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZHtUtyq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 951761F0093B;
	Mon,  7 Dec 2026 22:39:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683184;
	bh=UZso2IRh8RVNhU3A6NRfqEBqL33PGhh7mziHd5sP+oM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MZHtUtyqhTSJ5/Pco7c0+RvQJAFSt64fY7EOAJXj9nFddBKPdTtJvNqyMm5Hd1EQh
	 BBbXXi32lXQ0j2OD5AaKLndVO0vli513A8SX7KgafXuPOSBYCHq1WbqCTkXbZxgZF7
	 jRvkZ5lSEst+a71k/rVvZGUlvBYTxnStKmLTzgR26QzRcqbjU3k53orD2IhY91YNFE
	 kuV2Wyzh65SNZtwTLgcjKf5knJvE1xGfqHTZRxuUHo6wMRpTSCiOG/Txd5iciglKRS
	 PRlOKwmV4omhj1oR9YwqUGcVq/TV3rq19nWse4GhWwGb8ZXsIahvdQi6pMurdAlhkV
	 POpRhtCw4ixtQ==
Date: Mon, 7 Dec 2026 16:39:43 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Jakub Kicinski <kuba@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net-next v7 1/3] dt-bindings: net: Add Cortina CS7542
 MDIO controller
Message-ID: <179668318258.3550380.11252149541695207507.robh@kernel.org>
References: <20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf@gmail.com>
 <20261207-b4-cs7542-mdio-v7-1-6c0301b27eaf@gmail.com>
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
In-Reply-To: <20261207-b4-cs7542-mdio-v7-1-6c0301b27eaf@gmail.com>


On Mon, 07 Dec 2026 10:54:41 +0300, Fil Dunsky wrote:
> Describe the Clause 22 controller, its MDC prescaler and the devices
> on its management bus. The driver preserves firmware-assigned MDC,
> so exclude the common clock-frequency property.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/net/cortina,cs7542-mdio.yaml          | 55 ++++++++++++++++++++++
>  1 file changed, 55 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

