Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671480;
	b=17kOEb85isq2CdJozyI2+Darc00frbTnjYEqU/ZilPdxMNdb3cvCsiPLYprU5BXqIjrb
	 vkAREdM8eC0WxHMI13PJh4Hd6K4RlbOG4CPL6VPvMjavlsr7OWehFWYRXj7SoGMmf2/VD
	 cO8SlHFxyvVaEHwv2AkRglM+tYu/u2FDuMjhwXhKMSZusOUOeNrKc4czh+DAIaE3GJQqF
	 VJH+ZBX+KeizcaUAtvkVjk38eNPiRTMId1MSczu5KaDuKk60N50HrB6pm2GURtcYRzW5v
	 erm/Z8MCzZ5JbB2Y5T5f8KFJ6+qPDYiz0A9OzJuPTnPobwYxzb9o3ah0lGA5Za1jadg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671480;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=VmbIIE/MrF+IOzc/tGQ6dB93xXEJJe0WFOO7OL+R0Ek=;
	b=oT7pi0i3k851GLa/KA8uGUuFhh9nrdLxmIYDs6zfZzguq/HD33/5k5/9qYhTN+y3Oj5l
	 pstMjujN6zuGU48VOVh4lnmVDW/n0vP94lGN3t9lBknW99IjUsYGRp+0xY3oMVqXyXY10
	 HwdGvCq78tmaKqgaSY34wDorLhR3IouZqagX4Y7mT5eU6Oay47OJENPIKXLW7sCWeu5t4
	 N/7/4BwLx/8jSBGhsav+oHq7JEGZAUDE1TZzmtgLoMpo+W3SaetKEHcbknHybxz9PHU5g
	 SQ7EJomSMmZX++8hvLBewaTfBRjh7KUSBjSryspVws+tzWDLkhpwNolH+Hp1EwTI5xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMj2XwXN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2AC606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMj2XwXN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9643E1F000D9;
	Sat, 19 Dec 2026 09:11:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797671479;
	bh=VmbIIE/MrF+IOzc/tGQ6dB93xXEJJe0WFOO7OL+R0Ek=;
	h=Date:From:To:Cc:Subject;
	b=EMj2XwXNgTDmBHDnJx1o2L1ocWxSQAKq9IiOGtFsMK1CRxeeRkoRt5zG7zFbWWO7Z
	 gg937r+2YXGPBcdczo8ofZ8dxLBqOKZeoQEDs9gclTNhI/Qy+0PJEHxkclFN2QgD3B
	 4e4P9wllJ28QSPriLv35x8a4u5h5k8Vauctpf4u7gil/R1l9GNGYGOdRvgHvkTTXSM
	 GYmRA1IA19Yzky5nHImPByVu0bto7z0Fwf3mveCS/srgbKOa8IAhic6L0EUgt8Frwk
	 qJaV3quDmBcWq/aEyLsZjVNyQK+KyneE2/PL4HkZK2XKbH4BfCRTGBSk2HaZwXGc4y
	 jLS66pxj2QNtg==
Date: Sat, 19 Dec 2026 10:11:14 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Namhyung Kim <namhyung@kernel.org>
Subject: [GIT PULL] perf events fixes
Message-ID: <ayZKMltw35i_kuFw@gmail.com>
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

Please pull the latest perf/urgent Git tree from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf-urgent-2026-12-19

for you to fetch changes up to 5be101d64ca8a26a1f513e2f449a9c9fdcfa6750:

Perf events fixes:

 - Preserve the hardware index field for missing branch stacks
   (Thaumy Cheng)

 - Fix stuck rotate_disable on fork() inheritance error (Ian Rogers)

 - Fix missing namespace and cgroup sideband records (Qing Wang)

 - Fix use-after-free in Intel uncore_type_exit() (Guanxin Li)

 Thanks,

	Ingo

------------------>
Guanxin Li (1):
      perf/x86/intel/uncore: Fix use-after-free in uncore_type_exit()

Ian Rogers (1):
      perf/core: Fix stuck rotate_disable on fork() inheritance error

Qing Wang (1):
      perf/core: Fix missing namespace and cgroup sideband records

Thaumy Cheng (1):
      perf/core: Preserve the hardware index field for missing branch stacks


 arch/x86/events/intel/uncore.c |  2 +-
 kernel/events/core.c           | 14 +++++++++++---
 2 files changed, 12 insertions(+), 4 deletions(-)
