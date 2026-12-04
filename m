Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392201;
	b=5a/VxaJTPFvnUOyyLKkZ40DSX67kFOkPU1nvzBD3CqSd+EqVgTaYF6PBZ3gpL1Ehl1QS
	 2r1qxpjByc0w3uP0o7CwBt/jYbCECMexQfpdStmxAuIMp9AcRDTpCdJFxbyHQqI6fzNsS
	 0Kg+k6EuLfVm1IpPXkKPuQptrQpIvfD7WUrflTm60fYU/2QIR0w89xmwGrhpOWIga7wvr
	 6oI4oj0A3cDAMWlq+REv5bDEkCOnohfvJmfB6YLbe2LubpKJ2yXHnpx1GtKKoJZZ2D1Kz
	 j5nSphfFukjgAphCNpK5L0Ejp77Fi5LL3Dp0vpbJFBFB/M3IV1qNDzRJWjKzMgVgkfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392201;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ImN0TcX6i/lzeOPz2ki6W0L23IqXCCwSdQDiCoKh8/w=;
	b=KZLwdRHa4MuBom3YoIiCnYAi/CEn2Bkd05JETJWS9mX0w+FSXLXiauni/I0eAt7GCo79
	 ykRqDL7p81xASl9byxK/1GXINETv+2lQT6XVasEaWwUirrRHOcE00UdcnDSfWexMAnSOh
	 L/owg1jz1yPNWTr3bg6KWzJZ08ADYRj+FF05SF/hhvg8OPnawWXzeCsq8n6QpnIF9VTKK
	 olvCaT5Ui5Ljf/1oq8BFRLs3xouk/muOYzMHs5CU3jfxU1xRjzBprOM4qEeKo1JBm4nB6
	 ZExd7guXZMo7ejI1S91PPQzIUo9cxOyCpKAkJUFhZXm2m3ZUWlpLtjE9j0rZEFnNY0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OP77ZnhT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB08606A322;
	Fri,  4 Dec 2026 13:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OP77ZnhT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F9421F00897;
	Fri,  4 Dec 2026 13:50:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796392200;
	bh=ImN0TcX6i/lzeOPz2ki6W0L23IqXCCwSdQDiCoKh8/w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OP77ZnhTbuRnkrxZAt3945B6E0w1+LbnILaaKhLJFkVt2/im+ep0Fb5e6ss5BWIa5
	 wA0K0/KXWC0kfIC61tA79x9UAl02FHfl4stEScCawz/lzdOWyDUgFlLDXT2UyzyM9t
	 BzlpyVV740e8rwgeml/4Mbc3/EPHvQgJ9Nk7qncCKRN3OB7QEE2OsLiEOZdmFDvvBR
	 Lx27m9ukma5RVeOFd9yZ3Y4+vXDR8P9EH1TraaCvkefEo+wIY5htZ2xefx3B5i6VFf
	 pAKuie23G2QYykBSnf8QdSEhNUAx+MSVgRHQeIF2qPK7hn9AAHXZiHqF56t7AUt9sB
	 SHewZIjlR2WHQ==
Date: Fri, 4 Dec 2026 07:49:58 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Cc: Han Gao <gaohan@iscas.ac.cn>, linux-kernel@vger.kernel.org,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	dri-devel@lists.freedesktop.org, Robert Foss <rfoss@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	David Airlie <airlied@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	linux-arm-kernel@lists.infradead.org,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	linux-rockchip@lists.infradead.org,
	Maxime Ripard <mripard@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
	Jonas Karlman <jonas@kwiboo.se>, Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
	Heiko =?iso-8859-1?Q?St=FCbner?= <heiko@sntech.de>,
	Icneowy Zheng <uwu@icenowy.me>,
	Thomas Zimmermann <tzimmermann@suse.de>
Subject: Re: [PATCH v3 1/2] dt-bindings: display: bridge: document TH1520
 MIPI DSI controller
Message-ID: <179639219814.2771467.17084084710525058323.robh@kernel.org>
References: <20261124-th1520-dw-mipi-dsi-v3-0-ffcf2d87971b@iscas.ac.cn>
 <20261124-th1520-dw-mipi-dsi-v3-1-ffcf2d87971b@iscas.ac.cn>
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
In-Reply-To: <20261124-th1520-dw-mipi-dsi-v3-1-ffcf2d87971b@iscas.ac.cn>


On Tue, 24 Nov 2026 15:56:02 +0800, Icenowy Zheng wrote:
> T-Head TH1520 SoC contains two DesignWare MIPI DSI host controllers.
> 
> Add a binding document for them, referencing the common dw-mipi-dsi
> binding file.
> 
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---
>  .../display/bridge/thead,th1520-dw-mipi-dsi.yaml   | 103 +++++++++++++++++++++
>  1 file changed, 103 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

