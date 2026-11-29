Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958282;
	b=gz1vmiXELJzHhJ6mpsZdHIvdut81YUERWJJVW6KWbQHUN+wd/mBwAt9+dhcTrtrb7iVm
	 BvP8d7o/vpmolwz6sHCCwsAufRwaenv1TLp4LmUySmCmgfnqz4JHSAnZPWivBzJG9qtFS
	 MKw9El24FiAU0Vl9s6hSIJaQgDstJFcUuGmfawd1dx7kAtrn0TgvQB1iEM9vqRoZwRWz2
	 Ffh0r7URm2BwFvTsIrunPqYObCC3Lyo4espsHmUjZyq0WqkzXrpFlnXJMB92g2QgH6iCT
	 +8KtN9kFWJF/TZQRkTxkH9GdlZR/2aGcPefPRAV99dV2qBT5atElFeSYkz9B4g0eeLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=hoy4obdyI5dPD2NOaAmeHBhvxHMQgX8v/OYLLdUdt8k=;
	b=0MStD4f3KWu4BvwzhYxgJk48JUExp8x8p7YN/h69nmz+z6CgUQseiwSQNnvoAVmul6rh
	 PSlYNjG61yrrDvH96XfxRbOCdq6VZRB4b+5RVTB4Vfg8sPfsdQk+aG22nN/S6imYpVbHB
	 7RHYG4beZF2CUs8EBYuU6BsvHtCWg6NGI2SYFPuqYI3WRX4V5EWhiAMqAdRCBt2tgd1sA
	 t4V/7FPL18UDjWzWmvuOt7S90/BlHSXfC5HDXt/k9/1PUehq9eEMbnwb2cp4VWEqPF+MI
	 hHJ5sveI/hrmANpWwlKaNgsCLPCxWj1TkayNTQ6yauMcJX3uWnqAzOMqo8M9aeeUwyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hV8Kva2O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21D8606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hV8Kva2O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B61671F00896;
	Sun, 29 Nov 2026 13:17:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795958281;
	bh=hoy4obdyI5dPD2NOaAmeHBhvxHMQgX8v/OYLLdUdt8k=;
	h=Date:From:To:Cc:Subject;
	b=hV8Kva2OHlUlWNkaEaLlUNv39X0MlRivVoQeW1aIlr3/3YDbySnM7A9iotmKfL7sM
	 DA9Yyl7aRjprawMaoSctvLfM2FcuWy/nB5Rd7MMR+hkin8GB4gSBirhhkW46KQ+NjN
	 kuU//5px+5XCG/IbdnAVOJr6wSAdiAp2kNEy89cGEZjEwrzTXstaxPDTBNQatxQuuo
	 Wy/GfdMZ3CwQkixRBvPyJwhiwuzTx9vPUEW4xW4SnVGzD22GzHP79VgRpUd+fAvWa4
	 A3lWTxGS0vcb9ToR6U/wxtP71JwPxCmE2ed5bt8Y+99p227d4Hbpgi1rPGtyL/UpMm
	 6Kdfn2h18DAsw==
Date: Sun, 29 Nov 2026 14:17:56 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@linutronix.de>, Will Deacon <will@kernel.org>,
	Waiman Long <longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>
Subject: [GIT PULL] locking fixes
Message-ID: <awwmBLfHsoxhYO8y@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Linus,

Please pull the latest locking/urgent Git tree from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git locking-urgent-2026-11-29

for you to fetch changes up to e2652119b5944e7732ff856ba8057afaa28f5ac8:

Locking fixes:

 - Fix the __bitlock() macro definition (Bart Van Assche)

 - Disable context analysis for __free() helpers (Bart Van Assche)

 - Make the srcu_dereference_check() reader lock check conditional
   (Bart Van Assche)

 Thanks,

	Ingo

------------------>
Bart Van Assche (3):
      bit_spinlock: Fix the __bitlock() macro definition
      cleanup: Disable context analysis for __free() helpers
      srcu: Make the srcu_dereference_check() reader lock check conditional


 include/linux/bit_spinlock.h |  2 +-
 include/linux/cleanup.h      |  6 ++++--
 include/linux/srcu.h         | 13 +++++++++++--
 3 files changed, 16 insertions(+), 5 deletions(-)
