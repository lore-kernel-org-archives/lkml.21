Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797573938;
	b=glzns4wZv0i+54pU9b20njlOHc9jrTrtVChRlCKO8XFX26vTIYjrKuFt2ChQx4ESgtTp
	 LM/hRkbWxtOsVsokB8g4aqLRdrMw1DhxJbDRgjxkNZ+WO8RViRnJPF6mYFPsl1Heu6nx1
	 2H2tTbTCr5zXJuporeTQFZTFTQP7eEhHsCbW4hVnbCHZ7hnH1+UeLCOtP3bSBI9JqEoRq
	 ZOR10M5OHexzt+uurfsEmFkGqQTS2dATUqLBkZS+U2vhAzqtNwT5XsludWWf4jG4zkP/j
	 ZmmyMF7Q9pBtWLew1vHdE7CzOqOV7Y2N+P1LpIhmcxoZMz25KOOjdtQSuyN09MXze0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573938;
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
	bh=zYGrCHf6JcU1fNJqB9eYPcC4Jn7EafeqQPJUJYKUf7Q=;
	b=pPD+TVVEu6P43cRwF+KImN3D/DBNIVMjxHrspox2PcGx6y0SlAmNnnPFL9929uzaIQgA
	 3VAMdVaNgJDsOKMRzUhRvKsy/uelL4MYeRRO+BhVcqS5hDuN7sC3es12U4E5fS6U6ogY9
	 31gzNZoqWhT3n9uGeavXJNsC30ioZG25g59LfbsqsOFsP2dEkiLpwfvFp5Nl6EUBNwjfz
	 Hb+g54NiONp0WKNOnSHyQWwxhcUrXJaaTZmRSrYw/827rmU44vVYZdD2gOeynh7Effd9w
	 HYqAc+wNxZz3FmgOm6DlEtoKUuHZcKlWWgX5nL6CKuedJjpiCvpq/YFHXUvtNQe/8bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oiGmVfFW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.12
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010012.outbound.protection.outlook.com [40.93.198.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4243606A32E;
	Fri, 18 Dec 2026 06:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4243606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oiGmVfFW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vIq5S/CqNPDF2eVIIqC2ymMpYt4gmrOphhfcYFOV3ppsHxNpqYrz9pBb7oT0Eh7KZyMb3QPqPR7Ym0Z+6UqSykDWfEdtZkqmEWPaBwszlw8gV34ZXT2V7EeqbgbbifklskqZNcvjvZCeJQBwfz3T1xRN4skt0wV36xYBesfft/umgqiht4L7UVFyVpBD7tcjWcz3Hvy6515lOx99qKu7m/igdowpdIhdmPODYBt/3lQ+/4NKYE0R0V84fSFtLxEA578B4+5tNhh0RiGDSKUD9Zl/N9erhosb3hjp9Hk4YUWBMp7QNl5owW7sUosSq4ursDBbgIT0FCdjcVgHyUOx8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zYGrCHf6JcU1fNJqB9eYPcC4Jn7EafeqQPJUJYKUf7Q=;
 b=tmdT4v00GlMYzn1yDaxJJ3BhEpMl/c0TEnK61kFXFQsPu58wmfZX3dWJabi9lJvRSfvStPxyfuMcQYyuz1/8R5WLsbKqIzlSt4J003SVGHPE7GX6gSvE/UaC3WdHWQ54evo9Jp6Ojt+EMgqC6Fdx99QdzvTT459S1CMSJKDEiWiTCFaWks9a/xI2r6eim5JFvKPMWvDc1QWgL4epmXV2DLDb0/0ZO26TLgABkKcUy7H6PoQQox+D9vgTOO6iiFYhPBuqJFVWfIO4IFvNDkCPS16Ce/zTnkQf9iiIp/gsMTYY8pXj1LLhwpOk1nFvCn1BFKYw/LEkxfl+AXdZQ0ER3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zYGrCHf6JcU1fNJqB9eYPcC4Jn7EafeqQPJUJYKUf7Q=;
 b=oiGmVfFWhaKb2F7cpOCDDXHT3/zuXDNr3y55sjGVMMQLlJRuhQVMtUi8QrdqCAZFchMbXgzUAExHWZcE0sq5Y/WO/nQ2bX8sg6Y0VV8afuYesqUljuGegVHWbxOTgmDh0pFA7Yli9W8qZ+tbjhrEF3QGqbhCrqgUbJ3NSAlOxGbKNglQr5RB0Zj7ru2r3bCjZiju4aGfVbKFQy/eQVzNFq0onTv6gbp1dXyqutEjjyJLGxr8I8tZb7gGWoNsh5KpafItWhYp78q0xFMR1bkDfpjC2BEOsFdVRpTsbfYaM90lQp3fVgBEHWMrOMaOrdwEVDRIXE6J1ZIuTZisrSKr4Q==
Received: from SJ0PR03CA0356.namprd03.prod.outlook.com (2603:10b6:a03:39c::31)
 by DS3PR12MB460943.namprd12.prod.outlook.com (2603:10b6:8:43d::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 06:05:31 +0000
Received: from SJ1PEPF000037B5.namprd05.prod.outlook.com
 (2603:10b6:a03:39c:cafe::1c) by SJ0PR03CA0356.outlook.office365.com
 (2603:10b6:a03:39c::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 06:05:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF000037B5.mail.protection.outlook.com (10.167.244.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 06:05:30 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 22:05:12 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 22:05:12 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Thu, 17
 Dec 2026 22:05:07 -0800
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
Subject: [PATCH net-next V6 0/5] net/mlx5: Introduce mlx5_nodnic, a driver for DRAM-less NVIDIA Mellanox NIC functions
Date: Fri, 18 Dec 2026 08:04:40 +0200
Message-ID: <20261218060445.2261979-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B5:EE_|DS3PR12MB460943:EE_
X-MS-Office365-Filtering-Correlation-Id: 469dc479-c725-46df-ad04-08df5cccebce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|30052699003|82310400026|36860700016|23010399003|376014|7416014|1800799024|56012099006|11063799006|5023799004|6133799003|261009223027099003|3023799007|13003099007|18002099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021135927099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Hm2sh/TanmW9F3eGN3wiyt5Og1luUsXtq+KFywPEZNxDAcuR2+yJECFqna5H3EFcKyfM8iaMBmDCsom+5CH1YsBPM6HU/FHbO2+XUGWTgBSdZXGbRuGdT/pNGRfr7TzBeo48an8AH1/0qZ4pjIjAAT9hNOUiNpSDru87bL7jh31vdM2JZvlTgcjpGJ5rmLuQnkjXtiLo4qKTYVIM7+d12pBy3i2/nnwFXHTIqIc7VGXSm9musoHxAr6pB9udVkqlowmoGaJ6BjVEmdBlZ62yEXYhzU6Md54O/n4HSfKJVFI56kKChJbwjad4nLNN9E4WgutEjB5NsIjh9PRrBnHG2dhnIzujcSTAhatr895SvNamzbLJC5EkXF+D5NGFkGJX7kWu+9d1NfgewCaKCFPFj4I9ASOMdSqqFs+PQtPV9NmVpYddpEKtZKhBeYCZaTAb0L7bYOWd7JOOI6u6M49Tm0bdCc7WC9bFZP35q/RVfkHb6UNISYLvEcN8agE3ob6Cp31lYXEIlMaJsMaxaMAPDbQT+n/8NqPL3lXexUR12XHJ7uWReMT7edpsBTsvFrTxawvyOZvjum8m/YzNvSZ9Wvc8KsQMAGet6X0DSsPbsrzCGC33pwTMWB7L+1rFmOsPgqY3jDZEMbJ3gLPC+lhTATwgwrp0xGzS5FK/JOLDweOLbrFUTQ6QqQDZcdzwOdTwTLuaJhzhn1ZyF3F4FPINDA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(30052699003)(82310400026)(36860700016)(23010399003)(376014)(7416014)(1800799024)(56012099006)(11063799006)(5023799004)(6133799003)(261009223027099003)(3023799007)(13003099007)(18002099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021135927099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IFHzyoS9AUG1wgImpZ+gbVSjYMCJtKTbqSHfxFsImtqHUXLQ3N5iWvVObFmOaTqtfxbzJdMS2nKyNliHmANjDbUnwy3XiXRvlrwPCo7nBYkBBkDTnO+z/xmFIMdIaLp9dqxV8nVP9IV5LMHGKBbO8IJZBHFht1T4afGm58xRXH81fYCfPpyUn8YjmZ45q+wRCKTmEEgo3mVbd7JLGRoK+hVh61aB511nDlM4XnzldQIhz8nnuzv+6v/cf7+fJP7KmAXysO9XJCB/PVjP4TzX1e6BkwAiGR1R3yeSOtz0wBkMK+27XFyTfr7974wx6Np6ONvcC6unO5jXLrJiVaKy/Tfdfh7t2LHt+SKAslG180P4XiugibTD3iCwu6p/5CIkuvWeFFwrEO61AgtAmNVCLm2IRgzdkVcoBSjCdAhqlo3NY3Vo/XGex99je5IjtJvi
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 06:05:30.8906
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 469dc479-c725-46df-ad04-08df5cccebce
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037B5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB460943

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

For Sashiko:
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

V6:
- Restore the enablement of receive filters.
- Drop defensive check when cleaning dbr.
- Remove mlx5_nodnic_vsc_cfg_write_cpu32() as it has no callers.
- Put pc and cc on separate cachelines.
- Remove dma_wmb() from mlx5_nodnic_tx_write_wqe since mlx5_nodnic_tx_notify_hw() already starts with it.
- Move the NAPI-written stats to their own cacheline so they don't invalidate lines xmit reads.
- Set IFF_DISABLE_NETPOLL and remove the budget-0 handling in NAPI.
- Remove the CQ arm from queue activation to avoid racing with NAPI's arm.

V5:
https://lore.kernel.org/all/20261214094222.264902-1-tariqt@nvidia.com/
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

[SS] Health monitoring here only detects and prints. Fatal-error
handling is planned for a follow-up.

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

[SS] RX and TX share a single CQ and the ring is consumed in order, so a
zero-budget poll cannot reach TX CQEs behind an RX CQE without doing RX
work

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
 .../net/ethernet/mellanox/mlx5/nodnic/en.c    |  274 ++++
 .../net/ethernet/mellanox/mlx5/nodnic/en.h    |  162 +++
 .../ethernet/mellanox/mlx5/nodnic/en_cfg.c    | 1154 +++++++++++++++++
 .../ethernet/mellanox/mlx5/nodnic/health.c    |  303 +++++
 .../net/ethernet/mellanox/mlx5/nodnic/main.c  |  869 +++++++++++++
 .../ethernet/mellanox/mlx5/nodnic/nodnic.h    |  131 ++
 .../mellanox/mlx5/nodnic/nodnic_ifc.h         |  306 +++++
 .../mellanox/mlx5/nodnic/nodnic_pci_vsc.c     |  341 +++++
 .../mellanox/mlx5/nodnic/nodnic_pci_vsc.h     |   43 +
 .../net/ethernet/mellanox/mlx5/nodnic/rx.c    |  174 +++
 .../net/ethernet/mellanox/mlx5/nodnic/rx.h    |   25 +
 .../net/ethernet/mellanox/mlx5/nodnic/tx.c    |  260 ++++
 .../net/ethernet/mellanox/mlx5/nodnic/tx.h    |   65 +
 18 files changed, 4145 insertions(+)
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


base-commit: d3b2e59b37b1d0ac7523f8af27388cd013f86b6a
-- 
2.44.0

