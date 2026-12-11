Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963543;
	b=gmzTXO+QBVmTDTwW1hAdVuyl7R5lOx9plje9ddEmtariQVwROTbRbCDeM6ZbcFAafdR3
	 znacK77SSN8+Ol7zhSeQOnYhiUfekikolmasczn1L9eKfWwgzw9K35mBxF3G9pjwyoNli
	 wbk51hfJkL+WKy0WE50KChmAtYR5cX2sbR+WzGi9wO8xPN0vnbL2mWSrsuZNqyXNvZMWQ
	 CvvituavlMfmPWvNN9v7V6Q2SOfo9vGm7Iz6ZcRCLn6joyVq6+SHZNaCQ2qkTXIWu0gWJ
	 25c8JO/VmQaKvtWAA/As5m3o4r8H/93+pm0o5gQ9M1k47Qw4QCILH7E7akHxXDxyBsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963543;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=hnU9QtYqh52b8f26HGAyjlZ9L3sAe3ptSvobHtmgKP0=;
	b=5Ym5lDSij9DsUQAesTil89lU/EKLddipmZRKfNW7f2IURiif3KHdjGEL2F28avvLLsba
	 w2nMyyvRCGm9brvDFjTJzDO5v/IPpie6ey53K7o4xAOb3VbTst2WtSq2oKvw61uJ48+h/
	 8OqWZgsNb/mjnjc9DbIyDL/EuA++h3W9D/wI4YEdERjstk0u+P9Z8iF7zoO4ZHXbTB5hh
	 GzSUPkYV+TdVhsaxGwBTOUSMA05qdARp06FZqcT21f3r7LSrDhKsxV0cDH7xGlebbr+H2
	 R7nqv2sgUo3JD7h+byevdop5mDaNvpkG8+AMx1LmVKZdSl04UMqyplm3kG0BWCoTzTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KgmH2nqJ;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C20606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=KgmH2nqJ
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so149405b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:32:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796963541; x=1797568341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hnU9QtYqh52b8f26HGAyjlZ9L3sAe3ptSvobHtmgKP0=;
        b=P2VJIHiGrzUkGbvW1eDV9zuJdXc9ONmLPtrtGfq8KT/epbCErTttllwzsKXLzFJfCS
         d9+qACw+PDKPrm/i/NSfqAlPsobYrUSOEY4Xoemk4mXcOx5Hh99LsatUp6k7239OIIKU
         SwvsYpesw9838RZdwLE5VOLzrCho/1xb+kKdrAE667ZGOVVovli0WZfrmNpZmgPGnXXr
         0UxDs0WGiIlPG+ncvDbgUetBmnp4vSXVWg3hSAcq8RQQG+3BFwrUTB2bq2M0YO34oRnp
         TATb0zpO02tLpghkHZZJf5lJ+i+sJzRaMIh+nULHZI97z7A+c5fCIkwRc1XRMRnfiVA5
         LylA==
X-Forwarded-Encrypted: i=1; AL+hErEDhOfNZGiSrdqVuppigFxlCgfqq8v18WQTCBPZP6DaFb/D9IQNEo7u71hrBGQ3XDvwQahByFHJDWlAUrc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVRq5ZnVaGVAE16+8STwUJRL3jHWKVOsssEnjctjqQSCG60yM1
	YEHmpyFyp0v+qtvbXzfk7riRBdwHHlD7ufC44f152Yu570hi2+gyfocPKavfNrkfHOyPECloJk9
	dVLcx2LGQtQf+F6K9Bk5YcBW3YxDIP/q69wXrBqSMqiHcb0aKhd5xF5/Nk6U6jH1MJlPMTc0VW5
	BFsYCtl5vFyxUuVKacm+48dZsRYgcH85okgS1l8qlqfOvFWN3pZoaxV5r0IJZTcEjVMt2XQ47gJ
	Tdi4UZc96TXI9r2pF1Yx1lHsnU1xA==
X-Gm-Gg: AZFdTZdIED6nog+YCrIT+x+XFyt9j1cmsyS8vOcgl0ztoTdvAFDtiEJp40d3nShxtxZ
	CxCykuuhcXIMWLd3xCFjlKRpflc4m4hAzRuZzDTV6MpYkrCiCSYTjRUVhkJzl1Bs+CVoiBw6d3P
	IjpVweeax+DKS5mMP94KyIKkUTz8J4MCXOn4CKz89Whj7JPBTBxnMaUCez9exS3D6v4Fc7Y8UuG
	f1LQnUgYZX66TnFKyvPzZ+CF2nLKWeweCVWL2nkqlem6NYAL2J2g+wDHOLDTeTKVgaVuXwgMn4u
	VTq6m8mANWapB14YqjFo5nzeSg8bjGvlqBMTF7jy9Lzt9Gw5RD1tkP/BB2lpe9gS/7lN5eIYKAT
	AqXvLEOLTkhpOxo3lWAlVmMQ337wuXz1q9/yJZYpdI/4uxWQ5LNFZQSd9ty1DtQtsd1J3CSgzC7
	YvPsDOMHDc0TyfByvz9AL+tyHUD+rXg5lJNDNgh18jt1k=
X-Received: by 2002:a17:90b:4e87:b0:3a4:6f38:f2a2 with SMTP id 98e67ed59e1d1-3b8ba6ac7e1mr1059478a91.25.1796963541249;
        Thu, 10 Dec 2026 20:32:21 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bf38f7a4sm475580a91.6.2026.12.10.20.32.20
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 20:32:21 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3846d5f54c1so521097eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796963540; x=1797568340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnU9QtYqh52b8f26HGAyjlZ9L3sAe3ptSvobHtmgKP0=;
        b=KgmH2nqJnz9gW41KBsAJFpN3D7/ZpBwChgIZ2U4UrbDhSn7mZX2yEhY+Ro42kVLEEA
         8rI5vHwEDzgUonFsljllZydsqygPXWR8Dm6xXHpVw3OVYZGFjCtq4UGm64eAjhtqVxbZ
         QGJAzhi9xumvYTYbCvrqjQUqxr3foBcCIwGZk=
X-Forwarded-Encrypted: i=1; AL+hErFczDoKy+XY5hWMawmn3UyrlmQHJ+oxpmgbQOI+iIqtCVQYGVMGHTdl9pIhiWpt14W58wJvOwTkLb9I61s=@vger.kernel.org
X-Received: by 2002:a05:7300:578f:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-389e3638849mr1523872eec.22.1796963539535;
        Thu, 10 Dec 2026 20:32:19 -0800 (PST)
X-Received: by 2002:a05:7300:578f:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-389e3638849mr1523845eec.22.1796963538770;
        Thu, 10 Dec 2026 20:32:18 -0800 (PST)
Received: from H10-S2 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7767b2esm1549941eec.11.2026.12.10.20.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:32:18 -0800 (PST)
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
	Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>,
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>
Subject: [PATCH net-next v2 1/3] bnge: Add HSI definitions for register dump
Date: Thu, 10 Dec 2026 22:31:59 -0600
Message-ID: <20261211043201.170957-2-ramakrishna.koduri@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261211043201.170957-1-ramakrishna.koduri@broadcom.com>
References: <20261211043201.170957-1-ramakrishna.koduri@broadcom.com>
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

Add HSI support for get_regs and get_regs_len ethtool callbacks
to provide register dump ("ethtool -d") support for the BNGE
driver. This includes support for PXP registers, PCIe signal
integrity, PCIe Latency Histogram and Adaptive QoS TX/RX MBUF
registers.

 - HWRM_DBG_READ_DIRECT request/response: used to read a block of
   device (PXP) registers directly through firmware.
 - HWRM_QUEUE_ADPTV_QOS_RX_QCFG and HWRM_QUEUE_ADPTV_QOS_TX_QCFG
   request/response, together with the data they return:
   struct queue_adptv_qos_rx_info (120 bytes) and
   struct queue_adptv_qos_tx_info (80 bytes).

The extended PCIe statistics (HWRM_PCIE_QSTATS and
struct pcie_ctx_hw_stats_v2) are already defined in hsi.h and need
no change.

For reference, the register dump (regs->len) built by the driver is
laid out as:

  Dump offset         Size   Content
  0x0000 - 0x310f   0x3110   PXP registers
  0x3110 - 0x3347    0x238   PCIe statistics (v2 layout)
  0x3800 - 0x3877     0x78   Adaptive QoS RX MBUF info
  0x38dc - 0x392b     0x50   Adaptive QoS TX MBUF info

Areas not listed are not written and read back as zero.

Signed-off-by: Ramakrishna Koduri <ramakrishna.koduri@broadcom.com>
Reviewed-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>
Reviewed-by: V.S.Rama Krishna Nemani <vsrama-krishna.nemani@broadcom.com>
---
 include/linux/bnge/hsi.h | 149 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 149 insertions(+)

diff --git a/include/linux/bnge/hsi.h b/include/linux/bnge/hsi.h
index 834db3991691..1bebfc032e47 100644
--- a/include/linux/bnge/hsi.h
+++ b/include/linux/bnge/hsi.h
@@ -12900,4 +12900,153 @@ struct mpc_cmpl_hdr {
 	__le32	opaque;
 };
 
+/* queue_adptv_qos_rx_info (size:960b/120B) */
+struct queue_adptv_qos_rx_info {
+	__le16	rx_shared_pool_cells;
+	__le16	rx_total_cells;
+	u8	rx_cell_size;
+	u8	rx_enabled_cos;
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ENABLED_COS0     0x1UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ENABLED_COS1     0x2UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ENABLED_COS2     0x4UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ENABLED_COS3     0x8UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ENABLED_COS4     0x10UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ENABLED_COS5     0x20UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ENABLED_COS6     0x40UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ENABLED_COS7     0x80UL
+	u8	rx_llfc_enabled;
+	u8	rx_pfc_enabled_cos;
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_PFC_ENABLED_COS0     0x1UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_PFC_ENABLED_COS1     0x2UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_PFC_ENABLED_COS2     0x4UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_PFC_ENABLED_COS3     0x8UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_PFC_ENABLED_COS4     0x10UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_PFC_ENABLED_COS5     0x20UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_PFC_ENABLED_COS6     0x40UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_PFC_ENABLED_COS7     0x80UL
+	__le16	rx_reserved_cells_cos[8];
+	__le16	rx_shared_cells_cos[8];
+	__le16	rx_shared_combined_cells_cos[8];
+	__le16	rx_headroom_cells_cos[8];
+	__le16	rx_headroom_combined_cells_cos[8];
+	u8	rx_shared_pool_index_cos[8];
+	u8	rx_roce_enabled_cos;
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ROCE_ENABLED_COS0     0x1UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ROCE_ENABLED_COS1     0x2UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ROCE_ENABLED_COS2     0x4UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ROCE_ENABLED_COS3     0x8UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ROCE_ENABLED_COS4     0x10UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ROCE_ENABLED_COS5     0x20UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ROCE_ENABLED_COS6     0x40UL
+	#define QUEUE_ADPTV_QOS_RX_INFO_RX_ROCE_ENABLED_COS7     0x80UL
+	u8	unused_0[7];
+	__le16	rx_cos_allocate[8];
+};
+
+/* queue_adptv_qos_tx_info (size:640b/80B) */
+struct queue_adptv_qos_tx_info {
+	__le16	tx_shared_pool_cells;
+	__le16	tx_total_cells;
+	u8	tx_cell_size;
+	u8	tx_enabled_cos;
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ENABLED_COS0     0x1UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ENABLED_COS1     0x2UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ENABLED_COS2     0x4UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ENABLED_COS3     0x8UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ENABLED_COS4     0x10UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ENABLED_COS5     0x20UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ENABLED_COS6     0x40UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ENABLED_COS7     0x80UL
+	u8	tx_roce_enabled_cos;
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ROCE_ENABLED_COS0     0x1UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ROCE_ENABLED_COS1     0x2UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ROCE_ENABLED_COS2     0x4UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ROCE_ENABLED_COS3     0x8UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ROCE_ENABLED_COS4     0x10UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ROCE_ENABLED_COS5     0x20UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ROCE_ENABLED_COS6     0x40UL
+	#define QUEUE_ADPTV_QOS_TX_INFO_TX_ROCE_ENABLED_COS7     0x80UL
+	u8	unused_0;
+	__le16	tx_reserved_cells_cos[8];
+	__le16	tx_shared_cells_cos[8];
+	__le16	tx_shared_combined_cells_cos[8];
+	u8	tx_shared_pool_index_cos[8];
+	__le16	tx_cos_allocate[8];
+};
+
+/* hwrm_queue_adptv_qos_rx_qcfg_input (size:256b/32B) */
+struct hwrm_queue_adptv_qos_rx_qcfg_input {
+	__le16	req_type;
+	__le16	cmpl_ring;
+	__le16	seq_id;
+	__le16	target_id;
+	__le64	resp_addr;
+	__le64	rx_qcfg_host_addr;
+	__le16	rx_qcfg_size;
+	u8	port_id;
+	u8	flags;
+	#define QUEUE_ADPTV_QOS_RX_QCFG_REQ_FLAGS_COUNTER_MASK     0x1UL
+	u8	unused_0[4];
+};
+
+/* hwrm_queue_adptv_qos_rx_qcfg_output (size:128b/16B) */
+struct hwrm_queue_adptv_qos_rx_qcfg_output {
+	__le16	error_code;
+	__le16	req_type;
+	__le16	seq_id;
+	__le16	resp_len;
+	__le16	rx_qcfg_size;
+	u8	unused_0[5];
+	u8	valid;
+};
+
+/* hwrm_queue_adptv_qos_tx_qcfg_input (size:256b/32B) */
+struct hwrm_queue_adptv_qos_tx_qcfg_input {
+	__le16	req_type;
+	__le16	cmpl_ring;
+	__le16	seq_id;
+	__le16	target_id;
+	__le64	resp_addr;
+	__le64	tx_qcfg_host_addr;
+	__le16	tx_qcfg_size;
+	u8	port_id;
+	u8	flags;
+	#define QUEUE_ADPTV_QOS_TX_QCFG_REQ_FLAGS_COUNTER_MASK     0x1UL
+	u8	unused_0[4];
+};
+
+/* hwrm_queue_adptv_qos_tx_qcfg_output (size:128b/16B) */
+struct hwrm_queue_adptv_qos_tx_qcfg_output {
+	__le16	error_code;
+	__le16	req_type;
+	__le16	seq_id;
+	__le16	resp_len;
+	__le16	tx_qcfg_size;
+	u8	unused_0[5];
+	u8	valid;
+};
+
+/* hwrm_dbg_read_direct_input (size:256b/32B) */
+struct hwrm_dbg_read_direct_input {
+	__le16	req_type;
+	__le16	cmpl_ring;
+	__le16	seq_id;
+	__le16	target_id;
+	__le64	resp_addr;
+	__le64	host_dest_addr;
+	__le32	read_addr;
+	__le32	read_len32;
+};
+
+/* hwrm_dbg_read_direct_output (size:128b/16B) */
+struct hwrm_dbg_read_direct_output {
+	__le16	error_code;
+	__le16	req_type;
+	__le16	seq_id;
+	__le16	resp_len;
+	__le32	crc32;
+	u8	unused_0[3];
+	u8	valid;
+};
+
 #endif /* _BNGE_HSI_H_ */
-- 
2.52.0

