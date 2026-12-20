Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731293;
	b=h7vzbyVpC3CQdxeoRKDT7tvLWpLcAoaYrdEJKlrYcjItAm5L8zF9OBMyq0PPzS7kyKVm
	 N3xi5z6gj6B0N9iU41rWxtDfQ9yiWKbQ5h4i7uNf37rEiXseTe5EqLqYeeHmODMYD1q9F
	 IcI7aKBkvM9j95HcDYg2r0dZVn4PvbiyG7bW9+1MYoi6ElshzIC4xD6D1BMaAXZNAdfrn
	 sIXAUd53jZwPjo9+dZfc20drD+lYClHkSuomOlVURTE85JE0sG5qJe8jxnLFmlR2cBqrE
	 9upO/MO+1eoFZp5kZajNVrXgp/80PVqmxG1AEZ8GocCUX85C4CybV2qzQIdAJI8jK0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731293;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EE5rAou9Fx79ti1aihXUvyqThfPwsa8uPYwyuUvJzg8=;
	b=Q70yZC5L5U+M+IS0ZXizE24qk9DvG7ZapkfdppTWK3H1v9JogczVXghzNsLjosC3g4ON
	 XrQ6zNWIm7BzfednVJ9YfOlaGp/eYT0XbaNY76v5s3bEnalgWiJ8OO01tvGZ6BY8Q5Qa3
	 1iHgssVyFZHC+vVjPj6aDoS5a3OvsPEVLbvXK2qqF7459ZFc9Bx2wLHu+o/AjSTVbLAyA
	 Tq78xHaF69pyXfPVExHhcoh7+y8YdWUjbgN9v3XCbp9x5eZWNgqn4nHeZzKWwwnXubUsO
	 pWn00nP1JB+Al2+sCKexfft4guY0OptpusifekS9Z+hni/Eoe7EXrBRrHm2YjfbFfSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8fy83q1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1738606A32F;
	Sun, 20 Dec 2026 01:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8fy83q1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7D201F000D9;
	Sun, 20 Dec 2026 01:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797731293;
	bh=EE5rAou9Fx79ti1aihXUvyqThfPwsa8uPYwyuUvJzg8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=I8fy83q1rELh6GMtXyioiAvbx7U/LjIVaEnleC148s5mFawZn04xmSVo05ot7gXhG
	 c6gxFc7sAE6Gg3i+faRP/LjtyH/MR6uc0inXHI4Qd8UAQP46zY9G6SyB+JjYvpnIgH
	 n5ECI5WlvxzX5t3WcSibJG0GkHCMixN68tS0gtboab8Tu4e5grfldwG4dE8ah6tBr+
	 gkalmzTcP7fTufjXJ0v3HKL68x2thfcS39CTwetAIr/D8HUNo3cfmQkxextgWuJuXd
	 YXSgjdnjbl61GnbjGmjtiJeWnUvoOIASsRzXdakUb5dgij+ySZ/QJDv8aWKokDCj8V
	 hhesW359ZXChg==
Date: Sat, 19 Dec 2026 17:48:12 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Carolina Jubran <cjubran@nvidia.com>, Gal Pressman
 <gal@nvidia.com>, "open list" <linux-kernel@vger.kernel.org>, Shahar
 Shitrit <shshitrit@nvidia.com>, Simon Horman <horms@kernel.org>, Mark Bloch
 <mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky
 <leon@kernel.org>, Dragos Tatulea <dtatulea@nvidia.com>
Subject: Re: [PATCH net-next V6 0/5] net/mlx5: Introduce mlx5_nodnic, a
 driver for DRAM-less NVIDIA Mellanox NIC functions
Message-ID: <20261219174812.094f2398@kernel.org>
In-Reply-To: <20261218060445.2261979-1-tariqt@nvidia.com>
References: <20261218060445.2261979-1-tariqt@nvidia.com>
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

On Fri, 18 Dec 2026 08:04:40 +0200 Tariq Toukan wrote:
> This series by Shahar introduces mlx5_nodnic

too late in this cycle to apply a new driver, let's revisit in the new
year
-- 
pw-bot: defer
