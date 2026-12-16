Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414286;
	b=5QSV984zLySdaRCbm+exJx+peu0eiPZzQm/rWNNu5So+Ny0QFWe1MACEFyP3lVmQDFu1
	 KhlwHsRIW2t6s80HLT5r/Q+tkfOhti0JyKB5cm/VxjR1PP2/8mpvaPOAMfuaMyJ5ZjnlC
	 GsS0fS/yTvkuVqPDDn8z1qrTZC9Ol0Fs5mmM+hmRECti4Zw/FMuFJsiEj4wjp/X7yrySb
	 E30OyFMQqQPvJ6lQI2y7SdSiwKHwCkkBx8Tq0K4GzaAY2we95YJd8f5gM26KRMZRn1Jmu
	 N0Yakm0AeB+SZLPkiqEXUSK6x92GeV4lOcNpD/HG9kllk6OYX5egKUZ13DVKI7bfoPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414286;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NdknTW0BFKNp/F5/vJQoXzNsBYdpwuBUiw+mgtnf9DU=;
	b=YShMcl3kjhproIUro8Bxj5ctWb4F2Tp8h8+amRpzuYjclpQUh6fuKBVW0Y/Lj8RWQ06Z
	 nuv9/EWw/lYGOZu9OBFa4VjErtHDN0WVVaJzrXvftj3yyOioBoJEn7z9CPmVq5Il+Zbqz
	 ddheScJLZbeYqwyJ+SWvIxXyKF8QQeWuTGpNY8OsuJeLSZUWh7ApO9InJ2z3AiZmlzajh
	 uU0aAIr1uo0n+IN6tn6BCFv54hfvK4SQw/Wg+EWoH6ZnciGS2c+iUH9OIC0RZHdYL74wx
	 /zwSVeQulNQIXc8Nsuv0kzXcuDJZlWn6sZN8t6vlIoQ5JL0mkoUeRWXrz/VB6TJZbJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/wMb56f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0511606A32C;
	Wed, 16 Dec 2026 09:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/wMb56f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B7101F00936;
	Wed, 16 Dec 2026 09:44:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797414285;
	bh=NdknTW0BFKNp/F5/vJQoXzNsBYdpwuBUiw+mgtnf9DU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q/wMb56fLfmKcRbiegGJqvzccn8iJ6Jrjj/4ihdtp3xfvYO82H6FabnMrJ7nWc7c4
	 8xAY4pVPL0VDem8PDN240Bwe3JiFQO4E4YmoDvMw6ctv9V9+7R1gCTxS6ZGKR1aaPC
	 KBbrVaapp4PhUQmwnpTdDiz8e1dqs+sAokykH2HcVEyXjCJjppEt8zJh9CuGYyHYrz
	 r4xuRMMJBOoWN6VUZOooU6+Kv1ijMkBpaRPf+glgIRJN9Pr49c2TacYFIIc3u0LyMq
	 OsjybumUlcCR5Cyi2lER/Rgtl2sL9vnlrMSEyE+siR1t72bHvZUpl+oNh4IZ2e7z5N
	 FtEV9P0Yqtgmg==
Subject: Re: [PATCH net-next V5 3/5] net/mlx5: nodnic: Add TX/RX statistics
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, gal@nvidia.com,
 linux-kernel@vger.kernel.org, shshitrit@nvidia.com, horms@kernel.org,
 mbloch@nvidia.com, saeedm@nvidia.com, leon@kernel.org, dtatulea@nvidia.com
Date: Wed, 16 Dec 2026 09:44:44 +0000
Message-ID: <179741428408.3136.18293244547457504527@kernel.org>
In-Reply-To: <20261214094222.264902-4-tariqt@nvidia.com>
References: <20261214094222.264902-4-tariqt@nvidia.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When the device returns a send-error completion, the driver
  counts it as a successful transmit and reports nothing as an error.

--

net/mlx5: nodnic: Add TX/RX statistics

This commit adds TX and RX packet and byte counters to the nodnic driver,
plus a TX drop counter. The data path updates the counters and
ndo_get_stats64 exposes them.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
> index edb30a1b80b50..d1060d3fda63e 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
> @@ -85,10 +85,15 @@ static void mlx5_nodnic_handle_err_cqe(struct mlx5_nodnic_cq *cq,
>  
>  	if (opcode == OPCODE_CQ_SEND_ERR) {
>  		struct mlx5_nodnic_sq *sq = &priv->sq;
> -		u16 sq_pi = mlx5_nodnic_sq_get_pi(sq, wqe_counter);
> +		struct mlx5_nodnic_tx_wqe_info *wi;
> +		u16 sq_pi;
>  
> -		mlx5_nodnic_complete_send_wqe(sq, &sq->wqe_info[sq_pi],
> -					      napi_budget);
> +		sq_pi = mlx5_nodnic_sq_get_pi(sq, wqe_counter);
> +		wi = &sq->wqe_info[sq_pi];
> +
> +		mlx5_nodnic_sq_stats_inc(&priv->sq_stats, wi);

[Severity: Medium]
Should a send-error completion be counted in tx_packets and tx_bytes
here?

This branch handles OPCODE_CQ_SEND_ERR. The syndromes decoded for it
(LOCAL_LENGTH_ERR, LOCAL_PROT_ERR, WR_FLUSH_ERR and others) mean the
device did not complete the WQE.

mlx5_nodnic_handle_send_cqe() uses the same mlx5_nodnic_sq_stats_inc()
helper on the success path. The helper does:

    u64_stats_inc(&stats->packets);
    u64_stats_add(&stats->bytes, wi->num_bytes);

mlx5_nodnic_update_sq_stats() then reports these as tx_packets and
tx_bytes. Nothing ever sets tx_errors.

mlx5_nodnic_tx_build_wqe_ctrl() posts every WQE with
MLX5_NODNIC_CE_ALWAYS. Once the SQ enters the error state, each
outstanding WQE gets its own flush-error CQE.

Could one hardware failure then add up to a full ring
(MLX5_NODNIC_RING_ENTRIES) of packets and bytes to tx_packets and
tx_bytes, just as transmission stops? tx_errors would stay at 0 the
whole time.

The rtnl_link_stats64 kernel-doc in include/uapi/linux/if_link.h says
tx_packets counts packets the host successfully handed over to the
device, and tx_errors counts transmit problems. Would it fit better to
add an error counter to struct mlx5_nodnic_sq_stats and report these
completions through tx_errors?

The commit message mentions "TX drop accounting", but sq_stats.dropped
only goes up when mlx5_nodnic_tx_write_wqe() fails in
mlx5_nodnic_xmit(). On close, mlx5_nodnic_sq_free_pending() frees the
outstanding TX SKBs, and those are not counted as dropped. Is that
intended?

The later patch in this series, "net/mlx5: nodnic: Add health
monitoring", does not change this. The SEND_ERR branch still calls
mlx5_nodnic_sq_stats_inc() at the end of the series.

> +
> +		mlx5_nodnic_complete_send_wqe(sq, wi, napi_budget);
>  	} else {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214094222.264902-1-tariqt%40nvidia.com
