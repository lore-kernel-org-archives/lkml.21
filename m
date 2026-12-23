Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061535;
	b=FH1ZlNAyjWgDUqFvywxXqBLHBMOjf7od6uqUuo4uDE2lMBNYEo0NxTcPmAElW5VVT3of
	 0FsXvxaMQlM6wlhhFk9BAVGdRRxcZDFkG80KMd02RLWC6x3Uaf9qAh5XqL07LkpIIPF9F
	 pOC5H2RnV4Hh7f83xv/8c0p4GYYKJ/5LCIjBKypFuBP4apOkGyFlfFj+dEUk3XJlii3+Q
	 Fy1TLFW/DSpKseM+tBQjleLykQUhpvYo/GrO2HRmZ8g5e9G+D0AL0/v+xHVAJajNvAZh9
	 8MBAhQd1PXb6zjOCND0f2vbQJTtXxVY2PnFlAdRh0H9/eNF5A+z7ysiE1YFA/ggl1DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Reply-To:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=7ezqLspE9dSih6itj6cM4MkcfTmHOlGStXM7JoAPVt8=;
	b=yh8u3AvYrkVNMCnBgzuzXyaPQPQqE5kUUuvb84JVu9g7o2AiyTty0tX0Uza1OSoPivqq
	 OaNhcYEzDQCOpZtVrIovXdYEyDmrsKgvJRD3U6jW3/e8fMkGVmD99T3wrqqctn+R98biQ
	 LZencF1i1R44JP1UnsewgCsyyer/AJNEHAHkw6VZPPdvFPndWJWtbzRikq5Hl44Dl1I8u
	 cF7L2Me7pZwyE2NMpds8oU11485cWsGz4TrwxBxvk2Kqt8QhOv9V7vc52181K+8dw5hWm
	 L5Tea7IrQe49wqcKY/UQ9UVgSzshdrL6jkPGbNtpZZ8YnwclOd6cUvMLLOqRh3pGHdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=minyard.net;
	spf=pass smtp.mailfrom=minyard.net;
	dkim=pass header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=GAmIsioG;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842DF606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 842DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=minyard.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=GAmIsioG
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86611ce2fabso1435987a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1798061534; x=1798666334; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:reply-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ezqLspE9dSih6itj6cM4MkcfTmHOlGStXM7JoAPVt8=;
        b=GAmIsioGWgYTiSU18qXocMaCr+/BDunx3VnA7MtmTkemAudc97dhaDof/xJGMRq/aq
         /eN/pAE5XZHOi43BEnhWwSRYw27NGh5Ht+0gxswko593znLTMM+tQJUIoOeBGBE85K6u
         6+UA4b5JADq7mBoG4vliBxq9F7GZ1UONfrem7TldlPn60G+KFgH/hArLzNQbSEuTRBmD
         eLMbcV4PdYpbAHUck/8fqGGgs9RrJuV1XWHSFGSmIyTD1A+F4OPUDcmj1ZSb1Fo+LSzd
         sXIq50xF9DDFXVkOVnZgLvsMEvb2d4TFNWB7lFLZ2bZVR0lX2H1OW5iWhzQqRX8g93FN
         13Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798061534; x=1798666334;
        h=content-disposition:content-type:mime-version:reply-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7ezqLspE9dSih6itj6cM4MkcfTmHOlGStXM7JoAPVt8=;
        b=ElpvoVSPonQseNgG8DfDH/BtkdNozaCUz/sxcHri03/LbayW1fxBfzkfzO/RM8wHsQ
         QgZqqOgIIMWaXlXvKyloq5DmT5g6APt41Eb2UEFqUXS9oLVeIN56PKXowwl5k22ROSg/
         lvlIJlr8WGuMtViGunasLJmx8VYCWBbRr0tN0S9pPYTLhY2qKdNLUFxF/kyn3sLt7+fK
         ADYbYA4oAgHLmDhlmow3hDSVQDg98wBLI3GASQE10YKSk4NoxJ4avzjBWHoDYsBBJlRB
         LdzFHFwPxkAGMbPRI4kduC18BOgouE7v5qXxG7ZjNOeiy90ZscfB1lMgkH7RPqrFYxIY
         GwLQ==
X-Gm-Message-State: AB4q+uGRcKgg+MzfbAHLQtbL0fMvnKckgouJYcJ8BAv+Iw5wnRmUebbu
	GStiEqOB7VvIBK+m/fT5lZVOvJfMbFvO33JHfPG1qPOtYqr92Nnbg86fLtwNzN8zzL0=
X-Gm-Gg: AZFdTZeTpSJW3+cfkaaDw5I7jEtnERp9fbSk3ci55vTa1+UAwlM+dUADVK9j24F+nii
	mM3WWNekPOMbwWKTsohYWf9zsgQN7cc4ol+gyHEo+GHmpsqoDzY04kSKo2zXBJuJFgJbz68aoxK
	hjBkynXkeTaYQuG4YAE6IlJobaWC/sJnoRM5DwAkVLM+OFcKVbVvgBYi8CLszP6fSyLzU7uA0PW
	0W/HsoTeBpa0PFzfSbx8PSrN5A1r4lVjuvkypLe/GCUdj2fKrci6+AythkMlVR7NSMCFeiiiyVc
	/dL3bK6vchjbi7ufNaqY1Nznz6VxXadxn8GovK1Pt7V1IZFAG+bhK8xn8N5ROuHFXmGnQKjlv7w
	fy8wLAil0pq2nb46pt11/mGC4px6tqBcm/u185XMvCh7qo5WEYJDgdAvi2yDDJgLpGbNh+FKhsU
	uPS3b8Rs/L93E2ycS5j22+MtCt0OovvPQqwLkh0GABnRdyFPsW5zNLcC/6cGfQXq+Lyv3PSn3U/
	9BRHrVBDelnAKXpdw4VioAVm0sWWZOa4UTReuR01LwA9d2oeT6EFLxldGGancv6gcS9Jx5do9B5
	zUnQGbweWVSQBEL7bZdjp5M1tLXk0VNCfakOtHiZqRkWjnp3mepYUgWuxxgcZ0vY6xvyrJ1LKkz
	e6y/DHAnV9Qr0uRBhlacSLe6EO/u+kNzsQCGSOtu17h076yXFFMeFsxUlUt02VN7+EP854lXkhS
	pywfCN6TpNTeSmpog0kbQlHqXOKcuVCmo=
X-Received: by 2002:a05:6830:44a5:b0:863:ad49:1f74 with SMTP id 46e09a7af769-8668402612cmr5856690a34.9.1798061533584;
        Wed, 23 Dec 2026 13:32:13 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:2f32:e466:d3ef:5b82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab918sm15256447a34.6.2026.12.23.13.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:32:13 -0800 (PST)
Date: Wed, 23 Dec 2026 15:32:09 -0600
From: Corey Minyard <corey@minyard.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel <linux-kernel@vger.kernel.org>,
	openipmi-developer@lists.sourceforge.net
Subject: [GIT PULL v2] IPMI bug fixes for 7.5
Message-ID: <ayw92dK6QpdjFyaY@mail.minyard.net>
Reply-To: corey@minyard.net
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

The following changes since commit c339f4010dea8b0d754f84ace70cd1b089878ef8:

  Merge tag 'platform-drivers-x86-v7.4-1' of git://git.kernel.org/pub/scm/linux/kernel/git/pdx86/platform-drivers-x86 (2026-10-28 07:36:32 -1000)

are available in the Git repository at:

  https://github.com/cminyard/linux-ipmi.git tags/for-linus-7.5-2

for you to fetch changes up to eecd158fbf8ab790be161d623c0f2a963171d62a:

  ipmi: bt_sm: Replace deprecated strcpy with strscpy (2026-12-22 17:32:11 -0600)

----------------------------------------------------------------
ipmi: Add probe-retry capability on a failure, plus lots of various fixes

If the initial probe fails, add the optional ability to continue to
retry the probe periodically based on a module parameter.  This way
if a BMC was failed at startup but later came up, it would work.

Plus a bunch of miscellaneous fixes.

----------------------------------------------------------------
Anh Nguyen Hoang (1):
      ipmi:msghandler: Put the interface on the BMC changed retry

Ashutosh Yadav (2):
      char: ipmi: Replace deprecated strcpy with strscpy
      ipmi: bt_sm: Replace deprecated strcpy with strscpy

Breno Leitao (1):
      ipmi:kcs: Rate limit the invalid state warning

Corey Minyard (2):
      ipmi:si: Initialize IPMI devices on an ordered workqueue
      ipmi:si: Allow a probe failure to be retried

Deepak Gudiseva (1):
      ipmi:ssif: Stop the thread before shutting down the timers

Dmitry Torokhov (1):
      ipmi: ssif: use 4-argument i2c_smbus_read_block_data()

Eric Yun Lin Chiang (2):
      ipmi: ssif_bmc: keep received bytes inside the part buffer
      ipmi: ipmb_dev_int: initialise event handler read bytes

Jiangtian Feng (1):
      ipmi: ssif_bmc: Fix response loss on empty read polling

Shakeel Butt (1):
      ipmi:msghandler: Free queued requests of a destroyed user

Weidong Wang (1):
      ipmi: ipmb: Limit received direct messages to the rsp buffer

 drivers/char/ipmi/Kconfig           |  13 +++++
 drivers/char/ipmi/ipmb_dev_int.c    |   6 +++
 drivers/char/ipmi/ipmi_bt_sm.c      |   2 +-
 drivers/char/ipmi/ipmi_ipmb.c       |  16 +++++-
 drivers/char/ipmi/ipmi_kcs_sm.c     |   3 +-
 drivers/char/ipmi/ipmi_msghandler.c |  42 +++++++++++++++
 drivers/char/ipmi/ipmi_si_intf.c    |  50 ++++++++++++++----
 drivers/char/ipmi/ipmi_ssif.c       |  44 ++++++++--------
 drivers/char/ipmi/ipmi_watchdog.c   |  12 ++---
 drivers/char/ipmi/ssif_bmc.c        | 100 ++++++++++++++++++++++++++++++++++--
 10 files changed, 245 insertions(+), 43 deletions(-)

