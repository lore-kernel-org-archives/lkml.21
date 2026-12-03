Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314990;
	b=e72wehoFn9ieTeHCRoZeY5ZvuhbORCuWCEFBbi/HyEGzub3qIPPcLCGB+omzW8gtmKnY
	 j34z2EncJq6/0p/ntGhxTpOeK/ged5rf1vwfpj+dk8FffML6p8HApetpyrFpkM36dcJKB
	 w3Vs+JZ9cOjuhN/8eqghTQKk9A5PEi4bR3tlaCsqFkNb3ATR3b5ChvJ777eyEbvZ3HuCU
	 Uo/Ir4Mtslq8AOZlfb51FCZrIHqPpju3znIacCRuLeZImucXy4ATRcJsXonO1T772oN0f
	 OwtbuuHePCDktyhSCs6l121OHAJms8UQdOISlDwGokyTgzBrfK5c6vswj98srjrJNpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314990;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=smxKWrxcjRvt0xPGzc13BAzDbKsrUnJ5mDy/f6zxP9k=;
	b=sMw0WSOERg/CalJZdXM7aDSOgJNfb3eYtF6S3b5O1wtatTK3x5ccd8c6scbJqKgnSoGG
	 F9FmnDJN/t8JVjp7mpJX3k0/udBLnY8sO/lER5ygsylQED1308YLmvM3eeDaKejIeXdIM
	 TO+28nS1TtKtOOcMdqhCJ07Wrq9EonKaSoe1xoOuXUtPIsSUHQR8yBWMMOYbIYcBuuXa9
	 IahQiBHhOPNsUklGnn78LVQE6UWaHulU/qQc6f9iIHoxDhpy+BM07s7J0m8riRuTaZMNb
	 EZPHOxJ/cHT4gNHp1/t8PD8Ic1TVFPnj0e+FK7W2NAHWNUshnqKxu7Cg4UldbkxAZpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=jzjgxyvt5bg47diyyi5acvafvm.protonmail2 header.b=eJ3s8RBT;
	arc=none smtp.remote-ip=79.135.106.121
Received: from mail-106121.protonmail.ch (mail-106121.protonmail.ch [79.135.106.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E89606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71E89606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=jzjgxyvt5bg47diyyi5acvafvm.protonmail2 header.b=eJ3s8RBT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=jzjgxyvt5bg47diyyi5acvafvm.protonmail2; t=1796314985;
	x=1796574185; bh=smxKWrxcjRvt0xPGzc13BAzDbKsrUnJ5mDy/f6zxP9k=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=eJ3s8RBTy2cJ+Rx6fN8AB4zO0Yaf7+Q1U5CRbrqMjkUpK4jxSBWhVZHL/Gul3oRiy
	 q773ZtjlaGsUmiuOAHvJcGbhvl2gsjv+5VvSRpg4X2PT3bVfeCUQ+6knCpIMryYfFC
	 xmSB6ks+pD0xSs6gTb3ipRiJ8VtZ2Hn1MsTho8McjlkKgSAAxlqkbMlnuKTeja7Rgl
	 4vE30J26RMYSoWEnIZwqzZBoUJNugf+uTV5C3EE3FZM1+WIwDfrxRAgGXGD21VIp6y
	 LPYPeeRJBMaj9CODyaqPZaWHRMINrwXYdDRGu7nx4C1JpJ9QiyHcS6axha/pWBdwQ1
	 hXryyFrE8rCwA==
Date: Thu, 03 Dec 2026 16:23:01 +0000
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
From: cochcoder <cochcoder@proton.me>
Cc: marcel@holtmann.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 1/2] Bluetooth: L2CAP: Restrict LE credits to connected CoCs
Message-ID: <cc_eWVb52IQdXnxLLU41pTakc_Ai3MNl5GojHicsQXByqbzydkq3UIXxF1eGFyUCwYhqeLWwit5ZhvZoWkRNfh5EvN-RSR6QSMuus1jM7e4=@proton.me>
In-Reply-To: <20261201022855.1483888-1-cochcoder@proton.me>
References: <20261113030556.75484-1-cochcoder@proton.me> <4278a9caf4dc8e949092452c141a5be465ec77e1.1794550328.git.github.filter194@slmail.me> <4278a9caf4dc8e949092452c141a5be465ec77e1.1794617024.git.github.filter194@slmail.me> <9d9d37680044266dbd1d6919b08564026afcd87d.1795528595.git.github.filter194@slmail.me> <6aff9cb5ebb1f1512734d5ecdac876a2cc0c86bc.1795650070.git.github.filter194@slmail.me> <6aff9cb5ebb1f1512734d5ecdac876a2cc0c86bc.1795807576.git.github.filter194@slmail.me> <20261201022855.1483888-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: b4449790dbd800835f95035f2d3395602321f696
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Luiz,

Before I continue down the path of repeatedly trying
to fix the security issues Sashiko finds. Is there anything
you have a issue with how this patch series implements
the changes? I'd love to hear your feedback.

Thanks,
Kyle




-------- Original Message --------
On Monday, 11/30/26 at 21:29 Kyle Pepper <cochcoder@proton.me> wrote:
Do not let credit indications change fixed channels or complete pending
connection setup. Validate the channel state and mode before accounting
credits, checking overflow or invoking its resume callback.

AI assistance: Codex prepared this attribution revision and assisted
with validation and commit text. Earlier revisions disclosed LLM
assistance for the credit-state guard.

Fixes: fad5fc89594d ("Bluetooth: Add LE flow control discipline")
Signed-off-by: Kyle Pepper <cochcoder@proton.me>
---
Local v16 validation (unsigned review only):
- GCC/Clang ASan/UBSan: 172 expected outcomes, including
  50 mutation controls.
- GCC/Clang/ECRED-off W=3D1 objects and sparse pass.
- Smatch retains two inherited diagnostics.
- KASAN: focused 16/16; full 137/142, with all five failures
  matching the preserved v14 baseline and no kernel alerts.
- Strict KCSAN: 16/16 focused on the initial two images. First full
  run panicked in move_linked_works / queue_work_on. The control
  panicked in process_one_work / queue_work_on.
  The second control passed 16/16 focused; its full run
  panicked in skb_queue_tail / vhci_poll [hci_vhci].
The sanitizer guests use separate test-only workqueue changes.
No v16 remote CI, hardware or PTS result is claimed.

Changes in v16:
- Return EBUSY from BT_SECURITY until a latched SMP result, queued
  confirmation or link requirement restore has been dispatched.
- Return a deferred ECRED rejection from BT_SECURITY completion and
  consume teardown's duplicate socket error.
- Answer the whole deferred ECRED batch when the peer disconnects one
  child, so an accepted sibling is not left without a response.
- Count accepted-but-unanswered children when rejecting a reused ECRED
  identifier.
- Wrap validation notes to fix the v15 GitLint B1 failures in PR1250.
  https://github.com/bluez/bluetooth-next/pull/1250
- Rebase onto current bluetooth-next, preserving upstream ECRED
  key-size validation and the MPS-adjustment removal.

Previous v15: https://lore.kernel.org/linux-bluetooth/6aff9cb5ebb1f1512734d=
5ecdac876a2cc0c86bc.1795807576.git.github.filter194@slmail.me/

 net/bluetooth/l2cap_core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index b8c85c478..6ee19d98f 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -5469,6 +5469,11 @@ static inline int l2cap_le_credits(struct l2cap_conn=
 *conn,

 =09l2cap_chan_lock(chan);

+=09if (chan->state !=3D BT_CONNECTED ||
+=09    (chan->mode !=3D L2CAP_MODE_LE_FLOWCTL &&
+=09     chan->mode !=3D L2CAP_MODE_EXT_FLOWCTL))
+=09=09goto unlock;
+
 =09max_credits =3D LE_FLOWCTL_MAX_CREDITS - chan->tx_credits;
 =09if (credits > max_credits) {
 =09=09BT_ERR("LE credits overflow");

base-commit: e0e943a9dbcd7675652e2900d09e8595f28f724e


