Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671580;
	b=Jv6k6zHmp/TXItceqti1pQpus+uPZmwqujY/3aXzZ6wBcBsQUoWinxgEnt0kCvKDWI1Z
	 fzjICpx0tEtVUgU6bm513kOQr0s7Rm+2XrzLeF6RfuYvSdi928RB29zE2bZIyYZR1G1Ph
	 7ka4DQYZCQf4lRplKHbmywDyXTeo8PX/O9PotDZ8wwqDzDE9O8BfWb2Hud4TiRKqEqlDb
	 cOz03QQ/l/opZD55Q4RlIH0ySSp7ADG4HEtpwGZp5OUid+ga5GJeHeoCZRAgHb38rS3sd
	 gjei/E6OyYcfXSlNNyd21ir/oifVd9jdKt/veqqEQpQg5LAxwId3NhamHxjNA0Ra8zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671580;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=xTHX2wgf43Wk1n62ASIeLNh2Q1LFFwdD2BZd3JKpyKk=;
	b=YJMC145sB3Crvg6X972AG+Oskh5+CwjVsbxJnfPrUOcE6dZ7WAOLmtFwyDnzrU/Svd+R
	 hRAgoiD9vbapdNkTwGB4AUOh22mcxag06kqO8SY/ZHobM2zsRi77c5hL/q0RZGsmOKXf3
	 oynWR0FDtHkzWNAl176Oc5MVFq7YQa8E7vFu8FuDLoy7TTGPDCUnDwmMkqAUaESIJBMjN
	 dyhcDHp2q0CQgy5rxxoFq/TNo8w5b2PlzwDigFbo0ShYeUKMgyUXuNq/FgVL8kKnLc6QO
	 MytcaZBx2h+AmaXevuwyfncn+Jz7eSqHz3GaX82xLq0tY3ddcJ9Mj7JgQVPPCgs+kIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FB7EtRuN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9583606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FB7EtRuN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C798E1F000D9;
	Sat, 19 Dec 2026 09:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797671580;
	bh=xTHX2wgf43Wk1n62ASIeLNh2Q1LFFwdD2BZd3JKpyKk=;
	h=Date:From:To:Cc:Subject;
	b=FB7EtRuNhlCQV0qz0tF75onlOxGYLc8EHBtPew33U2tsnehPnhaNpMhiJwv/woheI
	 sL7MZ3MzofX17Z9NMhrlMCex0/IbBunM9hVxfmmO68N6Y3Y1V1r2ua5JpdXb9J5DH2
	 yZ0o1eGss+a0Aq8QAYlIm4p311lLxc4gpQ3HJWQM8mP1VbbMtAj6y+kZJU4E+trVkh
	 HT+JVsyDibrIzrBA21u/zr6qBipd4hpw8gc5ExxA7VKuXMN44H0hOlpPuQC6T4z6/N
	 s0990w2rINcM1TM4xfm+0mveaRhXTXKUwHLQkUtYKHx3gv2QSnTzE1FUK2BciaBXQ6
	 +TX4XVaWIlY0Q==
Date: Sat, 19 Dec 2026 10:12:55 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Mel Gorman <mgorman@suse.de>,
	Tejun Heo <tj@kernel.org>, Valentin Schneider <vschneid@redhat.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Subject: [GIT PULL] scheduler fix
Message-ID: <ayZKl5e3N0A6V0bT@gmail.com>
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

Please pull the latest sched/urgent Git tree from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched-urgent-2026-12-19

for you to fetch changes up to e604ec6f3c03a222d3d17e2458c05307e9efac91:

Scheduler fix:

 - Don't lower rq->next_class in proxy_reset_donor() (Tejun Heo)

 Thanks,

	Ingo

------------------>
Tejun Heo (1):
      sched/core: Don't lower rq->next_class in proxy_reset_donor()


 kernel/sched/core.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)
