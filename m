Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797164459;
	b=3vxsoZblFJBN1v9aJFZ0WbobWfMjBgOHRRtASZnOyE7+xwyqdWdsBc/7SpgI0TL7Ukj2
	 SwGfkLWkkntu9VoNaSAXqqbOS6J+GMW73LDCHrnr/ItEgMxhz2oAdKV2CWjYoEXF5oHXM
	 tfOs4qucllHf/HCMzpODTusJu7uac2wRJoWaGgl3D4KNMjLjmEmtaug1Xnl2g73QAta7V
	 OCNrlsxwVrKTW7LWLvQxZAzc4enkdKyvpSTuyxNozqYkk4HB0hY7ff2HokST4ccNhiILf
	 iOCY65ZxOGloLhUWr5BkOTigjaV4w620+jrcmJcvcb24b3M7oElvPlzDKHZIu7ODG2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164459;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XSbfYvR7drlElcAHtKMunpYAYeAfw0AGEvIPdBZleZE=;
	b=u4+5fHKpiF5BnAHFst9HeQn5TVwE6+N/NYNjeEY7ZUGVzMRvd/9tLdqoDBymsn54ahF9
	 u8iCdGMcqlLOzA3VOogG/fr/3ATATA3kK9q6Dzg89cVQlosC5PUUhDGhezeqR2LaUJmiM
	 tAGZBdT4B/n4RC9un6Jm3Wx3qm2RH8blyVxYkdLDyG7fo9+k3+wZaj0wYMrXxzpUFuL4B
	 f/l/UR0GrsSGCYEr41kCaznQMb7mMKPc0dF/tm8NjiybNM0iRSEIweqXtWD7cRCC+A88L
	 rNGGDjFjaXiuHDyaTPYvM3oaHEH0QLFogbfexgbX6r9VUJQfrPUZAG8qyVoWbjiTWvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DG6rhOUs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D43606A327;
	Sun, 13 Dec 2026 12:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DG6rhOUs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797164458;
	b=TLwk5GLA6uTb6F62HeZ6l0Gkx9xR6RR8F1l04pQQSrYa3tvm+GTxW6wqXe4saOsCcgRx
	 1f3fAx1SwcZNhxaaEu0LfR+7W1lqWAWZYdQDvFT9xYNnKvcm3vYlCkYuV2nrIY4JOYZtw
	 AY5eSsSn6PT+pBkPIeY64ff3SWq2N895Bnmss5yQtKu/78FKgKTNnSvlnj+aUp4rFhKgN
	 3sKuz0MAf0gLrmAQhe39XBAvLSye+eiarI7btknd/8+3luTFE3oIP5oO4CMhgJQcc0JJ1
	 w+2BXrf157e4o/HTTUcATwpcc6GWr0jAprInoSioxxVbadAuBUgDt7hTQko3phWKlBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797164458;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XSbfYvR7drlElcAHtKMunpYAYeAfw0AGEvIPdBZleZE=;
	b=lfKZ/ik2arWBSIhbqE5rLU76UEPEcs++3vKTiJKVhCi9bJl+Ejh0/pykyc+nNrqujK3n
	 XsyTeIGFrF5B8HEVycPnS/WhTEzFKVzVNyxY+IfeRQ9a73xNrRVtVnbeKC1cxFwIh8UWW
	 7jO0PGjWMFbwSDVKHeOHPKFlICA3XmbfyX1UUpRDkmc8woEp7fx8CK+A+3QQ9Duh42S9i
	 xPt/y5I5A0k7Ao/GGJRxHF6LdzgEj96XkUwt7t122xmOoaSkhHjvMgtYsxXegB+v9vKo1
	 BFJCBnr3K/EQYdXT5oPEQfEiZSPzTyoRkqU51lyV1oq7PPupNxanRVwNU3ROLcS/mOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 249651F01562;
	Sun, 13 Dec 2026 12:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164458;
	bh=XSbfYvR7drlElcAHtKMunpYAYeAfw0AGEvIPdBZleZE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DG6rhOUs2X+0mOlm6y8MsoYMS3TlbPGXxc7U2nv3JNcElM9RYtgV8m3u7J6cO+A1b
	 B0E8EmZx7V0lI+SrEEz3SyVnFi0oSUm3BfXvHDYyN85rHPIFsOwqNQu4vqgNaHx4GZ
	 u+OCk/DCYJUrH1GSEwPqAdUOFirpeM5mdHpqEOh1ppXDNjyG5bHl/WnCCT9Sz9w4K7
	 0OE8sh7XvJ+sTMRYiL30WeWxqtS2h2aNQQxqUdgnEnCBm0gi72tmT5++pwQLksvUQx
	 zC1gsNEFvRpk1rMKMfaxNe3GrcTEX/8Sxf6nanKqlwFXRR2rnIg/N02lyHTZX6/JZB
	 blEtqHSZwY/2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A7DEC53489;
	Sun, 13 Dec 2026 12:20:57 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sun, 13 Dec 2026 13:20:55 +0100
Subject: [PATCH net-next v2 1/2] net: mctp: clean up mctp_dev when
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
Message-Id: <20261213-net-mctp-core-v2-1-227981335444@microsoft.com>
References: <20261213-net-mctp-core-v2-0-227981335444@microsoft.com>
In-Reply-To: <20261213-net-mctp-core-v2-0-227981335444@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Andrew Stellman <bugs@stellman-greene.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Felix Marti <felixmarti@microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797164456; l=2251;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=djCNpimGfEVwdV9tBctIiVcVvFxiqlgQVLVq0F8n1/Y=;
 b=QHF2xUX/VwJqMzfK/wFAO1BpsZu5+uSoChJ46WJtpx2xwBdSLEqM4+ElG273kUJBSrkXEppI0
 DrkIHvjublsBSoCtBN17fsmMtObBg4bA326H5ccM6I1PePWTFL1DYI4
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


