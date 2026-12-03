Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796331494;
	b=lVjlb/9IHQyJXivnsXCwwrvNDwyL14UCebonABCMJtzXm7eaKWooiVtO4Iry6hHOBTEv
	 5HTDSq5nxOhaIcj3zi2R7on+33ccsBR6JU9ZnWz/fee/IzGnrv6NJl3Ax/TNvRiIIjBxr
	 hfS/S3lAxG2iOBIJ7/jtqJaLGTYCXrJMUcfISNCjeXuui8bTxAIS1qBNuxlVBvYXNpiE4
	 +e5/IdgvjA+dh+TWQmEpUtskECFgmCz5mzqdIJkLWkDstaJv5rrTibunj38U3cY1RNYIs
	 gpS8fEKeC+iMHtt5gNe0hPk9CCcPMJOTh/vYd5hafebn7MDZxV6iWUQJA2ByIP4cdDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331494;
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
	bh=bBWE/dKPJ2DFBwAoaAs9gaqhDx/HVq1vkXFa8rQQXFg=;
	b=nfIb5FAlEWZJ0/r+jVGMIKVSoZ5Ttn2J/EnbwiC3HzQ+wf8shA8TgzPgd+u0eK+T6ihR
	 onB/bR/pfexfj+1NHEb/32FrNir7htmM+H4ZYuoBs+fISrkydf4/GB7BZt/JOIYTMNsuM
	 TL4LXrcbx0IYYLVRYA27EDabUIMm/YUmObwUVGv498cCkKRFdVjEdqpzgkmOCzxw9Uksb
	 5Y/DuNS8ffYjtCQKcW5M4nSA+2iky15qQ2/6dWIgKnlCwS0Ve4NWRWWWRHcNUstHRunSk
	 pDDuyh4CtE6bDmueM5T/pY1EN6jIY5CO6YOgAeXmkgLq9vadc7U8ugEHxDQ04ewVhCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sCGmw1Sp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.48
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012048.outbound.protection.outlook.com [52.101.48.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47328606A322;
	Thu,  3 Dec 2026 20:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47328606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sCGmw1Sp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sH77VvEdjToTpsG4Kow+Zz1tXGOjV6N1wBET5OvdGpvqf6jfDWewbT83FW61Ofw6W0RsaPiAmAb2IMrHkYTqkQsPXygpuKUGMcJXzdZnN/gonNxgfPrjOepxOiy+MZYIYNXZiM911u49rnqGQoW7xrnr0GWsk44e1/hF+lMRWRV5wpCdS9hMhfNsC9qemVkgJUv6lbjk2UVA1Xij1kQCQC05dHpKvaijix0MLnT5T+n5FKuTP4ReZGZmmlkMqIM9JheCFiO1eaMTsa4vbAlyVt+6kUJhLAeVonS0xe86EHgSLKzD6p3xjPLMjc4Uin+TaXsjhARV9Y1cgQJfN/MqJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bBWE/dKPJ2DFBwAoaAs9gaqhDx/HVq1vkXFa8rQQXFg=;
 b=pWWK3g6zDMt/pyN6ICrrW6somCvWMY/wWmv0kXSlQu6d9BAY2XY95mOBApvvcLsWFChc7iny61CPWxJ1urxcqc1hljaMrhk22e79N+d9bw445htQnPjwEOAfS45Y5I4ufRCtb8ujG6/fng7IMD1uj1WUwJvXbE/omp1p/FNrQGWOZUqLXrsqdKNbU1GX0B4YIsI/PX36bQPIOosyEwgd+EC2lP2RTz45uMxnbcGIoMBSeiCHlBirV5D+jH4eEFV57qbMlTcYzk1AXr24Y/TmMfU7KlYWui2eJ1wlPAOqMhMZii7m3Cs819ss7Lqwuvhg5b6rtwUjVDUPY/p+lQgQ9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bBWE/dKPJ2DFBwAoaAs9gaqhDx/HVq1vkXFa8rQQXFg=;
 b=sCGmw1SpIq6gsQ3Flx74mRIOJdBURTmLITCUgQbpg+JEftHQkmW5N2MjOB9kjCdJxKbIMy1yxj4+U6a8e3OSrtCzGpJFRETtn5oICglM2ryp1ETKyUi+YG+ShcFICFvBnzTVp3/zgNadA/aKEG6tWWmFyok4KSsInJY/h/L7+bOukqtR8eQIypUtxFHN+0HPn4bfHZgMBJirDww0QX/gXf4iu0ob3GXr7putd6IP7YVwmUEUISQCk141NuQMuTdMde5TXRhP20t50nQH84P9pAm0bPYBU/6rs9qpMLKTvYou8ekEhXP/w2QeCMX34dUBy3j7hzsKgEpvEHxvWv8Dvw==
Received: from MW4PR03CA0155.namprd03.prod.outlook.com (2603:10b6:303:8d::10)
 by CH0PR12MB8485.namprd12.prod.outlook.com (2603:10b6:610:193::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 20:57:58 +0000
Received: from MWH0EPF000C6185.namprd02.prod.outlook.com
 (2603:10b6:303:8d:cafe::66) by MW4PR03CA0155.outlook.office365.com
 (2603:10b6:303:8d::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 20:57:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MWH0EPF000C6185.mail.protection.outlook.com (10.167.249.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 20:57:57 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 12:57:33 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 12:57:32 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.7)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Thu, 3 Dec
 2026 12:57:29 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Gal Pressman <gal@nvidia.com>, "open
 list" <linux-kernel@vger.kernel.org>, Shahar Shitrit <shshitrit@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net-next V4 0/5] net/mlx5: Introduce mlx5_nodnic, a driver for DRAM-less NVIDIA Mellanox NIC functions
Date: Thu, 3 Dec 2026 22:57:16 +0200
Message-ID: <20261203205721.4090361-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000C6185:EE_|CH0PR12MB8485:EE_
X-MS-Office365-Filtering-Correlation-Id: c6d00a5e-09cd-4579-bc53-08df51801c01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|30052699003|82310400026|376014|1800799024|36860700016|23010399003|5023799004|11063799006|6133799003|261009223027099003|13003099007|3023799007|18002099003|56012099006|10067099003|261026121527099003|261021135927099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261021123027099003|261028144727099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	w3yQZoIfBbv/sdnT8b8CRfbJW0KqL8JJTLOOIMaLU5/k4MgRHthIWDF7+bhj48ZYwFfssv0rjCkYklNk0EUDvgfnBi9dAA1i7GGzLSqVxtxbAGG7Ecq7+aYk1AzHfrNvnnnxWd8RCk87yCtm0kiiB3UHnodlwFJ3HXYzrWNU1yq9338xF/OSdVWP04A/UoFafcc5vvcbFbzAzDZ5uLLU2fIaybH4wYkfyk0NYoqaUZO1w9469rjng8s7FphGEThangmGbeb7qtTiu18meUXURELUEGzk3tQw/YHWM/1vYPLAXSrZLue7VsmP1Vwjv7tV49zOZhmv9ZPzCnGxZ1na8miEwW9+jpaqsiMTmUann/FrfjChLfQqlyxqjeeCqydo3lMuRvsDxrIzZ47CI7tS8bVUyqt+jCm211lGTLZNIxLbuWzhnVKYqwpWMY2bORn/lR7dXS9nDo4rpi9DGUWAwhsuKL8DEdIzR1qf9z+U9vh5PlJlMay3TXl8PipSdDsdJhqxQmVSgkMfW9aXwaPSIa81BF9jV3yLmO3o3lcEe/0sBbzgaLxCNmfHe0d83ixCrGWkgMKBudg6RFV69nqt/5CLMAqBbVKOkUAtTHsHvTfbm330bXQTAZx1qCYR+Taf+XqXnRTAXvAJTvwJZjUOpT1vzU4DPNdiig8TB1g0VDmApd6++oXx8iheEd+tGY76QC2d8phQgMu3hfZ1eFlt0w==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(30052699003)(82310400026)(376014)(1800799024)(36860700016)(23010399003)(5023799004)(11063799006)(6133799003)(261009223027099003)(13003099007)(3023799007)(18002099003)(56012099006)(10067099003)(261026121527099003)(261021135927099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261028144727099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FEZXziCwCgxnMQj8gScbBUj1mHhDycgdjM5Hs9VdKQVbIegFXbCtF/whBVUGW6Wjnxbi/V6G/Gna0FLBEmp9O6s2sznoXrqT51RK1NKyjglYAxBOQ0RuZhia3IQdsXVfnLpM1MX8vHUp6GK46jslgPDlaarJvtV/EmHIQvICKYJFYfdR/XeU1Iiqjw1GrqCMw/eFqzEKCpbyuPQ4X5utxn5cK4f8zMGcoYVW27bDo+FqOs1rmR2eZ2SQLYinhEsU9TWW7r2Sjs7vtw5DhzvRE3Bl55XCBfvfK0fUNUHgq9PY5JSxXvsPp5/DuID5rLkvMlCVG4s8hOKtFqveJRJTwLRyhOlDSVmwxi6XIgCx/a2+ivlDatlRzca+zSYe130eyNIKOThVTZwhdcqjIlc/3X/RCgXbRRsR9HUxmfFUY5aHyacr/7R6VcIzttJV8PJ7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:57:57.6485
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c6d00a5e-09cd-4579-bc53-08df51801c01
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000C6185.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8485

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

V4:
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
 .../net/ethernet/mellanox/mlx5/nodnic/en.c    |  295 +++++
 .../net/ethernet/mellanox/mlx5/nodnic/en.h    |  168 +++
 .../ethernet/mellanox/mlx5/nodnic/en_cfg.c    | 1159 +++++++++++++++++
 .../ethernet/mellanox/mlx5/nodnic/health.c    |  303 +++++
 .../net/ethernet/mellanox/mlx5/nodnic/main.c  |  869 ++++++++++++
 .../ethernet/mellanox/mlx5/nodnic/nodnic.h    |  131 ++
 .../mellanox/mlx5/nodnic/nodnic_ifc.h         |  306 +++++
 .../mellanox/mlx5/nodnic/nodnic_pci_vsc.c     |  347 +++++
 .../mellanox/mlx5/nodnic/nodnic_pci_vsc.h     |   45 +
 .../net/ethernet/mellanox/mlx5/nodnic/rx.c    |  174 +++
 .../net/ethernet/mellanox/mlx5/nodnic/rx.h    |   25 +
 .../net/ethernet/mellanox/mlx5/nodnic/tx.c    |  265 ++++
 .../net/ethernet/mellanox/mlx5/nodnic/tx.h    |   65 +
 18 files changed, 4190 insertions(+)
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


base-commit: c1165beb053a652299b1503b2dd7674ced0b1596
-- 
2.44.0

