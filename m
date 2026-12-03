Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325539;
	b=WNonpvZhqIev3Y9oUNxU2Df6I3+Q6nN+44Wm3hnYS3rfNNVrIUXqAycFcgbRZ4KTONdx
	 lSJTPdVTsoxyaTvEOWuFpDNnaPQF9MXEK/OTf5Kr0P/BR8hsSgByBoKbTthIhZbNQD0C4
	 q/w8BBt8XCfbht8+eLatwb3YLB7bNQe8mf0lM65EGywtGZbNC68/1IM8oP5SxueVN2D2+
	 X4+aDZFHQSshRonmuRNbyg40C5Wp4HmK6tCAZfF5mc4eHvE60ds0NQilKvpHMewwaL9+i
	 T+x82ekxAiRVhFIUcu/IsP5zAnwO4BIE4n/+dT6sI6DBj1VgPtQDRFYtDGZND+ylqLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325539;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject;
	bh=zrTE/vsD5/WS7/QGczNInYLg1JSkA9wCGto/5rrMCTg=;
	b=S9JygDmsWOp4ruuv66kC+sEvWhHf9IZkxlSyEV+K4QV6/a6jk1R8kEd9R5Bbe9pPUk04
	 sOZOU/VR4rqusVl37veCrPS9Mk3FiRA9wGcMmkj/3U8VKf48wXn4sEWnV+jXUhUCUZ2eQ
	 JdvoNgjDrNNAe/kBGwNYnHuvG5xqWETvTxatMQp5ifofxTzgCAPaMq8Auqw5Fciuozmlk
	 4UF+ID7/TLrwa1lx0KPSsF8nHJOPq0k0D7BC+6apl7a9RVm9slyf0tFeAeEh4yImnPIhG
	 VFlrVB6wmguNv+e98GspbxsYJgF1eJnb1uAuwK8ZVm3DxKrjmghlnpcz/1JUV2ypoaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S8Pr/sxV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7234606A687
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8Pr/sxV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38351F000C2;
	Thu,  3 Dec 2026 19:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325538;
	bh=zrTE/vsD5/WS7/QGczNInYLg1JSkA9wCGto/5rrMCTg=;
	h=Date:From:To:Cc:Subject;
	b=S8Pr/sxV2aeWySJ7DjAIS3ZdIwbkjODiKip5ICFsME/t2RJ4E7ECdjzNgmIhCJZzU
	 dVEc4E2PAeMob3W9tR7RdTC1XMlcx78VdicCIO2hhOZADn16sWIKWkZCV6dcujCYLz
	 NsQWI4p0oX3dE4ftjD3HCpLk84ITDtDn0+1SmEM0m3TavynO62n12KOnJm9gImXCeO
	 ZmG6vFv/jjO/tK53YMG+2LY7Z71zvgi8uKzV3JyO16PBzNcDHgybTPr1maTMqpzVz1
	 b6ZpP36zlErVz0iMq8sOl22afuGyNgNZgWJfbVCRMPovhbrS3TVbFWaoOdKXZSW6sA
	 q/f+RD0rQCvSg==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xZCKX-0000000CJ3h-3EA6;
	Thu, 03 Dec 2026 14:18:57 -0500
Message-ID: <20261203191837.131735108@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 03 Dec 2026 14:18:37 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>
Subject: [for-next][PATCH 0/2] eventfs: Fixes for v7.5
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
eventfs/for-next

Head SHA1: b6c62c58070a5753effc31e813b19959a095470a


Steven Rostedt (1):
      eventfs: Add kernel doc to eventfs_root_lookup_ro()

Youling Tang (1):
      tracefs: Fix typo in a comment of eventfs_entry kerneldoc

----
 fs/tracefs/event_inode.c | 34 +++++++++++++++++++++++-----------
 include/linux/tracefs.h  |  2 +-
 2 files changed, 24 insertions(+), 12 deletions(-)
