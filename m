Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547183;
	b=jO5NAIS+Of+7gSuR5IrmQ//xi93nttJUzAEe1W3taxCJ9P5vE9gP5UAD8e9QaKpiGoK/
	 fNXCZ1fohEx0fJlzvhp7uhXuQQlGVOf3heLgTpLqze/PXI/BaB2iSodfmlDhjNe1jtM4p
	 dULhG3KWg4Omf10SdPqoklY4zdPAwgBtmHaFBOF01uYkBUlHoK4QjZxXRFKJguuUW8p7P
	 V3U0RawNc9Y3qMgjJTA5G1NXxrSyDMnIsrD2cpFAPWKdGtVkvwvcO7ceijZSxm8Y23Agk
	 /vYi3Ews/JSOQbe49uI1XqL7NPAM5pKeM89LhiSce0btDCrr3IFGe1kc+l49HivjOUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547183;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1oxBmPjR3x/qDOhOG/vOPIlVDHF6Y0PCayTkqw2txR8=;
	b=bEJPZfl3aM89MpWhIIOR7UdaFtHaR6bhQdF64MZguPY8iQjL61Agw77NOYC3TEzBJgAY
	 TKJ9L0mpTYkaFy2MAXyB8+UQ5CQJcKdVGqCnqQPfEx3f91r7/Q4qf0odbQ5kCQ6G419fD
	 S9AR+T/laSINF5KGSLAvzRoLIXmvjZR2D1yyjgQ6J77Apn+dcHLokIjz6sJ/4NNANmiIK
	 yzEJMtAChOqaDttuI2lSH4W2E6X0Js8V1GmaI0u7r0OSP+mOlBTuZGD9RMlIMQXEoFah0
	 KAyKRG6jLrpjDuI2sXciYLei81+jiu7d8wAGR94WEVNWz4GPYJrSrcPpumXIwV3Qwng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuvJSz4E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E90606A699;
	Tue, 29 Dec 2026 12:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuvJSz4E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E64E1F000DD;
	Tue, 29 Dec 2026 12:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547182;
	bh=1oxBmPjR3x/qDOhOG/vOPIlVDHF6Y0PCayTkqw2txR8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LuvJSz4ELp9Yq22kMbP+P+JknCnNGbYO9VvpWlyFoke2lKLeM3ytMRn+idC32l7tX
	 E31OV/ukTfXOzNUoMdF5jReXC0KDnskigreL994kPMFXXZvx/X+3Byk5hR9HIybUPT
	 3EFqgNR827rFKT3vnM1k5cWEDpvym5aaAe7eAfN3JNiO4WUOKp1SNOS06VwE2Smx/s
	 +DzDjNgnkYq8zxqG2wLDNFARjgOBgoziIa7kNU39Yz3v4PEVI5ZryAbyflQ1GFBeNN
	 d64QR4TNIF9UgjOBPnsC0v7Abl2vUmnozmLZffNOXmYjVaTk0JKcJRHKteO8c72NZC
	 RJGQ/ulD4refQ==
Subject: Re: [PATCH net v2 4/4] net: pse-pd: pd692x0: restore the firmware
 state when prepare fails
From: netdev-bot+sashiko@kernel.org
To: github@szelinsky.de
Cc: kory.maincent@bootlin.com, o.rempel@pengutronix.de, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 12:26:22 +0000
Message-ID: <179854718203.2435140.11725500711962630397@kernel.org>
In-Reply-To: <20261226122442.3990221-5-github@szelinsky.de>
References: <20261226122442.3990221-5-github@szelinsky.de>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 2 (3) · Low: 1 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The commit message justifies omitting the bootloader "RST" on
  the download command error path by saying that, if the reply is lost,…
- [Low] The new error paths in pd692x0_fw_prepare() restore
  priv->fw_state at err_restore without holding priv->pcdev.lock.

Confirmed issues, not fixed yet:
- [Medium] When the download command takes effect but its report is lost
  or misread, the new `err_restore` path in pd692x0_fw_prepare() sets…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  pd692x0_fw_get_next_line() can fill all 255 bytes of the `line[]`…
- [Medium] This problem wasn't introduced by this patch, but the err_out
  path in pd692x0_fw_prepare() discards the result of pd692x0_fw_reset()…
- [Medium] This problem wasn't introduced by this patch, but
  pd692x0_sendrecv_msg() can report success for a command that never got…
- [Medium] This problem wasn't introduced by this patch, but
  pd692x0_fw_prepare() clears priv->cancel_request at the start of the…
- [Low] This problem wasn't introduced by this patch, but the "ENTR"
  error path in pd692x0_fw_prepare() returns FW_UPLOAD_ERR_RW_ERROR…
- [Low] This problem wasn't introduced by this patch, but the "ENTR" loop
  in pd692x0_fw_prepare() checks only for negative returns from…

--

net: pse-pd: pd692x0: restore the firmware state when prepare fails

This patch makes pd692x0_fw_prepare() restore the previous fw_state when
sending "ENTR" or the download command fails. Before it, those paths returned
with fw_state still set to PD692X0_FW_PREPARE, so ops kept returning -EBUSY.
A new err_restore label does the restore without sending the bootloader "RST".

> The download command error path does not send the bootloader "RST", as
> the "TPE" timeout path does, because a controller still in normal mode
> does not expect it. If the reply is lost, pd692x0_recv_msg() has already
> resent the command twice and sent a normal-mode reset.

[Severity: Medium]
Is this description accurate for every failure that reaches the new
goto err_restore after the download command in pd692x0_fw_prepare()?

If either resend fails, pd692x0_recv_msg() returns before it gets to
pd692x0_reset():

drivers/net/pse-pd/pd692x0.c:pd692x0_recv_msg() {
    ...
	ret = pd692x0_send_msg(priv, msg);
	if (ret)
		return ret;
    ...
	return pd692x0_reset(priv);
    ...
}

If a reply arrives with the wrong echo, there is no resend and no reset:

drivers/net/pse-pd/pd692x0.c:pd692x0_sendrecv_msg() {
    ...
	if (msg->echo != buf->echo) {
    ...
		return -EIO;
	}
    ...
}

The error report check just below that one also returns -EIO directly.

Could the commit message describe these paths, or could the code handle them?

> diff --git a/drivers/net/pse-pd/pd692x0.c b/drivers/net/pse-pd/pd692x0.c
> index 962e0437bc727..a1848b8229fc1 100644
> --- a/drivers/net/pse-pd/pd692x0.c
> +++ b/drivers/net/pse-pd/pd692x0.c
> @@ -1585,8 +1585,10 @@ static enum fw_upload_err pd692x0_fw_prepare(struct fw_upload *fwl,

[Severity: Medium]
This is a pre-existing issue, but can a cancel request be lost at the top of
pd692x0_fw_prepare() in drivers/net/pse-pd/pd692x0.c? The worker clears the
flag without a lock:

	priv->cancel_request = false;

fw_upload_start() moves progress out of idle and queues the work. If
cancel_store() or firmware_upload_unregister() calls pd692x0_fw_cancel()
before the worker reaches this store, the sequence would be:

fw_upload_start()
    progress = FW_UPLOAD_PROG_RECEIVING, work queued

pd692x0_fw_cancel()
    priv->cancel_request = true;

pd692x0_fw_prepare()
    priv->cancel_request = false;

The later cancel_request checks then see false. Would the flash still be
erased and programmed, with firmware_upload_unregister() waiting in
flush_work() for the whole update?

>  		c = msg;
>  		do {
>  			ret = i2c_master_send(client, c, 1);
> -			if (ret < 0)
> -				return FW_UPLOAD_ERR_RW_ERROR;
> +			if (ret < 0) {

[Severity: Low]
This isn't a bug introduced by this patch, but should the "ENTR" loop in
pd692x0_fw_prepare() (drivers/net/pse-pd/pd692x0.c) also treat a zero return
from i2c_master_send() as a failure?

i2c_transfer_buffer_flags() passes a zero from the adapter through unchanged:

	return (ret == 1) ? count : ret;

With i2c-virtio, virtio_i2c_xfer() returns the completed message count from
virtio_i2c_complete_reqs(), which is zero when the only request fails.

The loop would then go on to the next character, and the failure would only
be noticed when the "TPE\r\n" response does not arrive.

> +				ret = FW_UPLOAD_ERR_RW_ERROR;
> +				goto err_restore;
> +			}

[Severity: Low]
This is a pre-existing issue, but could this "ENTR" error path in
pd692x0_fw_prepare() (drivers/net/pse-pd/pd692x0.c) log the failure?

When i2c_master_send() returns a negative errno, the value is overwritten
here and nothing is printed. The kernel-doc in include/linux/firmware.h points
the reader to the log for this code:

 * @FW_UPLOAD_ERR_RW_ERROR: read or write to HW failed, see kernel log

The download command path in the same function returns the same code but does
call dev_err().

>  			if (*(c + 1))
>  				usleep_range(10000, 20000);
>  		} while (*(++c));
> @@ -1599,7 +1601,8 @@ static enum fw_upload_err pd692x0_fw_prepare(struct fw_upload *fwl,

[Severity: Medium]
This isn't a bug introduced by this patch, but can pd692x0_sendrecv_msg() in
drivers/net/pse-pd/pd692x0.c return success for a download command that never
got a reply, and so skip this error branch in pd692x0_fw_prepare()?

pd692x0_try_recv_msg() zeroes the reply buffer before each read. If all
receive attempts come back empty, pd692x0_recv_msg() ends with:

	return pd692x0_reset(priv);

If that reset succeeds, it returns 0 with the reply buffer still zeroed.

pd692x0_build_msg() wraps the echo counter to zero, so the last resend can
carry echo 0. In that case this check passes:

	if (msg->echo != buf->echo) {

pd692x0_fw_prepare() would then wait for "TPE\r\n" and send the bootloader
"RST" to a controller that was just reset into normal mode.

Ordinary ops such as pd692x0_pi_enable() use the same helper. Could they also
take a command as applied when it was not?

>  			dev_err(&client->dev,
>  				"Failed to enter programming mode (%pe)\n",
>  				ERR_PTR(ret));
> -			return FW_UPLOAD_ERR_RW_ERROR;
> +			ret = FW_UPLOAD_ERR_RW_ERROR;
> +			goto err_restore;

[Severity: Medium]
What happens in pd692x0_fw_prepare() (drivers/net/pse-pd/pd692x0.c) if the
download command took effect but its report was lost or misread?

The commit message says this case is not handled, but the effect on the ops
may be larger than it suggests. This path restores the old state, typically
PD692X0_FW_OK, without sending the bootloader "RST" and without checking which
mode the controller is in.

pd692x0_try_recv_msg() accepts any non-zero first byte as a reply:

	i2c_master_recv(client, (u8 *)buf, sizeof(*buf));
	if (buf->key)
		return 0;

Could the "TPE\r\n" banner itself be read as a reply here and then fail the
echo check in pd692x0_sendrecv_msg()?

Before this patch, pd692x0_fw_unavailable() returned -EBUSY in this situation
and the ops stayed away from the controller. Now it returns 0, and each op
sends normal-mode frames to the bootloader.

If the bootloader accepts those writes but does not answer, each op reaches
this in pd692x0_recv_msg():

	msleep(10000);

That sleep happens with pcdev->lock held, and with rtnl held for netdevs that
are not ops-locked. ETHTOOL_MSG_PSE_GET does not set GENL_UNS_ADMIN_PERM, so
can an unprivileged user trigger these stalls once the state is restored?

A retried upload would also send the download command again instead of "ENTR".

Would it be possible to confirm normal mode before restoring PD692X0_FW_OK, or
to keep the ops blocked in a state that still allows recovery?

>  		}
>  	}
>  
> @@ -1616,6 +1619,8 @@ static enum fw_upload_err pd692x0_fw_prepare(struct fw_upload *fwl,
>  
>  err_out:
>  	pd692x0_fw_reset(priv->client);

[Severity: Medium]
This is a pre-existing issue, but should the err_out path in
pd692x0_fw_prepare() (drivers/net/pse-pd/pd692x0.c) look at the result of
pd692x0_fw_reset() before restoring last_fw_state?

After a failed "TPE\r\n" check or a cancel, pd692x0_fw_reset() can fail to
send "RST", time out after 10 seconds, or find a controller error or
non-operational firmware:

drivers/net/pse-pd/pd692x0.c:pd692x0_fw_reset() {
    ...
	if (buf.sub[0] & 0x02) {
		dev_err(&client->dev,
			"PSE firmware error. Please update it.\n");
		return FW_UPLOAD_ERR_HW_ERROR;
	}
    ...
}

In all of these cases the driver still goes back to PD692X0_FW_OK if that was
the previous state. The next update would then send the download command
instead of "ENTR".

Probe and pd692x0_fw_cleanup() set PD692X0_FW_BROKEN in comparable
situations. fw_upload_main() does not call cleanup after a failed prepare, so
nothing corrects the state later.

> +err_restore:
> +	/* The core does not call cleanup after a failed prepare */
>  	priv->fw_state = last_fw_state;

[Severity: Low]
Should this store in pd692x0_fw_prepare() (drivers/net/pse-pd/pd692x0.c) be
done under priv->pcdev.lock?

The same function takes that lock for the matching transition:

	mutex_lock(&priv->pcdev.lock);
	last_fw_state = priv->fw_state;
	priv->fw_state = PD692X0_FW_PREPARE;
	mutex_unlock(&priv->pcdev.lock);

The PSE core also holds it when calling the ops, for example
pse_pi_enable()->pd692x0_pi_enable()->pd692x0_fw_unavailable(), which reads
fw_state.

The unlocked store was already there for err_out, but the two new failure
paths now go through it as well. If an op runs while the "ENTR" or download
command failure is being handled, the store races with that read.

On a weakly ordered CPU, could the op see PD692X0_FW_OK but still read an old
priv->msg_id?

Prepare has already dropped the lock at this point, so taking it again around
the store would not self-deadlock.

>  	return ret;
>  }

[Severity: High]
This isn't a bug introduced by this patch, but can pd692x0_fw_write_line() in
drivers/net/pse-pd/pd692x0.c read past the end of line[], the stack buffer in
pd692x0_fw_write() that is filled right after a successful prepare?

line[] is PD692X0_FW_LINE_MAX_SZ (255) bytes, and pd692x0_fw_get_next_line()
can fill all of it:

drivers/net/pse-pd/pd692x0.c:pd692x0_fw_get_next_line() {
    ...
	for (i = 0; i < line_size - 1; i++) {
		if (*data == '\r' && *(data + 1) == '\n') {
			line[i] = '\r';
			line[i + 1] = '\n';
			return i + 2;
		}
    ...
}

With 253 non-zero characters followed by CRLF, the last two bytes of line[]
hold the CRLF and there is no NUL terminator.

pd692x0_fw_write_line() then has no length bound:

	while (*line != 0) {
		ret = i2c_master_send(client, line, 1);

Would a malformed or crafted firmware image with such a line send adjacent
kernel stack bytes over I2C, until a zero byte or an I2C error is hit?

Reserving one byte for the terminator, or passing the returned length to
pd692x0_fw_write_line(), would avoid this.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226122442.3990221-1-github%40szelinsky.de
