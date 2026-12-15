Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301833;
	b=cOS6cZCYzfKcJgf3yLNRwAqqtwDV8etjtRfdXQizHmFxbJXoCfmBZNBYMOIjIG7HSmu3
	 st7DGoBIHvCOKf0bYBVQNjL12RYihW2U9PSaDwORLYeEntRD8YHNwyV4vcOD5hdXrzY2K
	 rAQ5bn0PVhEO2oQJAvidTahjJIC+zi25zWMV/aaI+KCZRhXxVUnY7F5HA5U/C4s5uvyyw
	 ywh2Affuo8HQrXGCVhRsU4qhwTWYck2CpTjTW5rRXiDWpdzzLJDHUQBVtW203N+wG7vAf
	 o0l3w0C4yZS7IFlN3SQ05TXfnP/+VuovXpBUxKXAxlTEV2Od+mmoKi5aw5P9PC3K/WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=DPld/gLVbhV+RdHYGj7YPxC+olkeZJAYe/paRr8F758=;
	b=KDgvdvPKETL1+Q3XMuwnlWjIK9pg4qWc1pj+/zXnbVZa00YH7E2ET8mZXhT0n4L5nThy
	 XuLuKNf9scXtMoCkloVPc3O1Erfp3qH+Bgvmux8Pu4rgZttK+WquNWx9TLz/zDZlqKHnS
	 I6LhMQH5me09js6O7UTvC1CheUK9KUMgwLB9oQHU2VJjoId3rzeelhbCaV8l+MUxO8pOA
	 xyyE0RgWaTKFlw811yaFTaVWP7hroWoslGncrlhkGPmFmKfbbWfeRMThWH4544BpDnITQ
	 2Eh3l3mWnwJA3hNVBm3xAwYEK7/GceL9hhw0g2jwkr5gMHQWijDqs20ew6IodR056Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M64kowAl;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D98606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64D98606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M64kowAl
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536778a8137so3746821cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797301831; x=1797906631; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DPld/gLVbhV+RdHYGj7YPxC+olkeZJAYe/paRr8F758=;
        b=M64kowAlb/ctVLbT11abno99b5Zm55qMZ4KhAp/YP6ZDV6HQlZHyyh2D4Psz+VO/Cx
         LZ8LCVoqTbMsau5ACEhsOPY0yKlJHPlxde+Qx7kZ68G8HxNDXMaRUSaIA3yKv2528FJL
         X4kN141/LZJEow8c+dsKtv08yvMcuHBtVtsjVTZWi1YxxMKPzd5C5T96fF232I6THfNQ
         B9PwKzs1b4i94+M00QmcI+SU57fvJz8ZghJivQdzdgbTdGqlFgbRv0aNfWJKaylv5eiJ
         FUzF448nvm4UUGEQuJrf+pyyb1ehYC725AkMfLhmUDJbVwsUqzRhTYQyOR+huaiveY7P
         1YCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301831; x=1797906631;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DPld/gLVbhV+RdHYGj7YPxC+olkeZJAYe/paRr8F758=;
        b=Aac9iLCXcOie7FN0dw3J3IvQgsWKvjz6UmPSDU+Vrmn5Ix4k3DlAo3rPNqt2GVgKKg
         rmInxcluKA1Nb6X3UU6TyvkAmqGjkupp0eO0G047pUwj4Sxzm8XRvzptTaj/+S1fDCT/
         aCeWRfzcDAuRc/dLv2qKX4JfSG5whxd0UwrN5GrSkxPmQwBDtW4+hmozGaqzwvZHNXZP
         SJbjWFEkmDc7ShOJaFOZ0WrjlfkPBePkCGIKmemaNnbmyuqg87nhkWqGY4O5AB1wmX0M
         T7p952dKAM0rN8JRqIv4vlxy5IjoTABFPyokb4t7ZCRXx/tD9EOvorQI0W7JM6J2S5cF
         HBWg==
X-Forwarded-Encrypted: i=1; AL+hErF5BFmdZyw2Qte8x7GF/8kJNdwTcxI0rMuqH1EPsi1TIAfOt6QmhLwxsw5+mASuoAisGFSwgA3B1dvacNQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vUF8EtyIQKZYGpiphiuBBo+nlezkU+tkxJVnmH4OBQ5zw0cXR
	LuQ4Izj8t3ljfrRhUvAY+yAbpML++Jxx+IFG9W24ifs+IIvAedWpPqAlbGOSgoZr/qagImJKgvn
	tzNNIUYexGQ==
X-Received: from qtcpk16-n1.prod.google.com ([2002:a05:622a:a8d0:10b0:55a:414c:b9f6])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:75ca:0:b0:55e:b02b:5aaf
 with SMTP id d75a77b69052e-55eb02b5d4cmr103654871cf.52.1797301831011; Mon, 14
 Dec 2026 18:30:31 -0800 (PST)
Date: Mon, 14 Dec 2026 21:30:30 -0500
In-Reply-To: <20261208-net-atlantic-aq113-apple-l2-filter-slots-v5-2-0eba42c741ed@jannau.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208-net-atlantic-aq113-apple-l2-filter-slots-v5-0-0eba42c741ed@jannau.net>
 <20261208-net-atlantic-aq113-apple-l2-filter-slots-v5-2-0eba42c741ed@jannau.net>
Message-ID: <willemb.1ba18a3e937e2@google.com>
Subject: Re: [PATCH v5 2/3] net: atlantic: AQC113: Limit multicast filters to
 available slots
From: Willem de Bruijn <willemb@google.com>
To: Janne Grunau <j@jannau.net>, Sukhdeep Singh <sukhdeeps@marvell.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Janne Grunau <j@jannau.net>, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Janne Grunau wrote:
> Since commit 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART,
> L2 filter slot, MAC address") hw_atl2_hw_multicast_list_set() uses L2
> filter slots based on the firmware-assigned L2 filter base index.
> On Apple silicon systems with AQC113 the firmware returns
> `l2_filters_base_index = 9` and `l2_filter_count = 29` which is
> less than AQ_HW_MULTICAST_ADDRESS_MAX (32).
> Add a new `struct aq_hw_ops` function pointer
> hw_get_multicast_address_max to query the number of available L2 filter
> slots. hw_atl_a0 and hw_atl_b0 will return AQ_HW_MULTICAST_ADDRESS_MAX
> and hw_atl2 may return a smaller value based on l2_filter_count..
> aq_nic_set_multicast_list() uses the number of available L2 filter slots
> to configure the packet filter to IFF_PROMISC and/or IFF_ALLMULTI based
> on the number of unicast and multicast addresses.
> 
> Fixes: 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter slot, MAC address")
> Cc: stable@vger.kernel.org
> Signed-off-by: Janne Grunau <j@jannau.net>
> ---
>  drivers/net/ethernet/aquantia/atlantic/aq_hw.h            |  2 ++
>  drivers/net/ethernet/aquantia/atlantic/aq_nic.c           |  9 ++++++---
>  drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c |  7 +++++++
>  drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c |  7 +++++++
>  drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c  | 11 ++++++++++-
>  5 files changed, 32 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_hw.h b/drivers/net/ethernet/aquantia/atlantic/aq_hw.h
> index 338c956ad1f7..98b37d025e67 100644
> --- a/drivers/net/ethernet/aquantia/atlantic/aq_hw.h
> +++ b/drivers/net/ethernet/aquantia/atlantic/aq_hw.h
> @@ -374,6 +374,8 @@ struct aq_hw_ops {
>  
>  	int (*hw_read_module_eeprom)(struct aq_hw_s *self, u8 dev_addr,
>  				     u8 reg_start_addr, int len, u8 *data);
> +
> +	unsigned int (*hw_get_multicast_address_max)(struct aq_hw_s *self);
>  };
>  
>  struct aq_fw_ops {
> diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_nic.c b/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
> index 42e0fe9248f2..8ef54be36037 100644
> --- a/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
> +++ b/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
> @@ -976,11 +976,14 @@ int aq_nic_set_multicast_list(struct aq_nic_s *self, struct net_device *ndev)
>  	struct aq_nic_cfg_s *cfg = &self->aq_nic_cfg;
>  	unsigned int packet_filter = ndev->flags;
>  	struct netdev_hw_addr *ha = NULL;
> +	unsigned int mc_address_max;
>  	unsigned int i = 0U;
>  	int err = 0;
>  
> +	mc_address_max = hw_ops->hw_get_multicast_address_max(self->aq_hw);
> +

Does this have to be a callback, or can this just be a branch here for the
atl2 case?

If a callback, how about accepting a NULL pointer and in that case use
AQ_HW_MULTICAST_ADDRESS_MAX?

>  	self->mc_list.count = 0;
> -	if (netdev_uc_count(ndev) > AQ_HW_MULTICAST_ADDRESS_MAX) {
> +	if (netdev_uc_count(ndev) > mc_address_max) {
>  		packet_filter |= IFF_PROMISC;
>  	} else {
>  		netdev_for_each_uc_addr(ha, ndev) {
> @@ -990,7 +993,7 @@ int aq_nic_set_multicast_list(struct aq_nic_s *self, struct net_device *ndev)
>  
>  	cfg->is_mc_list_enabled = !!(packet_filter & IFF_MULTICAST);
>  	if (cfg->is_mc_list_enabled) {
> -		if (i + netdev_mc_count(ndev) > AQ_HW_MULTICAST_ADDRESS_MAX) {
> +		if (i + netdev_mc_count(ndev) > mc_address_max) {
>  			packet_filter |= IFF_ALLMULTI;
>  		} else {
>  			netdev_for_each_mc_addr(ha, ndev) {
> @@ -1000,7 +1003,7 @@ int aq_nic_set_multicast_list(struct aq_nic_s *self, struct net_device *ndev)
>  		}
>  	}
>  
> -	if (i > 0 && i <= AQ_HW_MULTICAST_ADDRESS_MAX) {
> +	if (i > 0 && i <= mc_address_max) {
>  		self->mc_list.count = i;
>  		err = hw_ops->hw_multicast_list_set(self->aq_hw,
>  						    self->mc_list.ar,
> diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c
> index 8de2cdd09213..6bc187153a9c 100644
> --- a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c
> +++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c
> @@ -944,6 +944,11 @@ static int hw_atl_a0_hw_fl3l4_set(struct aq_hw_s *self,
>  	return aq_hw_err_from_flags(self);
>  }
>  
> +static unsigned int hw_atl_a0_get_multicast_address_max(struct aq_hw_s *self)
> +{
> +	return AQ_HW_MULTICAST_ADDRESS_MAX;
> +}
> +
>  const struct aq_hw_ops hw_atl_ops_a0 = {
>  	.hw_soft_reset        = hw_atl_utils_soft_reset,
>  	.hw_prepare           = hw_atl_utils_initfw,
> @@ -978,4 +983,6 @@ const struct aq_hw_ops hw_atl_ops_a0 = {
>  	.hw_get_regs                 = hw_atl_utils_hw_get_regs,
>  	.hw_get_hw_stats             = hw_atl_utils_get_hw_stats,
>  	.hw_get_fw_version           = hw_atl_utils_get_fw_version,
> +
> +	.hw_get_multicast_address_max = hw_atl_a0_get_multicast_address_max,
>  };
> diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
> index 6c25ad264b19..639ec472aa0d 100644
> --- a/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
> +++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c
> @@ -1777,6 +1777,11 @@ static int hw_atl_b0_read_module_eeprom(struct aq_hw_s *self, u8 dev_addr,
>  	return err;
>  }
>  
> +static unsigned int hw_atl_b0_get_multicast_address_max(struct aq_hw_s *self)
> +{
> +	return AQ_HW_MULTICAST_ADDRESS_MAX;
> +}
> +
>  const struct aq_hw_ops hw_atl_ops_b0 = {
>  	.hw_soft_reset        = hw_atl_utils_soft_reset,
>  	.hw_prepare           = hw_atl_utils_initfw,
> @@ -1836,4 +1841,6 @@ const struct aq_hw_ops hw_atl_ops_b0 = {
>  
>  	.hw_get_mac_temp         = hw_atl_b0_get_mac_temp,
>  	.hw_read_module_eeprom   = hw_atl_b0_read_module_eeprom,
> +
> +	.hw_get_multicast_address_max = hw_atl_b0_get_multicast_address_max,
>  };
> diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
> index 25dd7150aaaf..b6d16ea1e670 100644
> --- a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
> +++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c
> @@ -777,7 +777,7 @@ static int hw_atl2_hw_multicast_list_set(struct aq_hw_s *self,
>  	struct aq_nic_cfg_s *cfg = self->aq_nic_cfg;
>  	int err = 0;
>  
> -	if (count > (HW_ATL2_MAC_MAX - HW_ATL2_MAC_MIN)) {
> +	if (count > (priv->l2_filter_count - 1)) {
>  		err = -EBADRQC;
>  		goto err_exit;
>  	}
> @@ -1602,6 +1602,13 @@ static int hw_atl2_hw_vlan_ctrl(struct aq_hw_s *self, bool enable)
>  	return aq_hw_err_from_flags(self);
>  }
>  
> +static unsigned int hw_atl2_get_multicast_address_max(struct aq_hw_s *self)
> +{
> +	struct hw_atl2_priv *priv = self->priv;
> +
> +	return min(priv->l2_filter_count - 1, AQ_HW_MULTICAST_ADDRESS_MAX);
> +}
> +
>  const struct aq_hw_ops hw_atl2_ops = {
>  	.hw_soft_reset        = hw_atl2_utils_soft_reset,
>  	.hw_prepare           = hw_atl2_utils_initfw,
> @@ -1661,4 +1668,6 @@ const struct aq_hw_ops hw_atl2_ops = {
>  	.hw_get_clk_sel          = hw_atl2_hw_get_clk_sel,
>  	.extract_hwts            = NULL,
>  	.hw_extts_gpio_enable    = NULL,
> +
> +	.hw_get_multicast_address_max  = hw_atl2_get_multicast_address_max,
>  };
> 
> -- 
> 2.56.1
> 


