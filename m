Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209502;
	b=w5uqmmfxNV030Ibabfr72+ezcZ2VKdz3rQz16YqrXBrYXiJY2Hc603VUieJtUpVVYbpd
	 9ZVHWgRVfdDUn5XDfM2HvDpoMsmt57UZJwjoEXhFMTlWZ3b6sT77LixbDPH4VaAlLluFi
	 SrB8wubhh9BD2YDYfkEZrQxB10jgUVvBLXJT8cj9XnR1BuV5AG328JdONwTBblY1ClBb8
	 kfwGpEoYLZR4xaIkKCtyLL5/DgDFiBV719Kacrg7UAb9fePIRrr72kkkfBt6ud4BkvMIv
	 UXFYP8VxK2wYOHiryVJ1w20u6XwMXTUYH0V3eno1RFswoIqR6Q6C9ydDsyM4N6s4NbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209502;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Anti-Virus-Server:X-Virus-Status;
	bh=wuX4u9ihTDv9h06c4qLQox4PY12LS778WKoDbbUAmf4=;
	b=BgsUnyPV6kjsh0jOv4YTc0XAE3NrsFNf1Ax6xV1erQvELwgCWuT6slT3SXpEQyp12HLM
	 pie//XgSIwoKu2plkHIm/Emj3znyFdrkIg5iLIasVkaccShDPRJTjhgyjZZiTe+zqTCtt
	 csA9S6MnEw3gqrfy+lArCNW/KvGZUgQWu3hnGu1ScaN7m4tv5XZkVelF4or1rCr+HG7Sf
	 nUB/nWhioDSzvHPk4rB2JKFqvsPPJOdQxj217w8cs/u8pzZb1GE+4YdWn03+zsSz9lArZ
	 +kHhe1SWge2uqiOiyMm9NAh6FK+8Pjgdd6ANuStv6zuLaIVorcGuo4oglkKuf9WMFVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76182606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76182606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BPEcIqC085299;
	Fri, 25 Dec 2026 23:38:18 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BPEcIDo085296
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Fri, 25 Dec 2026 23:38:18 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <52f17d5d-7422-4597-9653-497370255294@I-love.SAKURA.ne.jp>
Date: Fri, 25 Dec 2026 23:38:19 +0900
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Subject: [GIT PULL] tomoyo update for v7.5-rc1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Anti-Virus-Server: fsav215.rs.sakura.ne.jp
X-Virus-Status: clean

The following changes since commit cde3229c62e53217d0623f0332513898831d1411:

  tomoyo: Drop FOLL_FORCE from tomoyo_dump_page() (2026-12-14 22:31:37 +0900)

are available in the Git repository at:

  git://git.code.sf.net/p/tomoyo/tomoyo.git tags/tomoyo-pr-20261225

for you to fetch changes up to cde3229c62e53217d0623f0332513898831d1411:

  tomoyo: Drop FOLL_FORCE from tomoyo_dump_page() (2026-12-14 22:31:37 +0900)

----------------------------------------------------------------
Small cleanup.

Chris Down (1):
  tomoyo: Drop FOLL_FORCE from tomoyo_dump_page()

Thorsten Blum (1):
  tomoyo: Use isdigit() in tomoyo_numscan()

 security/tomoyo/common.c |    3 ++-
 security/tomoyo/domain.c |    3 +--
 2 files changed, 3 insertions(+), 3 deletions(-)

----------------------------------------------------------------
