Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057288;
	b=PaDkWUEDTRjnvILCVhAwG5UeOpZB7quGjMXTndDc9J9t/enQg+iMd2IvKTMP5W1iNwXL
	 2RJDrMYLXkPXTDb8ISPWBvGaeXpthK8QV7/fN1y5/nRnNaUcW3QdFxmHqqjzbByCk/2NW
	 qg3i73Oj0nSPBiSXZi47O8fkpSYSq1lP1Omee2AtzUKRFxMaHbMosb8xtxcOmYUEhdW/b
	 WWGg0CUwkYCdV8TSgs+Qv/EwjTCDFrDhJzq554s/ZyLUKU9RDfBcAdv0Ox2avBOPK8yLe
	 6p4/RoGRBzeYyjy1dEeUhxnATnZ6CwUPYCLhvSOz2zjhdoyCXR7eMBeNpi6efMOrrpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057288;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=S8sBE+Huezrw5LMrWtC19SoPd86fzSBlDZ7jrlgYtOI=;
	b=HCvQs/z2de5QwJK8EEsbLyUgv2u19yDGh4ChP43VjY1h+jSkiPOhEXIB7TV2JygBnke7
	 C6qTel4q6k3hgqs1K8PAeEEXbYxh1ZbW7bHJmEkySToSZefdr0ko5HJSui6zmnlC4GtF2
	 EflL5nKCgFc5OadxfsLsnewH9SEisuonbuBam+dJz4CTdiHCWdJ7/HuN4Ei73eTMQoLhk
	 728UJMAMZdPclqgom8i40Zjt4fvaQgLgRgDZ2x/PbGNCofEaJBWGuypOTtgea8sev8wqA
	 DqF6HOZnyoGu1iDTiFcc7vc2SE/6NYPpOQgikdC2ATDxPEqWT4NMMNzDehWOrw5OnqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=onurozkan.dev;
	spf=pass smtp.mailfrom=onurozkan.dev;
	dkim=pass header.d=onurozkan.dev header.i=@onurozkan.dev header.a=rsa-sha256 header.s=protonmail2 header.b="NM/Z0RwM";
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F15606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F15606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=onurozkan.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=onurozkan.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=onurozkan.dev header.i=@onurozkan.dev header.a=rsa-sha256 header.s=protonmail2 header.b=NM/Z0RwM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onurozkan.dev;
	s=protonmail2; t=1797057283; x=1797316483;
	bh=S8sBE+Huezrw5LMrWtC19SoPd86fzSBlDZ7jrlgYtOI=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=NM/Z0RwMnZsKe/ucDIUO/w/aqkEZ1nE2cQ4w7KjCYTnTTcBgWT7E4Ap+NoY5Q6zZi
	 q1xrSIRkFLEqHKICPOQIQnSd4dhqAZLFFvtvaLY5sGRPx/SUya8Ko62apJc//CD1lp
	 q1YYMeNvzzADwCsF8MRXvZ5gbG+PxKYm0vJ1jfDI61OoZR8FQxLiYdUisDYW2F2UtR
	 4SxKkn93eB8tfoXxJFuyIAa38pm/KJaMQLaBf9xsSEHhV1XUM/L53s21Qe5wCJNAmu
	 lc73HREnXWUJUlVZGvlVFCgUhBeWq4wX2G0a07W6gn9UStU19KubqDPfi5hB35h4Ty
	 lY4eqYV58M7ag==
X-Pm-Submission-Id: 4jmc9l2NZqz1DDLH
From: =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
To: linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	dri-devel@lists.freedesktop.org
Cc: dakr@kernel.org,
	aliceryhl@google.com,
	daniel.almeida@collabora.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	boris.brezillon@collabora.com,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
Subject: [PATCH v10 0/2] drm/tyr: GPU reset infrastructure
Date: Sat, 12 Dec 2026 09:33:30 +0300
Message-ID: <cover.1797054767.git.work@onurozkan.dev>
X-Mailer: git-send-email 2.51.2
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add support for scheduling GPU resets on a dedicated workqueue. Track
the reset state to avoid queueing another reset while one is already
pending or in progress.

Use an SRCU based gate with mutex-protected reader admission to block
hardware accesses while reset work runs and wait for current users
before resetting.

Stop new reset requests during teardown and drain any queued or running
reset work before releasing the device resources.

This is the initial reset infrastructure only. It is not wired to a reset
source yet as those will follow in separate work.

Based on drm-rust-next commit dafa9218c3bf ("drm/tyr: reject firmware
sections with oversized data"), with workqueue v5 [1] and clock
typestate v7 [2] applied.

Changes since v9:
- Adapt the reset work item to the ScopedWork API in workqueue v5 [1].
- Adapt MMIO gating to the pinned firmware and MMU layout.
- Use the Clk<Enabled> conversion from clock typestate v7 which disables
  and unprepares clocks on probe failure.

v9: https://lore.kernel.org/r/20261122-tyr-reset-impl-v9-0-ed42d8f513ec@onurozkan.dev/
[1] https://lore.kernel.org/r/20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com/
[2] https://lore.kernel.org/r/20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com/

Onur Özkan (2):
  drm/tyr: add GPU reset infrastructure
  drm/tyr: put iomem behind the hardware gate

 drivers/gpu/drm/tyr/driver.rs            |  70 +++----
 drivers/gpu/drm/tyr/fw.rs                |  20 +-
 drivers/gpu/drm/tyr/mmu.rs               |   6 +-
 drivers/gpu/drm/tyr/mmu/address_space.rs |  93 +++++----
 drivers/gpu/drm/tyr/reset.rs             | 242 +++++++++++++++++++++++
 drivers/gpu/drm/tyr/reset/hw_gate.rs     | 106 ++++++++++
 drivers/gpu/drm/tyr/tyr.rs               |   1 +
 7 files changed, 448 insertions(+), 90 deletions(-)
 create mode 100644 drivers/gpu/drm/tyr/reset.rs
 create mode 100644 drivers/gpu/drm/tyr/reset/hw_gate.rs


base-commit: 3eaaee951e45f1d0c3027c59393a9e44748bba6b
base-tree: https://github.com/onur-ozkan/linux.git tyr/reset-impl
change-id: 20260813-tyr-reset-impl-93e951f996b4
-- 
2.51.2
