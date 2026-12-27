Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798344792;
	b=CT5H3yVr+RvbWv/Bgzz9H2WGkufAGdLtB906nKCU9i6rISSQ6Zm3zhCVvOgXsDismh/t
	 d+1OH5HQ0wynMZajvYToQo0sgvcNTcWD0PRODd/0jK6r5z0Ir5Rww0HD5fiIoP5ePluXv
	 3WVUvoFB7016k/6EzV72G4Ckd6+dT2AN6813XWtQ9trvamLxB/sqi49qp1k929HOyWZpe
	 bI5sx1GCBQtGHTyq7ph4IiD9ObtjKhSrXm86r+wcJ2aWAmU0112OTFqT0TrnOjJi2ikKn
	 mwpZECaG2VpY2+z5+JB4C+ySgeA7ogpn8y3nMuhQy3rOIYdx6xtWxb9VdPuXJrRGntw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344792;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=jEDvLm2Fj7DHBEd5PYDauC0t/4lfkR6xBcstJMSCp8k=;
	b=2CLCh9fEDpbUoerxjxO9Ataj/6i8/gn6tR6x5/KIOv4QQTCgiubRILhRzUGnxGyyW8Wr
	 J5HQ8Qmfy+hViU+Lwcqtafl9qT15gKeRyWEq6roUSiD5ENNY68u08DojAVASLhZv6aEMr
	 O7RvCZphEpsVWZyJqFvlEyBmDCLZwjzn2avcL9YShayqXVQrENa+AxHU82na+2+PK+HOP
	 WV/lMRDMHw1Z4gWkqAV1MRM7H7XEYTqIC5Qz0yJtA2YbkAYvgPAjQN/fhS1jCrUj0qRls
	 yDy/xovgXPvv6eIzCrz5maB9ugWdBiE+i74OswrD6n+LvZsa3SECoao2p6VGuSQQ7gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJBgU5Ve;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359DF606A31F;
	Sun, 27 Dec 2026 04:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJBgU5Ve
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798344791;
	b=EubRlk4aA7Sx7LsnDZ/5KXJVBSYjjbtWFEGZrn5jVSskGSSNLT7r0Cch9lJ3h+xyW+t6
	 XgQvF6zoIkuHB17nlx1eCTWatJSXH3kB0J83Hi3LE9FLXsWQGJBpcaBuxMs3xukNKz6+P
	 PMyLjRgcqph46Vv0loQrxdyMxwbjzlbw9KBmoV9oQGigOz7VsB1CYeJoUgQSQXcNAN5w3
	 rY2Zu1RKJdIb/BHRTJHrC66EYkqaOXGmzcLcLbsy9Z5kTwVqmeBbDqZBmHvLXehWo4ILG
	 1inxHOcO1lEkA8+dVel/N2K1Qa+KboRts0cfK/QI7dBB7gMwWeYsVnm9uLnyvYTVrSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798344791;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=jEDvLm2Fj7DHBEd5PYDauC0t/4lfkR6xBcstJMSCp8k=;
	b=p0kdDhahd8cFZiiH3qTJiVqRlrHajpBrHjdPF5dV9I+84bkXfZmGGr7zdljJbhgpJzmZ
	 YSVD9sQJCMRlKHQw3l1/51/bEO36MWhxDUJjK0NpcgxtX43K5UySzzTRmOHmNbuClErvh
	 txW+5bLuJmZSQGqAc3TtKVdYHNu6xIlUXt29tAmiZd8FZKQ9v/qLMoPPhPZkLhgdJCZRg
	 kl+ZIhLkICDjqfw6o5lPXakXD7qQnHpgPNoZi7ER9SKxk8WNDrqDlNNKpkFJKaP3S6G5a
	 6DMwT1KcYZ0ZSzp1bKy/MFAVv6gDebsGPEeQpPwTMLIn6LZ+RuqsJnh2XGUi4WfYIxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D1FE1F000DA;
	Sun, 27 Dec 2026 04:13:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344791;
	bh=jEDvLm2Fj7DHBEd5PYDauC0t/4lfkR6xBcstJMSCp8k=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BJBgU5VepMDA1wRoeQkdw1Bz/1SXJ8iTUqbvI2jlxv65dN8/ewWGKdnXsdrGVY4D/
	 RLwBBJOYQH2L307Hb2vkaNKTD+xuzS2ipJ4gfxXBAIHuoKTzD21vtQx7ko6Dg19PYt
	 gzT36DW1AH1cljOLGJK3ahcTq9FdxcavEDECRh+8rSMFLCKhZ6pjvWmzRiWYEa2L6L
	 8kh9wmMYRFKEKGYDwi1i1SunvG6w0u9QLqbaiAdqQQQMlXWGl54Hj/OQWLrWaVz2QA
	 bemwFZSRT+MGXEXusd8PWDJA816aMUJrtusxKyc+iOySD/4ylb2HHojE/chpEsx/0U
	 ko3BZUZ1JrsyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B18A857F31;
	Sun, 27 Dec 2026 04:13:10 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Subject: [PATCH ath-next 0/2] wifi: ath11k, ath12k: reconnect the stations
 of an AP after a restart
Date: Sat, 26 Dec 2026 22:13:09 -0600
Message-Id: <20261226-b4-ath-recovery-reconnect-ap-clients-v1-0-4873737b2b2b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAFWQMGsC/yWNwQrCMBBEf6Xs2YV0lYD+inhI48SuSFqStFRK/
 9203uYxvJmVMpIi061ZKWHWrEOs0J4a8r2LL7A+K5MYsa2I5e7CrvSc4IcZ6XuEGOELu5H9RxF
 L5hCMOYtcLTyoTo0JQZfj5k67HrEUevybPHXv6u8vtG0/YTHog5IAAAA=
X-Change-ID: 20261226-b4-ath-recovery-reconnect-ap-clients-ff0032296ece
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>, 
 Chaitanya Tata <chaitanya.mgit@gmail.com>, 
 Florian Maurer <fmaurer@disroot.org>, 
 Julius Bairaktaris <julius@bairaktaris.de>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 ath12k@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798344790; l=1754;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=1Go3CnDjcpB08ALHvB8CrZetLWs5rSPlHHivSsfDxR8=;
 b=t1qZtA14U7xDlLZ8fDFgvJdjeCMgXMOa97j0dfT7bx9cQwa1/GTiCE0VKovoNBXkxBVnC6Zxo
 V93P5vSM6X9BMASylipPP2NKPaYNe66kM40Ud+70W1J+3yVyXe0HqeS
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com

After a firmware crash and recovery, the stations of an ath11k or ath12k
AP stay associated but get no data any more. The new firmware numbers
its data frames from 0 again, and the stations drop them as old.

This is the AP side of what commit eff7ba2cb5fb ("wifi: ath10k:
disconnect stations on every firmware restart") fixed for the station
side. Florian Maurer saw it on ath10k APs while testing that patch [1],
and Chaitanya Tata asked which way to fix it [2].

These two patches take a small way that needs nothing new in mac80211:
the driver reports the stations with ieee80211_report_low_ack(), as it
does for a kickout by the firmware, and hostapd disassociates them. The
limit is that hostapd does so only with disassoc_low_ack=1. OpenWrt sets
that, but it is not the default of hostapd. If a mac80211 function that
drops the stations of an AP in any case is preferred, as in option 1 of
[2], I can test that on the same access points.

Mesh peers have the same problem and are not handled here. ath10k APs
are not either.

[1] https://lore.kernel.org/r/20261210113649.3085487-1-fmaurer@disroot.org
[2] https://lore.kernel.org/r/20261211060655.2098288-1-chaitanya.mgit@gmail.com

---
Christopher Griffin (2):
      wifi: ath11k: reconnect the stations of an AP after a restart
      wifi: ath12k: reconnect the stations of an AP after a restart

 drivers/net/wireless/ath/ath11k/mac.c | 18 ++++++++++++++++++
 drivers/net/wireless/ath/ath12k/mac.c | 17 +++++++++++++++++
 2 files changed, 35 insertions(+)
---
base-commit: 6c17058df51333bde765894cdb421862187d8c9d
change-id: 20261226-b4-ath-recovery-reconnect-ap-clients-ff0032296ece

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>


