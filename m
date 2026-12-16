Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414287;
	b=yhM4L+Y65ZqBtekwg6QZ1RkiCqU5yi/JwDXKkORB5omQY/fka3d7J05MMiAdseoFFKpZ
	 02U8jUBoRyNwzUWM8/EW+pBoMBCoBk25J/HgyTqbyNSyEEEdcvad/K9TG78C9tPwhtRvN
	 QLPt/xxE597Ww8MHIfoX+xzaDQfJn3u2VRhh2iXd60WBkSmTpCloAoJM/EMehZFNKGmgg
	 JU//k+uLUmdeXfmFXBAWL7DTHMlTMR+zn8J9CMI/rgalI4jh18yonj8b9w/YKdvqrYEvh
	 8jBLZAZMPqgwLJWWLp0B5jRWMi/W9uLOXsLOsbfK2K2vt6/n1bywYKC+4gpgMarhO4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414287;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JhIy9EVPeoBO3vmJwUXCDjzwos6nBjdT/S2gV7MD4XQ=;
	b=ZJbateq/t40FAE7P+F6fUERUNQ+hB9PiiqeslcF487cvIhuk10cgfBk5FIPTNJAFhFmC
	 ownLQI8wzSgcl+Bx01WyDbhnUrzwxDcznDaNcyIHs3U36EXt4ZH5KYMUE4t+7fNuZULXK
	 VsZxnlmqgU/+yUPdxQ5GkBgHQqPM7VQNkodnR2EG28YHuPD7xdVNHh327QdPOX3u5HBly
	 fBETmXU6+A0zSLD7BtFHokwpJX3uPtn+1PW4iDDRY1ewwcuaontIAF4RND+5X3Z/RPVP0
	 MHIYHKWSb+33wMtp5REuMS0zGOPOUexsJ7k1jfgCmb9da4QWBXIygA3xJr4gZxo4NMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJISvlsh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1033606A68C;
	Wed, 16 Dec 2026 09:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJISvlsh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37C5A1F01568;
	Wed, 16 Dec 2026 09:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797414287;
	bh=JhIy9EVPeoBO3vmJwUXCDjzwos6nBjdT/S2gV7MD4XQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mJISvlshV1F6Sz0a6UOkOhJjbKXbYJKxkVvTWa3TFFdQNpKNmu51Djvd4X0RKV1rr
	 3+sItg3HhQjb0b7kF/TqlcM4y8enjc6RojEWO2/je7Tfv47P6QMPdBl185KvafLZjW
	 oT8p1+TkYZbLDtA2JAbk24B4bamtD79gmOrgSX6tH9Lj7116bN0bDl1w4Ge6pUXcc+
	 yNWXgWMm+GQCqLMxJKPM6kDJzQhtZxJqUqi4MQyLxSRhW4iwGYRFt7inQUmVzR1MUa
	 3CIHwUHKHpD+jlYoyvZzo1Z4I7ZBLKwczJaKQrwTTo3kFyz8km0xjx7eTu3l7MXLK7
	 0NWYUUzqxk0mQ==
Subject: Re: [PATCH net-next V5 5/5] net/mlx5: nodnic: Add health monitoring
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, gal@nvidia.com,
 linux-kernel@vger.kernel.org, shshitrit@nvidia.com, horms@kernel.org,
 mbloch@nvidia.com, saeedm@nvidia.com, leon@kernel.org, dtatulea@nvidia.com
Date: Wed, 16 Dec 2026 09:44:45 +0000
Message-ID: <179741428574.3136.7245570161047477687@kernel.org>
In-Reply-To: <20261214094222.264902-6-tariqt@nvidia.com>
References: <20261214094222.264902-6-tariqt@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When the new health poller finds a fatal condition, it only
  latches a software flag.
- [Low] The stall detector reads a register that the driver's own NODNIC
  init-segment definition does not describe.
- [Low] mlx5_nodnic_print_health_info() in
  drivers/net/ethernet/mellanox/mlx5/nodnic/health.c dumps six dwords…
- [Low] net/mlx5: nodnic: data race on dev->state in
  mlx5_nodnic_probe_one()

--

net/mlx5: nodnic: Add health monitoring

This adds a timer that polls the firmware health buffer in the NODNIC
init segment every couple of seconds. It looks for fatal sensors, health
counter stalls and syndrome changes, and logs the health buffer when one
is found. On a fatal condition it marks the device as being in an
internal error state, and mlx5_nodnic_open_locked() then refuses to open.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c
> new file mode 100644
> index 0000000000000..a2038eea9717f
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c
> @@ -0,0 +1,303 @@

[ ... ]

> +static void mlx5_nodnic_print_health_info(struct mlx5_nodnic_core_dev *dev)
> +{

[ ... ]

> +	mlx5_nodnic_log(dev, severity,
> +			"Health issue observed, %s, severity(%d) %s:\n",
> +			mlx5_nodnic_hsynd_str(synd), severity,
> +			mlx5_nodnic_loglevel_str(severity));
> +
> +	for (i = 0; i < ARRAY_SIZE(h->assert_var); i++)
> +		mlx5_nodnic_log(dev, severity, "assert_var[%d] 0x%08x\n", i,
> +				ioread32be(h->assert_var + i));

[Severity: Low]
This loop prints six dwords as assert_var[0..5], using the full mlx5
struct health_buffer layout. The driver's own NODNIC definition marks the
first 0x100 bits of the health buffer as reserved:

drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic_ifc.h:
struct mlx5_ifc_nodnic_iseg_health_buffer_bits {
	u8 reserved_at_0[0x100];
	u8 assert_existptr[0x20];
	...

Every other field in this dump is at the same offset in both layouts.

Do these bytes hold firmware assert state in NODNIC mode? If they do,
should nodnic_ifc.h describe them? If they don't, should the dump skip
them so that reserved bytes are not shown as assert_var[]?

[ ... ]

> +static void mlx5_nodnic_poll_health(struct timer_list *t)
> +{

[ ... ]

> +	fatal_error = mlx5_nodnic_health_check_fatal_sensors(dev);
> +
> +	if (fatal_error && !health->fatal_error) {
> +		mlx5_nodnic_core_err(dev, "fatal error detected: %s (%u)\n",
> +				     mlx5_nodnic_fatal_error_str(fatal_error),
> +				     fatal_error);
> +		priv->health.fatal_error = fatal_error;
> +		WRITE_ONCE(dev->state, NODNIC_DEVICE_STATE_INTERNAL_ERROR);
> +		if (fatal_error != MLX5_NODNIC_SENSOR_PCI_COMM_ERR &&
> +		    fatal_error != MLX5_NODNIC_SENSOR_PCI_ERR)
> +			mlx5_nodnic_print_health_info(dev);
> +		return;
> +	}

[Severity: Medium]
When a fatal sensor trips, this branch sets dev->state to INTERNAL_ERROR
and returns without re-arming the timer. Is anything else meant to act on
that state?

The only place that reads it seems to be the new check in
mlx5_nodnic_open_locked():

	if (READ_ONCE(dev->state) == NODNIC_DEVICE_STATE_INTERNAL_ERROR) {
		netdev_err(netdev,
			   "Cannot open: device is in a fatal error state\n");
		return -EIO;
	}

Polling starts after register_netdev(), so the interface is usually
already open when this fires. In that case:

- the carrier stays on;
- the TX queue is not stopped and NAPI stays enabled;
- dma_en/network_en and bus mastering stay set, and the ring addresses
  are still programmed.

The driver has no ndo_tx_timeout. Would traffic just stall without any
report?

mlx5_nodnic_close_locked() and
mlx5_nodnic_remove_one()->mlx5_nodnic_dev_cleanup() do not check the
state either. They still do the VSC disable_port handshake, write
nic_interface=DISABLED, and call mlx5_nodnic_wait_fw_init(dev,
"teardown"). That call can poll for up to MLX5_NODNIC_FW_INIT_TIMEOUT_MS
(120 s). The wait was already there before this patch. Could the new
fatal state be used to skip it?

Nothing clears INTERNAL_ERROR once it is set. mlx5_nodnic_core_driver has
no .err_handler, there is no recovery work, and
mlx5_nodnic_start_health_poll() only runs at probe. After a fatal event,
ifdown/ifup keeps returning -EIO until the driver is unbound and rebound.
Is that intended?

The commit message only says "mark the device as unhealthy on fatal
conditions". Could it also say that ndo_open now fails with -EIO, that an
interface which is already open keeps running, and that the state is
permanent?

> +
> +	count = ioread32be(health->health_counter);
> +	if (count == health->prev_counter)
> +		++health->miss_counter;
> +	else
> +		health->miss_counter = 0;
> +
> +	health->prev_counter = count;
> +	if (health->miss_counter == MLX5_NODNIC_MAX_MISSES) {
> +		mlx5_nodnic_core_err(dev,
> +				     "device's health compromised - reached miss count\n");

[Severity: Low]
This patch adds the first reader of dev->state, the READ_ONCE() check
in mlx5_nodnic_open_locked(). The store to dev->state in
mlx5_nodnic_probe_one() is still a plain assignment, though, and it
only runs after register_netdev() has already published the netdev.

Once register_netdev() returns, userspace or a NETDEV_REGISTER notifier
can bring the interface up. mlx5_nodnic_open_locked() then reads
dev->state under rtnl_lock, the netdev lock and priv->state_lock. Probe
holds none of those when it writes dev->state, so the two accesses are
unsynchronized and KCSAN will report a data race here.

In that window dev->state is also still 0 from kzalloc_obj(), which is
not a valid enum mlx5_nodnic_device_state value since
NODNIC_DEVICE_STATE_UP is 1. Open only compares against
NODNIC_DEVICE_STATE_INTERNAL_ERROR, so nothing breaks today. Any
later check for NODNIC_DEVICE_STATE_UP would see a registered netdev
in an undefined state.

Could the assignment be moved before register_netdev(), so the netdev
is never visible without a valid state? If it has to stay here, should
it at least be a WRITE_ONCE() to pair with the new READ_ONCE() readers?

[Severity: Low]
mlx5_nodnic_start_health_poll() takes this register from the full mlx5
init segment layout:

	health->health_counter = &dev->iseg->health_counter;

In struct mlx5_init_seg (include/linux/mlx5/device.h) that field is at
byte offset 0x1010. The NODNIC init segment layout,
struct mlx5_ifc_nodnic_iseg_bits in nodnic_ifc.h, ends exactly at byte
0x1010 and does not define a health counter:

	struct mlx5_ifc_nodnic_iseg_health_buffer_bits health_buffer;
	u8 no_dram_nic_offset[0x20];
	u8 reserved_at_1220[0x6e60];
};

Does NODNIC firmware advance this dword? If it does not, miss_counter
reaches MLX5_NODNIC_MAX_MISSES about 6-9 seconds after probe on a healthy
device, and this error is logged. The counter stall detection described
in the commit message would also not work.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214094222.264902-1-tariqt%40nvidia.com
