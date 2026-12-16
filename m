Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424717;
	b=D9X4oYHc3Lr0h7Xl8PVvWjDrxgwDXvLF4BzjwQmlzGCa6ORIoqsGd3H9+cv9X7H6kGqR
	 ypSj6Y020yN5MZGauN+/BWpCKN2J9zedJcvNf11xwPi9j0maKpfOeLKXRTBXyfaXWnaTZ
	 i+LEirzX6mzeHpNA+KZBno5v4T390m0zO0IQAfXyuabjI9UJKi++AUZwZRWJE1b5umUyJ
	 O3x3Gy7G5keUflhy+HmA5JYrWXuoKyhICaEIS91yFbIEpWO9NH/GDswRi7Oggx27Akw9T
	 Je9lbwn/erLGDgt76/Wut6qnRHu3krE/KZbBTXbNTmOKFivh86OdFYBCRxXa9ExJhlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424717;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mbfx7NI/jlMAZv2RMCKVUd/lSTMuoIYHS7yrDuA+lhA=;
	b=oU6JyeMZ+BVlaAPeAk1nB/pcspja0cnVkdN5FurQWp1WamsTITzeeOTBWkjpp7ZPzmNI
	 t/oprFOIo/QiPOCLUPSRc0YBxjCjf9EzzKgFS99v9HfOSsEgSAXEQqFJXYXyfmMXUIE5P
	 V91/hf+3gwlkX/ulhy2Id/0+pMvHiSTSxK2EDE7bKEOAlIcKLhT3VwwS0OOzM13jZLwyi
	 T94tB36oKy50SSA+HsRLGpQ0Gc/7QpwnOyfS0KC5jxj91PIilziC15TLJlb/hg4Pl9uAd
	 mxkOy0tPeIknZx7u3GI9Pxw6piY0KjCqfgsPIzO3G+CClXRQkd5jhD0WHqdX/pAdGjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Coe5or54;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF48606A329;
	Wed, 16 Dec 2026 12:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Coe5or54
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29CE81F00936;
	Wed, 16 Dec 2026 12:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424717;
	bh=mbfx7NI/jlMAZv2RMCKVUd/lSTMuoIYHS7yrDuA+lhA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Coe5or54fzTeRXrTvGXGbKAHPYz34vS8HehHjw50W6odOPLJPhtov0dk10/Qs3vRV
	 UJcpcMuWQqGUDC4o4PZ9UMXsUCB7kFSNQoMkedCADLpJJT7ujTL3JV3NAOAg2Nuykt
	 H/QPyRMyOZ/bNPgs1koPA/G9b2gwXWJqtZ+yGBCeentD8SkYFqOUMoYKpaRRkYbRdA
	 I3D0nqX3zHilTsPJ7NGztAjrbD8ORBJm+QY/D/OpLLcZ2sXa5SShGbyrBpRUh9O7Qx
	 yJHP5ZIezDHkZmNW29DUbRNqeUaV4QS0LCC7EtXnfLQImOHh7SPHp4R2NJgxzXGxHH
	 f/eKLC6VCQLmw==
Subject: Re: [PATCH net 4/4] net: pse-pd: pd692x0: restore the firmware state
 when prepare fails
From: netdev-bot+sashiko@kernel.org
To: github@szelinsky.de
Cc: kory.maincent@bootlin.com, o.rempel@pengutronix.de, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 12:38:36 +0000
Message-ID: <179742471675.3136.2831325888071336452@kernel.org>
In-Reply-To: <20261212203813.2704048-5-github@szelinsky.de>
References: <20261212203813.2704048-5-github@szelinsky.de>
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

- [Medium] In pd692x0_fw_prepare() (drivers/net/pse-pd/pd692x0.c), a
  failed PD692X0_MSG_DOWNLOAD_CMD exchange (pd692x0_sendrecv_msg()…

--

net: pse-pd: pd692x0: restore the firmware state when prepare fails

When sending "ENTR" or the download command fails, this patch makes
pd692x0_fw_prepare() set fw_state back to its previous value. The
firmware upload core does not call cleanup after a failed prepare, so
without this the driver stays in PD692X0_FW_PREPARE and all ops return
-EBUSY.

> diff --git a/drivers/net/pse-pd/pd692x0.c b/drivers/net/pse-pd/pd692x0.c
> index a06a038d42165..389d5241e5c6d 100644
> --- a/drivers/net/pse-pd/pd692x0.c
> +++ b/drivers/net/pse-pd/pd692x0.c

[ ... ]

> @@ -1581,7 +1583,8 @@ static enum fw_upload_err pd692x0_fw_prepare(struct fw_upload *fwl,
>  			dev_err(&client->dev,
>  				"Failed to enter programming mode (%pe)\n",
>  				ERR_PTR(ret));
> -			return FW_UPLOAD_ERR_RW_ERROR;
> +			ret = FW_UPLOAD_ERR_RW_ERROR;
> +			goto err_restore;
>  		}
>  	}

[Severity: Medium]

Can this turn normal PSE ops back on while the controller is in the
bootloader?

pd692x0_sendrecv_msg() can fail even after the controller has accepted
PD692X0_MSG_DOWNLOAD_CMD. One way this happens is the communication loss
path in pd692x0_recv_msg():

pd692x0_sendrecv_msg()
  pd692x0_send_msg()          /* DOWNLOAD_CMD */
  pd692x0_recv_msg()
    pd692x0_try_recv_msg()    /* no reply */
    pd692x0_send_msg()        /* DOWNLOAD_CMD again */
    msleep(10000);
    pd692x0_send_msg()        /* DOWNLOAD_CMD a third time */
    pd692x0_try_recv_msg()    /* no reply */
    pd692x0_reset()           /* normal-protocol PD692X0_MSG_RESET */

Another way is the driver reading the bootloader's "TPE\r\n" as a frame.
pd692x0_try_recv_msg() accepts any non-zero first byte:

	i2c_master_recv(client, (u8 *)buf, sizeof(*buf));
	if (buf->key)
		return 0;

With key 'T' and echo 'P', the echo check in pd692x0_sendrecv_msg() then
fails with -EIO, and the TPE token is gone.

In both cases err_restore now does:

	priv->fw_state = last_fw_state;

If last_fw_state was PD692X0_FW_OK, pd692x0_fw_unavailable() returns 0.
pi_enable, pi_disable, get_admin_state and the other ops then send
normal-protocol frames to a controller that may be in programming mode.
Before this patch, the stuck PREPARE state kept these ops off the device
with -EBUSY.

Those ops could then fail with -EIO, or stall for more than 10 seconds in
pd692x0_recv_msg() while holding pcdev.lock (and rtnl when called from
ethtool).

Could the restore be made conditional? For example, if the reply looks
like it came from the bootloader (buf starts with "TPE", or a short
pd692x0_fw_recv_resp() for "TPE\r\n" succeeds), the code could go to
err_out so the bootloader gets "RST". If the mode can't be determined,
keeping a blocking state such as PREPARE or BROKEN would keep the ops
disabled.

The commit message says:

    The download command error path does not reset the controller first,
    as the "TPE" timeout path does.

On the lost reply path, pd692x0_recv_msg() has already sent the download
command two more times and sent a normal-mode reset before it returns.
Could the commit message mention this as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212203813.2704048-1-github%40szelinsky.de
