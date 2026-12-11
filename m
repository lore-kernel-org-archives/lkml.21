Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988984;
	b=e5MeJEwRYr9wIlgxW9ZwDAW9MWmwsTdIhvjJglnfu9WSFTvLBw//hB+EcYxEnkR62wJ5
	 pgmi8mtWF8fbLrH/ahf6bQcNW6OAmztgjLEvMwQrS9AT8iQWUVNH8uMR+r516FQEZk4jy
	 qIG0GPNf7nUJl829QXkiG/nIBjZVZdVgI6O26k3aQQHRYh9wypJotBF/p9vk8asyK4dh/
	 0kUdNy6YKrXTcXhEjW5Vp3WH5QDGhbK0hFTemQFLBmI9mCWJsLdzlsglzZyzPGC9Gcgsx
	 Golu3OpMKoq6F9pADvBZUeVb43F4f9PdSandSbU0+l9Skf0biTjZS1gKPhXp+fJVsWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vhg5cOrIosM2jemY9PifdYFllpwfkFwtWqw/E4enNjk=;
	b=d3l/B/K3lrD0Rejm3Ue6T2Z792dYx1uX5MehO/DUc3waNKzUKZNWX+hw131kALjbrnhW
	 NEWZ1eLyA4hvHdOWv/dBWL4813oBTR782ZsxLdXDJ8+uCT9IVDCCtJitD4Ws5MUePFTZM
	 2ia5IpYLbgc2X7yO65qeD7ewU1/se3ggG0KF939QX4CcWp7SRGR5HFRWwpvfuRwReMgKe
	 ZX6DUCesxIuUejxHUjSaAv2PhMr1A5VwsYlBCW+ik51CDdUdqPFXgUHMDTgijd14vqgr5
	 Qk5EFoedorxgBMjSWRAJs8HMwF3uUKeG5IHes3vbF6jhdhNtJbLGH/9X+ryaJdbTwZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EN40yQfX;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD997606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD997606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EN40yQfX
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc29f6040eso4090905e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796988982; x=1797593782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vhg5cOrIosM2jemY9PifdYFllpwfkFwtWqw/E4enNjk=;
        b=EN40yQfXAIjNqdSgg5cl/7yRxnqxFK7zkTFD16tEol+rJUfvQKZv6WKHUw3CxNQkkp
         pIgGfE2na8+gIQTlUdWie3dptKLO20q5U4bQUbrGffJDIskSJWYpQHoeBhlg3G8PZr6s
         XSjwLzCzUTWna/qJzL5kioFcis/YEHFo+6zxFuTy+r6cmFxjn+cREKEjgtFzWB4HRIoo
         D3DfDr6di0ZKZ7tzCd4ijhniRyuh8yKd/dPGeTo6H7m0Ydwf5j3klNGYfNgaYXr4B4mB
         udvv9KGmv13mUCcIHLH8E4/vGb1Tr3pQFNIXu7TyDxNHiAjCB2ddXPmBpL7ABitNb1sa
         xtVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988982; x=1797593782;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vhg5cOrIosM2jemY9PifdYFllpwfkFwtWqw/E4enNjk=;
        b=ePbrlFAPePf8VNBbw8sBJFa7nyV8xJPvUaNBOxCbZzFtzCcTCPDT29Uhwuj1op1Xv2
         LQIOzpqbwqIMofHo1GJ0Verafqo9aacjgXTAlvuore1M31uUCB/EIUA5mKuH8/ry2zNt
         J5fh6220Ul0XQ/TrO9rBiwkNnd0v7AikYXkhWwcr4hFt266Lp1ypRKuonpZFmkLBrK3A
         zlR9nStXRol/YAki/AfTXgmq0J8EYsM3oI3JjsQjbE+uvNSncOBXprCJgTKWP5vQbbNW
         0ldmVZu+MY0uryvWd9bZoq3dXesNcs5MEJNzZzjICryyppkrwj0tQAUVNYoSsQ3oyY1e
         6T9A==
X-Forwarded-Encrypted: i=1; AL+hErF1prtz8BI0n67V1EeM4DQ5/BwpfTFjrFUWNwspMVcnsWvxDun1Up5HdVNMHLrb5TjTaQKEZrsH8EJwPys=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KfOSm49WuhBIwdiFjeV9+pSQyJMGaCfpJrN64daLSilu2/l9Y
	fUF+Rm0plShfagk9aoijo5auWCcm/Nrr2+mMbdWMqSI6nh6Gli+x3VXdj+ZsigrOlKc=
X-Gm-Gg: AZFdTZf/xFa19IFNmsTIXbvuM/72NnXq6CfhfEgyyyZaKXRPvaR5AvEpBdsGBWiequY
	i3AIjIzypq9nMHOfRFqG16vwijvuDDmv5iRcuRGu8yWNwQhrXsFHVqvf+3lpMMmpb1SVAYO360u
	WEUX+M+eyg88HgFcnr7BamVlcbbq18sGKMa0MpSqZ9janMgsrtYwtvPOry8nMzhrpapL/wKLi5h
	gzKPcwdUT9I+4RvrT82xcR7GQUuE0AkRTOOUG/2+jgV0j2y9XlB466rRm5SbZHhKGwhPpV1sDx7
	BheJlHw6PF14REByOnZQaox1fLEwjD2HzHYnWM4HcUXrPdx6wEWggS/NRawa3nr5xFRvVYtumii
	F7kg715G52QoW1jsGUm9278FFu5A5N7bY0ezzEMGNcZ3pEs9zN/UDKZjiSaFD5U6MwW/A3MLn+A
	kMRPwvGCVL+wi2pMIFlToUZsj2pOZSDqayb6Lcy9pqDj2Ts6jUOeTlnb6HQYsx1G/aX5guh5sKi
	Xckeez7n+FiBaOE6DmDrIkJehQVLDdYrjtJjppZyAFZNN7bJUQx4wzWT1yS5UoaHYf/FrI3IwDA
	0AnLVOqxmV4kliSkWNrv2Dx94prPgO8TN00nftTZGdrrBe80L7s=
X-Received: by 2002:a05:600c:8b48:b0:4bb:ea05:6f19 with SMTP id 5b1f17b1804b1-4bc279f8ae9mr39131775e9.10.1796988982065;
        Fri, 11 Dec 2026 03:36:22 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm45578685e9.2.2026.12.11.03.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:36:21 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Saravana Kannan <saravanak@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH] driver core: fw_devlink: Don't link a fwnode to itself
Date: Fri, 11 Dec 2026 12:36:19 +0100
Message-ID: <20261211113620.798597-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A node can list itself as a supplier. The GIC is the common case: its
"interrupts" property holds the maintenance interrupt, and its
interrupt parent is the GIC itself, often inherited from the root node.

fw_devlink then adds a fwnode link from the GIC to the GIC. The cycle
detection finds it, and every boot prints:

  /soc/interrupt-controller@16001000: Fixed dependency cycle(s) with /soc/interrupt-controller@16001000

This shows up on the SigmaStar SSD202D and on the Rockchip RV1106.

A device can't be its own supplier, so the link is useless. Before
commit 4a032827daa8 ("of: property: Simplify of_link_to_phandle()"),
of_link_to_phandle() refused it, because the consumer was seen as an
ancestor of the supplier.

Ignore such links in __fwnode_link_add(). This covers every firmware
type and also the consumers moved to a parent node.

Fixes: 4a032827daa8 ("of: property: Simplify of_link_to_phandle()")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/base/core.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 9ac1f18c6b2eb..b57606d9fa065 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -63,13 +63,17 @@ static struct workqueue_struct *device_link_wq;
  * after doing that.
  *
  * Attempts to create duplicate links between the same pair of fwnode handles
- * are ignored and there is no reference counting.
+ * are ignored and there is no reference counting. A link from a fwnode to
+ * itself is ignored too: a device can't be its own supplier.
  */
 static int __fwnode_link_add(struct fwnode_handle *con,
 			     struct fwnode_handle *sup, u8 flags)
 {
 	struct fwnode_link *link;
 
+	if (con == sup)
+		return 0;
+
 	list_for_each_entry(link, &sup->consumers, s_hook)
 		if (link->consumer == con) {
 			link->flags |= flags;

base-commit: 5d06c4fafb59def5ebb3bea6fb90d19a1840c9ca
-- 
2.53.0

