Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744531;
	b=yGCXF4aHpMnjn1zG7CryTFhdmTRVzd+sJRq9/oZ5JaEaisRa1ifFHUBptjqmVj+uW0PA
	 7wh4lxj7x/nPShOOPpMvOJOMDg5lMSd2OHRPm9Bg0cEq+WLoI46rERDFVPHD8GLZtDC0Y
	 6s4BPFLaS/eMZWDLbpBo7polDv0lONv+BFoQmPLUg37fs0NlxEzQLHPXmL5i9Z16QG7mi
	 oaod+OxGRSA1Flcn/xia7b6rnU/bqLDF2CbHZygyVfeBY8WUEeAYeNVLTZO7yu2gT8LEh
	 RiXRMWtONhv+qjrY4xrPmaEaretdkPh7wUeY+e3sxFyN6A26oHWCC2qa8Z6E8kYfpBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744531;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=iIp4K9yiygAFglhmLfvKd/T3h6sHNpYZWI2bPQf+EHw=;
	b=cV93yJsM6wZF9YnIsg6+Y7AGA7f+wFhKMl1ILljxzYg32NS56XYc20k3jK3xTsuRJJB9
	 Bhi5g3DoSc1iCOjlFPOVYh+vX68scYsGyaPiz+E5tM5TsZZXjrtACF2sFgrZaDwZELsGE
	 7LGaqvBQx1PUycupbjws4QaiO86akShICcE5ZcA7YO1Ba/MAzp3xGy05aMi0f92Gx+8XQ
	 Sc62WEvpuwkcEKbt5K/8mFL7qmo1fXZ3Dtvsbv0++lNHesOK+bieYcs956QarLf8btbTY
	 ffX6KvJ85q/Sp/v7a85lu79HMXMrXPD09UI8SdCGhIJAYF5TWjxVGGbRhq+10PEIwoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+HHoDWM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D05606A333;
	Tue,  8 Dec 2026 15:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+HHoDWM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744530;
	b=ekEktMXN/EiWOoQ7rNZWWBGTTTf5UalxWT88lsK+UraP22XKbeFv4LbwNsAObMTWDST1
	 RSTHtMhT81WMN3iNpOCaxmo7YbuHd+yFy9JYcKQAgiFUucf6Qp99ZZdht976/bFo/s2MD
	 tM6X0LEsr2MVzkBx9tdKiJpKG2Ujpo9xPOyhuniCGVBB6Cj0KjQer11vQl4E3VnLlzJAg
	 XL7AIsHQ18Y3XLLUSDFY5rk5u/0DrTw+C95YIbO6DZ1PeWIh9MGSB1tfOVSmLu39UCM3r
	 SxG186pRfHd25ybNpZQEG5h9etY2JCJsfUGUiHJTPJoq+vAKbvVvTvb5GqdhljLH/XA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744530;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=iIp4K9yiygAFglhmLfvKd/T3h6sHNpYZWI2bPQf+EHw=;
	b=ZKd9Ly4GttIaSNlYM2oBpO3uONalY/P+VLVGZggdgNLHYjAJ3OxKBEKFKc1hiv8n73H7
	 vJzE138R5qgBfSQSEJfo28rhK3oKezjdMHQX0u3gkJKzKGv1+wt+pHRzMjNWc1BUNORpt
	 pEdRN++daQarGHSVUBGL9toH58cRbeC7lSioin65vhuCm5zhPMh3Ufh+dRgbh7A7KyqVc
	 CuoToZYcdlcGrMJkg/EoNYSZjl47DtlPJRqmf80PG8ErtrIokLR8OmqM/j2n1Ta9++3fC
	 aRR/zPl6MFGQOkhsu0ES9zsFTYUuBZQrNAs4dceXO6LzdLouQfcHwidIGO+6XKcmc9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 05B241F00936;
	Tue,  8 Dec 2026 15:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744530;
	bh=iIp4K9yiygAFglhmLfvKd/T3h6sHNpYZWI2bPQf+EHw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=g+HHoDWM6ZFir1w6yy6dGKLbQg98ESzD7ljlRs8l1MOBEA82rgWWM58An90oBT68N
	 rKwa7loVr/o5qyJ169RrhNGHFVROqsriHDZztmYYCFZ/5iAE1L5lRwWy5vDrobvJw1
	 XaDgxDkvKugU/K1z/RUCdfpptaF8wB3sM++AwFgeotKfALUZhatVWSN50gqm3Wgl2b
	 N/e+Pz607n0t2Yu4pep77pxjBXsrWL6UypGg6z5Gp6LirwFfBP+13xsNsh83Bj/okg
	 VU/RbzM+7a6u8u0uEl3M20lZDCJpF68KyjY+s+xUC597N0GnBPK9+5I5hYVTWLVV5X
	 2nx1yZ9ZVZ4+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79FD0513B7;
	Tue,  8 Dec 2026 15:42:09 +0000 (UTC)
From: Sebastian LUCAS via B4 Relay <devnull+gomme600.gmail.com@kernel.org>
Subject: [PATCH wireless-next 0/7] wifi: mwifiex: host MLME fixes, WPA3
 support on SD8887
Date: Tue, 08 Dec 2026 16:41:27 +0100
Message-Id: <20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIACclGGsC/yWMwQrCMBAFf6Xs2YU0B0n9FfEQ46tdaVLJRhso/
 XejHodhZiNFFiiduo0y3qKypAb9oaMw+XQHy60xWWOPvTWO4yqjoPK0aOE4R/AoFcowfrBh8M7
 BUaufGT/R4jOtkjFDlRNqoctf6+v6QCjfO+37BxsVhL+KAAAA
X-Change-ID: 20261208-mwifiex-host-mlme-fixes-e0a92c9a88e8
To: Brian Norris <briannorris@chromium.org>, 
 Francesco Dolcini <francesco@dolcini.it>
Cc: David Lin <yu-hao.lin@nxp.com>, linux-wireless@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sebastian LUCAS <sebastian.lucas@actia.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744525; l=2493;
 i=gomme600@gmail.com; s=b4web; h=from:subject:message-id;
 bh=UopA4fZ4IOZRoasQ4Uli/r5/bJgMzzrqMaNMRq7nJTI=;
 b=Ap2eTa2qTlyeUcgQuvcbH99Fc5woE/AbnOAllvRHRvhMLEsiLsn+48OKTg4DM8hoM4ILEbU1/
 jytsEdw6J3QCqOM98FvrKbYCdUtW3hNeUN4C00gMTWfnujhWYVvC5Po
X-Developer-Key: i=gomme600@gmail.com; a=ed25519;
 pk=/HiazxZc9wDoTxBDZT9YkSdrk6MXUAFD28cKiEMk0Po=
X-Endpoint-Received: by B4 Relay for gomme600@gmail.com/b4web with
 auth_id=1801
X-Original-From: Sebastian LUCAS <gomme600@gmail.com>
Reply-To: gomme600@gmail.com

Hi,

Here are the mwifiex fixes we needed to get WPA3 (Personal and
Enterprise, STA and AP) and P2P working on an SD8887 board with host
MLME:

- Patch 1: support WPA-EAP-SHA256 (WPA3-Enterprise) in AP mode.
- Patches 2-3: fix P2P GO mgmt frame registration and pass the
  requested deauth reason code to firmware.
- Patches 4-5: fix device removal / iface work races and queuing on
  workqueues being destroyed during teardown.
- Patch 6: defer host MLME STA rx frames to the host MLME workqueue
  (avoiding 12s cmd timeouts) and report AP-initiated disconnects as
  deauth frames.
- Patch 7: enable host MLME and disable ext_scan on SD8887 (ext_scan
  can hang the firmware alongside host MLME).

Tested on a v6.6 kernel with host MLME backported (SD8887 firmware
W15.68.19.p75), and rebased / build-tested on wireless-next.

Patches 2 and 6 carry Fixes: tags; happy to send them separately to
wireless if you prefer.

Thanks,
Sebastian

Signed-off-by: Sebastian LUCAS <sebastian.lucas@actia.fr>
---
Sebastian LUCAS (7):
      wifi: mwifiex: support WPA3-Enterprise (WPA-EAP-SHA256) in AP mode
      wifi: mwifiex: fix P2P GO management frame registration with host MLME
      wifi: mwifiex: use the requested reason code when deauthenticating a station
      wifi: mwifiex: fix races between device removal and the iface work
      wifi: mwifiex: don't queue work on workqueues being destroyed
      wifi: mwifiex: fix host MLME STA disconnect handling
      wifi: mwifiex: enable host MLME and disable ext_scan on SD8887

 drivers/net/wireless/marvell/mwifiex/cfg80211.c  |  24 +++--
 drivers/net/wireless/marvell/mwifiex/cmdevt.c    |   4 +-
 drivers/net/wireless/marvell/mwifiex/init.c      |   3 +-
 drivers/net/wireless/marvell/mwifiex/main.c      | 106 ++++++++++++++++-------
 drivers/net/wireless/marvell/mwifiex/main.h      |   4 +-
 drivers/net/wireless/marvell/mwifiex/pcie.c      |  15 +++-
 drivers/net/wireless/marvell/mwifiex/scan.c      |   2 +-
 drivers/net/wireless/marvell/mwifiex/sdio.c      |  19 ++--
 drivers/net/wireless/marvell/mwifiex/sta_event.c |  15 +---
 drivers/net/wireless/marvell/mwifiex/uap_cmd.c   |  12 +--
 drivers/net/wireless/marvell/mwifiex/util.c      |  33 +++++--
 11 files changed, 159 insertions(+), 78 deletions(-)
---
base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a
change-id: 20261208-mwifiex-host-mlme-fixes-e0a92c9a88e8

Best regards,
--  
Sebastian LUCAS <gomme600@gmail.com>


