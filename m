Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131226;
	b=w7Mu9IG+ffEOMEfNPxHe7/H4krfEghh/Wj638pO3u9OEJ7dgfLI6oW40uIBqbMNso08l
	 4XwIup6fXZhM1+K5+9849rGfY4YhuRznxDEI+32GoYUjUjj7ISoEeZBxkB6Uf5Y/DVQW/
	 WI/K/vZw7Iz99Cb4Aq+NODdqJ5+ffqmktKhjCJWSzx9G/F4O5qLqoV4wStaY1DPkCcR2w
	 RCU4GIRDXZqmKEem9vVbzBj9jiDUZvqo0kn6p5q+JK8Ll9gHSkFg8QMBDku4EY9bEzOQ9
	 Kxu+3FrNUEj92XkjHuY+kBc8cOALYs5G7/i5oV/13Ri8Us9xe3Z5KqJgDSfZbz+IMwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131226;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=JQCCnSsJ8ozjNbU92aOKTZJBgPyPMUy4PjHMVJZZ47k=;
	b=0PeZan6yWk59ZS+3NezqgFyNy27B9iMCiaj5ik1HkqN0LGqE9spy3/Fc5NO77FcRKSW/
	 AMopOzNifNZb3oU5yyvtF294OS7mWyLomZ1e+DONVcgnlDixrW3YqdNJ5V22DXQ4ig+tU
	 4lFTtvc4IVW6lwuUDjaNpWgpJPxzNccRdfkDcR6xqm2AukvtxI+PUYu8ac/B+nCP7b0b5
	 KYcLD7XVJhp4NPDbceuCzFtzo5Do9UOZ3KL4yTtdJ9yPHVn0wthC5SN1mTiV07cXHyH6a
	 cjH8yjYoZSIxn5rTES4UuK6Gk+WJTqM8811Sjqo/2WDtEBcFt3/pLGmT9Bx4GsMPygg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UXh1WDY1;
	arc=none smtp.remote-ip=209.85.128.226
Received: from mail-yw1-f226.google.com (mail-yw1-f226.google.com [209.85.128.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5ABE606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5ABE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UXh1WDY1
Received: by mail-yw1-f226.google.com with SMTP id 00721157ae682-8b4e2ec4b42so62647567b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:20:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131225; x=1796736025;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JQCCnSsJ8ozjNbU92aOKTZJBgPyPMUy4PjHMVJZZ47k=;
        b=M/GOSZXte5NGPgARAnaC95f+41Y4JkJ2zo/R1eUalQUt6c8YgeCjZlHfg2Gc9/Bo2n
         FQTEIOATDRrkpuCN/YyHSqr3yewDxzmY0/iYkzodydCcLAaJhonW2ImzGL4fgR3LVg+n
         IOUuz4P/D3tFgaVR43HFfrERbVqAsvUiI36rRyWHObNdX1cEnGBKIrBS3Rh9TP0GIiYf
         qi72s5XI5KTHb18XyQoZ9nDHKwWmkYeugZNtwj9oj/d7dZET2fFNwOl/N/7HUxJRZMYf
         Z6QNcq+hp1xxEbQsrbwt20gQxn2DosEoAQ/lSOMlMza1ipzZQGM7KnQssADbd6ZQwokn
         E4YQ==
X-Forwarded-Encrypted: i=1; AL+hErEaTsWFaO2LY9emvAMoC2Y33SNnDAr4yyB2tiFdOwieU7u0p/jCF1N7ZT+QY5im81wB5UdHnCkmdXHiImY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8J3U9puL2WY6pNGoKE5f8/+e/w7ikXEb97BOy0CL/qtHNVnzeI
	DirjcQgqGrm1T7jmIHKW043frZRHbAVWmtwu5oWyvOTGwMFo6qq0/uhQMi8AMry/w7GHx/1rpNt
	9VtdBAnfw1DAyf73dL8VhTUNfRhSjwcyIa+HtzhdUjdsY3jXAJJPL33c/Qn98wDibvRLCEu9GJy
	ua6XMJla5VLWGgP/1SdHmJuas4RGFvidUHBw67hwFNmR9eQ6TwgiV0zjR80BHrohxHLzqehBgps
	QsT9HUP5qMa2aX3jg==
X-Gm-Gg: AZFdTZe0ox7YhXJQ5wN3MD9sb+Hyl15lpC/FJpwjrmVPhzlgv/5jVddG7d8ap4QJ4Zd
	XyznLKNfEYzu60YIYpAh0FsBF4x3M4H4ebXrsBVqQsP5+lUBxHXEs/IGLQw/96eASNMsnSHzqkB
	ZSEL0x7PCqY9dwIAbICSpZwlggu4XrTBMU43TjiMsqdF/9j6dGJbuGi+MciIcpw8p8sSkahnjuy
	zw5D0epEz4nCmSnDWl8StyQVZ1BRQROiuLrZVP9iwdMiewyuHe77Z8f9Uoi0VlPZ3Zvbfsh3KV5
	LWEO8k2UulIpaMDDBj9Tg/OLbiIoLMtn8TDsTkQgMpq0oMKyXubey1fCdzzD/EMpCJ5atH0Yg07
	MLWX+TQN3MV4seAjZ15DOx2Zc5B8DhKyK5vAw8Kx9Kgnctmg6I1iQon8OttFutYwe8oBTEqKc2v
	N+HVFyO8H5jq/WSTAF1lMQd7XntjpRsck6KyeT
X-Received: by 2002:a05:690c:680e:b0:8b4:dc54:1d37 with SMTP id 00721157ae682-8b52042e7d0mr157335377b3.19.1796131224448;
        Tue, 01 Dec 2026 05:20:24 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b5202c83b8sm2158427b3.27.2026.12.01.05.20.24
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:20:24 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b3ad09ad82so157391017b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796131224; x=1796736024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JQCCnSsJ8ozjNbU92aOKTZJBgPyPMUy4PjHMVJZZ47k=;
        b=UXh1WDY1myJA1puowsUTyUP+smkNcR/02g5L+AuOkQ/VBqLnroEB9xXdtmpxL1IiH9
         9uUnzbiTiWmNyD6CuRKxN2YaNy5Cpym8vRjW7mCViW3kDcMIC4/6z4lFfuXXFPWoco2G
         cgtgTEh2tleA5xIV5o581WH+hFTTzEwQFpmcs=
X-Forwarded-Encrypted: i=1; AL+hErHffwhqmndAEe3Ba/7QO52PteOjYxJi2/8ZwBPgK9sq4c+ZDIUXZYlvWDmQr3RKkgIpIpvCK4QwMMbtl2U=@vger.kernel.org
X-Received: by 2002:a05:690c:31e:b0:8b4:cd7c:fac9 with SMTP id 00721157ae682-8b5204f112fmr154295437b3.54.1796131223716;
        Tue, 01 Dec 2026 05:20:23 -0800 (PST)
X-Received: by 2002:a05:690c:31e:b0:8b4:cd7c:fac9 with SMTP id 00721157ae682-8b5204f112fmr154295247b3.54.1796131223063;
        Tue, 01 Dec 2026 05:20:23 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm143419527b3.37.2026.12.01.05.20.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:20:22 -0800 (PST)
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
Subject: [PATCH net-next v12 00/10] add features to bnge
Date: Tue,  1 Dec 2026 18:50:01 +0530
Message-ID: <20261201132011.2705569-1-vikas.gupta@broadcom.com>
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

v11-v12:
    - Addressed valid comments from Sashiko
      https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130055736.2306367-1-vikas.gupta%40broadcom.com
      The fix is in patch 10. The other medium/low findings in the
      remaining patches need no changes from v11.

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
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  |  704 +++++++---
 .../net/ethernet/broadcom/bnge/bnge_netdev.h  |  113 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.c    |  164 ++-
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |   11 +-
 .../net/ethernet/broadcom/bnge/bnge_vnic.c    |  379 ++++++
 .../net/ethernet/broadcom/bnge/bnge_vnic.h    |   96 ++
 13 files changed, 3449 insertions(+), 367 deletions(-)
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_filter.c
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_filter.h
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_vnic.c
 create mode 100644 drivers/net/ethernet/broadcom/bnge/bnge_vnic.h

-- 
2.52.0

