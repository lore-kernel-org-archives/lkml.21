Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963537;
	b=e7NFtLMuAa1c6lJQCub+w9nsmC/Pg8KCFuxRRdLXNey9EIFpFikI5634LsYuj29ZnCii
	 vXWcyRtMxiriDnnAKlbPIZWjiLpp2xN7E4ynkoHlBzRyygE/lWAnHhsJ2JTQc6Oe9UnbN
	 aBLh8hsbcL85vJZpyJNOB7W1a6Fo7Bdg7LsqSzBDqT0TJgHilXFVSpnq91j6ojsnDspdx
	 vUw0cYi9CME9RvmoSGn9LpiXveFbZa/Tv7TB1vjU10dxEdANO7BTdHY3hvszKYkcbJJYT
	 jTR60d1B9DWpJyS2T6+bzg4w1tTG1fhcAG3DPnCtTZLyFsyPFJCCt4dY3GAFkGkHoog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963537;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=PEHqU4uePKJNAmRwNFwz6f1aa99ZYgyiKpXhd6CjDNA=;
	b=qA06jF5vGVKuoGwds0QXIrm5xP3MDn5rkUMTjsh5rfHVERgu/6EBvaBJuaRyEd5PJVKW
	 E+gRRHOnhYxA96D1x2PVMglQgJWy5ftsnrKG0hFjdIMJKaDunsIzUlGpmvA5ct3qIzGoZ
	 A8zTNS92587EiVRxR06AavzfmoZohD41ZANBEYxvvv7MdNIkZB63VwCJQPqXPhT5MvbA+
	 YpnrUdwpE+Tu+GhWOfFNMhB0/6nascFix9Wr9I77X6Wmz5fQWHRWcwPzLeroRSuqwGlwl
	 SrIsbi0oXHf/oN6mxxnRNKAxio5S1jZ4gzEQccDolAt1siqAqOJnIA4MUlbSnUaDnKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P5kZi50W;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2192606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2192606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P5kZi50W
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so189637b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:32:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796963536; x=1797568336;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PEHqU4uePKJNAmRwNFwz6f1aa99ZYgyiKpXhd6CjDNA=;
        b=CMUFh3bRqrh4ZWk23jMuzMXQ765HUapEq9O2I1wacpbGZ9DXlI9oSmchj/dMIN0gG1
         /AQIQE695igkds5GHMshpY14RYMfWCdkPX9a9ujMOwD+1JbLC7P7eWgxo0uGhqkDJ6++
         urmmhpMlk6xM/NXXAMeZXKbe/K7tUJH17XbLO4OUq+423F6inq4Na9MM8vXs2kjA/x6t
         B8on0mnjF3ys21tTIlaJk6eJOSl9VeVDxW0ITSHVEooaxMjZ4Tgn/Iuj9+fOvO2KGvYN
         NpK/kh0hrbPgMTIN1VrPrPFTAnIId7e0eXUW6kjD+GiN+GT9C6uLngJu/HZYK+GypcTB
         n0pQ==
X-Forwarded-Encrypted: i=1; AL+hErEWZdxpLzD5hg50T6PVH4x7fEEVKvLWdpuC6yTnt0iaCzQSSJBOY5rYKdjIumwCqfl9La5EZrs6gcE5HDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uERY+JkMq2OiHFiPStQE/B1iKx2Gl7qVp0POZ4ReUIlQWjHeOrE
	mXRggB6tvNfhnPd/MnrzXLMPnyWPzlzISwmo+vEMfAvV9bTtv7LDSEzzE7ysQ5PsepIEhcckmkB
	Q78MDPfsK4jvIyTz5YUwXyQ5ef/CyrNifXJjiJ6o3aFrfVvZXcq54ho5ZuYxRngJC/6ly7otdiR
	if4sO68NEG/KMvrtmqSQI2JSIDs5m4C5Vs+4zqrhpKWHOChA72vj3KcsmCJTcuAkjGV3MIocf0A
	uLZx2sMBYOhut2GSDFr9O1+wFJxSg==
X-Gm-Gg: AZFdTZfgoXfBJKCkEll+nSfbhcM9wXUm/ZomLZYjZfSFmo65psOyI5IEkE8qqhjopMH
	dcV+NXk9Hw17+rbWe83azt6m29Yg5tZ8YFaIq7RWCWQtgBd6P+Q707rVoTSFkcJI5tIcgVrG7bF
	FllTCnLzCXfhDlyvhCdnZg1CBOn6fTxa+9UgD0R3sNVWJD55taPKE0oAS7py3fTyEmQqFk57p2t
	iw7nduwpzIqOdhPhhoXFWFZd4wq/Hly1GIxySJLK+rJrqzgugvp2425cAzPykQKnI74wxePv8rq
	MSnXqodBiPn8PHdw4DW+vDcmkVLPUTONTq0KRSjBLxjtt3buYFW9kUY0k11sTFEC9RXgYqR4mjm
	6ZLTfMMpgxY5DsZnCjImR7xiQocdX4Kqh4//oTQVEvGYGJESwqMNx7sP2eKLc4zj7gTM0mkABc+
	U6muUITCcLqYuuZFQvkd0csak0OTcRQs5To9e7fRYymiG/TA==
X-Received: by 2002:a05:6a00:4fd5:b0:8b5:f313:9f54 with SMTP id d2e1a72fcca58-8e7c903c721mr1733480b3a.56.1796963535948;
        Thu, 10 Dec 2026 20:32:15 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8e7f22623easm34283b3a.4.2026.12.10.20.32.15
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 20:32:15 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so1239209eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796963534; x=1797568334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PEHqU4uePKJNAmRwNFwz6f1aa99ZYgyiKpXhd6CjDNA=;
        b=P5kZi50Ww2P68Fw5kZ6Fnbuyu4q5i1JcVE5Ws0JBnp6LnHmYI0cPFSL4UW9hu2+Rq0
         0/kkapl24gGFH2nNYFz2NAhZeVm4hzoQTtn+kNdYcCmkFmABTL1q1uJMgl6+PPjvhska
         EWT7yZ/BEQBt0L4OTLdThxNTnzTbq4HyPv2fE=
X-Forwarded-Encrypted: i=1; AL+hErFWFKE9fXTTJXaIUAr0hqiZG4f9MAGuwA/eOmIimkq50l98PoBAlGt10Eb9kG7XLfF11TecclxJVIzH09U=@vger.kernel.org
X-Received: by 2002:a05:7300:72d1:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-389e344f4d2mr1427101eec.3.1796963534096;
        Thu, 10 Dec 2026 20:32:14 -0800 (PST)
X-Received: by 2002:a05:7300:72d1:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-389e344f4d2mr1427076eec.3.1796963533448;
        Thu, 10 Dec 2026 20:32:13 -0800 (PST)
Received: from H10-S2 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7767b2esm1549941eec.11.2026.12.10.20.32.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:32:12 -0800 (PST)
From: Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vsrama-krishna.nemani@broadcom.com,
	vikas.gupta@broadcom.com,
	bhargava.marreddy@broadcom.com,
	ajit.khaparde@broadcom.com,
	mkubecek@suse.cz,
	Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
Subject: [PATCH net-next v2 0/3] bnge: Add ethtool register dump support
Date: Thu, 10 Dec 2026 22:31:58 -0600
Message-ID: <20261211043201.170957-1-ramakrishna.koduri@broadcom.com>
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

This patch series adds ethtool register dump support (`ethtool -d`) for
the Broadcom BNGE Ethernet driver by implementing the `.get_regs` and
`.get_regs_len` ethtool callbacks.

Patch 1 adds the HSI definitions. Patch 2 dumps the PXP registers and
the extended PCIe statistics. Patch 3 adds the adaptive QoS RX/TX MBUF
counters.

The dump buffer is laid out as follows:

  Dump offset         Size   Content
  0x0000 - 0x310f   0x3110   PXP registers
  0x3110 - 0x3347    0x238   PCIe statistics
  0x3800 - 0x3877     0x78   Adaptive QoS RX MBUF info
  0x3878 - 0x38db     0x64   reserved, not written
  0x38dc - 0x392b     0x50   Adaptive QoS TX MBUF info

ethtool_regs.version tells userspace which data is present, and each
version includes the data of the previous one: 0 is PXP registers only,
1 to 3 add the PCIe statistics (96 bytes, up to 567 bytes, and the full
568 bytes), and 4 adds the MBUF blocks.

A decoder for the bnge driver is being added to ethtool community separately.

v2:
   Addressed comments from Sashiko
   https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261124100751.179270-1-ramakrishna.koduri%40broadcom.com
   - Split the register dump patches into three: HSI definitions,
     PXP and PCIe statistics, and the MBUF counters.
   - Report version 4 only when the complete PCIe statistics (version 3)
     were collected, so a version 4 dump always carries valid PCIe data.
   - Copy the PCIe equalization time as one 64-bit little endian value,
     as it is defined in the firmware interface.
   - Describe the dump layout, the version rules and the reserved gap in
     the commit messages.

v1: 
   https://lore.kernel.org/netdev/20261124100751.179270-1-ramakrishna.koduri@broadcom.com/

Ramakrishna Koduri (3):
  bnge: Add HSI definitions for register dump
  bnge: Register dump support for extended PCIe statistics
  bnge: Register dump support for adaptive QoS TX/RX MBUF counters

 drivers/net/ethernet/broadcom/bnge/bnge.h     |   9 +
 .../net/ethernet/broadcom/bnge/bnge_core.c    |   4 +
 .../net/ethernet/broadcom/bnge/bnge_ethtool.c | 180 ++++++++++++++++++
 .../net/ethernet/broadcom/bnge/bnge_ethtool.h |  22 +++
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.c    | 177 ++++++++++++++++-
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.h    |   5 +
 include/linux/bnge/hsi.h                      | 149 +++++++++++++++
 7 files changed, 545 insertions(+), 1 deletion(-)

-- 
2.52.0

