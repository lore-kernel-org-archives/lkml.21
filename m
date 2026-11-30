Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796070972;
	b=5IMjr5MHzM9KfWCibt78U52WTICgJp1f6DjrO0CqfQpvsw8KSn+5qfYduwdx30FFsm1k
	 1/Y/ZgIYNIkJ49uxBuwmQnjx7kFoEFXXVa4zpZ8aK4cRxLXtJfUhCWi30PX+0GXCiT/lA
	 BP8TyICOD+VueqNkkAVUC0rqdUCrAvtOYSMBBmyjI54RFCT4XUYsWG8vIRyyq274w8JSl
	 ZNcYcKyj7PJqydD25fM3mlW6PaBgdTyk+GYW0ShYzZEbWkBSnJufnnIIvkw5M1AS8PmQ9
	 xDkm7bhFZO52fv1zEzGI1DXMdsruOt6PT/ZSr0dBvAPzruLsKXC/Xu6JdUkQonI6RZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070972;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=eqIMRplIX+bLiry6t3iCSpwosg1QNMcJ3hAoU/3oXrQ=;
	b=A9t+9rjqtIxJuzsojoj/cI1AHb0XzrWgGVU3FicKlXtzqTrecjkujyDrz5Zygs1WWmCD
	 XwBB//NqZL2+KIKp9mYiHdIhc5s3Wa3jO6hOCJN9N1peTsFTvL22b+95RNteHnPwdUKhE
	 Jt1my1hjtIu68PvBv+FJG3AiasJG+QLoVWevT8VMNM37Tk7wI5aRbVpj4OVvtTaqZyhVL
	 2d8VGKNdcSlEEHcQcQceJP4T5kQQZP8fViNsw+IpZpLhHtIgVjDmI8LDRfU//QQP25JHq
	 2C8J75WilylUNDetiDQiy4nIFM0htHf2IvRpR9Rp/ucvz3IUdL7YZIA/mTfpQ5EWv4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmtYe17S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BE7606A327;
	Mon, 30 Nov 2026 20:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmtYe17S
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796070972;
	b=pg6vV7D4IsR/z6hRkqLKfAu+CCsRc27LMoEXe1jQWPgv6CDnNrVw3vQd6fP8dMCRHJ2S
	 iBezJcRCLr1uurAApzVXxFloxR52/AAKm03CctFlVGPisPfzH4T7bafnQC6Xt2bFBbc56
	 FD6cdtCXMEamXJIQrDg1grZMKUMVDPXx1Ktnitvh1BY5eLyeMs7UcQlClIxfExr3/gV8q
	 qQadoGPPwsYjhfo7yVyTfcZRyyDjG7HIpgCV29+18SBZBZCp0QpFDZDoISYtQGA/bMeaf
	 AF8FBjTU6VTSr227KBFztPg0jg3R+YTgN0czIr1mcXpvsp/m+33Yc2ccXDZ3pOEmhsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796070972;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=eqIMRplIX+bLiry6t3iCSpwosg1QNMcJ3hAoU/3oXrQ=;
	b=2XkjaWgY+JDGQNpJKwljFPU2AwuXRoWGUcy9mWyOGLyT1isYvq8oLqhI0E24twbZuZFU
	 CTPJkp2kkfG+pCSrSTABDwOX30p1FUJBOBU61aRgl5a7Q5JrA0At7eXVVEpPzXJAMnibs
	 vJ/tSqW9Ckz+YG7EvHE33JJoRWof1H1JPw1hC6OZLvvT0KEfPPMA/aPS9uVDd3A4uoRKc
	 cFst3XBJSVC3P6LacvhUV8keFk4PLUcpIKgVa5SLrjk/nfCY2ycdgPwia1rxwjDRv7PcB
	 MNSJebkQBfGCQBmv4tiWPQloxPnXdA/nWPy62p2HD0z/oRO09RnmHT/cMiCOGSBF0QQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 31C071F0089F;
	Mon, 30 Nov 2026 20:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796070972;
	bh=eqIMRplIX+bLiry6t3iCSpwosg1QNMcJ3hAoU/3oXrQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SmtYe17SCPDDqoloSk5aktMf64DhksxrDmARACi8wZbW9GfcYO7AODODN/K6vGiDI
	 p1Kim6gnoLzQ93RTdKo6nuKT5HHYNJ0tcnzICFYY2Ai5JgtZdh0jp1655I7cRWnrdh
	 s2mlHBbCZgT+BxWzT5laL1P1ND7SoiFtrn/M3Qk4bRl6nKicOkU4f9UugQeueeV8KR
	 Pm/WjS0bYzhgvjKGdwzBy/ciTsKn230k7T9CwBz3Fuy58F+rjSXZzZ9J7RHfcvJfbC
	 BOykh1CWlnK19NArP0Q4FcU+EDBdtGNPuP784jWFFY2z7HglkaoZ0Rer4NBQqs8fgw
	 JeitOdRT13YYA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BC2A74E9DD;
	Mon, 30 Nov 2026 20:36:01 +0000 (UTC)
From: Ahmet Zeren via B4 Relay <devnull+niko3x.proton.me@kernel.org>
Subject: [PATCH RFT rtw-next v3 0/2] wifi: rtw88: honour rate, retries and
 bandwidth of injected frames
Date: Mon, 30 Nov 2026 23:35:56 +0300
Message-Id: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XOSw7CIBAG4Ks0rMUUiqW4cuUBjDvjoo/BYiI0g
 LWm6d0F3DQxLufx/TMzcmAVOLTPZmRhVE4ZHYpik6G2r/UNsOpCjWhOS0Ioww3D1r+qCit9h9b
 jTjaFzAXtalahoAYLUk0p8YJOx3PsBYA1TB5dvwvu2UQbc+O4V84b+04/jCTBv+dGgnMsOdtxY
 KIUlB0Ga7zR2wek9JGuPf/1NHrBc9IEXNTF2i/L8gEx8ZXMEQEAAA==
X-Change-ID: 20261124-b4-rtw88-inject-dfb3f092da48
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Luka Gejak <luka.gejak@linux.dev>, 
 Bitterblue Smith <rtl8821cerfe2@gmail.com>, Martin <martin@rfdeck.de>, 
 linux-kernel@vger.kernel.org, Ahmet Zeren <niko3x@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796070961; l=4366;
 i=niko3x@proton.me; s=20261119; h=from:subject:message-id;
 bh=QtwbxxT65rwygUNhlbaBIkw0Fig8bcMSFow4C/F6Cek=;
 b=ITIqkB2ZkhYrvjMhmhzgh5QUaFw1ouC7BsgTT+k+8ebtrUbkdfBYTIOGqbVKg5Y7qQc2T6wsf
 OTVobMOXhznDImmI+wggg0qTtepl5PVEbgtsv6Rj0nhv2Ja9f61DqVo
X-Developer-Key: i=niko3x@proton.me; a=ed25519;
 pk=J4zNm2pudzQ/wF+pQ8xO+wW6jpcNa9EJ2C1g4DUAjhM=
X-Endpoint-Received: by B4 Relay for niko3x@proton.me/20261119 with
 auth_id=1575
X-Original-From: Ahmet Zeren <niko3x@proton.me>
Reply-To: niko3x@proton.me

rtw88 ignores most of the radiotap header of injected frames: the
firmware rate adaptation picks the rate, the frames are sent at 20 MHz,
and the radiotap retry count and NO_ACK have no effect. The same was
recently fixed in rtw89, and Ping-Ke agreed to take similar patches for
rtw88 in the thread "rtw88: injected frames ignore radiotap rate and
retry count".

Patch 1 uses the injected legacy, HT or VHT rate, bandwidth and guard
interval, without rate fallback, and a VHT rate ID for VHT rates.

Patch 2 programs the TX descriptor retry limit for injected frames, sets
max_rate_tries so the radiotap retry count is no longer clamped to zero,
and reports NO_ACK frames as such.

Apart from the TX status of NO_ACK frames, which also covers
non-injected group addressed frames, non-injected frames are not
affected. Injected frames without a radiotap rate keep the current rate
selection. Keeping the sequence number of injected management frames
(IEEE80211_TX_CTL_ASSIGN_SEQ, also done in rtw89) is not covered here.

I have no rtw88 hardware. Luka tested v1, and Martin tested v2 on an
RTL8812AU (rtw88_8812au, USB, 5 GHz) against an unpatched build: the
rate, bandwidth and GI up to VHT MCS7 (1 and 2 streams), the retry
count and NO_ACK were honoured. Injected VHT MCS8 and MCS9 at 80 MHz
didn't go out. In station mode with fix_rate, MCS8 did go out with the
station's VHT rate ID, so v3 sets a VHT rate ID for injected VHT
frames; this is not tested yet. MCS9 with fix_rate didn't go out, and
once dropped the adapter off USB, so take care when testing it.

Testing the v3 changes on any rtw88 chip is welcome: injected VHT MCS8
and MCS9 frames, and the TX status of injected NO_ACK frames to an
absent station, which should now be reported as sent.

checkpatch --strict, W=1 and sparse are clean for each patch.

AI tool use (Documentation/process/generated-content.rst): the patches
were written with help from Claude Code (Claude Opus 5.5). It was asked
to apply the rtl8xxxu injection fixes to rtw88, using the rtw89
changes as a model, check the descriptor bits against rtl8xxxu, review
the result, and make the changes asked for in the review of v1 and v2.
I have reviewed the changes and take responsibility for them.

---
Changes in v3:
- Patch 1: give injected VHT frames the VHT rate ID a station would
  get; with the legacy rate ID, VHT MCS8 did not go out on the
  RTL8812AU (Martin, Ping-Ke). get_rate_id() is made non-static and
  renamed to rtw_get_rate_id() for this.
- Patch 2: also report a NO_ACK frame as
  IEEE80211_TX_STAT_NOACK_TRANSMITTED when it hit the retry limit, in
  both TX report versions, but not when it was dropped for its life
  time or by the MAC. Martin found that unacked NO_ACK frames end with
  "retry over", and Ping-Ke explained the report status values.
- Martin's Tested-by for v2 is not carried over, as both patches
  changed.
- Rebased on rtw-next.
- Link to v2: https://patch.msgid.link/20261127-b4-rtw88-inject-v2-0-f9701b9243a3@proton.me

Changes in v2:
- Patch 2: program the radiotap retry count only when the frame has a
  usable radiotap rate (Luka).
- Patch 2: in the TX report, set IEEE80211_TX_STAT_NOACK_TRANSMITTED
  instead of IEEE80211_TX_STAT_ACK for NO_ACK frames that were sent,
  including group addressed frames (Luka).
- Patch 2: limit max_rate_tries by both the descriptor retry limit and
  IEEE80211_MAX_TX_RETRY.
- Patch 1: no change; DATA_SC stays zero, Luka's hardware test supports
  that REG_DATA_SC is used for frames narrower than the channel.
- Link to v1: https://patch.msgid.link/20261124-b4-rtw88-inject-v1-0-f7457e496924@proton.me

---
Ahmet Zeren (2):
      wifi: rtw88: use the rate, bandwidth and GI of injected frames
      wifi: rtw88: honour the retry count and NO_ACK of injected frames

 drivers/net/wireless/realtek/rtw88/fw.h   |  2 +
 drivers/net/wireless/realtek/rtw88/main.c |  5 ++-
 drivers/net/wireless/realtek/rtw88/main.h |  4 ++
 drivers/net/wireless/realtek/rtw88/tx.c   | 62 +++++++++++++++++++++++++++++--
 drivers/net/wireless/realtek/rtw88/tx.h   |  2 +
 5 files changed, 69 insertions(+), 6 deletions(-)
---
base-commit: ae6b9e98b9045e47f609ec2a8197a3f3109627cb
change-id: 20261124-b4-rtw88-inject-dfb3f092da48

Best regards,
--  
Ahmet Zeren <niko3x@proton.me>


