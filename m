Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013681;
	b=KRDUE4ystSCIJ8ltUJ1l0LsHkAdMg9+FwOoKiY76JOPFYl6MpQzR+xvYNscDAZ2Cr7ZM
	 7QLAuV3sa+a4Fkkp1O9I3d+1t46NmR/RyI6qvFD9SaeBsKNyG5tayVGiptquToVi0qEtK
	 HYYSMDVHHMDKra4BouIRI912R6mXYvXsqV53gEacwLa6DBdkIF+jjW1JtOLwO4vvfqi9s
	 dhiuY/A29pME/vYIohUr2kwxhuzTfkhZ6y6dfG3wgmfEB5wDa5qwIh9EgG2rS/EhAkb6p
	 KOoT3H2btVaDovumeKuCa09C482Ao0clXOeh+zDtyRW6uObJCOlok1pBKHN84vbb54w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013681;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=LX+43X3n0ikTUpoyX7FsYAEAAYlrwrgpx0cA8qzqcmM=;
	b=cUBG4e+dF2ygCs7t1bByB4O1GSy4Dkfm0SJtYilTmyS5gqfZwpeOirBvOGFHGDwZ6cgn
	 9j8VcbzaQeMcNEze2/NOsTp6LYTbpDl7Cs0n9xbYPDM+f6dTv2eW/UYogmsRAf8286HCI
	 JjgveMiZNmsWVAJ/9XgwfN2+NCPYjXcDQLM25ay5M0FHR4Na+MKKfS5V4MdbDv4v2eDss
	 iGDQGXh7FV+uqvUf8eSKsOWThxleErP26HfdpMPWmC3WMqxjRGHUNav8HkzGysnsX7Uqc
	 v/mxAoMJbzTTw/v5w0wF4wbLnFNVIS8upOYKsRGRowCcJJUib+62XjzX2WtihxCv5/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WdTvwDL/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB332606A31D;
	Fri, 11 Dec 2026 18:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdTvwDL/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797013680;
	b=XVNGnZaKG8ecz8SH4D8xQfwBYuz8tHIN0dqS2QVUzetw/JsRBrNbihaMoSx1pap9S3Xm
	 dmL+5s7hiPIAUbqOp9mKlQfiXTz0aEzoouC+arL/Iw8UMaucynZDucOGPzcbOAFHLXOss
	 B+Nt+BFP6p4kIeq4L+LuPdZwhh+qvG6k30SvK5iergzejgk6G/B4RF72eu2Md49xn3NZ6
	 9ptIah4ZPzbbgLkukR4ST94Iggs1QN1zH5YmVXp+cTgZh7RjZtpN97ZnS1N5hd7OcdAl1
	 +5hDEWcNuGR8U06L/QnUnnnFGiv/AX6UO6YVqz7iufT7hYQFz2PrghKx4YYqcdYo+rA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797013680;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=LX+43X3n0ikTUpoyX7FsYAEAAYlrwrgpx0cA8qzqcmM=;
	b=B/gj+3wrc5/qljc9CHo8PXambGLsKWlzNuUvNNd1emijWeWLbEpAoAhr8QOqFVKu+opY
	 wY9WcG6SMpQy9QkHkTMXf5kUu5MeHlLLRCMWRrNt5csukdsGBAGBww847Nx/pJN7q05Fb
	 WYGJUdzcCUOkS+fs4IsNa0cE1jWn6dUMQFNqhjn3gjMnKOzwj4L9N1m8nR3SJ9j9MOzDp
	 9IrvQhxwzHEdS6muCkCE7ScE3RGTCuw3WBNfTWBCHOLdetCQYwWTIrg6PP6ffmnyfVc1y
	 KzowW2agg1Ia6seVAgQzsaU/LLl9moRy6R1TMDjLZmxEasAIO6aWnmse1tQiHf7nvcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E0D621F01562;
	Fri, 11 Dec 2026 18:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013680;
	bh=LX+43X3n0ikTUpoyX7FsYAEAAYlrwrgpx0cA8qzqcmM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WdTvwDL/nwpGj5yU0EiEAJwaDKGxW/OMn1CMQSLjD+qJvgzRFVBlifeabK6v5Msdz
	 FrAUw5RLEpqk+t4u2FaKi/IVnL0S0A2744yyn4/3r19CrlMWqmiCX8nGWno1CLIwI6
	 r6xK9bMfcWS1M7nRTBh7UZ+CUmSUOWpO0LHRhJ6Tfz0JlFezFcg+ZB9ExtGfzf0wP5
	 xXgOIqQJTWn8zrOetdYWUwPyD9pOZW8oRzscB/smt6CE1nGHHoRUwoI+gEIQ/9nluk
	 TBBW9mmq4JTl3RvxlSamkhA9QQ6QrLIT8Kcg9eLhZv14XP0P+0QEILzdFNNtZfYCIA
	 LwfD9tNxRBNQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6854B529A3;
	Fri, 11 Dec 2026 18:27:59 +0000 (UTC)
From: Brien Oberstein via B4 Relay <devnull+coderbri.gmail.com@kernel.org>
Subject: [PATCH net-next 0/2] net: ethernet: mtk_eth_soc: fix the PPE's
 flow accounting setup
Date: Fri, 11 Dec 2026 13:27:59 -0500
Message-Id: <20261211-mtk-ppe-mib-counting-v1-0-ed2b00f6ffc3@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MywqDMBBG4VeRWXfApHihr1K6sMmvHcQxJFEE8
 d0NXX6Lc05KiIJEr+qkiF2SrFpgHhW536ATWHwx2dq2xhrDS545BPAiX3brpll04sb1/dOjGzv
 fUklDxCjHf/smRWbFkelzXTelaH13cAAAAA==
X-Change-ID: 20261211-mtk-ppe-mib-counting-5c883de7f7d6
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Brien Oberstein <coderbri@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797013679; l=1567;
 i=coderbri@gmail.com; h=from:subject:message-id;
 bh=QAEvk4gmPOmcf2HHdabgbVn6VF0aBtw+2aPGzo8Mkeg=;
 b=MF7DE/FPv3KbDye2hTHnJch/oeFG5l2m4oJW5gzdI/IpmC4uGLnB+XzTuLuGuI2KLSV+OfcJB
 ApLsfBmkmmPAC+q0j9hK9qy/PR2yZ8/SSDvpcGvF1qYzMBH85JYaz0j
X-Developer-Key: i=coderbri@gmail.com; a=ed25519;
 pk=21O24+mkya41Nqc3fL/I1otkl/+rxkd8PN7Bikxqfh0=
X-Endpoint-Received: by B4 Relay for coderbri@gmail.com/default with
 auth_id=1844
X-Original-From: Brien Oberstein <coderbri@gmail.com>
Reply-To: coderbri@gmail.com

Two fixes to how mtk_eth_soc sets up the PPE's per-flow counters (MIB),
both dating from the commit that added them, 3fbe4d8c0e53 ("net:
ethernet: mtk_eth_soc: ppe: add support for flow accounting").

Patch 1 turns on the MIB counter cache, which mtk_ppe_start() means to
enable but leaves off. On MT7986 that takes about 150 ns off each packet
the PPE forwards. MT7629 is untested: this driver counts flows there and
MediaTek's own driver does not, so nothing yet shows how its cache
behaves.

Patch 2 sets an entry's MIB counting bit before the write that binds the
entry rather than after it, so no packet forwarded by a newly bound
entry goes uncounted. That race has not been seen.

Neither has a user-visible effect beyond patch 1's latency, hence
net-next. Both were found by an AI coding assistant (Claude) comparing
this driver with MediaTek's SDK driver, and the patches and their
messages were written with it. Each patch says how it was tested.

Daniel, I've included you as the author of 3fbe4d8c0e53. If you have an
MT7629 board, a test of patch 1 there would settle the open question.

---
Brien Oberstein (2):
      net: ethernet: mtk_eth_soc: enable the PPE MIB cache
      net: ethernet: mtk_eth_soc: set MIB counting before a PPE entry binds

 drivers/net/ethernet/mediatek/mtk_ppe.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
---
base-commit: c8324f589658aa5e06cb8aae62324e6616d5de1d
change-id: 20261211-mtk-ppe-mib-counting-5c883de7f7d6

Best regards,
-- 
Brien Oberstein <coderbri@gmail.com>


