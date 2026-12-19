Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723705;
	b=HFF47VFPOcFN32TtUjT0+TiZuDMQKpKzVh5/zwJkWMYeC/834fhlB0KYcGLZNmWKvMqi
	 5l8QrTfAvPl4Jdijr4/QtQ+BhtnWDKrXR4u28ZXtrJIOS3BzvICYOz9/Va693XBOKMsVi
	 /6Ba6OHBMTxlDs/O3yYZ9KRnplzEIt8Tm4dcAVRM/HxCj1E0QcnCSGnZWqUrdYbiAXsLn
	 RxiPAjF/qFph71Y9L4+Vc0kS7HK7J/9oOUYK/pVSZI8zknAlhgMUmzekLMQgMACx+L3ph
	 dA5Em+obNSjGVoB8SpB9tLNu5gPuPyTqC345MMy058pCSytHx63mERwr//LrKylD32w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723705;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bimkRcHhtcNfAzta3iEyCbbPKgioqqYHlMhdkqsU3ro=;
	b=vGsAlYQs74hxXtKBjlwqlNl2b/cNQeGW7tMlWvdOBsdvOX6EtEOUeFD3bZ0HKQn6pVO/
	 A6sPQE5DBHsBlUulZ439XFdkcOED9mR3n9CbbtDyhdCnWJ4KyVLw3Dz3upok+kG3GOR+d
	 kzj5d9okkEDb79bTEz9/lGCMBpcfx5mWeQsxdKH+fGuI+EmcfzNiw4/W/IvGx6AhMjzyt
	 Mn6kOoCidcdFoQ7Npr8PvIMk0pywnanUrRb+1UPbjIYS7T+ip317qbVDO7Iyoh3Ayf9H0
	 tmN0NVUIZsyaLDlLi2IilMpVsmDH29DmBbGaA7P2kbWXV6L4G04kM9sxX1TBixbtmOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jft/Iw0p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA5C606A688;
	Sat, 19 Dec 2026 23:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jft/Iw0p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4CC31F000DB;
	Sat, 19 Dec 2026 23:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797723704;
	bh=bimkRcHhtcNfAzta3iEyCbbPKgioqqYHlMhdkqsU3ro=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jft/Iw0pZno/nJAgXVg2/gPrNoEpZ8MycQcfU0Xk6YncYtZ9QSVwOYGfkNA6kfrMU
	 RFmkUX9Nq5l6lAkWNRFgZK4zk49dOqrRKNj33lVQo0zLB3DONQH2AyKQbny4UplgZ2
	 g5F0UdVkp4aBegxV3ZjiRYAzhCbCiZYpThi+qwgkDuUesgPwDk3ge/G+qOztDcxl8+
	 reaKhqqqLtFShHxAalj1d6oDTY0zsUazSkYEtEkJ/Bnqg5MdxQm2a8gc7MZaqo8DjE
	 Lo/yd8wdb+cpzhfRxFRtnCqiAOymnlauWb02O92XzhACgYhlYBrUc9o7ryHNH8Xp2/
	 nQuVS2aNtFmbQ==
Subject: Re: [PATCH net-next V6 5/5] net/mlx5: nodnic: Add health monitoring
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, gal@nvidia.com,
 linux-kernel@vger.kernel.org, shshitrit@nvidia.com, horms@kernel.org,
 mbloch@nvidia.com, saeedm@nvidia.com, leon@kernel.org, dtatulea@nvidia.com
Date: Sat, 19 Dec 2026 23:41:43 +0000
Message-ID: <179772370342.3147.6259473264835863794@kernel.org>
In-Reply-To: <20261218060445.2261979-6-tariqt@nvidia.com>
References: <20261218060445.2261979-6-tariqt@nvidia.com>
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

- [Medium] net/mlx5: nodnic: fatal sensor misses exit from NO_DRAM_NIC
  mode

--

> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c
> @@ -0,0 +1,303 @@
> +// SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB
> +// Copyright (c) 2026, NVIDIA CORPORATION & AFFILIATES. All rights reserved.
> +
> +#include <linux/kernel.h>
> +#include <linux/random.h>
> +#include <linux/timer.h>
> +#include <linux/types.h>
> +
> +#include "en.h"
> +#include "nodnic_ifc.h"
> +#include "nodnic.h"
> +
> +#define MLX5_NODNIC_HEALTH_POLL_INTERVAL_MS 2000
> +#define MLX5_NODNIC_MAX_MISSES	3
> +
> +enum nodnic_rfr_severity_bit_offsets {
> +	NODNIC_CRR_BIT_OFFSET = 0x6,
> +	NODNIC_RFR_BIT_OFFSET = 0x7,
> +};
> +
> +enum {
> +	MLX5_NODNIC_SEVERITY_MASK	= 0x7,
> +	MLX5_NODNIC_SEVERITY_VALID_MASK	= 0x8,
> +};
> +
> +enum  {
> +	MLX5_NODNIC_SENSOR_NO_ERR,
> +	MLX5_NODNIC_SENSOR_PCI_COMM_ERR,
> +	MLX5_NODNIC_SENSOR_PCI_ERR,
> +	MLX5_NODNIC_SENSOR_NIC_DISABLED,
> +	MLX5_NODNIC_SENSOR_NIC_SW_RESET,
> +	MLX5_NODNIC_SENSOR_FW_SYND_RFR,
> +};
> +
> +static unsigned long get_next_poll_jiffies(void)
> +{
> +	return jiffies + msecs_to_jiffies(MLX5_NODNIC_HEALTH_POLL_INTERVAL_MS) +
> +	       get_random_u32_below(HZ);
> +}
> +
> +static bool sensor_pci_not_working(struct mlx5_nodnic_health *health)
> +{
> +	struct health_buffer __iomem *h = health->health;
> +
> +	return (ioread32be(&h->fw_ver) == 0xffffffff);
> +}
> +
> +static u8 mlx5_nodnic_get_nic_state(struct mlx5_nodnic_core_dev *dev)
> +{
> +	return (ioread32be(&dev->iseg->cmdq_addr_l_sz) >> 8) & 7;
> +}
> +
> +static int mlx5_nodnic_health_get_rfr(u8 rfr_severity)
> +{
> +	return rfr_severity >> NODNIC_RFR_BIT_OFFSET;
> +}
> +
> +static bool sensor_fw_synd_rfr(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_health *health = &dev->priv->health;
> +	struct health_buffer __iomem *h = health->health;
> +	u8 synd = ioread8(&h->synd);
> +	u8 rfr;
> +
> +	rfr = mlx5_nodnic_health_get_rfr(ioread8(&h->rfr_severity));
> +
> +	if (rfr && synd)
> +		mlx5_nodnic_core_dbg(dev, "FW requests reset, synd: %d\n",
> +				     synd);
> +
> +	return rfr && synd;
> +}
> +
> +static
> +u32 mlx5_nodnic_health_check_fatal_sensors(struct mlx5_nodnic_core_dev *dev)
> +{
> +	u32 nic_state;
> +
> +	if (pci_channel_offline(dev->pdev))
> +		return MLX5_NODNIC_SENSOR_PCI_ERR;
> +	if (sensor_pci_not_working(&dev->priv->health))
> +		return MLX5_NODNIC_SENSOR_PCI_COMM_ERR;
> +
> +	nic_state = mlx5_nodnic_get_nic_state(dev);
> +	if (nic_state == MLX5_NODNIC_ISEG_NIC_INTERFACE_DISABLED)
> +		return MLX5_NODNIC_SENSOR_NIC_DISABLED;
> +	if (nic_state == MLX5_NODNIC_ISEG_NIC_INTERFACE_SW_RESET)
> +		return MLX5_NODNIC_SENSOR_NIC_SW_RESET;
> +
> +	if (sensor_fw_synd_rfr(dev))
> +		return MLX5_NODNIC_SENSOR_FW_SYND_RFR;
> +
> +	return MLX5_NODNIC_SENSOR_NO_ERR;
> +}
> +
> +static const char *mlx5_nodnic_fatal_error_str(u32 err)
> +{
> +	switch (err) {
> +	case MLX5_NODNIC_SENSOR_PCI_COMM_ERR: return "PCI communication error";
> +	case MLX5_NODNIC_SENSOR_PCI_ERR:      return "PCI error";
> +	case MLX5_NODNIC_SENSOR_NIC_DISABLED: return "NIC disabled";
> +	case MLX5_NODNIC_SENSOR_NIC_SW_RESET: return "NIC SW reset";
> +	case MLX5_NODNIC_SENSOR_FW_SYND_RFR:  return "FW synd RFR";
> +	default:                       return "unknown";
> +	}
> +}
> +
> +static int mlx5_nodnic_health_get_crr(u8 rfr_severity)
> +{
> +	return (rfr_severity >> NODNIC_CRR_BIT_OFFSET) & 0x01;
> +}
> +
> +static int mlx5_nodnic_health_get_severity(u8 rfr_severity)
> +{
> +	return rfr_severity & MLX5_NODNIC_SEVERITY_VALID_MASK ?
> +	       rfr_severity & MLX5_NODNIC_SEVERITY_MASK : LOGLEVEL_ERR;
> +}
> +
> +/* Syndrome values from health buffer (same as mlx5_ifc.h) */
> +static const char *mlx5_nodnic_hsynd_str(u8 synd)
> +{
> +	switch (synd) {
> +	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_FW_INTERNAL_ERR:
> +		return "firmware internal error";
> +	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_DEAD_IRISC:
> +		return "irisc not responding";
> +	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_HW_FATAL_ERR:
> +		return "unrecoverable hardware error";
> +	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_FW_CRC_ERR:
> +		return "firmware CRC error";
> +	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_ICM_FETCH_PCI_ERR:
> +		return "ICM fetch PCI error";
> +	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_ICM_PAGE_ERR:
> +		return "HW fatal error";
> +	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_ASYNCHRONOUS_EQ_BUF_OVERRUN:
> +		return "async EQ buffer overrun";
> +	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_EQ_IN_ERR:
> +		return "EQ error";
> +	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_EQ_INV:
> +		return "Invalid EQ referenced";
> +	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_FFSER_ERR:
> +		return "FFSER error";
> +	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_HIGH_TEMP_ERR:
> +		return "High temperature";
> +	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_ICM_PCI_POISONED_ERR:
> +		return "ICM fetch PCI data poisoned error";
> +	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_TRUST_LOCKDOWN_ERR:
> +		return "Trust lockdown error";
> +	default:
> +		return "unrecognized error";
> +	}
> +}
> +
> +static const char *mlx5_nodnic_loglevel_str(int level)
> +{
> +	switch (level) {
> +	case LOGLEVEL_EMERG:
> +		return "EMERGENCY";
> +	case LOGLEVEL_ALERT:
> +		return "ALERT";
> +	case LOGLEVEL_CRIT:
> +		return "CRITICAL";
> +	case LOGLEVEL_ERR:
> +		return "ERROR";
> +	case LOGLEVEL_WARNING:
> +		return "WARNING";
> +	case LOGLEVEL_NOTICE:
> +		return "NOTICE";
> +	case LOGLEVEL_INFO:
> +		return "INFO";
> +	case LOGLEVEL_DEBUG:
> +		return "DEBUG";
> +	}
> +	return "Unknown log level";
> +}
> +
> +static void mlx5_nodnic_print_health_info(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_health *health = &dev->priv->health;
> +	struct health_buffer __iomem *h = health->health;
> +	u8 synd = ioread8(&h->synd);
> +	u8 rfr_severity;
> +	int severity;
> +	int i;
> +
> +	if (!synd)
> +		return;
> +
> +	if (sensor_pci_not_working(&dev->priv->health)) {
> +		mlx5_nodnic_core_err(dev, "PCI slot is unavailable\n");
> +		return;
> +	}
> +
> +	rfr_severity = ioread8(&h->rfr_severity);
> +	severity = mlx5_nodnic_health_get_severity(rfr_severity);
> +
> +	mlx5_nodnic_log(dev, severity,
> +			"Health issue observed, %s, severity(%d) %s:\n",
> +			mlx5_nodnic_hsynd_str(synd), severity,
> +			mlx5_nodnic_loglevel_str(severity));
> +
> +	for (i = 0; i < ARRAY_SIZE(h->assert_var); i++)
> +		mlx5_nodnic_log(dev, severity, "assert_var[%d] 0x%08x\n", i,
> +				ioread32be(h->assert_var + i));
> +
> +	mlx5_nodnic_log(dev, severity, "assert_exit_ptr 0x%08x\n",
> +			ioread32be(&h->assert_exit_ptr));
> +	mlx5_nodnic_log(dev, severity, "assert_callra 0x%08x\n",
> +			ioread32be(&h->assert_callra));
> +	mlx5_nodnic_log(dev, severity, "raw fw_ver 0x%08x\n",
> +			ioread32be(&h->fw_ver));
> +	mlx5_nodnic_log(dev, severity, "time %u\n", ioread32be(&h->time));
> +	mlx5_nodnic_log(dev, severity, "hw_id 0x%08x\n",
> +			ioread32be(&h->hw_id));
> +	mlx5_nodnic_log(dev, severity, "rfr %d\n",
> +			mlx5_nodnic_health_get_rfr(rfr_severity));
> +	mlx5_nodnic_log(dev, severity, "crr %d\n",
> +			mlx5_nodnic_health_get_crr(rfr_severity));
> +	mlx5_nodnic_log(dev, severity, "severity %d (%s)\n", severity,
> +			mlx5_nodnic_loglevel_str(severity));
> +	mlx5_nodnic_log(dev, severity, "irisc_index %d\n",
> +			ioread8(&h->irisc_index));
> +	mlx5_nodnic_log(dev, severity, "synd 0x%x: %s\n", synd,
> +			mlx5_nodnic_hsynd_str(synd));
> +	mlx5_nodnic_log(dev, severity, "ext_synd 0x%04x\n",
> +			ioread16be(&h->ext_synd));
> +
> +	if (mlx5_nodnic_health_get_crr(rfr_severity))
> +		mlx5_nodnic_core_warn(dev, "Cold reset is required\n");
> +}
> +
> +static void mlx5_nodnic_poll_health(struct timer_list *t)
> +{
> +	struct mlx5_nodnic_priv *priv = timer_container_of(priv, t,
> +							   health.timer);
> +	struct mlx5_nodnic_core_dev *dev = priv->core_dev;
> +	struct mlx5_nodnic_health *health = &priv->health;
> +	struct health_buffer __iomem *h = health->health;
> +	u32 fatal_error, count;
> +	u8 prev_synd;
> +
> +	if (READ_ONCE(dev->state) == NODNIC_DEVICE_STATE_INTERNAL_ERROR)
> +		return;
> +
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
> +		health->synd = ioread8(&h->synd);
> +		mlx5_nodnic_print_health_info(dev);
> +	}
> +
> +	prev_synd = health->synd;
> +	health->synd = ioread8(&h->synd);
> +	if (health->synd && health->synd != prev_synd)
> +		mlx5_nodnic_print_health_info(dev);
> +
> +	mod_timer(&health->timer, get_next_poll_jiffies());
> +}
> +
> +void mlx5_nodnic_start_health_poll(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_health *health = &dev->priv->health;
> +
> +	timer_setup(&health->timer, mlx5_nodnic_poll_health, 0);
> +	health->fatal_error = MLX5_NODNIC_SENSOR_NO_ERR;
> +	health->miss_counter = 0;
> +	health->prev_counter = 0;
> +	health->synd = 0;
> +	health->health = &dev->iseg->health;
> +	health->health_counter = &dev->iseg->health_counter;
> +
> +	health->timer.expires = jiffies +
> +			msecs_to_jiffies(MLX5_NODNIC_HEALTH_POLL_INTERVAL_MS);
> +	add_timer(&health->timer);
> +}
> +
> +void mlx5_nodnic_stop_health_poll(struct mlx5_nodnic_core_dev *dev)
> +{
> +	struct mlx5_nodnic_health *health = &dev->priv->health;
> +
> +	timer_delete_sync(&health->timer);
> +}

[Severity: Medium]
mlx5_nodnic_health_check_fatal_sensors() carries over the nic_state
checks from mlx5_health_check_fatal_sensors() in mlx5_core. The
expected running state is different here, though.

mlx5_core runs in FULL_DRIVER (0), so there only DISABLED and
SW_RESET indicate trouble. This driver switches the device to
NO_DRAM_NIC (2) through mlx5_nodnic_set_nic_interface() in
mlx5_nodnic_dev_init(). The health timer only runs between probe and
remove, so NO_DRAM_NIC is the only valid value while polling.

The function can be reset behind the driver's back, for example by an
FLR through the sysfs reset attribute. There are no reset_prepare or
reset_done handlers to catch that. If nic_interface then comes back as
FULL_DRIVER or some other value, the rings, working buffer and port
setup are gone, but this check still returns
MLX5_NODNIC_SENSOR_NO_ERR. As a result:

  - nothing is logged,
  - dev->state never moves to NODNIC_DEVICE_STATE_INTERNAL_ERROR,
  - mlx5_nodnic_open_locked() goes ahead instead of failing with -EIO.

Should any nic_state other than
MLX5_NODNIC_ISEG_NIC_INTERFACE_NO_DRAM_NIC be treated as fatal here?
Or does the firmware guarantee that a reset always lands in DISABLED
or SW_RESET?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218060445.2261979-1-tariqt%40nvidia.com
