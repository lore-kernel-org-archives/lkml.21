Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043839;
	b=XQvQyKqnoHMMRDzUenxrP4HG5Dv+DFyaAgKOB5oeUmKGq/eSeJiQj7PSi+/TweW3GKgC
	 0yN6tXRVzNuklyLxEw8Ug9BqBspB7lGnJHzGcHNXOD7svjHpxuu0IWfxZE+OOOSPhjBif
	 X35flSxUBcmp7jZ2+9PXC0SKtLl8Z29RAivWAI0Qo1cmqrwP+YbejMXqK5g0NW9ACZnUS
	 LurRE4Wtc1cCXMnK/IOPtcjh6ctZN0FOrPfwLieHitkgfUWdPuI433cJVZ9c49tejIuPq
	 9Ss2sBuT7FPCk1OqXwdpEzOj/zI+JrbqPC2YAQLgAdBrHE5ABvBBnw6nGDmSmV4cv5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043839;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=u2VehmI78DNYQyIh4SZAqPZQwI6DqBpUilW+OwzNhMc=;
	b=vQ/bly7UcqarFFWN1yIchv7iOMHXaJSHIdnv8zB+JQGg9Xlfb3ap+QLkAKlvcLR1qbdd
	 ytK/ATfSQQx/0WlBLrQnYW7iBkc0K3WKnIcTggIo18M2Yoh8VdVbSz0afkTbOhDOIEmkq
	 v1I44MTst1M3A1QSelfNlRdzc8Iq7Hqeq1zo0puzUU7rYiQ6VTzKJABEs6Xau5dKE/h10
	 Ip3XiVNtq6i7l4Hgs2mn1n1A16C13fw4oIRgGkhKWPVoZFK8DUJJJ7/m3vIwRlCLiFO2v
	 vdmRwuEB1V3XfoPvEJT6fHlhMbPCPyigq6xtc3QkuCdwqyZn19iCloRN0YYuBFR2NqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgxescIK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D6F606A31F;
	Wed, 23 Dec 2026 16:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgxescIK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0211F000DB;
	Wed, 23 Dec 2026 16:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043839;
	bh=u2VehmI78DNYQyIh4SZAqPZQwI6DqBpUilW+OwzNhMc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FgxescIKtaV9kHcpcBeH97AEFttKuCYOTj+dc6ewP4TDZwURS7KTN5yTCZn/kZox+
	 NNA+RkZfecEtX+FFQuyDDfYNSfwcFp88SkOx2OW+TcU8kiqjutvKIcg1tk+LtVvwoO
	 c8iDWjNu24nioJEPu3pWKPqd45S2wqsC43EuSLZn9/MtMFqx8UxPUDPo+R1euzDhlf
	 crNCCzihsLCSAf1AMTlK1AaIbnX1SNwKWX1/PXj4BKh6px5O0zrBC0wj7Nnw9AEgA9
	 L7Lx1mzkPYYbWYwkOa0ZqfW/lYkFlXE4VtvaVXNPcsW1t0C8rQthdwCbxS+JE5B4Vf
	 Kgy+rRHyz2utw==
Date: Wed, 23 Dec 2026 22:07:09 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jason Yang <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 06/10] phy: rockchip-samsung-dcphy: Explicitly request
 exclusive reset controls
Message-ID: <ayv4pzEear0r5y7f@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-6-fad1cfe7f536@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-dcphy-rx-v1-v9-6-fad1cfe7f536@gmail.com>

On Fri, Dec 04, 2026 at 11:18:56AM +0800, Jason Yang wrote:
> Since the reset controls obtained in the DC-PHY driver are exclusively
> used by the DC-PHY, use exclusive reset control request API calls.
> 
> No functional change intended.
> 
> Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
> Signed-off-by: Jason Yang <jason98166@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
