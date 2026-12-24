Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078693;
	b=CGzCd2/Mtc9z+4FxcAQiTNx2o3a2pBpEE6nt0fn/if7q461laSrcrYtQaWApZ3ztFcvu
	 4Ggh5Z5FQkejI/pQ8yj9xCYEyyQnKb9MkgWYI/ZoNucikQh9nnSnXv9xdewFFGHPNyeRB
	 sWHXFODk0bdpiJgPu63N+xXTYDhIOzR7ducjY5ng2JYx14kdlOEUCsogyv/51eMKKzu5B
	 f5Nq0AQ0G6vcQfvEuVjV90eF0XRNgaX+969EwmpfYmTL5nb6pZ+1VyBi1O3FViiUBkMT3
	 9O8FDv0nyLuqQ2U4sHmAGvL61LGMD9l3OW50j3yMBCMfCuGmmAirWnrupOLIKFdst9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WVMCOfYrTnNqvEwLKjUgUiD2Mpwo/QTanJRHeCGuPe8=;
	b=RIa6VnneYgNgH43OAwuRu607YGD/fRnwhXdRzmWQUOc5n7K7ePH5/mbSAJODxiVqbxGT
	 Ogg/aaiMUmftpGdr/qn7EvP48qIVJQw9kK7R3EWhPqktQzrCtEawomGhZ6h9O1BEN5AXR
	 IaGHdSq+ecoW45h8wrMMvO4tg2o8zk3Wm3j31QqNFX7Di5ZCbrpX2lU9rq9PcQEXjs12E
	 3zRJIZQGJZ/Ms1VUAZjUYjXPelZYN671ikPOZASzAtilpmtKKHa85OceHJ2o4I+/myBj8
	 H/YXjPT1jZdr+ZyJ4ucthxqrflqk3tnzWE8mz6vb3QA4VqeN/75zy4+HY/yEpIUCBIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OcsqbGEx;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF36606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF36606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OcsqbGEx
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so772628a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078692; x=1798683492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVMCOfYrTnNqvEwLKjUgUiD2Mpwo/QTanJRHeCGuPe8=;
        b=OcsqbGEx2gIxobyVEtlfFqoDWX1xHrzty8sEhgpTZ8tNXvWOa/UpOQCqZGwxQqYLsl
         qWeku93BM0L6357lcJZrnwDqIaqMQa857YGmyrlUXnIAveM+/1LoDRR1EXFemhdjSj88
         CPI+aw/EZsWG0Dlv/ndbpHQoJTH2jgbDRmY9Bv7sLgYYT1yTWBbbw82wyxxtooCl0g6H
         s3sh7CzA8j9q7RYsJPSrydKF7hJbqPYO2XykwjRGWJsXrwI4A01C55vVlzL6ydgRaZg3
         +mXhSa3y4SneLZ5dsORcTP+tQH56EH5SS5dppoydT7qIqoiptlXcGVrHcFkQ+YAJAOcC
         zW5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078692; x=1798683492;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WVMCOfYrTnNqvEwLKjUgUiD2Mpwo/QTanJRHeCGuPe8=;
        b=IQlKWBg+NkYPMd3ROnFrohmN7SsZXBNg9Ki7uAhHgdd7jgujCR8D+q9s8OnEFGyTGT
         axjPDa8cIdPkPHZ7Bj+U2Y61QchBjVF+JepYyLPGl5c3QXw4pohj+oGuGrhvH+BfeesS
         UNZTSvkExbUWRFgqn2u8BgpxrvCzawNhcSee9hj11+nMyV7by5GQ+gnsxiGYqWbN8fpE
         /nGN8wFiFfmnbf4Tbq42CbQjSYtab5gL6alMtpqFZO1yit4h/cC1e2OvT8NJ3pCBfert
         XTQdKIUynw8DtcWbb8JLhqLZ8SVzlKnV9Z+i1yQEpkPOq/u932/Vo0UnkIB4gn1bWxDM
         nVZQ==
X-Forwarded-Encrypted: i=1; AL+hErGtzWIZ2wuqVhN6aHiBpJ++yuBAxHTTCcR1rLfJcmMB/nnSZ33uoxul3CpvalpOgJb61FkObvcnaWKNYpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjvGuT28vnYnQLRb0B2h61T9rXfpwFuLMDadOxm9vHthSdtFWM
	eazr1UqOeJDavttwZTT2hRVlF+yyJtGqEQE90oMCgwTfFC5ShiDnoYx3
X-Gm-Gg: AZFdTZdoHghjGA8VxYyYHrVfNGivRmNB6lo3MX5Crz1dKQqY9T7OUj/jrjGIPK4Tf0B
	jjMvYTn4chTDrEqQLfFo4q8edV4/wHeVm4DqFBardOa/E7StJrpKyvQcZqkiUbNiArQIk5UgrNv
	VP4fXUBTsaN7OjIXABQb7ifpKvq+R8vtKDkVbC3j9dR6Hff8beF/ogtpr588W9rta7pm//8rDLm
	93JG/JDriZW6Zn6BBF0i966NNxb+2oft/1KLrpnhwWPcXCPX60D3isFp2bbJlDuBa3AdhRBMJop
	VsFfIYlp3P/n7fJHgTQJ5rx8fYBZPkGHY2/HLRkgte8psFdpD1JK1Emc9JmeivhbzSwaXoBaJU9
	+E5D7DbB8g/fwmtuAt0ks5bX1Ona7C3y93HdYiE0ujX4V4V19Mja2SfYEFUB+tl4sLpFzvtAOjn
	x2ME4kqNTlhVWy12V2zdrjANhK7Ix0rJ6gKCbwjUWKH+MYg2HfHbWc61zBlBP8gJqCVn83T9/Hk
	uiUOKrJRJcvutL2yz3/IbSe2PS5NUMt+gLi3i3mLhBiH9uKYnbH+kP/+h4/OllEZbZCWR10rIXm
	fpTL/mX+ZilE0OoO7sbG2tXIDo7xvpoyjuYR2TMAMpth4Mr/q9kzI/kRoARzYVDUHMpGxELB5V/
	8aPpqvZwPWDMv+nojUqaL5xfldn2pSIEe
X-Received: by 2002:a05:6a21:ed0d:b0:42d:c156:39f0 with SMTP id adf61e73a8af0-430dd41bdd7mr7211669637.49.1798078692270;
        Wed, 23 Dec 2026 18:18:12 -0800 (PST)
Received: from yafangs-Air ([240e:46e:1b00:3f6e:41d9:d74d:bef7:e815])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143adcsm12286895a12.14.2026.12.23.18.18.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 18:18:11 -0800 (PST)
From: Yafang Shao <laoar.shao@gmail.com>
To: jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yafang Shao <laoar.shao@gmail.com>
Subject: [PATCH v5 0/2] livepatch: Reduce tasklist_lock contention
Date: Thu, 24 Dec 2026 10:17:57 +0800
Message-ID: <20261224021759.37443-1-laoar.shao@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Patch #1 fixes a pre-existing issue on PREEMPT_RT, which patch #2 relies on
Patch #2 reduces the lock contention in the livepatch transition

Changes:
v4->v5:
- Patch #1: use preempt_disable() for current task (sashiko)
- Patch #2: use preempt_disable_nested() in klp_copy_process() (sashiko)

v4: https://lore.kernel.org/live-patching/20261211155923.77140-1-laoar.shao@gmail.com

v3->v4:
- Patch #1: move the preemption disabling from klp_check_stack() into
  klp_try_switch_task() and use preempt_disable_nested() there, only
  for the current task (Petr)
- Patch #2: improve the commit logs and convert
  preempt_disable_nested() into preempt_disable() (Petr)

v3: https://lore.kernel.org/live-patching/20261126072829.97792-1-laoar.shao@gmail.com/

v2->v3:
- fix a pre-existing issue on RT (sashiko-bot)

v2: https://lore.kernel.org/live-patching/20261123024119.16154-1-laoar.shao@gmail.com/

v1->v2:
- improve further by skipping the second pass if the first pass fail
  (Josh)
- fix race between klp_try_complete_transition() and
  klp_copy_process() (sashiko-bot)

v1: https://lore.kernel.org/live-patching/20261117130848.65142-1-laoar.shao@gmail.com/

Yafang Shao (2):
  livepatch: Disable preemption in klp_try_switch_task() for current
    task
  livepatch: Avoid blocking tasklist_lock too long during transition

 kernel/livepatch/transition.c | 64 ++++++++++++++++++++++++++++++-----
 1 file changed, 55 insertions(+), 9 deletions(-)

-- 
2.52.0

