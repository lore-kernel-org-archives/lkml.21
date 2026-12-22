Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955707;
	b=LsCgbCh/EN5SnaBxay+5k0rGbmZYjOFCHTrvf4wIaju+UrS7SYFQSi5egcOfso3VnQmd
	 B4SMXWC43OT3QgmkDfAeVuc/zYKGBIEjsZ33kElyHdE6AVh/2Z8BjNGCCYZbJ9xrWsPqe
	 c8KjSmKdsaMbcCK3h74ffSiaosPgbRejj7+7G7u2fewD59L+trMNpiKAj30luLjIEMMj6
	 uggzlVJD7JBxB4O/Q9KpEQSto3VMDly0ql3M6mje/IskXyqogO10j887kknQw74R8Q2O5
	 pS8FDoqfsZCaHK6wTSbRWJ0p8YTn7V/6OiLCfHp4BBnMKIfZL6fwJi98wADyrYIOwdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tqyPNd81WgPRUAf2XQ6ScgzOL6JfJjlwtD6JaHrg01s=;
	b=ZzZObkERRqiEPcxpM4Vvd0mkjayqeZbtb89sa/ucTPLNlkMs6USv+97PmrdB1soOVJzu
	 uZcAMBcYobgzqsm7+cIHsQRL7NIkRiX2PhBsEwWQN5Yxc0lOChLOBUN56ylpVmOkNcXM3
	 NWk2UuYfUj6972D65fij9fqrtJAO/pk8AHIj25sBsGFFwrSYUCrGWDHxon0/2ml2swi4G
	 7gVxMEtXcdi9p6JXBCmBdbbMPMlqmCJ74u1h7uwcOMtUJ78iGJYeFFnj5WJLpz5pf+5WJ
	 /dmqRf1gptl3swILUYCWnGswDsM65JRSz3xHJudtOwogbHpJoZ6M0I7cxnNf+6ZXQhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQwp120r;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDE1606A6BB
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDE1606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQwp120r
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso463798a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955706; x=1798560506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tqyPNd81WgPRUAf2XQ6ScgzOL6JfJjlwtD6JaHrg01s=;
        b=JQwp120rEwVFSdGlps3X5Y7N5OZH7CSaJnGy1l50mzwpHSL8GL7x9uYqP7WL2joAeS
         0ftjdNslb24peevYXR8ge94qRZzJ3WM+nS9j2BhZ8ILCqLaKVbV0+43RR7SPQvf1U4sU
         OpT7wbjxMzNENzaKI/TffC5lof3ZqvfmkQ9yitVDiNhG/EeU4KHymOoRaHa2kHR6nPIg
         HGmpmRZyNlh86YUn7N53ky1DSuP+a5rpO58es00BZO6y09RMS5TkMYFu4EsI5NfO9y99
         fUY6/BDqB8/9Wj+bqwC28p6r+g51YjvweEugQT0Qs9qJWnjSvekUGcBpcBA8bVkYgo46
         MERQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955706; x=1798560506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tqyPNd81WgPRUAf2XQ6ScgzOL6JfJjlwtD6JaHrg01s=;
        b=YQaRPS6wOJxak2bzXyUPTtvfZxDXS6QSv2PNh2rNBaMs85TpgwMeZVuPHRT7R3gf4u
         w7cQL1rb5jgXuQPITMGpm+vCOVFDKK/5+dFY72VWR9ARoTIt1YITmXnGJsIam3BTDyqr
         rE00qE4KtM+LB47xRYKpXy3C/MwmFi7AUIf7flUU+QWvd5ox1UknaasO1Ge4/ava/Xuw
         CAfGmR1mF/ywB8K+j33aDebwVN6JuZLg9kfo1xjtVrIb2EifGT12HpF5PM6aEphdvlMj
         PDPWTsuztrqB3qCzTgpmiOq8UhSMX3Fup20JrHFqucqIu9iiYNM6poY5/HOiowaO1AFC
         m1NQ==
X-Forwarded-Encrypted: i=1; AL+hErHkVdlYGiIt6LEHDIb3qXgjpa8cQMJ1L7RIVQNay9SLRiFX1FbXbak1ZLvvHnQw9Yfovm+oW+VOecgnOvo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8ByGyEAXIVozZVXzI+aYL2jQ+USRF/h471x5A/tBB0PKu3Q3b
	KS/KGLjSPS7h62ZUNMLUE5xnAS5sCT0vwtZh/qSgtjfvpkSQ/mE5UVf9
X-Gm-Gg: AZFdTZcNzomDuLc6HyG6yynNMgbORcFXrVSPjst5bc8yDcqLE5JDBEuvRUXiq4v9/e8
	TzyI+KOjjgGYOYX4MabZqlSYdM2PK496MdTcYDWy6rJEzcLHOpnb5sWAmyBNeBre3IAOVJFBztf
	X8EHlslQpPoJlxTAFAb09wbEeyHdTRm+YCdw3SsqpPETO+afhUvfgj9ZEMPyZJi2iPD0+6o52Qj
	RRVQbMtJAuCrT/2HIo/Q4+S/Iaqor+60aweNQft6mLMEmqOYiQbN7Y1vJkjMg4ExCiCgaHmEvq0
	urYjflwEtxnyVb+/huh/Sfx6qxijr0K+mGnvVN72K/f+nE2FguSIK9zVrxoxej+3loJ3dtRW8zM
	f8Vc8NbMqRZVYfl11w7CJqK0GGKAeZEs6LhO4+gDE3ABCTPqB/ayK0PcR8xxb7qixGAJVmuFEMI
	Um9YS9sYj/TVYwaThkKNF+92UKr/AXC7jftrgZPI0nz18Z5qWHsGZYmtImTM3AH4BGmffh0yzHW
	wgiCLhlSvuTICUjKym8vKzbXf+8nXBBGDLG8rlxkhuw+FLGRCZlQihPOCkWfqtYE5INpAihEQmE
	gzi8QZFznHEjYZqcHRc1h4JU/bDpe3U3x3X2zYo6Z2wsEsIZDmZL1FmaQoTPSsZWStYya8kKivw
	o
X-Received: by 2002:a05:6402:909:b0:6ba:38c1:57e7 with SMTP id 4fb4d7f45d1cf-6d2ff8cc102mr1469734a12.24.1797955705296;
        Tue, 22 Dec 2026 08:08:25 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:24 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 05/13] wifi: brcmfmac: pcie: provide host memory to PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:08 +0100
Message-ID: <20261222160816.946121-6-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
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

PCIe-IPC firmware keeps some of its data in the memory of the host. It
publishes a list of regions with their sizes, and does not start when the
host leaves them out. Firmware 17.10.188.75 asks for three regions, 392 KiB
in total.

Allocate the regions, and write the address of a table with their addresses
and the total size to shared memory. These fields are the ones of the D2H
scratch buffer in the older versions. There is no ring update buffer in
PCIe-IPC, its fields describe the list of regions.

The firmware works in this memory until the chip is reset, but the driver
frees it before that. Turn off bus mastering before anything is freed. The
order is the same for the rings of all other chips. I have left them alone
because I cannot test them.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/pcie.c        | 146 ++++++++++++++++++
 .../broadcom/brcm80211/brcmfmac/pcie_ipc.h    |  26 ++++
 2 files changed, 172 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index adef74025f75..751dfff12064 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -317,6 +317,12 @@ struct brcmf_pcie_console {
 	u8 log_idx;
 };
 
+struct brcmf_pcie_host_mem {
+	void *va;
+	dma_addr_t dma;
+	u32 len;
+};
+
 struct brcmf_pcie_shared_info {
 	u32 tcm_base_address;
 	u32 flags;
@@ -335,6 +341,8 @@ struct brcmf_pcie_shared_info {
 	dma_addr_t scratch_dmahandle;
 	void *ringupd;
 	dma_addr_t ringupd_dmahandle;
+	struct brcmf_pcie_host_mem hme_table;
+	struct brcmf_pcie_host_mem hme[BRCMF_PCIE_IPC_HME_USERS_MAX];
 	u8 version;
 	bool mb_via_ctl;
 };
@@ -1624,9 +1632,129 @@ static int brcmf_pcie_init_ringbuffers(struct brcmf_pciedev_info *devinfo)
 }
 
 
+static int brcmf_pcie_alloc_host_mem(struct brcmf_pciedev_info *devinfo,
+				     struct brcmf_pcie_host_mem *mem, u32 len)
+{
+	mem->va = dma_alloc_coherent(&devinfo->pdev->dev, len, &mem->dma,
+				     GFP_KERNEL);
+	if (!mem->va)
+		return -ENOMEM;
+
+	mem->len = len;
+	return 0;
+}
+
+static void brcmf_pcie_free_host_mem(struct brcmf_pciedev_info *devinfo,
+				     struct brcmf_pcie_host_mem *mem)
+{
+	if (mem->va)
+		dma_free_coherent(&devinfo->pdev->dev, mem->len, mem->va,
+				  mem->dma);
+	mem->va = NULL;
+}
+
+/* The firmware may want a region aligned and within a power of two window. */
+static bool brcmf_pcie_ipc_hme_fits(struct brcmf_pcie_ipc_hme_user *user,
+				    struct brcmf_pcie_host_mem *mem)
+{
+	u64 start = mem->dma;
+	u64 end = start + mem->len - 1;
+
+	if (user->align_bits > 31 || user->bound_bits > 31)
+		return false;
+
+	return !(start & (BIT(user->align_bits) - 1)) &&
+	       (!user->bound_bits ||
+		start >> user->bound_bits == end >> user->bound_bits);
+}
+
+/*
+ * PCIe-IPC firmware keeps part of its data in host memory. It lists the size
+ * of each region, and wants a table with their addresses and the total size.
+ */
+static int brcmf_pcie_ipc_init_host_mem(struct brcmf_pciedev_info *devinfo)
+{
+	struct brcmf_bus *bus = dev_get_drvdata(&devinfo->pdev->dev);
+	struct brcmf_pcie_shared_info *shared = &devinfo->shared;
+	u32 ipc_addr = shared->tcm_base_address;
+	struct brcmf_pcie_ipc_hme_user user;
+	struct brcmf_pcie_host_mem *mem;
+	struct msgbuf_buf_addr *table;
+	u32 n_users, size, addr, i;
+	u32 total = 0;
+	int err;
+
+	n_users = brcmf_pcie_read_tcm16(devinfo, ipc_addr +
+			offsetof(struct brcmf_pcie_ipc, host_mem_users));
+	size = brcmf_pcie_read_tcm16(devinfo, ipc_addr +
+			offsetof(struct brcmf_pcie_ipc, host_mem_size));
+	addr = brcmf_pcie_read_tcm32(devinfo, ipc_addr +
+			offsetof(struct brcmf_pcie_ipc, host_mem_daddr));
+	if (!n_users || n_users > BRCMF_PCIE_IPC_HME_USERS_MAX ||
+	    size != struct_size_t(struct brcmf_pcie_ipc_hme, user, n_users) ||
+	    !brcmf_pcie_ram_has(devinfo, addr, size)) {
+		brcmf_err(bus, "invalid host memory request (%u users, %u bytes at 0x%x)\n",
+			  n_users, size, addr);
+		return -EINVAL;
+	}
+
+	err = brcmf_pcie_alloc_host_mem(devinfo, &shared->hme_table,
+					BRCMF_PCIE_IPC_HME_USERS_MAX *
+					sizeof(*table));
+	if (err)
+		return err;
+
+	table = shared->hme_table.va;
+	addr += offsetof(struct brcmf_pcie_ipc_hme, user);
+	for (i = 0; i < n_users; i++, addr += sizeof(user)) {
+		memcpy_fromio(&user, devinfo->tcm + addr, sizeof(user));
+		if (!user.pages)
+			continue;
+
+		if (le16_to_cpu(user.flags) &
+		    BRCMF_PCIE_IPC_HME_FLAG_HYBRIDFW) {
+			brcmf_err(bus, "firmware that runs from host memory is not supported\n");
+			return -EOPNOTSUPP;
+		}
+
+		mem = &shared->hme[i];
+		err = brcmf_pcie_alloc_host_mem(devinfo, mem,
+						le16_to_cpu(user.pages) *
+						BRCMF_PCIE_IPC_HME_PAGE_SIZE);
+		if (err)
+			return err;
+		if (!brcmf_pcie_ipc_hme_fits(&user, mem)) {
+			brcmf_err(bus, "no suitable host memory for %.8s\n",
+				  user.name);
+			return -ENOMEM;
+		}
+
+		brcmf_dbg(PCIE, "host memory for %.8s: %u bytes at %pad\n",
+			  user.name, mem->len, &mem->dma);
+		table[i].low_addr = cpu_to_le32(lower_32_bits(mem->dma));
+		table[i].high_addr = cpu_to_le32(upper_32_bits(mem->dma));
+		total += mem->len;
+	}
+
+	addr = ipc_addr + offsetof(struct brcmf_pcie_ipc, host_mem_haddr);
+	brcmf_pcie_write_tcm32(devinfo, addr,
+			       lower_32_bits(shared->hme_table.dma));
+	brcmf_pcie_write_tcm32(devinfo, addr + 4,
+			       upper_32_bits(shared->hme_table.dma));
+	addr = ipc_addr + offsetof(struct brcmf_pcie_ipc, host_mem_len);
+	brcmf_pcie_write_tcm32(devinfo, addr, total);
+
+	return 0;
+}
+
 static void
 brcmf_pcie_release_scratchbuffers(struct brcmf_pciedev_info *devinfo)
 {
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(devinfo->shared.hme); i++)
+		brcmf_pcie_free_host_mem(devinfo, &devinfo->shared.hme[i]);
+	brcmf_pcie_free_host_mem(devinfo, &devinfo->shared.hme_table);
 	if (devinfo->shared.scratch) {
 		dma_free_coherent(&devinfo->pdev->dev,
 				  BRCMF_DMA_D2H_SCRATCH_BUF_LEN,
@@ -1648,6 +1776,14 @@ static int brcmf_pcie_init_scratchbuffers(struct brcmf_pciedev_info *devinfo)
 	struct brcmf_bus *bus = dev_get_drvdata(&devinfo->pdev->dev);
 	u64 address;
 	u32 addr;
+	int err;
+
+	if (devinfo->ipc) {
+		err = brcmf_pcie_ipc_init_host_mem(devinfo);
+		if (err)
+			brcmf_pcie_release_scratchbuffers(devinfo);
+		return err;
+	}
 
 	devinfo->shared.scratch =
 		dma_alloc_coherent(&devinfo->pdev->dev,
@@ -1698,6 +1834,13 @@ static void brcmf_pcie_down(struct device *dev)
 	struct brcmf_pciedev_info *devinfo = pcie_bus_dev->devinfo;
 
 	brcmf_pcie_fwcon_timer(devinfo, false);
+
+	/*
+	 * The firmware runs until the chip is reset, and the memory it works
+	 * in is freed before that.
+	 */
+	if (devinfo->ipc)
+		pci_clear_master(devinfo->pdev);
 }
 
 static int brcmf_pcie_preinit(struct device *dev)
@@ -1942,6 +2085,9 @@ static int brcmf_pcie_ipc_init(struct brcmf_pciedev_info *devinfo,
 					rxpost_data_buf_len),
 			       BRCMF_MSGBUF_MAX_PKT_SIZE);
 
+	/* brcmf_pcie_down() has turned it off if this is after a bus reset */
+	pci_set_master(devinfo->pdev);
+
 	brcmf_dbg(PCIE, "PCIe-IPC: capabilities 0x%x, rings h2d %u d2h %u, flowrings %u\n",
 		  dcap1, n_h2d, n_d2h, n_flow);
 
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h
index 607dc9e4fc7d..ec4e98a7f5df 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie_ipc.h
@@ -135,4 +135,30 @@ struct brcmf_pcie_ipc_rings {
 /* format of the items in a data ring, as the firmware reports it */
 #define BRCMF_PCIE_IPC_FORMAT_COMPACT		1
 
+/* Host memory extension: memory of the host the firmware uses as its own */
+#define BRCMF_PCIE_IPC_HME_PAGE_SIZE		4096
+#define BRCMF_PCIE_IPC_HME_USERS_MAX		16
+
+/* the part of a split firmware image that runs from host memory */
+#define BRCMF_PCIE_IPC_HME_FLAG_HYBRIDFW	BIT(0)
+
+struct brcmf_pcie_ipc_hme_user {
+	u8			user_id;
+	u8			align_bits;
+	u8			bound_bits;
+	u8			rsvd;
+	__le16			flags;
+	__le16			pages;
+	char			name[8];
+};
+
+struct brcmf_pcie_ipc_hme {
+	u8			version;
+	u8			users;
+	__le16			size;
+	__le32			bytes;
+	struct msgbuf_buf_addr	haddr;
+	struct brcmf_pcie_ipc_hme_user user[];
+};
+
 #endif /* BRCMFMAC_PCIE_IPC_H */
-- 
2.56.1

