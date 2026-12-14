Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241383;
	b=YuF4RDuI9oH8XE4mM0NctJFCFq/aJqmrJmvIU7GM2KgQGcVNxtdXr55vO/C+JzpS6Bxs
	 KRZeGd/SUCuSuHWc0t0RlOCWkukDvj59v07yzhOIu9FFwlmKwgOdYj7DOnoMaE19vlqUX
	 C7JGdoG4GGmd2oo3b2f6IdmE4/U6kxSK8mQzkWL4KNuNMSIFU609Sc2PHPFijDDf0kk0A
	 V75gbua81/aukeHhosPuFez0ONXuqKfdYMRry5jtUVNNNulOUbaJWXHZSdbq2qlopLd49
	 6ftTframZUaf5RJUkthCTC0hOt5Hcrg+IFOrXed6Jm2Isayx7oYusc8iDPwDYL/uIJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241383;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=I1r51vrUUEOmYW0T5aCkF8fqfpVEBPsvLbHQz6DFcjE=;
	b=P71UIfYKqvvjyk7hiq8xDyw2SPjT2jyh7ALHpNUctrbuXTS2ZYxxcv54FWuaq63x8kD4
	 xoqrclljXqKvhaaJ6P0BHFiWD088bFhC0WFBm6ZQCgUtqfppLxQPBw5is+gMRqvuOOesW
	 65C/n+vof/IimOjS5HTIDeF4XiIA0KMPoqA75wK+NmD2HCGrgbKZ+Ccz1LdZMZZ0ZJ2Ja
	 XyfWoEwZx3eTcOj2dDlwkF4mZ5568ckhKDc7ELAWuST+0TlOmPJL1UrkjejbE2ssQhra/
	 dBXHJJaHKOUVDaakUACuPCmby4/mD3SUMkOIkZXxme1+HHSYcufkXL66+xoxRJ9IbvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QgverUsr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.3
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010003.outbound.protection.outlook.com [52.101.201.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3247B606A31D;
	Mon, 14 Dec 2026 09:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3247B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QgverUsr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hWkhIpQACBZi7sSmJ/E+fZu3Mz7H9guBVMUafTK27WajJh+pBIJlFUbzPgLQ3QAYI7XtdBdn+1uRUO4gA+egcL9Nq8s7FdAaTBDizI5mnZTa6kl+oYSN6QcpubWuOf6JhCi/t+fW8Wej8XwEl/x951iMPdgmyGfPNP8qCMJXr+RYny05C3XsEiwzQh0iGLwXye0cHoEPFMnOttgG4eKQKOBrjWHmsYBkpkAYNRRCe9zemlM2SmPB9+kaiju0ZKwiHO0qyTfRPDqat5umJHyCr80MrTVq2NhhtiCD+V4BrQ9KuRl1FoNl/rXKBmZwX1TwrcLO96ThNJ75MJQvLjLHXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I1r51vrUUEOmYW0T5aCkF8fqfpVEBPsvLbHQz6DFcjE=;
 b=IqeytDLq5Mrd4wd4ofAUioM+CeWVfKinQQ63ySQ1t4sLSV+Oy0HDXWXAHh/gsULByBL2FH4TdDzkU5/LAxoWoRGyFt6DIgkU9PnFqVo57WQ9+4NMebvBkMe4HQZYym47nZl/wzXtviSyYzUjlolgO9huevuKHeufwP4uNmSonVfYFJWo+ICquMXS0TAi/w4DRWFXLBPvTWk73ELKDAo6x4Xw060Hl0drpDMFPNIlmOPbsFJDENipRP8FZUfgvdN0VjglAqlWOaIStyYxrvh5RW5AA5YKn7ZLMcZh1rXYbejSsaq2NkFhj6CzQ+6YBvk8Jed8QyYKgrGX7lGHrKCRYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I1r51vrUUEOmYW0T5aCkF8fqfpVEBPsvLbHQz6DFcjE=;
 b=QgverUsrPzxY/48LRBq5aJUTxQ4mYtBl/8v3vtL3sMhcxHVTAMMW7oZEz0kZYcOKpaX/EUA4FLuzqIK14+USx/Tj/SxSsRU0RpeUflUnYnn+JpTLwRvVEhKYMWS1DH+WADiNTxaMp2ulu8ybUgEL5xjUAJx3Hxnd4MF3mc8Yp0M+aX7ZK9xbnKfYnZHGw7jJds4G87bv6qh1dmvbsJd0hf6h2xDgUrQG1xGQ1G8u0BFZwKPltu8hDRV1SqWP4YhrRnVNmoIT5Vs1epdA3tqLKtbz57yWDel2pdhLgku4XgYtbdIkkGmCwWpfUqPxxuH50+MTKh1LzwVW/mqfiKugWQ==
Received: from DS1PEPF00059362.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:f:fc00::52f) by PH8PR12MB7421.namprd12.prod.outlook.com
 (2603:10b6:510:22b::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 09:42:57 +0000
Received: from DSM2EPF00000011.namprd02.prod.outlook.com
 (2603:10b6:f:fc00::20b) by DS1PEPF00059362.outlook.office365.com
 (2603:10b6:f:fc00::52f) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 09:42:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DSM2EPF00000011.mail.protection.outlook.com (10.167.23.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 09:42:56 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 01:42:42 -0800
Received: from rnnvmail205.nvidia.com (10.129.68.10) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 01:42:41 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.10)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 14
 Dec 2026 01:42:37 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Gal Pressman <gal@nvidia.com>, "open
 list" <linux-kernel@vger.kernel.org>, Shahar Shitrit <shshitrit@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>, Simon Horman <horms@kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky
	<leon@kernel.org>, Dragos Tatulea <dtatulea@nvidia.com>
Subject: [PATCH net-next V5 0/5] net/mlx5: Introduce mlx5_nodnic, a driver for DRAM-less NVIDIA Mellanox NIC functions
Date: Mon, 14 Dec 2026 11:42:16 +0200
Message-ID: <20261214094222.264902-1-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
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
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF00000011:EE_|PH8PR12MB7421:EE_
X-MS-Office365-Filtering-Correlation-Id: 703bdeb6-f972-4bb2-3fe2-08df59c6a1df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|30052699003|36860700016|23010399003|82310400026|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261021123027099003|261021135927099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|6133799003|5023799004|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	e9qyYVyW1g5/bgZV1Gxg5DIMS8FZspvoP9tOCr+LtvzgEEL0uMmuFzeIuK+dUV+0JRmHYhZWTNUzd+p7NF7XURWAU+6X3YPqpFzquGHx2n0K10efveaKnu2CKQJ1Jt/6RsRDgKvj8UQ0YeeDxgFF8ciRVbHoq6+zbbizrv+3IcvHFY+EI/F3eN616GCuTLNj9Zw5KyYDRKXZnQNWMxsXtiivfTha6p7qq/svbYBSyLO8Siwu8ZAVDBp7iSVcug2p81zqekLb4lFgOiPPQgqdl5oD9vJ2ZhC6IKu822OuPe+qmXOFsRP4D8kfPSnvoWz34P667JdaW46OGOS7dbtBad+OnhkOHCLcMyNdjC3XA6E8CEypKvPzXUYgevtZ6e/zvIgaSlruPN83LRPJJ39cHGA53napkuDEZQ95J44Vqra7kueXQtfJT9Ysdo9ucqFi2ufCTwvQpQLA1V1xcq1aJrzZA9oxs6nq/q3U5E8eriDuFzIZ3u1VV1z9FEkR3CtPEBDFZwdocAWNlak5RqLvFdJeEUAHXgeIDwxHBlSGTHF9XTYV1fTkrRVe6BgG5Fp0A1B6irMZGhOj3ENBlIYs455Iu+RvbzvHbL47MhbCecmy4UzovIde+2m+wx8sL4AL/zSIytte1dBiOp/SPxwMOOwusZ0WLFHmlPjXBbvqv55vd4A1Qh2cgUOo4TuJD6nBObL/VEnC+0VKjuMRJbRATw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(30052699003)(36860700016)(23010399003)(82310400026)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021135927099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lgXP7LtgEcVmCbkf3ZChxQHDG4/Znfnsy9un61UTlVfPNasylKXll6i96Rt1GpKUnuwoKwmvqKYtlcXD9rudn1cqQ4tiThbSVt0IuQKPRkYdg45EFcEBcgrYmD43FT/hHePAATvST8DpUzhQPjrGesV6D6zOh1XiSFKnI23k9QBgzfEHT3mdrlITvbRgrlSbs6aqRHNsy44XXrL5FuphpJJBPuwR3RwPvK6VU/vklR5wJ7FykUFVh0b6JkpIdUnFDenng/v99z47MW5LlLNFOfAwPKrOlHwREruBInOfOR+/ENJ5s6xTHzEm9ItYhsI65Rq6CuM1JquTbb1117RfUvH4a0Q6isGE2pYx3Qi3fwMEsFXvw3CADLvzmBiRxtWq2sNShoYA+hQUB1/fXCASy5WvEX68dYqiVozJso5dRGJR+a+1KR5lYa7B5lZltHsR
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:42:56.2787
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 703bdeb6-f972-4bb2-3fe2-08df59c6a1df
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DSM2EPF00000011.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7421

Hi,

This series by Shahar introduces mlx5_nodnic, a Linux driver for the
NODNIC (No-DRAM NIC) hardware interface present in Mellanox/NVIDIA
ConnectX-family ASICs since 2015.

NODNIC is a first-class hardware capability.
It defines a lightweight NIC function intended for contexts where local
DRAM is unavailable or too costly: embedded controllers, management
planes, pre-boot environments, or any resource-constrained instantiation
of a ConnectX NIC. The hardware sends and receives ordinary Ethernet
frames via SQs, RQs and CQs. There is no encapsulation, no private
protocol, and no FW interposition: packets are forwarded as standard
Ethernet between whatever peers are connected to the function. The
interface is documented in the HW spec and has been in production in
non-Linux OS drivers for over a decade.

Where it is used today:
- Embedded management controllers on ConnectX-class ASICs that need a
  network path to the host without consuming a data-path PF.
- Resource-constrained SoC integrations (no local DRAM) where a
  minimal-footprint driver is required.
- Pre-boot / early-OS environments (PXE, iSCSI boot) that need a NIC
  without a full mlx5e stack.
- BF4 management PFs (one concrete deployment): on BlueField-4 the
  firmware exposes a NODNIC PF on the host side and a peer PF on the ARM
  side, using standard vport forwarding to connect them. This provides
  in-band Ethernet connectivity between the host and the DPU OS - SSH,
  PXE, and any standard networking application work over it without any
  special handling.

Design notes:
- The driver is separate from mlx5e rather than a mode within it.
  NODNIC uses PCI Vendor Specific Capability (VSC) for command
  operations - reads and writes over PCI config space - instead of the
  DMA-based command interface used by mlx5_core. This is what makes
  NODNIC usable in environments without reliable DMA access, and it
  makes the two command paths fundamentally incompatible. Folding this
  into mlx5e would mean carrying a second command transport and a second
  resource model through code that is already dense.
- A single SQ, RQ and shared CQ are exposed per function, with two MSI-X
  vectors: the data vector fires on CQEs and drives both TX and RX
  completions, and the event vector notifies on port state changes.
  This is the hardware's model, not a driver simplification.
- The driver exposes a plain netdev with no private uAPI, no ioctls and
  no vendor-specific configuration surface. Everything is driven through
  standard netdev and ethtool interfaces.
- The code lives under drivers/net/ethernet/mellanox/mlx5/nodnic/ and
  shares no paths with mlx5e, keeping the footprint small and the blast
  radius of changes contained.

for Sashiko:
- Where possible we keep the design close to mlx5 (checksum, VSC API, RX
  refill and else).
- We don't implement suspend/resume flows at the moment.
- We don't implement SW timestamps at the moment.
- RX modes aren't needed and the driver doesn't implement
  ndo_set_rx_mode.
- For sizes and values reported by the device, we trust it to provide
  reasonable values.
- This series only wires the basic netdev stats (packets, bytes, and TX
  drops).

Regards,
Tariq

V5:
- Change cq->num_entries type to be u32.
- Change the type of size for ring allocation to be size_t.
- Use netdev_WARN_ONCE() for the error in case of unknown CQE opcode.
- Index the CQEs by entry when initializing their ownership, to avoid
  int overflow in the offset.
- Count CQE with unknown opcode for TX work.
- Drop setting receive_filter_en as we don't use receive filters.

V4:
https://lore.kernel.org/all/20261203205721.4090361-1-tariqt@nvidia.com/
Address the Sashiko AI review comments:
- Fixed the working buffer allocation size and document the units of
  device-reported sizes in nodnic_ifc.h.
- Fixed incorrect ifc reserved_at_* fields.
- Fix comment about tunnel checksum.

V3:
https://lore.kernel.org/all/20261126182448.707782-1-tariqt@nvidia.com/
Address the Sashiko AI review comments:
- Convert PCIBIOS error codes returned by the config space accessors to
  errno.
- Preserve the FW-reported CQ log_size when programming the CQ address.
- Compute the UAR offset in 64 bits.
- Enable NAPI only after the RQ is set up, fixing the open error unwind.
- Disable the port when open fails. If the port cannot be disabled,
  clear bus mastering before freeing DMA memory.
- Use netif_txq_maybe_stop()/netif_txq_completed_wake() for TX flow
  control.
- NAPI poll: handle budget == 0, return budget when the TX limit is hit,
  and update the CQ doorbell record on every poll.
- Rate-limit the error CQE prints.
- Use u64_stats_t for the counters, and read the TX byte count before
  releasing the WQE slot. Also count error TX CQEs in the stats.
- Restore the trailing newline in the Makefile.
- Check pci_save_state() return value.
- Change 1 << log_uar_page_size to 1U <<.
- Add NET_IP_ALIGN to the RX headroom, so the IP header is 4-byte
  aligned.
- Restore bus mastering in mlx5_nodnic_enable_port(), just before
  setting dma_en.
- Return send slots to xmit (sq->cc update and queue wake) only after
  the CQ consumer index has been written to the device at the end of
  each poll.
- Count received packets and bytes before the skb allocation, so packets
  dropped on allocation failure are still included.
- Restore PCI state even if FLR failed.
- Remove the redundant CQ consumer index write from the arm function to
  prevent overwriting a newer value after NAPI ownership is released.
- Disable NAPI before stopping the TX queue to prevent completions from
  waking it again, then quiesce the port after TX submissions have
  stopped. Reorder activation to mirror the deactivation sequence in
  reverse.
- Fail queues opening if the device in fatal state.
- In health polling, check first if the PCI channel is offline.

> +	if (err) {
> +		mlx5_nodnic_core_err(dev,
> +				     "pcie_flr failed with error code %d\n",
> +				     err);
> +		return err;
> +	}
> +	pci_restore_state(dev->pdev);
Could mlx5_nodnic_dev_init() in
drivers/net/ethernet/mellanox/mlx5/nodnic/main.c restore saved PCI state
on a reset error as well?

[SS] A device that fails to come out of FLR is treated as failed and probe aborts,
so there is nothing to restore it for.

Would it be appropriate to hold pci_cfg_access_lock() across the
save/reset/restore transaction in mlx5_nodnic_dev_init(), in
drivers/net/ethernet/mellanox/mlx5/nodnic/main.c?

[SS] pci_save_state() does not require the caller to hold pci_cfg_access_lock().

> +	dseg->byte_count = cpu_to_be32(skb->len & 0x7FFFFFFF);
> +	dseg->lkey = cpu_to_be32(sq->ring.lkey);
> +	dma_addr = dma_map_single(sq->device, skb->data, skb->len,
> +				  DMA_TO_DEVICE);
Could mlx5_nodnic_tx_build_wqe_ds(), in
drivers/net/ethernet/mellanox/mlx5/nodnic/tx.c, handle or reject nonlinear
skbs before mapping the total length as one contiguous buffer?
Pktgen with a positive fragment count and start_xmit mode constructs a
fragmented payload and calls netdev_start_xmit() directly. This bypasses
the ordinary feature-validation linearization despite scatter-gather
offload not being advertised.
Pktgen allocates full-packet linear capacity, so the demonstrated
regression is not necessarily an out-of-allocation read. Instead, the
device reads the unfilled linear payload region rather than the fragments,
sending incorrect bytes and potentially uninitialized allocation contents.
Could this path linearize the packet or map its fragments separately?

[SS] The driver doesn't advertise NETIF_F_SG, so the stack linearizes skbs
before they reach ndo_start_xmit. Only pktgen's start_xmit mode with frags
set can hand us a fragmented skb, which bypasses that validation. That is
a root-only test configuration, so we don't handle this case.

> +	fatal_error = mlx5_nodnic_health_check_fatal_sensors(dev);
> +
> +	if (fatal_error && !health->fatal_error) {
> +		mlx5_nodnic_core_err(dev, "fatal error detected: %s (%u)\n",
> +				     mlx5_nodnic_fatal_error_str(fatal_error),
> +				     fatal_error);
> +		priv->health.fatal_error = fatal_error;
> +		dev->state = NODNIC_DEVICE_STATE_INTERNAL_ERROR;
> +		mlx5_nodnic_print_health_info(dev);
> +		return;
> +	}
Can this fatal transition in mlx5_nodnic_poll_health(), in
drivers/net/ethernet/mellanox/mlx5/nodnic/health.c, also exclude subsequent
interface activation?
If polling detects a fatal condition while the registered interface is
down, an administrative interface-up request still reaches
mlx5_nodnic_open() -> mlx5_nodnic_open_locked() in
drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c. Neither function checks
the fatal health state before mapping the UAR and programming the queues.
mlx5_nodnic_activate_queues() in the same file can then restore bus
mastering and enable the port if the hardware operations succeed. The
VSC offline check does not reject firmware reset requests, NIC
disablement, or NIC software reset based on the recorded health state.
The open path holds priv->state_lock, but the timer does not participate
in that serialization. Could the fatal transition be coordinated with
open through process-context work and an activation guard, so this
regression cannot permit hardware programming after fatal detection?

[SS] Health monitoring here only detects and prints. Fatal-error handling is planned for a follow-up.

What establishes completion of device DMA before cleanup releases the
buffers after this fallback? pci_clear_master() neither reports PCI
configuration-access failure nor explicitly waits for outstanding
transactions, yet cleanup proceeds unconditionally.

[SS] fallback is best effort.

How will netpoll reclaim TX descriptors when an RX CQE is ahead of the
send completions? Every zero-budget poll stops at the same RX CQE.
During panic netconsole output, ordinary NAPI cannot be relied on to
clear it. Once the SQ fills, diagnostic packets remain unsent; netpoll's
bounded retries only defer them to a worker. This needs a TX progress
mechanism that does not perform RX processing with a zero budget.

[SS] RX and TX share a single CQ and the ring is consumed in order,
so a zero-budget poll cannot reach TX CQEs behind an RX CQE without doing RX work

V2:
https://lore.kernel.org/all/20261008171821.660739-1-tariqt@nvidia.com/
- Fix sparse warnings in the VSC accessors: use __be32 for the
  big-endian accessors and drop the redundant le32 conversions, which
  were also wrong on big-endian hosts (Simon Horman).
- Cover letter: drop the devlink mention (Simon Horman).
- Replace the open-coded bitfield macros in the VSC code with
  GENMASK/BIT and FIELD_GET/u32_replace_bits, and turn the config space
  accessor macros into functions.
- Fix line wrapping reported by checkpatch --strict.
- Add a MAINTAINERS entry for the driver.
- Kconfig: select PAGE_POOL, fixing the build when it is not otherwise
  enabled.
- Drop inline from a function in a .c file.

V1:
https://lore.kernel.org/all/20260930125708.144767-1-tariqt@nvidia.com/

Shahar Shitrit (5):
  net/mlx5: nodnic: Introduce the mlx5_nodnic driver
  net/mlx5: nodnic: Implement data path
  net/mlx5: nodnic: Add TX/RX statistics
  net/mlx5: nodnic: Add ethtool driver info
  net/mlx5: nodnic: Add health monitoring

 MAINTAINERS                                   |    9 +
 drivers/net/ethernet/mellanox/Kconfig         |    1 +
 drivers/net/ethernet/mellanox/Makefile        |    1 +
 .../net/ethernet/mellanox/mlx5/nodnic/Kconfig |   19 +
 .../ethernet/mellanox/mlx5/nodnic/Makefile    |    8 +
 .../net/ethernet/mellanox/mlx5/nodnic/en.c    |  290 +++++
 .../net/ethernet/mellanox/mlx5/nodnic/en.h    |  162 +++
 .../ethernet/mellanox/mlx5/nodnic/en_cfg.c    | 1156 +++++++++++++++++
 .../ethernet/mellanox/mlx5/nodnic/health.c    |  303 +++++
 .../net/ethernet/mellanox/mlx5/nodnic/main.c  |  869 +++++++++++++
 .../ethernet/mellanox/mlx5/nodnic/nodnic.h    |  131 ++
 .../mellanox/mlx5/nodnic/nodnic_ifc.h         |  306 +++++
 .../mellanox/mlx5/nodnic/nodnic_pci_vsc.c     |  347 +++++
 .../mellanox/mlx5/nodnic/nodnic_pci_vsc.h     |   45 +
 .../net/ethernet/mellanox/mlx5/nodnic/rx.c    |  174 +++
 .../net/ethernet/mellanox/mlx5/nodnic/rx.h    |   25 +
 .../net/ethernet/mellanox/mlx5/nodnic/tx.c    |  265 ++++
 .../net/ethernet/mellanox/mlx5/nodnic/tx.h    |   65 +
 18 files changed, 4176 insertions(+)
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/nodnic/Kconfig
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/nodnic/Makefile
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/nodnic/en.h
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/nodnic/health.c
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/nodnic/main.c
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic.h
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic_ifc.h
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic_pci_vsc.c
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic_pci_vsc.h
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/nodnic/rx.h
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/nodnic/tx.c
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/nodnic/tx.h


base-commit: a53bed0517b24acc34c90244e81c675f9afa6056
-- 
2.44.0

