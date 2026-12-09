Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849008;
	b=lZDqs9nXmNlxFRUcmShRA9JEpXzB5aPAKPpiAhabeJBiC2IfiNq8xkdssjE5Z27rJLW3
	 AoLKjD1iTGmesz8LhaagwVwoAa/HzBUpMeyrPa28vIEqmcrnEZ5m3D3stnLJTF1mnQ5Hw
	 dR/sYzWL5GKyr10l4o2KjhlV+S5F0Jc+KZdReC/MmK33PQ5qJQ+eL0mcV4FX1rVzLxRNf
	 sfv/NOhzukUmB0tDhy6dG2Fw+9gOkx6MmwYJlljsx788zxu2eBId7kkx3iPGwbzQlxDPG
	 sJtJFl3Rm7EgEIC01AXX/MOJhFEgLkjL0xdcN7l2dmz7Pj2SFE4U8AUOe0ayxAV9Ybw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer;
	bh=rRlY+4gwHHueg+lF/+bBOjRMj2R++t3aSgNqKm1H23E=;
	b=gO69jrzzr2mpc1bO5qqMPBfar+Lv9V0pi1NnUkHQ9Boh6Q/zuRoKHnC01XMjnit5KYid
	 YtgAR7tF4X4bCU+q4fyTuYUHIUfkxkp73xqmUmF9Y6Pn7rNIdOIO/tVmp4tJ+wFKcKFuH
	 iBRSyfN0CjourvJ2kL13ddkkPM5u61hd/2rWR7QpEIsjx0Kudy4Nd8dbPo48G3h+B6QGs
	 aDfDkC3DeMqizVMgmLVFqNFKpDbYv0rh4MsUK3gmVpQk9dad2glL+xzOnGPtXjUPg4hNh
	 iviEYipvrLGqW+QojVe6Xv/hUHuaTllPzh1yIVJyZsC3jhSAs0zJAy+i/N9dHPBUswg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jg9mX8p5;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80680606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80680606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jg9mX8p5
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-677bc4704cbso1366985d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849006; x=1797453806; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rRlY+4gwHHueg+lF/+bBOjRMj2R++t3aSgNqKm1H23E=;
        b=Jg9mX8p5d35SGPyjdyXLMtzBHL5GH0pFJ4Cvx/5I2dZws2lx6RvQU+pKrCvgHc7CXK
         Ir1haX4bqooBY+dfu4N99FNPC9x0hyYnq2juwvG//88zNASNcG/bTVmMUYnuC4brCTNk
         6cX4y5wmIN+wIiOWDI/GXPwhwRsNyomp+A0qEVz/uu0oqEMvj2OST1KldnU/EE6TTqf/
         oM2ccpTY0Rw9Ufuzkw3pEU7/vYNXTcnMa8L480CYUUc5ceOXxUBuBCeINzunGS2Z9VG4
         dmcNP1vE0DWCEXgoMdrkZ05HtCQ2Y768lQiiqGBOLD1o+zIJqRdLBHmAb1T7icNg/Aga
         zJAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849006; x=1797453806;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rRlY+4gwHHueg+lF/+bBOjRMj2R++t3aSgNqKm1H23E=;
        b=xG5JcRKxV/BRDrLGhchbYAt2ce0jqu1xxlVHMRf59fa4DnjW72dbtJbp2NEaKiw0I/
         JgHw65ySzaweRJneTsqU9EbXiVEb9GvA6WDnXLEGjD9ktMU2ooFjEIV5Fff90/s66gR0
         wDhT9XE50gpUPmFtR+93WoNkRbLBndt87QtHWIB70fUGe0Zp5RDGBwkRZ+QBJsDLyPyp
         W5M3dDjV/FonefposKD23OsOxvshKUTuPHT3+cYv0jhz+IOquM6cfzf9Bcy8GNBFaBwe
         IGYXir7F+zCzx7WQMbzV1zI3m5cZDUWg7tOnfpdAfPPEHZUrpOy2fQV2N0bwWz/jhUtY
         w85Q==
X-Gm-Message-State: APuU4Z8IwCMbdMdyhPOKJqC0P3tqwSbHVbx4FE0ROCn/4VJifCKkvEeB
	K8SxdayKj+aDRJUNdDvMZe9YUAgWrwr/p9/9dM02YsQ2Pq3Rg7uDxydC
X-Gm-Gg: AZFdTZcjUg1WvbiRbiG4e+As9gquG5D2+cTYifV1vJa+VdybpsTSdFKD7iUAL2D0oZ0
	BNldY28SMZ8LJOtuLn+o0R8IS4Worzy1FC8cQq36fJFQzIBdjqMiK565St7HBCbog4lP7InBWUb
	Znh5B+62zHa8UJOiAEQYVqyFmUEF4f3OO/GW4tu9ACvlNNdFq5unSFHPP2/a2aluUQb5pzBx+y5
	+zjZCv+nvmYblMSK2M4vpa65OJrTnF2G5Y+c0oHRW383IS8oUivFg+rPmc/6mnRAi3QAp2nk+eF
	14RdNz23eL10IWLPBLRyM7uBIuxkK8A2g0zfjeYsIgPDpwhheI6rSJUDI1HfCQUeDw4MTByTDR5
	wGbflIXTigWaEcGOHv4cuNz8yQaaWLV3JgfXXP1Bh+7sKD+aANuZTDfqvLP8x1uLrlV4BLMixBs
	0Rm5B2FajBrPbixwoicveyPT5n2FOtbWia3z+THncPiB7ptCrU5ld2tNtrS1o9L3FXlecV4adW5
	3yKE7Z6dKeAcaYPo0yt4//MqRszJgig1SsenI+WICuOIoGINHFbphiVpzmtdjEVXYySfjBgKuui
	Jv9PKlPOws7KRPI0PS+qlYWdWQ==
X-Received: by 2002:a05:690e:11c7:b0:67d:b66f:dc96 with SMTP id 956f58d0204a3-6802db5e957mr1455031d50.118.1796849006586;
        Wed, 09 Dec 2026 12:43:26 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:5::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm14945717b3.36.2026.12.09.12.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:43:26 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Subject: [PATCH net-next 0/4] eth: mpnic: default RSS context
Date: Wed, 09 Dec 2026 12:43:17 -0800
Message-Id: <20261209-mpnic-rss-v1-0-76f5baa71327@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGW9GWsC/x3MMQqAMAxA0atIZgNtRSteRRxKjZrBKI2IIL27x
 fHB57+glJgUhuqFRDcrH1Jg6wriFmQl5LkYnHGdtc7gfgpHTKpIJvbeN20w/QylPxMt/PyvEYQ
 uFHoumHL+AIBpDIFlAAAA
To: Alexander Duyck <alexanderduyck@fb.com>, 
 Jakub Kicinski <kuba@kernel.org>, kernel-team@meta.com, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, 
 Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>, 
 Mohsin Bashir <mohsin.bashr@gmail.com>, Eric Dumazet <edumazet@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 bpf@vger.kernel.org, Dimitri Daskalakis <daskald@meta.com>, 
 Mohsin Bashir <hmohsin@meta.com>
X-Mailer: b4 0.13.0

This series hashes received frames over the active Rx queues with a
default RSS context. Until now the device delivered everything to Rx
queue 0.

The RSS parameters for a received frame are computed by the device's Rx
action metadata pipeline. A baseline set of actions is applied to all
frames, and then select actions can be overwritten as a result of TCAM
or table lookups with configurable priority. The device can store 64
426b RSS keys, and a flat 2^14 entry indirection table. The action setup
used to implement default RSS is to have key id 0, and indir offset 0
and current size be applied to the default action set. Then the mask of
hash fields is selected by a higher priority table lookup keyed by the
packet type.

The raw 32b hash and 4b packet type are included in Rx completion
fields, which are used to set skb hash fields if NETIF_F_RXHASH is
active.

Lastly, ethtool support for configuring the default RSS key, indirection
table, and per flow hash fields is provided.

Signed-off-by: Daniel Zahka <daniel.zahka@gmail.com>
---
Daniel Zahka (1):
      eth: mpnic: support configuring the RSS key and indirection table

Dimitri Daskalakis (3):
      eth: mpnic: hash received frames over the Rx queues
      eth: mpnic: report per-skb Rx hashes
      eth: mpnic: support configuring the RSS hash fields

 drivers/net/ethernet/meta/mpnic/Makefile        |   1 +
 drivers/net/ethernet/meta/mpnic/mpnic_csr.h     | 102 +++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c | 167 ++++++++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_init.c    |   7 +
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.c  |   6 +
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.h  |  10 ++
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.c     | 147 +++++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.h     |  16 +++
 drivers/net/ethernet/meta/mpnic/mpnic_txrx.c    |  16 +++
 9 files changed, 472 insertions(+)
---
base-commit: c6178d99575e0f97246ac255c7b086393bb6af90
change-id: 20261120-mpnic-rss-e0c87735a08d

Best regards,
-- 
Daniel Zahka <daniel.zahka@gmail.com>

