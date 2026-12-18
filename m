Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573160;
	b=cnRLN9rNa4oF7NMSQiKol9dAgiJ0MDM9m3PXDpKZQMJeGvXdKlR8yQOHzO6mdODcDPWK
	 uMYGACfdhj/jBhL5eQkpqNCVgI7rQqcnYGcviaTkSuVUQrERh+x+/3mVWX9a9S+hH6Im/
	 ZAaKfhQvYUOA9KmFBNtFKv6FxNPwqMYy/rELOLGADshZJSRQm3AjGHg/lLjPX9kCKceky
	 y1gdlpGsgreaa999XmmDcJArHfKpLBoIWlNBesH6NcnzhIXhlrqE9SzAIN73NUhG7I3z4
	 AFuaH9Rstk1gufYTPxP6nSfBqSVFk8+KT6RNACoM/E8trlWk7hNKVzEdbBHEDK1CgBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573160;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=MB6kOn3htzcJ2Iq+zFOprsZnWUVP3C5r/BP/ELHgIQA=;
	b=5ddajKVJGYeEx3OX1taWDzvekXyHbOwLB/Yr0cPPM76ZW0YzGn8aXuOVTsHl9AfpIPDf
	 zqzWQU6VtMWnYx/4vqG/2jRLkj8XgbZPdcChrkqOVZ4HkFs3lc/hV1HWFfT5eYvb8sp9e
	 KAflpMufp4nmDw4AmlJl1f8zPv/2/OLPQ30yFLE1vW+o6Nhf7r2nZVTFA5/37t1NeU9b5
	 mGT6iNAINJPNYTTp4O/hX+I4xPHRevt7599/lx2TzJP45OdelCPNX7WE5xerylI7jqQdZ
	 hdqzcGyf7C6g9NhXbrGLHGvkLwSVRUubLUOW+IVgKYS0eA/6pLThgDMFvt/o8EY78sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HzC8ak77;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD12E606A682
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD12E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=HzC8ak77
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f052ae3c86so8532985ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:52:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573159; x=1798177959;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:dkim-signature:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MB6kOn3htzcJ2Iq+zFOprsZnWUVP3C5r/BP/ELHgIQA=;
        b=YttriDRikY9wfddW5haguFkpVC5AIyNuQubMLo42WK0ORvsO4GStIqcA8gaYbumDhe
         OD8ssD2eKFmGAb/Sp2jkakWsXRRVkuD9+zGSF9RW9DWId1IUOWnZFLTQrgDyLScQdRoj
         sXO+axX0cw+bMwXUCDr0SznYuAhtEtpi+ukW2gaae3h/bTlyz212F5HATV7nkiQcDi9V
         scqHVW7ad0ApYO2en96gQVo0/Qxm9oGM+Qri8jYY/U5v42LKadmFe9QFziKm5jlCDYTt
         AqWOEhMs/aIoAilLs+3NI1QiGiYxC2SJ2N0A9gvXlA1ZmS0HpgyBeqPn2s3jH2yze+4j
         OhPA==
X-Forwarded-Encrypted: i=1; AL+hErEuW/GiOx5EeqxTjX1aYzUGLIveN2cK206F5J/eOeNcFTH1a0D3p+ckrzYvYSAjVzg4xUHG28uh++ASXEc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdMLqAoHJhYSNa88Xej4UVRtMWVG5lbgP3BbsomnAJUwUMl9xL
	pGW3njLdkMk8qPLJSgZpJIJ+K17zWEJwspBwzIjPDFKt8grB2u8sEhiKs5Hmcj+Phl/Cgxn87vn
	hRIwh7bS3IluM6Ld0EaE9oRPTctpTRr+9ITolhSgfHRUywN/VlbXjGSzCI6UQC2YlgD4NqSjeQU
	QlddNd12+Q8fJVPn0BEhjR8w05JkG7UhnE0G3nKAgdyPUVy4dDQwJfUscUV921r8CnyMnpV07p7
	kQSdFXGa+kAdeztfg==
X-Gm-Gg: AZFdTZeA4KC6ZkiOynjTcuWDHO4QJS2RWQR3swxeEGussyoPDxRnUyCs9w0DA9aYHeA
	EIPJFAnGV14LkCYBY4X9jYsGqijK3g9rneipnXaZLZvzheT1Ojr8Pd9VoQe7g/DKh0HGjKeQ+Nf
	/FtJtptW5Qspr3GiI/ftsNcln6c/sxhpPGzHtjVuJtJEDQ2dJerzRm29R+97ke8r47glUdiFrlo
	PHw8+rDSMu/cdM5y/fOW+1jENU9Qg2AdbXy4Rc58EjCHHcKyd6qhLL9A5pFUk5oJtS9aFavhaYI
	LJqSnMOQVoJ2U6h+6zdnPIAdpsF9J+nJ+XB1kSDwd0XyAU76phV6stjE3YjP8x7hfhbLPi2elb4
	oNTfMC5Fc4mjAxoTdCKDhFxM79BYasJWIU0Fzk2d6OcxpmeRnBR/h05O1XkaamFM5P028Fs8dhv
	wM7N3K8HutRBybFOMl7nwMYzqesO8M0bA9hHkTHn+P6b3W
X-Received: by 2002:a17:902:ec84:b0:2f0:a027:7226 with SMTP id d9443c01a7336-2f548feef76mr40511065ad.57.1797573158952;
        Thu, 17 Dec 2026 21:52:38 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f509ccd62bsm4762945ad.55.2026.12.17.21.52.38
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:52:38 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f56acfa90eso5403075ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797573157; x=1798177957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MB6kOn3htzcJ2Iq+zFOprsZnWUVP3C5r/BP/ELHgIQA=;
        b=HzC8ak77pFWvgV/e5Wp+UNOrlbdO8ozieg8hDEburFkHq5LZ2HHa5BUjhRfUwhldjU
         WFqKhNaU4J/pAIZUOhHyIMygqIkxYQqGmmp5CO7HDkjtENPtz3zb7xPkeVobG5vxwClu
         UAl79LLiXCRXPn2lkkiXLm+kD+YVV3IV6z7W0=
X-Forwarded-Encrypted: i=1; AL+hErF+ZGPsChAXp0vnoKdqmcHFYcH4eTSGzFk1uUitP5d6HYRqZSpqYd8ygGAEGHpSPkFduEoZiOZ6yhVwV6o=@vger.kernel.org
X-Received: by 2002:a17:902:e851:b0:2f3:fee2:53dc with SMTP id d9443c01a7336-2f548b6c25amr39065615ad.13.1797573156657;
        Thu, 17 Dec 2026 21:52:36 -0800 (PST)
X-Received: by 2002:a17:902:e851:b0:2f3:fee2:53dc with SMTP id d9443c01a7336-2f548b6c25amr39065285ad.13.1797573156030;
        Thu, 17 Dec 2026 21:52:36 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc439bsm90780925ad.57.2026.12.17.21.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:52:35 -0800 (PST)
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
Subject: [PATCH net-next v2 0/8] bnge: restructuring and enhancements
Date: Fri, 18 Dec 2026 11:22:17 +0530
Message-ID: <20261218055227.1230321-1-vikas.gupta@broadcom.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Hi,

Patches 1-2 change the resource reservation policy so that resources
are reserved only at probe time not during open call thus the driver
no longer reserves resources during ethtool operations
(for example, ethtool -L), so these paths never request resources
from firmware and cannot be starved mid-operation.

Patches 2–5 restructure the NQ/IRQ code so that commands like
ethtool -L have a cleaner implementation.

Patches 6-8 split open_core/close_core to handle OOM gracefully.
open_core no longer fails on OOM — if a required allocation fails,
the driver keeps running with the existing configuration.

Thanks,
Vikas

v1->v2
    1) Refactoring increases the patch count from 5 to 8.
    2) Addressed Sashiko review comments.
       https://sashiko.dev/#/patchset/20261212085541.500764-1-vikas.gupta%40broadcom.com
       https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212085541.500764-1-vikas.gupta%40broadcom.com

Vikas Gupta (8):
  bnge: rename bnge_napi to bnge_nq_info and bnapi to bnq
  bnge: remove resource reservation from open
  bnge: factor out IRQ affinity helpers
  bnge: rework NQ IRQ handler and naming
  bnge: keep NQs across open and close
  bnge: introduce bnge_dev_mem for OOM-safe open
  bnge: split bnge_open_core() into phases
  bnge: add ethtool set_channels/get_channels support

 drivers/net/ethernet/broadcom/bnge/bnge.h     |   22 +-
 .../net/ethernet/broadcom/bnge/bnge_auxr.c    |   21 +-
 .../net/ethernet/broadcom/bnge/bnge_auxr.h    |    3 +-
 .../net/ethernet/broadcom/bnge/bnge_core.c    |   46 +-
 .../net/ethernet/broadcom/bnge/bnge_ethtool.c |   85 +-
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.c    |   47 +-
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  | 1627 +++++++++--------
 .../net/ethernet/broadcom/bnge/bnge_netdev.h  |   84 +-
 .../net/ethernet/broadcom/bnge/bnge_resc.c    |  969 +++++-----
 .../net/ethernet/broadcom/bnge/bnge_resc.h    |   56 +-
 .../net/ethernet/broadcom/bnge/bnge_rmem.c    |   46 +-
 .../net/ethernet/broadcom/bnge/bnge_rmem.h    |    3 +-
 .../net/ethernet/broadcom/bnge/bnge_txrx.c    |  140 +-
 .../net/ethernet/broadcom/bnge/bnge_txrx.h    |    8 +-
 .../net/ethernet/broadcom/bnge/bnge_vnic.c    |   55 +-
 .../net/ethernet/broadcom/bnge/bnge_vnic.h    |    1 -
 16 files changed, 1716 insertions(+), 1497 deletions(-)

-- 
2.52.0

