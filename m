Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547182;
	b=cKBigKsUug+JZxxzwMdKBGyIHy/5PyMTfxzN/dL2dUz7sxRJFZIB3WS0qykgXRCG+UiU
	 gWHrqvZCcnEs83qCMW0fv5Kqc7ye+LnT7967QOW0az4tAn/6jI8C2DSvhTRKoABqUNCg6
	 xTKzYVrakWA2D1bk+/FiNPAFyzWdoDONWlRRnLwn2Kq0BuASSi9wO33xfEDFXmpM4S15Q
	 HbdKsJV9GimasZoBOxL02cboPTtqrIqzsrOZLCmbw/4Ao4m09xPj2hn5+WQkeqyim9cMw
	 0HoS3KdBs1fu/7sJWBskxMs/6X9EfIMczPM3O6yiPc9y8KIV9T/a5XDNwCBap/upy7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547182;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LRGnG4xZSdwuQG1DET3OC+Na7nxW4k3v5fK3Wvtey8o=;
	b=hVHE3Xwy9AYtQTh0OZEYzl0WNmjQuvhLrEnG/AcOMSdDMr6esGA9VMGCqwOAi4glEr7F
	 H2O8+P8bTCh98m8CocdWxF78I41Fe9VuePAVJrDYVvmTys7ifyPtjngAJVGOo5QcyqVUx
	 QzaGxoKDdMd/dhPMwobB2E5P9wWZki9JMl/GqIHUHg0A50V4PpWGuMqiQ8llhzNKc8WpH
	 aJU3zMK9J+CupVbinic8/Mcyg7tApATK/FGRxJ8eJEoIqvao/kNIM3NBaVkCXkY6DKre9
	 C6u6sDBNRPeUfdkkGHjlZjp036d4xnhjjjNKKfCuNp3t2b0XljuX87Dzz9xcPxdEmpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTc4p6NC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03276606A335;
	Tue, 29 Dec 2026 12:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTc4p6NC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53E601F000D9;
	Tue, 29 Dec 2026 12:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547181;
	bh=LRGnG4xZSdwuQG1DET3OC+Na7nxW4k3v5fK3Wvtey8o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JTc4p6NCi+p+REci6sM5iENq/3uRE6dRknL058hu3SyVKktMHjF2BzjwaS/OmEGGA
	 Mz7np/QKuopC6svEekoGJd+HlLgW8Erry1i47KtiRCNiTYSksN8VeidPG9CimzRoJG
	 FRW7UBFRdgLX8Nmn5D4zHXx463nfCpN/zv9n2YqaNhqauc9xs4XuCg/zJ0Yy5pKVXR
	 I9w6NNtQessLK4+xf00UYV16MnzUJRZGFbYNkR3Z3o+UZR+DUzqV3QAbtgsh6zB55s
	 JWo+AmAomP5fcROiLxPQxx8bwZhduatj5WYUzbmRLJCyT1EJAVYd02ZYMwQaqhXFhS
	 eRyIsrjD5CoEg==
Subject: Re: [PATCH net v2 1/4] net: pse-pd: pd692x0: check the firmware state
 in get_pw_limit
From: netdev-bot+sashiko@kernel.org
To: github@szelinsky.de
Cc: kory.maincent@bootlin.com, o.rempel@pengutronix.de, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 12:26:20 +0000
Message-ID: <179854718083.2435140.7088393810085366674@kernel.org>
In-Reply-To: <20261226122442.3990221-2-github@szelinsky.de>
References: <20261226122442.3990221-2-github@szelinsky.de>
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

Critical: 0 · High: 0 · Medium: 1 (5) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] At this commit, the pd692x0_fw_unavailable() check added to
  pd692x0_pi_get_pw_limit() does not exclude a firmware update that…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  pd692x0_fw_prepare() sets priv->fw_state = PD692X0_FW_PREPARE and then…
- [Medium] This problem wasn't introduced by this patch, but
  pd692x0_setup_pi_matrix() calls pd692x0_save_user_byte()…
- [Medium] This problem wasn't introduced by this patch, but
  pd692x0_fw_prepare() unconditionally clears priv->cancel_request.
- [Medium] This problem wasn't introduced by this patch, but the err_out
  path of pd692x0_fw_prepare() ignores the return value of…
- [Medium] This problem wasn't introduced by this patch, but
  pd692x0_recv_msg() ends with 'return pd692x0_reset(priv)' after all…
- [Low] This problem wasn't introduced by this patch, but
  microamps_show() in drivers/regulator/core.c passes the result of…

--

net: pse-pd: pd692x0: check the firmware state in get_pw_limit

This commit adds a pd692x0_fw_unavailable() check to
pd692x0_pi_get_pw_limit(), so that reading the PI regulator's current limit
during a firmware update no longer sends a command to the controller. The
commit message notes that the check still races with the start of an update,
and that a separate commit fixes that.

> diff --git a/drivers/net/pse-pd/pd692x0.c b/drivers/net/pse-pd/pd692x0.c
> index 665c1aaea9815..f405511efd3a9 100644
> --- a/drivers/net/pse-pd/pd692x0.c
> +++ b/drivers/net/pse-pd/pd692x0.c
> @@ -1355,6 +1355,10 @@ static int pd692x0_pi_get_pw_limit(struct pse_controller_dev *pcdev,
>  	struct pd692x0_msg msg, buf = {0};
>  	int ret;
>  
> +	ret = pd692x0_fw_unavailable(priv);
> +	if (ret)
> +		return ret;
> +

[Severity: Medium]
Can a firmware update still start right after this check in
pd692x0_pi_get_pw_limit() passes?

pse_pi_get_current_limit() calls this op with pcdev->lock held, but at this
commit pd692x0_fw_prepare() in drivers/net/pse-pd/pd692x0.c changes the state
and sends the download command without that lock:

CPU0
pse_pi_get_current_limit()
  mutex_lock(&pcdev->lock)
  pd692x0_pi_get_pw_limit()
    pd692x0_fw_unavailable()      sees PD692X0_FW_OK

CPU1
fw_upload_main()
  pd692x0_fw_prepare()
    priv->fw_state = PD692X0_FW_PREPARE;
    pd692x0_sendrecv_msg()        sends PD692X0_MSG_DOWNLOAD_CMD

CPU0
    pd692x0_sendrecv_msg()        sends PD692X0_MSG_GET_PORT_PARAM

The re-sends and the reset in pd692x0_recv_msg() do not recheck fw_state, so
they can also reach the controller while it enters programming mode.

The commit message mentions this race. It is resolved later in the series by
"net: pse-pd: pd692x0: set the firmware state under the PSE lock", together
with "net: pse-pd: hold the PSE lock when a PHY gets a PI".

[Severity: Medium]
This is a pre-existing issue, but can fw_state get stuck at
PD692X0_FW_PREPARE when pd692x0_fw_prepare() in drivers/net/pse-pd/pd692x0.c
fails early?

Two error paths return directly instead of going through err_out, so
last_fw_state is never restored:

	priv->fw_state = PD692X0_FW_PREPARE;
	...
			ret = i2c_master_send(client, c, 1);
			if (ret < 0)
				return FW_UPLOAD_ERR_RW_ERROR;
	...
		ret = pd692x0_sendrecv_msg(priv, &msg, &buf);
		if (ret < 0) {
			...
			return FW_UPLOAD_ERR_RW_ERROR;
		}

The first is a failed send of an "ENTR" byte, and the second is a failed
PD692X0_MSG_DOWNLOAD_CMD exchange.

fw_upload_main() skips ops->cleanup() when prepare fails. Every PI op gated
by pd692x0_fw_unavailable(), now including pd692x0_pi_get_pw_limit(), would
then return -EBUSY although no update is running.

A previous PD692X0_FW_BROKEN state is lost as well, so a retry would send the
download command instead of "ENTR".

This is resolved later in the series by "net: pse-pd: pd692x0: restore the
firmware state when prepare fails".

[Severity: Medium]
This isn't a bug introduced by this patch, but should the err_out path of
pd692x0_fw_prepare() in drivers/net/pse-pd/pd692x0.c look at the result of
pd692x0_fw_reset()?

err_out:
	pd692x0_fw_reset(priv->client);
	priv->fw_state = last_fw_state;
	return ret;

pd692x0_fw_reset() can fail through an I2C error, the 10 second timeout, a
controller error or a status saying the firmware is not operational.

In those cases fw_state can go back to PD692X0_FW_OK while the controller is
still in programming mode. pd692x0_fw_unavailable() then lets normal protocol
messages through, and the next upload uses the download command instead of
"ENTR".

[Severity: Medium]
This is a pre-existing issue, but can pd692x0_fw_prepare() in
drivers/net/pse-pd/pd692x0.c discard a cancel request that userspace saw
succeed?

pd692x0_fw_prepare() clears the flag unconditionally:

	priv->cancel_request = false;
	last_fw_state = priv->fw_state;

cancel_store() in drivers/base/firmware_loader/sysfs_upload.c accepts a cancel
whenever progress is not FW_UPLOAD_PROG_IDLE. That includes the window after
fw_upload_start() has queued the work and before prepare runs:

fw_upload_start()
  queues the upload work

cancel_store()
  pd692x0_fw_cancel()
    priv->cancel_request = true;

fw_upload_main()
  pd692x0_fw_prepare()
    priv->cancel_request = false;

The update would then go on to erase and program the controller flash. The
flag is also written and read from these contexts with no common lock.

[Severity: Medium]
This isn't a bug introduced by this patch, but what happens in
pd692x0_setup_pi_matrix() in drivers/net/pse-pd/pd692x0.c when the driver
probes with fw_state set to PD692X0_FW_BROKEN or PD692X0_FW_NEED_UPDATE and
cfg_saved is false?

pd692x0_hw_conf_init() returns 0 without programming anything in those states:

	if (priv->fw_state != PD692X0_FW_OK &&
	    priv->fw_state != PD692X0_FW_COMPLETE)
		return 0;

pd692x0_setup_pi_matrix() then saves the user byte regardless:

		ret = pd692x0_hw_conf_init(priv);
		if (ret)
			goto err_of_managers;

		ret = pd692x0_save_user_byte(priv);
		if (ret)
			goto err_of_managers;

If the controller accepts PD692X0_MSG_SET_USER_BYTE, is a configuration that
was never written now marked as saved?

If the controller does not answer, which seems possible with broken firmware,
the error propagates through devm_pse_controller_register().
pd692x0_i2c_probe() then returns before firmware_upload_register(), so the
interface needed to recover the firmware is never registered.

[Severity: Low]
This is a pre-existing issue, but do the -EBUSY and -EOPNOTSUPP values
returned here reach userspace as a successful sysfs read?

pse_pi_get_current_limit() passes negative values through unchanged, and
microamps_show() in drivers/regulator/core.c prints whatever it gets:

	return sprintf(buf, "%d\n", _regulator_get_current_limit(rdev));

Reading /sys/class/regulator/.../microamps while fw_state is not
PD692X0_FW_OK would then return "-16" or "-95" as text. The ABI document
describes this attribute as a current limit in microamps.

The sibling microvolts_show() returns negative values as errors:

	if (uV < 0)
		return uV;

Could microamps_show() do the same?

>  	msg = pd692x0_msg_template_list[PD692X0_MSG_GET_PORT_PARAM];
>  	msg.sub[2] = id;
>  	ret = pd692x0_sendrecv_msg(priv, &msg, &buf);

[Severity: Medium]
This isn't a bug introduced by this patch, but can pd692x0_sendrecv_msg() in
drivers/net/pse-pd/pd692x0.c return 0 here when the controller never answered
the request?

After all retries fail, pd692x0_recv_msg() ends with:

	return pd692x0_reset(priv);

A successful reset is therefore reported as a successful reply, with buf still
zeroed. pd692x0_sendrecv_msg() then only compares the echo bytes:

	if (msg->echo != buf->echo) {

Each re-send takes a new echo value, and 0 is a valid one. If the third and
last transmission carries echo 0, the comparison passes and the lost request
is treated as answered.

pd692x0_pi_get_pw_limit() would then pass data[0] = 0 to
pd692x0_pi_get_pw_from_table(), which matches the class 8 entry and returns
90000 mW.

In the same situation pd692x0_pi_enable() and pd692x0_pi_disable() would
record an admin state the controller never acknowledged.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226122442.3990221-1-github%40szelinsky.de
