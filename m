Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018270;
	b=2oVosMzfrkJBULwz+HXJytJ3PYG8D5J6Im8ZJZKkpXQN/AQF5W9WhirmvkOD+A8ijsS+
	 QuOo4Y5AvnTuCsqICawOD6DdiVVylTF7fGijWSWP9+2v6oJUCDi1CLIS6A+qG34Mt42HY
	 j+iiSrkJrQZINh8tvH1JW3hUMVeSAcoohJ/S1pGgIRfC7Sg0r8+2tHoxCBWMCz7q9PVai
	 6snkJ7dUaGVNvVJfX9yX5u8SI4+7DAKF8rr2h8aZa0bxgJjEx0vtoX1cIHlklZxLW5Jtt
	 0xy2KRbDsbBN3OdhxbOYEZYcq/ZG9PYr8nJhO/ZMpnwV3L/OdDGOyboQpWfvH9u+pIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018270;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=n9mp2lqxznJfgJX3/GWUU38n9KKclpaZdoaSv9NrBfw=;
	b=QPPaWeFi0UKFEo8LfyFmSFtrclFwch33I8VA3WzBsGF4RqwQu/8ZI9qYfPAXvIgZSUJX
	 +kkaFgW4c2d9mCsAl7qQO/KcEJrU8S2JbaqBDssw6mY02xR3kOWY7Snu9b6vTcwY9HSvM
	 Jcu1l4Zd4Y90mlyKb68DR4yIKG8KN2Bj4KCYYrKdmc4s0vwXBqwiI/pGRW7zSmiTHF6PM
	 OcDLMwRbG0JXhF4YViqONq0mLA2QqFAUUYoyuL1fzEY1Nao9vfwHmZDyYvwf1h1Aeenq1
	 vFzxHgWu/Y6OskJL/JpbDBOSALITsp22iwgi10j8G96k8Ug0KumQfGGyjkJwZLxdXew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ahqJuEjy;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2654C606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2654C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ahqJuEjy
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b413997581so6987323a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:57:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018269; x=1796623069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n9mp2lqxznJfgJX3/GWUU38n9KKclpaZdoaSv9NrBfw=;
        b=PkGqiDmRWrtT1JxtNpM389tBrszOYpOQixgjY0um6lBNWpC9xUxDJM7f/Gm1S3BYQW
         T1PJyx5oXo7UlR0V5r7jXfsePybXJT6oL2Hr0cpdccoY7h4XTbtjqf2VxCf4Dvdzs15N
         JtX3uVFmoNG2rWh55mK7kMJWtSN2eFn8eAOukM9KcerYRTnblUrFhFdu63JnvF7QMHpN
         ncD7pTXf5GqfBi1WIDBWg3CXEyBclonQ8xT0c2loVAEZBE1sH65KUhDX10LMLioysrmU
         sVuZKLZQzB/YNgpsAq36GgaWkHeRqLgmD+5b8xGK7M4pIJiTJcI8uKWa36ViEgXUtk9v
         rGhg==
X-Forwarded-Encrypted: i=1; AL+hErF/Ahi4HBCl2MUebtWQ4bsdMSu2ZEAZEiWNByy8nEr2UAC71rFkHYprT1NDlfnbANjRja+4BcqXEJL5TBo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wKkjkb5sePpAYSwr2FzAv+Kb6Wy/FndMei908KYI00r8w4wHj
	BS/abPQ/fynpNladj2gDCIM7ZEWyAuDUuwUreNePxzTI6BVuGoWiHDE4cmLb3+4kJiITl4NKjay
	a84DWYyqjsiNQp5Dk/XBmQXkGx8ICFQqXHBHR2H1ImYcRALQW4G5rMadxeRbqVGMrNWDig6JCew
	2+CUfmmgnqmAGgkQkk2dIk2cdE7xNSHlHAG3fTY+h394Ly4yLLDMUSsSeAZl0qKqfjOqzmJD2Ei
	veC+na5UPSuquVYKA==
X-Gm-Gg: AZFdTZd7RvEwPhwCJMSNwfZjOOPffQx0sWPnzdHdpR+MKZ322jylURUjj3Nq13klJd0
	V331ZYvFjfHXhQkvyd3oG4s8cDolBGPArS9yTNC/JUlsZVjY9jfthikXhDoUNWz0XbcdM9cIhQS
	CEH9IFNIUCgsJPdxxFPN0vkSkgl3sFQ4Asklt+xiUS/T6mW0g+u8omBE72EtxM80kIy1b1gIvYr
	D5fKnJpjldQTP5Yl8Z217zRYoywEmby88uPf3HNpnm7nsdvN3BMiEM2Dx9z6T5mSmg3aw4twYea
	/P652dFFlvLObimHGBMkgl8++wtV+fYmk96FWQsSInuZXRUQps7MTQh64nRTpIwYCf0tx/RBCBF
	CNWprdwOqIZm3U+e62CrxLlIftVYvm/8hTtdV7o1xFlU3dS7RP+O3NVaiXqY9qJnPd3OlLxjm1A
	uHAi6BRcjcHRY2mZWvurqsVqgpeV/WdNZtNsaO
X-Received: by 2002:a17:90b:2701:b0:3b4:184c:c20e with SMTP id 98e67ed59e1d1-3b41c7b6809mr28916065a91.4.1796018269392;
        Sun, 29 Nov 2026 21:57:49 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ac86baasm20741036a91.1.2026.11.29.21.57.49
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 21:57:49 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b56c696405so725113c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796018268; x=1796623068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n9mp2lqxznJfgJX3/GWUU38n9KKclpaZdoaSv9NrBfw=;
        b=ahqJuEjybskoL1MyfM6sknmUgYGjLn/vvG6ROE6N+HCuyw/SeP/Pei70J43l51RAdm
         4SKBFJPF/LZpK4qrayMOfOxSSfhX+/KdDTwpEKZ6O3FUfKsD1rbErsGK4DWf9lJ0+6+b
         7ahIjNVmddaPrkwaz1XbK0JpzUaqree810rGg=
X-Forwarded-Encrypted: i=1; AL+hErHmLkv57Mj6Da3vQY05pgttlNO2CErHsmiWxEYfbjoigE03waZ3kmpZOyKXCDHpwAbwSZeVsUrJGByb2XU=@vger.kernel.org
X-Received: by 2002:a05:701b:2616:b0:1b3:ba92:145a with SMTP id a92af1059eb24-1b5568e0a27mr28365279c88.19.1796018267735;
        Sun, 29 Nov 2026 21:57:47 -0800 (PST)
X-Received: by 2002:a05:701b:2616:b0:1b3:ba92:145a with SMTP id a92af1059eb24-1b5568e0a27mr28365250c88.19.1796018267014;
        Sun, 29 Nov 2026 21:57:47 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm111911159c88.14.2026.11.29.21.57.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:57:46 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net-next v11 00/10] add features to bnge
Date: Mon, 30 Nov 2026 11:27:26 +0530
Message-ID: <20261130055736.2306367-1-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Hi,

This series adds ntuple filter, RSS context, and flow steering
support to bnge driver.
Patch 1 is a pure refactor (no functional change) that relocates the
filter and VNIC related code into the appropriate files. Patch 7 drops
the refcount usage from L2 filters, also with no functional change.
The subsequent patches then add the ethtool commands for configuring 
ntuple flows and RSS contexts.

Thanks,
Vikas

v10-v11:
    - Addressed valid comments from Sashiko
      https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261125115434.2080590-1-vikas.gupta%40broadcom.com
      The fix is in patch 10. The other medium/low findings in the
      remaining patches need no changes from v10.

v9-v10:
    - Addressed valid comments from Sashiko
      https://sashiko.dev/#/patchset/20261123100746.1975030-1-vikas.gupta%40broadcom.com
      https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261123100746.1975030-1-vikas.gupta%40broadcom.com

v8-v9:
    - Addressed valid comments from Sashiko
      https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261116140653.1685797-1-vikas.gupta%40broadcom.com
      https://sashiko.dev/#/patchset/20261116140653.1685797-1-vikas.gupta%40broadcom.com

v7-v8:
    - Addressed valid comments from Sashiko
      https://sashiko.dev/#/patchset/20261114074742.1484603-1-vikas.gupta%40broadcom.com	

v6-v7:
    - Addressed valid comments from Sashiko
      https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261106093524.838341-1-vikas.gupta%40broadcom.com
      https://sashiko.dev/#/patchset/20261106093524.838341-1-vikas.gupta%40broadcom.com

v5->v6:
    - Addressed comments from Sashiko
      https://sashiko.dev/#/patchset/20261103123651.442893-1-vikas.gupta%40broadcom.com
    - Fix inline keyword use in C file.

v4->v5:
    - Addressed comments from Sashiko
      https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260928061307.1172344-1-vikas.gupta%40broadcom.com

v3->v4:
    - Addressed comments from Sashiko
      https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260917064548.773334-1-vikas.gupta%40broadcom.com
      https://sashiko.dev/#/patchset/20260917064548.773334-1-vikas.gupta%40broadcom.com
    - The patch count drops to 10 now that the HSI patches have been merged.

v2->v3:
   - Build fix.
   - Addressed comments from Sashiko
    https://sashiko.dev/#/patchset/20260908093053.2596020-1-vikas.gupta%40broadcom.com
    Below Sashiko comments are not valid:
     Patch-8: 
                Comment under bnge_toeplitz().
                 Explanation: bnge_toeplitz() is not used for aRFS.
     Patch-9:
                Comment regarding bnge_clear_usr_fltrs().
                 Explanation:
                  Both bnge_clear_usr_fltrs() (only invoked while the
                  interface is down) and bnge_grxclsrule() execute
                  under the netdev instance lock, so they are
                  serialized and never touch the filter list at the 
                  same time.
      Patch-10: 
                Comment "Does this direct dereference of the MAC
                header need a linearization ...".
                 Explanation: ndo_rx_flow_steer runs on the RX path
                after eth_type_trans(), which already accesses and
                pulls the Ethernet header.

                Comment Related to bnge_cfg_ntp_filters().
                 Explanation:
                   bnge_cfg_ntp_filters() runs from bnge_sp_task(),
                   which holds the netdev instance lock while executing.
v1->v2:
   - Build fixes.
   - Addressed comments from Sashiko
   https://sashiko.dev/#/patchset/20260814011435.194631-1-vikas.gupta%40broadcom.com

Vikas Gupta (10):
  bnge: restructure VNIC and filter code
  bnge: add NTUPLE/ARFS VNIC
  bnge: add helper functions for multi RSS contexts
  bnge: add RXFH ethtool support
  bnge: add ethtool support to manage RSS contexts
  bnge: remove refcount from L2 filter
  bnge: add NTUPLE filter infrastructure
  bnge: add NTUPLE filter support in ethtool
  bnge: add aRFS flow steering ndo support
  bnge: add cpu_rmap support for IRQ affinity

 drivers/net/ethernet/broadcom/bnge/Makefile   |    4 +-
 drivers/net/ethernet/broadcom/bnge/bnge.h     |   28 +-
 .../net/ethernet/broadcom/bnge/bnge_ethtool.c | 1140 +++++++++++++++++
 .../net/ethernet/broadcom/bnge/bnge_filter.c  |  839 ++++++++++++
 .../net/ethernet/broadcom/bnge/bnge_filter.h  |  137 ++
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.c    |  192 ++-
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.h    |    9 +-
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  |  689 +++++++---
 .../net/ethernet/broadcom/bnge/bnge_netdev.h  |  102 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.c    |  164 ++-
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |   11 +-
 .../net/ethernet/broadcom/bnge/bnge_vnic.c    |  379 ++++++
 .../net/ethernet/broadcom/bnge/bnge_vnic.h    |   96 ++
 13 files changed, 3423 insertions(+), 367 deletions(-)
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_filter.c
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_filter.h
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_vnic.h

-- 
2.52.0

