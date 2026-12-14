Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267193;
	b=RMjus+bYMC0KQYYLXTQteSZ7jDfTE2qiFcqxhx0JZsAoIwSpk4RVKUfFmuiqBfPhn+VC
	 LYciDxoEIuvOMRHDVueMZNXzs36gkAtNDmaE0XUCRI6FMpgoSSJcooENckKrtt6vf2Xnc
	 nI/pAC+yeEJET/pxGP+41HPQ6xPZDTi3zLpthgeTMQsGWuZzo1OHBqGsJxi8P2+VGt4QX
	 PsBBfNvKTD9YqRACIuq8loJPpaWMXHEQIP2p+LCZFrI7e9Nl2Ob8z9Gj60Pflk84l/KKB
	 SmeLTPY96/5dH7pbB67mGBQmQTZG/JunGyUCl12zrpKtKdY6xYUCCepu1Wp3Jp8s/8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267193;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WEHWzXSMKbwR2SE217vg4RP63OvEExyjHlM9gseRhRQ=;
	b=vL5Fcl50bJvIoXADHwWuMOkU/UmiC7XwGl6X95ScvtsBdoJIbXmtPqx06OnMYr/R0j7Y
	 hi9Ni56+0n9ILETmWRi1Ed5jZ9W8HSlOJfurMH2qu2pR/HkxOCuNGM20MMMKuZHsF+FHK
	 k+9m39vDrHnoSdfLydXJSWcrkGqBZ6frTN+ZeKMK11SC+hc+ehhuXxLlc0l4lerAkVv8X
	 2M2y1ByLGEx0Ngj9AM248TWRr5J3CIOMgTBuNYSDfLmErtQbm9vVZknr3IjubDfZ4A9wx
	 jCXpHUboF5ljAlhwlXR0hdT7q5VfpjTfxgR6j8ydU0/uGPB4wPOIUiA7knNfr+50UKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ozr1Aivx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97785606A329;
	Mon, 14 Dec 2026 16:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ozr1Aivx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797267193;
	b=KJRDwCHqAozquQe2RA4ehNbdoMEVni8YZ4HmNWqEogQTfIYab1/EJRkDrJ9WhsEHS/hP
	 zPv2irnO1HbjhTFGe54FeXrMLvOH1IpptUEOKJ69T/lTvuCCQmy8nAl3auGM9v9tYnFHP
	 wvblfdBHIYJE6IptitOON+XxACT/STEw7nsTuSWzOAi1h0Dke9KHGpIKgHhkP3zJYUAjh
	 lf1Wr5NbCJuA1mSO/L0G8BDxwzjYhAIoONswADz+2vWmtYrrJTWHLYKX3vZkofqzDt4oE
	 TV1bdaHtdqp8VXq5wNf70wf0h7Cih899GOSmh7PAvbuIwpUy8yzbvkc0IS2GEck5Vgg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267193;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WEHWzXSMKbwR2SE217vg4RP63OvEExyjHlM9gseRhRQ=;
	b=Lgmo8ki/jrQ+50LxOHF1iThIkgaJqGAG4+KhqVXDow+BMM6zN0glBuBk///cX5f6xqJz
	 2eT180lWyCCJXMgPvQzauA6lskg0cE05b5VLU0bYMD5zS4PmbP3jsPRlMHcWa3rjTHkwD
	 TNQX7Xr7HgGac2fdBnYlhEGYc1fmtDojmufVmFYaZ08h+2G/8x/ZIfDLozblfHOCzL1Y2
	 hYMt4p/1iU+oKZ/1ZOupLDxYmYMCRRQe1gMuAeHVCExFy00v+LG+MhfIZkpDi1DQPzKrB
	 YU89TBP3PNgdYFJCcqE/E0Q5LRxJvkkrwIq+CaLvP3Ejqp9Vl76s/3HKtvwD+nLvWaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E41761F0156E;
	Mon, 14 Dec 2026 16:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267193;
	bh=WEHWzXSMKbwR2SE217vg4RP63OvEExyjHlM9gseRhRQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ozr1Aivx19jMeXAws9fuNS+LjQ1zyrvSoamboefbqyaj8V3FcpyLXzMvU/L2ypuRe
	 x7TrLiyUeR+3lUQnmFMBQa/BDKlVXRg9GJbn8bdrmLH+kOcap1X7GHObuuutXr5eDG
	 aqxhPjDueiuiZ1aufnMLa+phcmsecrvfbmaWaMtQVDoDsuYC9eIQR9fJXNUvjkfloa
	 BpyfOub9PuLa6GY4lAuBwn4T0fCxuE/Jad7XL3ScN6k+8dj1Slmx1f2H/uquHKWgKL
	 wHnv+6O/WYp3/mxpGSLf7f0LZJmY4hYdc1ix+V8diFA7rgqrvQFSWxXOvViiG6GmXf
	 JmbboXNepo93g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 75ABC53C4F;
	Mon, 14 Dec 2026 16:53:12 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Mon, 14 Dec 2026 17:53:10 +0100
Subject: [PATCH net-next v3 1/2] net: mctp: clean up mctp_dev when
 register_netdevice() fails
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-net-mctp-core-v3-1-377c7b0b4c54@microsoft.com>
References: <20261214-net-mctp-core-v3-0-377c7b0b4c54@microsoft.com>
In-Reply-To: <20261214-net-mctp-core-v3-0-377c7b0b4c54@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Andrew Stellman <bugs@stellman-greene.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Felix Marti <felixmarti@microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797267191; l=2303;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=96A2XFSwu0TBiy1RwV5rGlKL1jZjCO/jFlIZy+eIb/E=;
 b=Wkj5+bfKTiFAWnkd7nBJ1IkFjhAEtG5NMBS0uA3u9Oohwom7gOe1F3Y4lhDhf9C0onumWxR63
 Y9UE//IKj9cD5PUs/i3Q5/qH1iWsgWt9O4LFqN4ZEawcWf3L9qT51x5
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit

From: Felix Marti <felixmarti@microsoft.com>

mctp_register_netdevice() calls mctp_add_dev() before
register_netdevice(). mctp_add_dev() allocates the struct mctp_dev,
takes a reference on the netdev and publishes dev->mctp_ptr. That state
is normally released by mctp_unregister() from the NETDEV_UNREGISTER
notifier.

register_netdevice() only sends NETDEV_UNREGISTER on failure when a
NETDEV_REGISTER notifier fails. Earlier failures, such as -EEXIST from
dev_get_valid_name(), return without it. The caller then frees the
netdev, leaking the mctp_dev and its netdev reference.

The I2C, I3C and serial drivers pass a fixed name: the I2C and I3C
drivers format it from the adapter or bus number, and the serial driver
from an allocated index. Registration therefore fails with -EEXIST when
another netdev already has that name, for example after a rename.

Call mctp_unregister() when register_netdevice() fails. It does
nothing if the notifier path has already cleared dev->mctp_ptr.

Found by an AI-assisted code audit (GitHub Copilot), which also drafted
the fix; Sashiko had already reported the same leak (Link below). The
KUnit test in the next patch passes with this change. Without it, the
test finds dev->mctp_ptr still set and the netdev refcount at 2 instead
of 1.

Fixes: 67737c457281 ("mctp: Pass flow data & flow release events to drivers")
Link: https://lore.kernel.org/r/179542769062.3135.9147379725438179456@kernel.org/
Reviewed-by: Jeremy Kerr <jk@codeconstruct.com.au>
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 net/mctp/device.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/mctp/device.c b/net/mctp/device.c
index 9f76ff092559..27067c490a56 100644
--- a/net/mctp/device.c
+++ b/net/mctp/device.c
@@ -480,6 +480,7 @@ static int mctp_register_netdevice(struct net_device *dev,
 				   enum mctp_phys_binding binding)
 {
 	struct mctp_dev *mdev;
+	int rc;
 
 	mdev = mctp_add_dev(dev);
 	if (IS_ERR(mdev))
@@ -488,7 +489,11 @@ static int mctp_register_netdevice(struct net_device *dev,
 	mdev->ops = ops;
 	mdev->binding = binding;
 
-	return register_netdevice(dev);
+	rc = register_netdevice(dev);
+	if (rc)
+		mctp_unregister(dev);
+
+	return rc;
 }
 
 int mctp_register_netdev(struct net_device *dev,

-- 
Git-157)


