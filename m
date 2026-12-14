Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227742;
	b=23urzGSSh4azr086v0/OtEo0iCOCSHsj5Xc1gCMzI8z6d7Z9t2dSNtms7XnLcPdtwU7V
	 m/Ax3OzxHHV0BQEjxM53trdkuAqyu0B+JCvE7V/QQM8ow2jBj2GxdPIG3viUdEqDaZZqw
	 NSFgk+GLLuR2n2zBfKViSQWYJPI9maEZS6GcJ05DkbcxZ9JW4QD1QWrkupw6wQe8Xfj7U
	 4LAkK3qCLumxQPG6MyX+3slvay/Bj2N4oMiodq3VLE4FXh5sfrI/Aj+KzLdte10RX8FUS
	 1QoMLgL3McpbPl9wkP52iB+Zd9MQ8Ywr4NHks3uCF5kzZON/lOiz/20xqqy1Vvd04uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227742;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=PBKC/61Guvl9MMvixRCHCXYyabdVoVHWUdDkvFrr0gI=;
	b=Q7UpgeDoCXztmMehN7VeD0xYvuWMMs0XGDexUruaiBGsa5vkgupkNY7syMFya4Rx3Z15
	 VTCE3O4rZgpZuWd4hmDIp8dh07piKAIkdFk/3lbfG5bZY3a02pHND/o0gPhLJgXUKzFPt
	 AIrSzlge0kWo1GQkIAKAccRU2zJD0M+noKLDanM6oNvEen/Ioi0qDr8xbuEtfMIbSi36B
	 RrZWE0K0G5IS8pIozQKwkIQbpkl3RJnc8q2n/P4+sSt9JHI3q2QqvI5955L7JuleCnoSl
	 LYgPzyGjw8yucWxjrlVF/3gmZTv8CRBHOH/tC99g5KTZuMdWZlh9Xfv1Y1x1Oa5fJqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b="K/AR7Gsd";
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E57606A31D;
	Mon, 14 Dec 2026 05:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=K/AR7Gsd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797227740;
	bh=PBKC/61Guvl9MMvixRCHCXYyabdVoVHWUdDkvFrr0gI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=K/AR7Gsdh36lrhr+YFNrNT66Fm1cUw71vZglYqo15ja50NKCDgQtrRtIsjeCdD2Yg
	 MPLxZzeZ48DRP0j2ONNOqUKQK1LQY/0U6ny/zPfARZCQwjjOq5NnxId0TXcqXMMo18
	 FWblIWQfs1g+szwJSdPUTW2LpvNJE80eDNX4/U0rq4wnXOLseuE0IjBA58Ir6nL3M2
	 q+qZx1xLyCXVo6KJEWYDydJOR3hxJhm2RpLjypP+YTzS97gDI9rlA7aVUDQv//ry4B
	 Y+CRN0czUAeK6+qtoxfdoveQstamY3TJ+tGqKIR64euD5ye2+4AZnsYtk/jzz60Gic
	 Mzrsg1RUsmIrA==
Received: from [192.168.12.105] (unknown [159.196.139.42])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id E378361A53;
	Mon, 14 Dec 2026 13:55:39 +0800 (AWST)
Message-ID: <70436a93978b83d12c450e6c2c01bf4a8eda7bf3.camel@codeconstruct.com.au>
Subject: Re: [PATCH net-next v2 2/3] net: mctp: i3c: don't deadlock bus
 removal against a pending TX
From: Matt Johnston <matt@codeconstruct.com.au>
To: felixmarti@microsoft.com, Jeremy Kerr <jk@codeconstruct.com.au>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet	 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni	 <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, Sam Agazaryan
 <samagazaryan@google.com>,  Frank Li <Frank.Li@nxp.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, 	linux-i3c@lists.infradead.org,
 netdev@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 13:55:39 +0800
In-Reply-To: <20261213-net-mctp-i3c-v2-2-f9e8ad8b04b0@microsoft.com>
References: <20261213-net-mctp-i3c-v2-0-f9e8ad8b04b0@microsoft.com>
	 <20261213-net-mctp-i3c-v2-2-f9e8ad8b04b0@microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-12-13 at 13:21 +0100, Felix Marti via B4 Relay wrote:
> From: Felix Marti <felixmarti@microsoft.com>
>=20
> Bus removal holds busdevs_lock while it unregisters the netdev:
>=20
>   mctp_i3c_notify_bus_remove()            /* takes busdevs_lock */
>     mctp_i3c_bus_remove()
>       mctp_unregister_netdev()
>         mctp_i3c_ndo_uninit()
>           mctp_i3c_bus_free()
>             kthread_stop(mbus->tx_thread)
>=20
> If the TX thread has just taken an skb, it calls mctp_i3c_lookup(),
> which waits for busdevs_lock. kthread_stop() then waits for the TX
> thread forever, and bus removal hangs. Module unload, which goes
> through mctp_i3c_bus_remove_all(), has the same problem.
>=20
> Since commit a7c01fa93aeb ("signal: break out of wait loops on
> kthread_stop()"), kthread_stop() makes signal_pending() true for the
> thread being stopped. Take busdevs_lock in mctp_i3c_lookup() with
> mutex_lock_interruptible() and return NULL when interrupted. The caller
> already drops the packet when the lookup fails, and the TX loop then
> sees kthread_should_stop() and exits.
>=20
> busdevs_lock is shared by all buses, so a TX thread can still wait
> while another bus is being added or removed. Cross-bus serialization
> and the locking around IBI draining are unchanged by this patch.
>=20
> The hang was found during an AI-assisted code audit (GitHub Copilot),
> which also drafted this fix and the test module used below. I
> reproduced it in QEMU (ast2600-evb, PROVE_LOCKING) with an out-of-tree
> module that registers a mock I3C controller. The module holds RTNL so
> that bus removal waits with busdevs_lock held, queues a packet, and
> then releases RTNL. Without this patch, the hung task dump shows the TX
> thread waiting for busdevs_lock and the remover waiting in
> kthread_stop() while holding that mutex and RTNL. With it, all 25
> removals completed; the module did not count how many lookups were
> interrupted.
>=20
> Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
> Signed-off-by: Felix Marti <felixmarti@microsoft.com>

Thanks.
Reviewed-by: Matt Johnston <matt@codeconstruct.com.au>

> ---
>  drivers/net/mctp/mctp-i3c.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
> index f21ef8d82c30..f2ba4217c877 100644
> --- a/drivers/net/mctp/mctp-i3c.c
> +++ b/drivers/net/mctp/mctp-i3c.c
> @@ -344,13 +344,18 @@ static void mctp_i3c_remove(struct i3c_device *i3c)
>  	mutex_unlock(&busdevs_lock);
>  }
> =20
> -/* Returns the device for an address, with mi->lock held */
> +/* Returns the device for an address, with mi->lock held.
> + * Returns NULL if no device matches, or if kthread_stop() interrupts th=
e
> + * wait for busdevs_lock. The bus removal path holds busdevs_lock while =
it
> + * stops this thread.
> + */
>  static struct mctp_i3c_device *
>  mctp_i3c_lookup(struct mctp_i3c_bus *mbus, u64 pid)
>  {
>  	struct mctp_i3c_device *mi =3D NULL, *ret =3D NULL;
> =20
> -	mutex_lock(&busdevs_lock);
> +	if (mutex_lock_interruptible(&busdevs_lock))
> +		return NULL;
>  	list_for_each_entry(mi, &mbus->devs, list)
>  		if (mi->pid =3D=3D pid) {
>  			ret =3D mi;
