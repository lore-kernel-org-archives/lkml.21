Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796862688;
	b=TeUL5gqmiDJ90/4n4Uf3K3HY+GxEshqe7DRVZ6Id8EkAfVTv0bf6zONvq7pIRxlusksG
	 MrQCxJivuYtVuGtxct+B9v1OL7rvGdugR0ZjZ3yrBqMZwHlfmWc7542AJbalPXlFaIvAX
	 Wv0pf8I7Jxz4YcD16SEzw77M0V0Ueyb6dc9N9+8oMVBDru8pfLtzEoCN7QW8u7u8/7wVJ
	 2w9gkCNepoIBHklc5ZjJ1ulctpRgBshm1jBo5NfhomSEjnfIauzPL2eHnyWEhU52bJHiL
	 lLJ5rcBFEDWq1TJT3RBnavbZDb8mSbhBEA5Fr+Dh5FmI6IIi+s8JiiFPx/5d7t4ESzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862688;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z+9HXBEQXece4P+zNvGttscYt5GtQoJ445wVK6l5puE=;
	b=kbFD5Xg487GNGUeRTASK7dl4Di3ZhORsNUhycNb+W/fqL0bxqhQc5ekHSZRieLFLFpxd
	 gH3fi0mnDFgNaWrYkZ9mZvMZK+qvGRUu3dV79U1WOSQ8RwTiwHJL6336oaqAACzFcXsyC
	 YEu1yho6p1iRb+J2wEkmjfs1XW2v1H1dZTr5hvhjZ/AiInSKl3jD8wrFoqjg7L6859zTn
	 uQ8X5oPLZp0SYTPbuuFKCa69eoXNIo5JP6kMHVDhdge6nvZ7/e9sw73O98s/IgqEHSbmV
	 2bhJG9W2SLrWS2HuuCLOEhb++FPnLkd9RjoXxuiB8/p1vrRRoGN2ZEHqQpafy1YMQ+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abQbHFmO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77821606A330;
	Thu, 10 Dec 2026 00:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abQbHFmO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796862688;
	b=erCDqZQ0wWzNwD4S0tb8cHkfOdCG3PdAPW2kQkc5TqW+eODjeg0AbPZ7qIcf/Uupz05y
	 b5xOvZ6QIxOAMf84NegnljIrIsNiNp3Bulv7pZkWncZoVv9whPTr1TxddesAVkCpBGunj
	 oKT0q1lSmLgoVL2EJNxrRstyfqCVyrrzguTrDpPxof+efIIQraV8B70olk35FQk4A0vq5
	 lkHzHy7Pzhv2cWSikOcVu+uJgwiKxl/ngbNFAoSl1E05Yp5VR0B7P01ing05aU7APVjj4
	 +Lten/f8Hyhyo5rpF334IqCYB6WoQw6wqX8TXEIAHi2DR4xMEGtf1G2dJwQB4sB3EkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796862688;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z+9HXBEQXece4P+zNvGttscYt5GtQoJ445wVK6l5puE=;
	b=H2u6JchWZ7JN+uRcApXEhjdp9Cr2xI1UWBGRqQbZLDZlpWZbDymf5CallaTCR7rCOriU
	 YXYx0XEsMYVE5/hl3TwfojWVB7RnbbxK7nt+4kWigJ7bJKXlPztmZA4Q/eT5acKcUYv0/
	 eVi7LGJCHiyHhRbZIzZauNbDTQ7pySYDaU23sospyNTuUo90QMREW56Vfl4ZRHc03vEKY
	 Ylq5/YPEhbZt6G5zt2wwOm7XlaoFAha+gT0RvzWCs+HsS825j/eM7q/NrBvbeLs58JNB0
	 ydopmMh6PmQA7ZTPERsjMwD3sDWO1Bkh21MKx4dnRABmTvpHJu0GooUhsRsBUxZGU9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C54DF1F00A04;
	Thu, 10 Dec 2026 00:31:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862688;
	bh=Z+9HXBEQXece4P+zNvGttscYt5GtQoJ445wVK6l5puE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=abQbHFmO6l60DgNizmfNW6/N4Kprw0/odwdLZ1vM/+3I6MySe9i+cgOYejwNo4ona
	 9jjuVI1xFLZSeNGqpdPVKQQ1QVhlzqN/41TL/zMW42q7J6X6WBIaNBhXkXpQR6rxir
	 sgxJ+/6BJIt2VXHJ4c1rQOMPSqNn+4fhwIfbXYfacfeC7gqPEYIrf83EbwAcQXOhmE
	 OezuM48fg2ZXgSBgpWb3nnBokgOXocEiG47W7akpVkjBRAjqZBv6aF6W7pCtCxITIW
	 vI56O2Ro9yVUZq2YxE7aiyqaygkeqCBAwoT/PjiwcCFakyfKaNkzFbOyVF4R/Avn7g
	 X9wGmuozT3Vww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 35E9651CA0;
	Thu, 10 Dec 2026 00:31:27 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 09 Dec 2026 18:31:24 -0600
Subject: [PATCH net v2] net: dsa: sja1105: Limit the bridge ageing time to
 the MAXAGE range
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
Message-Id: <20261209-kbug-l1930-v2-1-ff14145280ce@illinois.edu>
X-B4-Tracking: v=1; b=H4sIANzyGWsC/22NzQ6CMBCEX4Xs2Zpu+Ql68j0MhxYWWCXFtNBoS
 N/dglePM/nmmw08OSYP12wDR4E9zzYFdcqgHbUdSHCXMiipKlSyEk+zDmLCSy5FUedY67owlda
 QBi9HPb8P2R0sLdD8Sr+aB7XLrtmxkf0yu89xGfCA/9kDChSlUUSlxF6q9sbTxHZmf6ZuhSbG+
 AVqvJlRvgAAAA==
X-Change-ID: 20261206-kbug-l1930-48318a84b6aa
To: Vladimir Oltean <olteanv@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>
Cc: Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796862686; l=2062;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=wn0NDaBA/87vGKPVrJPUNtY5A6USoISWODa4fCbrAUk=;
 b=zfqW/5ontb3W/4cQ4fAVuN9juwRhNuB5yUMjlY+mlhwoyIyX/L+9PwixDSpN0a09sIjFR30NH
 nQKvKPUhF+0AkPgJfcu80rAQGqKC8EQKefwcDUnPGTgvH2/zeB/1iuo
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

sja1105_set_ageing_time() stores the ageing time in units of 10 ms in
the 15-bit MAXAGE field, but the driver does not set an ageing time
limit, so the DSA core accepts any value. An ageing time above 327.67
s triggers a WARN in __pack() and is truncated to a much shorter one,
or to zero, while the request succeeds.

Set ageing_time_max so that the core rejects such values with -ERANGE.
Values that no longer fit the unsigned int millisecond value passed by
dsa_port_ageing_time() still wrap before the check, which is a
separate issue in the core.

Found by a static analysis tool.

Fixes: 8456721dd4ec ("net: dsa: sja1105: Add support for configuring address ageing time")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Changes in v2:
- Reword the commit message: the limit does not cover values that wrap in dsa_port_ageing_time() (Sashiko review)
- v1: https://lore.kernel.org/all/20261206-kbug-l1930-v1-1-5b2ee501f02c@illinois.edu/

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/dsa/sja1105/sja1105_main.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/dsa/sja1105/sja1105_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/dsa/sja1105/sja1105_main.c b/drivers/net/dsa/sja1105/sja1105_main.c
index 06be555b0835..a99a43fc57fb 100644
--- a/drivers/net/dsa/sja1105/sja1105_main.c
+++ b/drivers/net/dsa/sja1105/sja1105_main.c
@@ -3100,6 +3100,9 @@ static int sja1105_setup(struct dsa_switch *ds)
 	ds->mtu_enforcement_ingress = true;
 	ds->assisted_learning_on_cpu_port = true;
 
+	/* MAXAGE is a 15-bit field in units of 10 ms */
+	ds->ageing_time_max = 0x7fff * 10;
+
 	return 0;
 
 out_devlink_teardown:

---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20261206-kbug-l1930-48318a84b6aa

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


