Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400403;
	b=iGeROg7CgWXibZMY2VhuyVAYpTmGWivmjKzYjCG5lbyw1TxjPNrtBnhAtuc9Q/Pq8IqI
	 KbVdXwAMDS1AbuP3BIre4kMzJgNfrY6ypxJIXJxKU3VyhkOtw0YsszXwCFrIYO69JS/rP
	 KJhqZ/4YG1HJ1JlNZkR3oQqr6CjtKXjY8lM0YsR9tMJAdUYDZK1VS8UiAWh9aa5CaGK3m
	 eofe5gCYBrXyM/fkISl+ZqWIMdh+b6/4UNo7uI0h7DMeXviH9spD5ae4F3PG/M1byusoi
	 RaNf8H3MiEk1L597XIYztsoiVjCQ+gbkY8nzlaTiwbt1IggHHcth6dMfDvBHAf8ag8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400403;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=8gYPv9I+AKkCN8yTwrbyVhrkz9GAQhDrd7yUjmICS8Y=;
	b=dc/J5012sKStWRY4Z5eugxUx6hUTh8Y8OojoKAAfAe0GatYOU8E/mm4MT6TK7kGDDRbn
	 ZzAR2635D/wGvI59Nzlp1ABdcMMoageKp+kWDpr+HGieHMGj7CKVW1RSPwojrrz6V1GiP
	 p6vQkfvFgVyMrnBtb/CYyyM3RzDDiQJjCS9bxMKbELhi0XCk7Y5pH1RS4Cy80YbSxhe2O
	 4C1+jmCeEJHXJjlKyfVIiYaX5ziOsnLdDHWutwNoGeB2XMOpON+eHBYkte57mCa7yufiU
	 sDX2rIm1jiX4Pt160pp9p959BX77zJmbyfp7bAH71Z1ezXz02JK1Fd/grqNRr6Uc/ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MG0cVia8;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6674606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6674606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MG0cVia8
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so519238b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:06:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400402; x=1797005202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8gYPv9I+AKkCN8yTwrbyVhrkz9GAQhDrd7yUjmICS8Y=;
        b=tOcn1WTIsQIXBButIv41Yxp0MLvS1JrS+StWOnWWkXORdoA1G7obZ/GFVkS9Lguk2Z
         XF+KHjkIKl42DbVXGbdXLn140uusjhNPP4fAlyQ3z9912ZMQAIDYqbKA7CI00VquVw6k
         vyn9wnTIYKrfRfU/Be1VmCUMLKYeeuic0UPU9rcY26hRN9FJWBOmKkLigp8Nbg/ag2jH
         pctFDYRolMTAR/z1+3SMDU/Wr+MjRwN4SCVLICf2ZAAfdGYmqAlwrpFzKlzeqnnNypud
         flAEkDgUkqe/Xsc+E+IFjrtaaBmWXe8nL7MLsiSaw9XOJmSntZQtA8SJUI+Ld1aUtq8V
         zWEQ==
X-Forwarded-Encrypted: i=1; AL+hErGTA8kwkbUrgwjnkl0EJ1HiLqeVS4PBZjtobqhCjdbGXoi7P2mSi3ruDKIRrmgZGxTe3mTYVzcucEZYLJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoE0auaZLBYZ1q6N4cGkXqibNcVwwfFO9NOJytJ4Enx34ZzmgM
	7SB6Jiha1DdKyUrDAIQ7MfiYVBKz/ftzl5SDkEsjjtzn+NL6VF8UpTHoACm0RXlz6Wf10xe4Zyq
	L2PATeP9VKwnT8CntTCVbnFC4+jSbS5WpeJBUX12bdTpWreHZzcv14vry1wIQlHtSgPB8AyIyAa
	be2gjtJJ4+rcQBv8mtlTQx6LjpDdDtaB0lU4q2MqAXbJ7IuLSE6REA5qOmfzoaKb7r01iYhkSQ9
	e4wIt5L7W1Sm1EINwn1
X-Gm-Gg: AZFdTZeW29zEthzcVQXIds7Y2Wa9I2y4Ktljro5crr5RLrj+vKN/pEQKH5FAc+zz1eG
	pkbORvwn1TUBj0qJPVlNhJy7T3emTclraJyLk9sH8AY40DzrB4N94JPyofjF8QzzWZAEPzFF3tu
	MwJRkQSC+sOnOrKZm9WsqF4LsSzx6ZmkmHn6FCUFyzRWZZAMHtNriFVTbWjOzHWFwo4a1qzAum2
	u0wVLnyU9D7YsZqBqV6diEA5XYbK0d9QeAfkjsCgj1gtFrcHNV1XaUfIcnlnr8DQ2WCvOL+Vnr4
	Mbotnb7dXmEIykK+nnsuKRCYRH+HAF3XjBD5mzsQ1M5qmU4OKbvjCmLWN0fZ9d89k259k759VT4
	iAZp9V0u0ibV8gAbTeaqUYltd9tomW7H9PebqrCct3UnETUcCp/Yvr28XcZnrt3RdpckOX8VpqH
	pdOsS2sDwwXjiHLRzQi5lbw0jUi2CRSfTH7jBa
X-Received: by 2002:a17:90b:2ec8:b0:3ad:8a14:bc73 with SMTP id 98e67ed59e1d1-3b5e0639e27mr1969190a91.50.1796400401900;
        Fri, 04 Dec 2026 08:06:41 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7cdc65asm4013263a91.7.2026.12.04.08.06.41
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 08:06:41 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92101559a2bso21655116d6.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796400401; x=1797005201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8gYPv9I+AKkCN8yTwrbyVhrkz9GAQhDrd7yUjmICS8Y=;
        b=MG0cVia8FW6ZcKTYPk/7C8S0YlgetB5SXavofTn86MD8/tee2NLafyvx3AGVfaA9G5
         Jd0QVaK929tj77LQtc2624YZSsaO3g+Sf5MVAIPYwCi68KxcC71IklO/Gx6bZgWHIv7S
         eg8SXJxsAsVl3u6hgFOEC/HxskhwV3tLf2MKg=
X-Forwarded-Encrypted: i=1; AL+hErFmXcojdD/fV5XKXVdXGr78BkeQJdTeqMjwzXGvakp648dmIc6rhaOirFEoHD1L+FPrIUAe0qHVtimyA0o=@vger.kernel.org
X-Received: by 2002:a05:6214:2f02:b0:921:b810:df81 with SMTP id 6a1803df08f44-921e244c623mr39217496d6.15.1796400400853;
        Fri, 04 Dec 2026 08:06:40 -0800 (PST)
X-Received: by 2002:a05:690e:4007:b0:67d:a4e2:eccd with SMTP id 956f58d0204a3-67f7247cc0amr1426262d50.101.1796400075384;
        Fri, 04 Dec 2026 08:01:15 -0800 (PST)
Received: from mgmt5.dhcp.broadcom.net ([192.19.222.250])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05633dfsm25686976d6.11.2026.12.04.08.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:01:14 -0800 (PST)
From: Siva Reddy Kallam <siva.kallam@broadcom.com>
To: leonro@nvidia.com,
	jgg@nvidia.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	vikas.gupta@broadcom.com,
	ajit.khaparde@broadcom.com,
	dharmender.garg@broadcom.com,
	sachin.holla@broadcom.com,
	Siva Reddy Kallam <siva.kallam@broadcom.com>
Subject: [RDMA v2 00/13] Add BNG_RE control path verbs
Date: Fri,  4 Dec 2026 07:47:52 -0800
Message-ID: <20261204155249.1002019-1-siva.kallam@broadcom.com>
X-Mailer: git-send-email 2.43.5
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

This patch series adds control path verbs support for the bng_re
driver, along with the corresponding bnge driver changes it depends
on.

Fast path verbs depend on a specific HW resource configuration in the
bnge driver, and work on that is in progress. We plan to submit fast path
verbs support in a follow-up series once the dependent changes in bnge
are pushed and available in the rdma repo.

The corresponding rdma-core user space library patches will also be
published shortly.

1) bnge: Keep the RoCE MSI-X minimum for the MPC vector
2) bng_re: Add RoCE MPC infrastructure and xid manager
3) bng_re: Add support verbs
4) bng_re: Add ucontext/mmap verbs
5) bng_re: Add GID verbs
6) bng_re: Add PD verbs
7) bng_re: Add MR verbs
8) bng_re: Add CQ control path verbs
9) bng_re: Add SRQ control path verbs
10) bng_re: Add statistics verbs
11) bng_re: Add AH verbs
13) bng_re: Add QP control path verbs
14) bng_re: Register device operations with ib-core
====================================================================
Changes from:
v1->v2:
- Addressed Shasiko review comments
- Removed bnge MPC ring reservation changes from this patch series
  and respective bnge changes sent as a pull request
- Increased bnge RoCE minimum MSI-X for the MPC vector

Thanks,
Siva

Mohammed Faraaz (1):
  RDMA/bng_re: Add AH verbs

Raqib Jones (1):
  RDMA/bng_re: Add MPC, XID management, doorbell infrastructure

Sachin Holla (1):
  RDMA/bng_re: Add GID verbs

Siva Reddy Kallam (4):
  bnge: Keep the RoCE MSI-X minimum for the MPC vector
  RDMA/bng_re: Add ucontext/mmap verbs
  RDMA/bng_re: Add CQ verbs
  RDMA/bng_re: Register with ib-core

Suresh Rupanagudi (3):
  RDMA/bng_re: Add PD verbs
  RDMA/bng_re: Add MR verbs
  RDMA/bng_re: Add SRQ verbs

Usman Ansari (2):
  RDMA/bng_re: Add support verbs
  RDMA/bng_re: Add Stats verbs

Usman S. Ansari (1):
  RDMA/bng_re: Add QP verbs

 drivers/infiniband/hw/bng_re/Makefile         |   16 +-
 drivers/infiniband/hw/bng_re/bng_debugfs.c    |  341 ++
 drivers/infiniband/hw/bng_re/bng_debugfs.h    |    2 +
 drivers/infiniband/hw/bng_re/bng_dev.c        |  342 +-
 drivers/infiniband/hw/bng_re/bng_fp.c         |  310 ++
 drivers/infiniband/hw/bng_re/bng_fp.h         |   14 +
 drivers/infiniband/hw/bng_re/bng_fw.c         |   15 +-
 drivers/infiniband/hw/bng_re/bng_fw.h         |   34 +-
 .../infiniband/hw/bng_re/bng_hw_counters.c    |  296 ++
 .../infiniband/hw/bng_re/bng_hw_counters.h    |   89 +
 drivers/infiniband/hw/bng_re/bng_mpc.c        |  565 +++
 drivers/infiniband/hw/bng_re/bng_re.h         |  276 +-
 .../infiniband/hw/bng_re/bng_re_mpc_roce.c    | 1867 +++++++++
 .../infiniband/hw/bng_re/bng_re_mpc_roce.h    |  161 +
 drivers/infiniband/hw/bng_re/bng_res.c        |  467 ++-
 drivers/infiniband/hw/bng_re/bng_res.h        |  353 +-
 drivers/infiniband/hw/bng_re/bng_roce_hsi.h   |  332 +-
 drivers/infiniband/hw/bng_re/bng_sp.c         | 1942 +++++++++-
 drivers/infiniband/hw/bng_re/bng_sp.h         |  390 +-
 drivers/infiniband/hw/bng_re/bng_verbs.c      | 3351 +++++++++++++++++
 drivers/infiniband/hw/bng_re/bng_verbs.h      |  368 ++
 drivers/infiniband/hw/bng_re/bng_xid.c        |  126 +
 drivers/infiniband/hw/bng_re/bng_xid.h        |   26 +
 .../infiniband/hw/bng_re/bng_xid_allocator.c  |  714 ++++
 drivers/infiniband/hw/bng_re/xid_allocator.h  |  106 +
 .../net/ethernet/broadcom/bnge/bnge_auxr.h    |    2 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.c    |   11 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |    2 +-
 include/uapi/rdma/bng_re-abi.h                |  110 +
 include/uapi/rdma/ib_user_ioctl_verbs.h       |    1 +
 30 files changed, 12520 insertions(+), 109 deletions(-)
 create mode 100644 drivers/infiniband/hw/bng_re/bng_fp.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_fp.h
 create mode 100644 drivers/infiniband/hw/bng_re/bng_hw_counters.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_hw_counters.h
 create mode 100644 drivers/infiniband/hw/bng_re/bng_mpc.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_re_mpc_roce.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_re_mpc_roce.h
 create mode 100644 drivers/infiniband/hw/bng_re/bng_verbs.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_verbs.h
 create mode 100644 drivers/infiniband/hw/bng_re/bng_xid.c
 create mode 100644 drivers/infiniband/hw/bng_re/bng_xid.h
 create mode 100644 drivers/infiniband/hw/bng_re/bng_xid_allocator.c
 create mode 100644 drivers/infiniband/hw/bng_re/xid_allocator.h
 create mode 100644 include/uapi/rdma/bng_re-abi.h

-- 
2.43.5

