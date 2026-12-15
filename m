Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326777;
	b=UtTmuhGa5jxanhGks544bQ1gR3HN/T7Tro8L5vypUvdZdCMsoQHj9w9n1A3lkU9oASqn
	 N/XU1prntWjnQ533LdnuWFfAluHkAysPzXKjRXrIFKOE1UxneQHa3aOLgydTCIOuuY7xT
	 9Z+vuESHssmtxQ4Et5IGLfzr4jMWxokarWUPR1jedmImoY9YxiI+r+IzLBh5f9lErf9CZ
	 UeRt/vWND5QFZPof9RHnA6WnDQm317zWjLY7mBMhcfpkYkyP2C351l164S1vH/3kWMZRE
	 /qDmj/Y2LAkFNqyLLarhINJLTQ1p/h4SwN9zkkoRv9CblluI9xLr2TDOu8C4/mgYjdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326777;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S9tiklkGZAmm6w4NLesjUXGKcHD9IgM84QVlc37H1w4=;
	b=P6Oe63mJte5Cm8w5LxR1dsdZgL4rbXBgFgoA7UgCuLED+3pYFdhv4t6gxZnMQhA/U7uV
	 wozkezyaqmTWwxnsC2lAa+EThb7kQQD8a0IHJB3OyAMTJ7bMlU209OvRQN9UtT4iA+aau
	 rfpcW62E96oKNst6UOA4eDq9eadNZlpf7XAOT+NHx6jSfE5I4+tRDSLym4aSlxWe3fU7H
	 HucYVFKtUFsy/A2YQqmRbsuTR/hxycAj9Ai7AWumycWmrzSTn9+Y6wwZoWcMoDteugSDH
	 nwXmwlGE4JL4JPoZ2f+ePfrP7omAiNr/+f25/4hHaFgyK9fmajB1eHQ9TFoUVtHpFYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcT7c1w5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D978606A33B;
	Tue, 15 Dec 2026 09:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcT7c1w5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F09D1F00936;
	Tue, 15 Dec 2026 09:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326777;
	bh=S9tiklkGZAmm6w4NLesjUXGKcHD9IgM84QVlc37H1w4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KcT7c1w5dI8wipHrYUbLyX9OKfcsVDB/R6eT/gGvgovaUQa3JCU+Mbn6SBvhv3YWL
	 Xz4eMszlqtLC1FzwGb0fMOwOvQR74vxn8CqOI1IMDKkQD4Xpy6c95hLIrfZ8vfWaiH
	 PIIr++QiO6R1SDtmV6VZoBdegqSh16AWAVYVji6lnqX6a7vlalpz1N7eCKfGIAWRou
	 W1y48muA0gy+gqmVHz7VocfGdBn1iAvt3g/GdpdHFnd05On4j4my1H0vnlz2Y8FXu2
	 WRpFQioIEKxmIyk8/MZXhSHCk7ZtYSb1eFCLNVLmvvZPXO1YiU4mj2eUiy2eLQzenV
	 mjqawGXV13I7Q==
Subject: Re: [PATCH net-next v21 4/4] hinic3: Add ethtool pause param ops
From: netdev-bot+sashiko@kernel.org
To: gongfan1@huawei.com
Cc: wudi234@huawei.com, tengpeisen@huawei.com, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, andrew+netdev@lunn.ch, ioana.ciornei@nxp.com,
 maxime.chevallier@bootlin.com, mohsin.bashr@gmail.com,
 dimitri.daskalakis1@gmail.com, hramamurthy@google.com,
 larysa.zaremba@intel.com, vadim.fedorenko@linux.dev,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 zhoushuai28@huawei.com, wulike1@huawei.com
Date: Tue, 15 Dec 2026 09:26:15 +0000
Message-ID: <179732677557.3136.1888709731342573957@kernel.org>
In-Reply-To: <374e19dec39adf7cb9674a5bd213bef3c03998c7.1796977631.git.gongfan1@huawei.com>
References: <374e19dec39adf7cb9674a5bd213bef3c03998c7.1796977631.git.gongfan1@huawei.com>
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

Critical: 0 · High: 0 · Medium: 4 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] hinic3_cfg_hw_pause()
  (drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.c:719-723) now…
- [Medium] hinic3_get_pauseparam() (hinic3_ethtool.c:823-834) queries
  firmware successfully, but when the result has auto_neg == 0 it throws…
- [Medium] The getter and setter use different sources for pause autoneg.
- [Medium] After the first successful hinic3_set_pauseparam(),
  nic_cfg.pause_set stays true for good.

--

hinic3: Add ethtool pause param ops

This adds .get_pauseparam and .set_pauseparam callbacks to hinic3. They
cache the last configured pause state in struct hinic3_nic_cfg under a
new cfg_mutex. The patch also changes hinic3_cfg_hw_pause() to pass
mailbox errors through and to report a non-zero firmware status as -EIO.

> diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c b/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
> index 7d877eedb5569..6cfab7096b81b 100644
> --- a/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
> +++ b/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
> @@ -812,6 +812,75 @@ static void hinic3_get_pause_stats(struct net_device *netdev,

[ ... ]

> +static void hinic3_get_pauseparam(struct net_device *netdev,
> +				  struct ethtool_pauseparam *pause)
> +{
> +	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
> +	struct hinic3_nic_pause_config nic_pause = {};
> +	int err;
> +
> +	mutex_lock(&nic_dev->nic_cfg.cfg_mutex);
> +	err = hinic3_get_pause_info(nic_dev, &nic_pause);
> +	if (!err) {
> +		if (nic_dev->nic_cfg.pause_set || !nic_pause.auto_neg) {
> +			pause->autoneg  = !!nic_dev->nic_cfg.nic_pause.auto_neg;
> +			pause->rx_pause = nic_dev->nic_cfg.nic_pause.rx_pause;
> +			pause->tx_pause = nic_dev->nic_cfg.nic_pause.tx_pause;

[Severity: Medium]
Suppose pause_set is false and firmware reports auto_neg == 0. This branch
then drops the rx/tx values that hinic3_get_pause_info() just returned and
reports nic_cfg.nic_pause instead. Is that intended?

The cache is only refreshed in the else branch below and once in
hinic3_sw_init(). The commit message says the cache stays zeroed if the
hinic3_sw_init() query fails. Say firmware is at auto_neg=0, rx=1, tx=1.
Would ethtool -a then keep reporting autoneg off, rx off, tx off?
Meanwhile hinic3_get_link_pause_settings() reads firmware directly and
advertises MODE_Pause.

This also affects partial sets, because ethnl_set_pause() starts from the
getter's output:

net/ethtool/pause.c:ethnl_set_pause() {
	dev->ethtool_ops->get_pauseparam(dev, &params);

	ethnl_update_bool32(&params.autoneg, tb[ETHTOOL_A_PAUSE_AUTONEG], &mod);
	ethnl_update_bool32(&params.rx_pause, tb[ETHTOOL_A_PAUSE_RX], &mod);
	ethnl_update_bool32(&params.tx_pause, tb[ETHTOOL_A_PAUSE_TX], &mod);
	...
}

With link autoneg off, "ethtool -A dev rx on" would build {autoneg=0,
rx=1, tx=0}. hinic3_set_pauseparam() would then write tx_pause=0 to
firmware, even though tx was never touched.

Doesn't that conflict with the commit message's goal that a partial
"ethtool -A" does not write a firmware value for the unchanged direction?

This getter logic looks like it came from the hinic driver. There,
hinic_refresh_nic_cfg() writes the cache back to hardware on link-up.
hinic3 has nothing like that, so nothing keeps the cache and hardware in
sync.

[Severity: Medium]
After the first successful hinic3_set_pauseparam(), pause_set stays true.
>From then on this getter throws away the firmware result and reports the
cache. Does anything in hinic3 ever write nic_cfg.nic_pause back to
firmware?

In the hinic driver, link_status_event_handler() calls
hinic_refresh_nic_cfg() on every link-up:

drivers/net/ethernet/huawei/hinic/hinic_main.c:hinic_refresh_nic_cfg() {
	...
	mutex_lock(&nic_cfg->cfg_mutex);
	if (nic_cfg->pause_set || !port_cap.autoneg_state) {
		nic_cfg->auto_neg = port_cap.autoneg_state;
		pause_info.auto_neg = nic_cfg->auto_neg;
		pause_info.rx_pause = nic_cfg->rx_pause;
		pause_info.tx_pause = nic_cfg->tx_pause;
		hinic_set_hw_pause_info(nic_dev->hwdev, &pause_info);
	}
	mutex_unlock(&nic_cfg->cfg_mutex);
}

In hinic3, hinic3_link_status_change() only toggles the carrier. This
assumes hinic3 firmware behaves like the hinic firmware, which I haven't
confirmed. If the firmware or MAC reverts the pause configuration after a
link flap or firmware recovery, would ethtool -a report settings the
hardware is no longer using?

This path also reports the cached autoneg, not the current state. If link
autoneg changes after a set, would every partial netlink "ethtool -A" be
rejected with -EOPNOTSUPP by the link_autoneg check in
hinic3_set_pauseparam()?

> +		} else {
> +			nic_dev->nic_cfg.nic_pause = nic_pause;
> +			pause->autoneg  = !!nic_pause.auto_neg;
> +			pause->rx_pause = nic_pause.rx_pause;
> +			pause->tx_pause = nic_pause.tx_pause;
> +		}

[ ... ]

> +static int hinic3_set_pauseparam(struct net_device *netdev,
> +				 struct ethtool_pauseparam *pause)
> +{

[ ... ]

> +	err = hinic3_get_port_info(nic_dev->hwdev, &port_info);
> +	if (err)
> +		goto out_unlock;
> +
> +	link_autoneg = port_info.autoneg_state == PORT_CFG_AN_ON;
> +	/* Pause autoneg follows the link autoneg state.  Reject an
> +	 * explicit mismatch instead of silently ignoring it.
> +	 */
> +	if (!!pause->autoneg != link_autoneg) {
> +		err = -EOPNOTSUPP;
> +		goto out_unlock;
> +	}

[Severity: Medium]
The getter takes autoneg from the L2NIC pause config. That is either the
firmware auto_neg from L2NIC_CMD_CFG_PAUSE_INFO or the cached
nic_cfg.nic_pause.auto_neg. This check compares against
port_info.autoneg_state from MAG_CMD_GET_PORT_INFO instead. Can these two
sources disagree?

Both ethnl_set_pause() and the GPAUSE/SPAUSE ioctl sequence fill
unspecified fields from the getter's output. If the sources disagree,
"ethtool -A dev rx off" would fail with -EOPNOTSUPP even though autoneg
was never asked to change. That rejection would not be an explicit
mismatch, which is what the comment above describes.

There are two ways this could happen:

- Before any set, firmware pause auto_neg differs from the link an_en.
  The hinic driver syncs these explicitly in hinic_refresh_nic_cfg().
- After a set, link autoneg changes while the getter keeps reporting the
  cached autoneg because pause_set is true.

> +
> +	nic_pause.auto_neg = link_autoneg;
> +	err = hinic3_set_pause_info(nic_dev, &nic_pause);

[ ... ]

> diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.c b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.c
> index e4a3fa6fb8db4..27ee7eee25619 100644
> --- a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.c
> +++ b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.c
> @@ -716,11 +716,17 @@ static int hinic3_cfg_hw_pause(struct hinic3_hwdev *hwdev, u8 opcode,
>  	err = hinic3_send_mbox_to_mgmt(hwdev, MGMT_MOD_L2NIC,
>  				       L2NIC_CMD_CFG_PAUSE_INFO, &msg_params);
>  
> -	if (err || pause_info.msg_head.status) {
> +	if (err) {
>  		dev_err(hwdev->dev, "Failed to %s pause info, err: %d, status: 0x%x\n",
>  			opcode == MGMT_MSG_CMD_OP_SET ? "set" : "get",
>  			err, pause_info.msg_head.status);
> -		return -EFAULT;
> +		return err;

[Severity: Medium]
Can err be positive here? hinic3_send_mbox_to_mgmt() does this:

drivers/net/ethernet/huawei/hinic3/hinic3_mbox.c:hinic3_send_mbox_to_mgmt() {
	...
	if (msg_desc->msg_info.status) {
		err = msg_desc->msg_info.status;
		goto err_send;
	}
	...
}

Here status is the u8 STATUS field from the firmware mailbox header. The
old code turned this into -EFAULT. Now the positive value is passed
through to callers.

In hinic3_set_pauseparam(), a positive err skips the cache update and is
returned to ethnl_set_pause(), which does:

	ret = dev->ethtool_ops->set_pauseparam(dev, &params);
	return ret < 0 ? ret : 1;

Would a firmware rejection then be reported to userspace as success, along
with a pause notification?

The existing call chain is also affected:

hinic3_get_link_ksettings()
  hinic3_get_link_settings()
    hinic3_get_link_pause_settings()

hinic3_get_link_ksettings() returns early on a non-zero err, before it
copies the link modes and fills base->autoneg/speed/duplex/port. The
ethtool core only treats negative returns as failure. Would "ethtool dev"
then get zeroed link settings with a success status?

The commit message says "Mailbox errors are propagated and a non-zero
firmware status is reported as -EIO". Only msg_head.status is converted,
though.

Would "return err < 0 ? err : -EIO;" here, or mapping a positive status to
a negative errno inside hinic3_send_mbox_to_mgmt(), match that
description?

> +	}
> +	if (pause_info.msg_head.status) {
> +		dev_err(hwdev->dev, "Failed to %s pause info, err: %d, status: 0x%x\n",
> +			opcode == MGMT_MSG_CMD_OP_SET ? "set" : "get",
> +			err, pause_info.msg_head.status);
> +		return -EIO;
>  	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796977631.git.gongfan1%40huawei.com
