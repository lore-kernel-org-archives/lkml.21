Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350404;
	b=B4QfGLDAdPa+Vi5JYwpMMT152nO8plBc+Sy9wqlefZ+5T1MnRz8TbM0G8mXi3qkv6OTE
	 fe+bI8arjLleGF4p7SKfvhrFA+eLbD/ETm8qPBfmblQ40fXUlT+BFJiOH3XFRuDm0Tnqr
	 syyaVBLfoqE9F4Ewcgp3/t66nH3TZhzZbWq31mACqM3Lkysc9uZ4XrdCWgNPzkMTexbbv
	 TxQVhIftOX6DYdXstyjV1F2vD7GgNVTb+9c8cI9IS+NDtrJMsGjrQUG1Ki61VIngb/tDe
	 ZPkZQzuaA2VJviLmcsl5+CoP9lGX4XlzYZt7czBJdW/7Osc7VrWXzV3lLvdmsjL/Pbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350404;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=bofClSbmcT2eG2LGWyqXxaGwljUqoTHW6HY388ShQEQ=;
	b=ec2mjTQOnScAomLqaIekgKKJ7VwA9oleHfx23ZAQnQPlw0wBa+mV+8ISFE5sXK7vZMKf
	 7VffwS2LToq8TYx8r9AHUkWfdExINyG6dLM8S3uxLokQXkjBf8kgoOXoe1T2340c7xlHr
	 mvG5BJ8PAB6xYdkineTq/9lJ2DANElvtqthof2yP7Z1kx3fou9bU3/f2A2jQlLDNnrwbA
	 AibEA/EdZLIyGhtY6Xfbng+F83LGRViNxF70J3dnDQbY/5Kszx3LsOjytNYrIzfbhvnHv
	 ve8G7b0WVglfTg/yw/d5ka/wBh3Y3kigkqNnEKK44WrYftVr4zIyZaYSZbRlM6pdbIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=Mve6SxaQ;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7D4606A33C;
	Tue, 15 Dec 2026 16:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF7D4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=Mve6SxaQ
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076e86f;
	Tue, 15 Dec 2026 23:59:51 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 0/4] wifi: ath12k: harden firmware WMI and QMI input validation
Date: Tue, 15 Dec 2026 23:59:46 +0800
Message-ID: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-HM-Tid: 0aa27a6e7e3d03a1kunm27c7045d1f28e6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHk4dVhpPQkoeSRlLHh0dHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=Mve6SxaQpFLOCbi55pN6ODVIwXCqIUy0ULVn9teLZLI5WdUd2bUGMA49nIOcJHHbD8FdcwoJVgvZiMTZEoTUuQS0EkVGGj13WB23oFPIPWIUzgnKEXy4hlvP6vxAXhju24+cxB/dOGxk6jlkTiflMfJtW5vnyAA+dGRGmTfpJ3U=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=bofClSbmcT2eG2LGWyqXxaGwljUqoTHW6HY388ShQEQ=;
	h=date:mime-version:subject:message-id:from;

This series fixes four input-validation bugs in ath12k firmware WMI and
QMI response handlers where malformed or truncated firmware messages can
trigger out-of-bounds accesses or NULL pointer dereferences:

  1. Clamp firmware-supplied HE and EHT PPE threshold numss_m1 values to
     WMI_MAX_NUM_SS - 1 during WMI capability parsing so later MAC setup
     cannot read past ppet16_ppet8_ru3_ru0[] or write past the PPE
     threshold arrays.
  2. Check parse->ev before dereferencing it in
     ath12k_wmi_tlv_fw_stats_parse() when handling out-of-order
     WMI_TAG_PER_CHAIN_RSSI_STATS TLVs.
  3. Validate that the received skb holds total_reg_rules entries before
     parsing extended regulatory rules in
     ath12k_pull_reg_chan_list_ext_update_ev().
  4. Return immediately after logging an invalid msg->mem_seg_len in
     ath12k_qmi_msg_mem_request_cb().

All patches were compile-tested for arm64 (W=1) and verified cleanly
against current linux-next.

Juntao Hu (4):
  wifi: ath12k: clamp HE and EHT PPE threshold numss_m1 from firmware
  wifi: ath12k: check parse->ev before dereferencing in fw stats parser
  wifi: ath12k: validate skb length before parsing extended reg rules
  wifi: ath12k: return on invalid mem_seg_len in
    ath12k_qmi_msg_mem_request_cb()

 drivers/net/wireless/ath/ath12k/qmi.c |  4 +++-
 drivers/net/wireless/ath/ath12k/wmi.c | 28 ++++++++++++++++++++++++++--
 2 files changed, 29 insertions(+), 3 deletions(-)

-- 
2.34.1
