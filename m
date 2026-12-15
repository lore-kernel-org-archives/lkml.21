Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308578;
	b=ar6ofT/jmBIIfpoTSeX95dlQGziR8/lqs5hIyIfyPxcu/YOKVfpKBrch2yWApCvcD1Uq
	 jtKRfaKFqt7LFHXm8LvDbM+iFNaV673ABXoIdnkKXQuayLozLq9neDjHNzwgM2HW5/+TW
	 AwggRUke26Hmgk6KxavYaJ7diwAcPQgs4LV7WT1dLld0j0jabbx/ZOkRWHfayEoDk1ncK
	 R1fNN3lL97xOEfLbf8ijgDGzQTvufkycg68jX+4Yc3yHdJmYwFT6VHGR0Wz7YnqA1xHS7
	 3aye61m/MiwkH1DW2DdxTttK/aetYbE07WsfDkCtW+vWfusJvZ8feytXI+71OmBbIdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308578;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=AKPHmoTBQcQRcw/eXBkL7W3OSjcwRKO1sYIYccOHNYo=;
	b=Ha9eruDED0dz5wskzBWzKrlk+AjK1fw9c3XbJ3GvP45Vd63pD2oO/agh3ZcnunwAOBDO
	 FxQe2gDNm2Y4CRvNDk8VXhTawrH0W90tixne8ZOtL/y1Mlt63AmWJdPW8vRWU7iUFVjlx
	 kw5XckpMMGsmSvEskAJXj32qBOaduxx+79foHeekCgUaWqIKOj3vcbsRTamPg3RLzdsac
	 ugs2cb3JvIMYlBtY+FcOy9ftHoV9dtMKGy5uCP/pabv3M/Pp9NhiVy8f/41Y5CDTmxdSe
	 yq1mM78LjW6NSufdJiigj7t6G944STXgTWmOr3xj+Bhkhrb+J+seizeyzwP/QQBSggA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DiaeT/mb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72F6606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DiaeT/mb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D39361F00936;
	Tue, 15 Dec 2026 04:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308578;
	bh=AKPHmoTBQcQRcw/eXBkL7W3OSjcwRKO1sYIYccOHNYo=;
	h=From:To:Cc:Subject:Date;
	b=DiaeT/mbHI2b9GN11EZTymMkTMv+uFNj7Az/0R0xQB1Gy1IzmHFfGYJvt4zCMws65
	 jFL6jeFBeoUbe6eA9f98t4/cb7R6iIiWbhFifyfHrtp9N72YTQZgOEG1mIFSM5hKC0
	 gR5uv95OtlykDTpj0muIjSSSsOQFpaTuy0onQe/TcLhYBhznA/3L/8rzUboxTCvSqL
	 +seyD9DXn/IIeN7XwCaPHmyy9KcxHx4BIDtjezBS20dTs4tIVGnHwArWNLYaibkWD6
	 VazZdDQIDvtae0p4yd/nXZaS6pjtuJSNe95H2OXMguo9w+uYSjWqzhKbuYpRn5eBXQ
	 4YXkCTjauGGtQ==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] w1: drivers for v7.5
Date: Tue, 15 Dec 2026 05:22:42 +0100
Message-ID: <20261215042242.11035-2-krzk@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1674; i=krzk@kernel.org; h=from:subject; bh=UyAXy2+aQrMkaS10ARdoR0gcpWWQuiDKyz/FUtg6eR4=; b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrIMCS+vL01ZkQLBynaCMT1ZhayN4dX4/qRhKlF I4gK6S6cK+JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayDAkgAKCRDBN2bmhouD 10JpD/9O3iYuUhLitt67ZEfH18olIc7Uu/LeVNPhBYtcXstF0M0bsQHGoeofZYXXAEhEkRL/Wir lVrqTaZgKOMV9FlQxixD9Yu8+vp8RaZUBk5oS7shkv4Eghg5ioe0BSzAKrf0xU6TLynfLmiBnYp r6z/uwuAlPea7IhCIfzB9J4Vssha6VeccN2Xju+qmP0FoMyYBzQQOQucVXjeTX4OEOCLu1w7abg 6SZyZX4Ji75Q/3pgseFSsOpStxHV+cTxr9OJzQ58+LFvpzRcp7EabqS4RhnMWGaF0WpTQ0/n7tr oEC4cRp9+lS2Xe1xopJXFV82NXvkHH0DBrYJA5DZNKEJ29/hdlJXeNgXE8fMF699eDH70VRRZvv tp0KbC0FajcA8PLzqUW5SiWSOiATuFoT2jjN+437ecKelF5kIZqF0LQaQDddp7gx9G91/wnaWsv 19xhkXXU5evhqqbhgBcNczO7IX3Qud5idZ8rKXpNbLTDvUlWt7MzbJHtAFvA2f/HgV8iTHF5b0g +8fMVUo8BmxtTX+Lo/HXxQlIYuUoEc3gIUqGtEmgZ/XlETYBeEx+619B6ihkdDzcqDiQskBs3te g1ptNpmHDsdNhVT67Rtd/A5Tz162qQ7yASA2lcY5XaY2tvx1KDqP51LQi3LvyYUv3ekG2ALL1Nn u7MVdmFne+g+fbQ==
X-Developer-Key: i=krzk@kernel.org; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Transfer-Encoding: 8bit

Hi Greg,

A few improvements for w1 for next merge window.

Best regards,
Krzysztof


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/krzk/linux-w1.git tags/w1-drv-7.5

for you to fetch changes up to e8bb5d130f2592632897aaa8e4e05a908a4847d6:

  w1: sgi_w1: Search the bus only once (2026-11-02 15:08:34 +0100)

----------------------------------------------------------------
1-Wire bus drivers for v7.5

A few less important fixes based on real usage of sgi w1 driver:
1. Allow CPU reschedule on long bus scanning operation.
2. Reduce the number of searches of devices, if these cannot change
   after probing, e.g. for cases when w1 is soldered on the board.

----------------------------------------------------------------
Imre Kaloz (3):
      w1: add a scheduling point to the slave search
      w1: Let bus masters set the search count
      w1: sgi_w1: Search the bus only once

Ivy Lopez (1):
      w1: fix spelling mistakes in comments across the subsystem

 drivers/w1/masters/ds2482.c    | 2 +-
 drivers/w1/masters/ds2490.c    | 4 ++--
 drivers/w1/masters/omap_hdq.c  | 2 +-
 drivers/w1/masters/sgi_w1.c    | 3 +++
 drivers/w1/slaves/w1_ds28e17.c | 2 +-
 drivers/w1/slaves/w1_therm.c   | 2 +-
 drivers/w1/w1.c                | 5 ++++-
 drivers/w1/w1_family.c         | 2 +-
 drivers/w1/w1_int.c            | 3 +++
 drivers/w1/w1_netlink.h        | 2 +-
 include/linux/w1.h             | 5 +++++
 11 files changed, 23 insertions(+), 9 deletions(-)
