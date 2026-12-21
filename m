Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845568;
	b=I+V/JUDwlpjNCfnZUpTj70BsstXEQip60+Y3ggpAnT05Ksy+chAyEKUM0Mgb8xIhA2Qk
	 q51ToYsotbCbD2vbNrs9rtga2kBWaQ1rY52FuCjkSbFCgV0959lkkqqmzkoOnXvZNqwNd
	 XDwFjgwf7pCjk+PeLrd1hlSsAVaOFkSwX7BxmsnCFaxXEXqEhkfZ1LO5kyQ5zJLmjvYoG
	 8VLPds4VZyNd5g27uVkPmoORKxkIH7VMcs8w0dX/NAPVUntbuzBfr3kDOK7Ki1cakUAPr
	 aZ1bYElVB40tAUaDdl/Jmh4sU3SdxUc44mKfqk/8I56WwY7AXAO4mkZ4Djiuid8pH1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845568;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QHJMyaJGIynyFmKeBYMsOLDVV8x8mCpa9XXAxCa8DpA=;
	b=CW1ENp4t5X9hLwFT/efXD0Nw+W5qPj98DrNSu7UabN5DXuyWRoJAyBUCquoU3yqVccYz
	 TS0MD3vEqz/77IMv+azr/ev77SBF6+OWrEaegZYp1B4e1TLvUgI5OSeI8ygh1L3xbRfXe
	 7z9r1TzMHFZcEfzzscxXXjaDliQQS+ZF7sDqIo7vIba4cLNVfqgaGrAAbFCHVdA+Curg+
	 6KwnP8YDAknYUTSHoI5o3XKvGhOtVjWMyW7mJtjkO52xIbmthzboi6KKcdA6v/v16s9tV
	 5P5rjo8SDsHbIR0emGIJxt3DP5sVb/2p1rZl+0hGCuOf8ndcCgFTw1udZYfrx6uJNVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.148
Received: from out28-148.mail.aliyun.com (out28-148.mail.aliyun.com [115.124.28.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE14C606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE14C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0179578-0.00442053-0.977622;FP=18194114909153346810|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=fuhao@open-hieco.net;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kShGv73_1797845559;
Received: from higon..(mailfrom:fuhao@open-hieco.net fp:SMTPD_---.kShGv73_1797845559 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 17:32:43 +0800
From: Fu Hao <fuhao@open-hieco.net>
To: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com
Cc: linux-kernel@vger.kernel.org,
	tingyin.duan@gmail.com,
	Fu Hao <fuhao@open-hieco.net>
Subject: [PATCH v6 3/3] x86/microcode/hygon: Add microcode loading support for Hygon processors
Date: Mon, 21 Dec 2026 17:32:42 +0800
Message-Id: <0db40f77547c25e912c9ed554e38c7338b4e26e2.1797842595.git.fuhao@open-hieco.net>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1797842595.git.fuhao@open-hieco.net>
References: <cover.1797842595.git.fuhao@open-hieco.net>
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

Add support for loading Hygon microcode.
There are two loading methods:
1. Loading from the initrd/builtin.
2. Late loading, which depends on the kernel configuration option
   CONFIG_MICROCODE_LATE_LOADING being enabled, and this option
   is usually disabled by default, so it's not recommended.

Signed-off-by: Fu Hao <fuhao@open-hieco.net>
---
 arch/x86/Kconfig                         |   2 +-
 arch/x86/kernel/cpu/microcode/Makefile   |   1 +
 arch/x86/kernel/cpu/microcode/core.c     |  17 +-
 arch/x86/kernel/cpu/microcode/hygon.c    | 860 +++++++++++++++++++++++
 arch/x86/kernel/cpu/microcode/internal.h |  20 +
 5 files changed, 898 insertions(+), 2 deletions(-)
 create mode 100644 arch/x86/kernel/cpu/microcode/hygon.c

diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
index 58dce0b66..587ed2f53 100644
--- a/arch/x86/Kconfig
+++ b/arch/x86/Kconfig
@@ -1314,7 +1314,7 @@ config X86_REBOOTFIXUPS
 
 config MICROCODE
 	def_bool y
-	depends on CPU_SUP_AMD || CPU_SUP_INTEL
+	depends on CPU_SUP_AMD || CPU_SUP_INTEL || CPU_SUP_HYGON
 	select CRYPTO_LIB_SHA256 if CPU_SUP_AMD
 
 config MICROCODE_INITRD32
diff --git a/arch/x86/kernel/cpu/microcode/Makefile b/arch/x86/kernel/cpu/microcode/Makefile
index 193d98b33..671d9a095 100644
--- a/arch/x86/kernel/cpu/microcode/Makefile
+++ b/arch/x86/kernel/cpu/microcode/Makefile
@@ -3,3 +3,4 @@ microcode-y				:= core.o
 obj-$(CONFIG_MICROCODE)			+= microcode.o
 microcode-$(CONFIG_CPU_SUP_INTEL)	+= intel.o
 microcode-$(CONFIG_CPU_SUP_AMD)		+= amd.o
+microcode-$(CONFIG_CPU_SUP_HYGON)	+= hygon.o
diff --git a/arch/x86/kernel/cpu/microcode/core.c b/arch/x86/kernel/cpu/microcode/core.c
index 0dd0c7241..ed10266af 100644
--- a/arch/x86/kernel/cpu/microcode/core.c
+++ b/arch/x86/kernel/cpu/microcode/core.c
@@ -194,6 +194,9 @@ void __init load_ucode_bsp(void)
 			return;
 		intel = false;
 		break;
+	case X86_VENDOR_HYGON:
+		intel = false;
+		break;
 
 	default:
 		return;
@@ -202,7 +205,11 @@ void __init load_ucode_bsp(void)
 	if (intel)
 		load_ucode_intel_bsp(&early_data);
 	else
-		load_ucode_amd_bsp(&early_data, cpuid_1_eax);
+		if (x86_cpuid_vendor() == X86_VENDOR_HYGON)
+			load_ucode_hygon_bsp(&early_data, cpuid_1_eax);
+		else
+			load_ucode_amd_bsp(&early_data, cpuid_1_eax);
+
 }
 
 void load_ucode_ap(void)
@@ -228,6 +235,9 @@ void load_ucode_ap(void)
 		if (x86_family(cpuid_1_eax) >= 0x10)
 			load_ucode_amd_ap(cpuid_1_eax);
 		break;
+	case X86_VENDOR_HYGON:
+		load_ucode_hygon_ap(cpuid_1_eax);
+		break;
 	default:
 		break;
 	}
@@ -287,6 +297,9 @@ static void reload_early_microcode(unsigned int cpu)
 		if (family >= 0x10)
 			reload_ucode_amd(cpu);
 		break;
+	case X86_VENDOR_HYGON:
+		reload_ucode_hygon(cpu);
+		break;
 	default:
 		break;
 	}
@@ -894,6 +907,8 @@ static int __init microcode_init(void)
 		microcode_ops = init_intel_microcode();
 	else if (c->x86_vendor == X86_VENDOR_AMD)
 		microcode_ops = init_amd_microcode();
+	else if (c->x86_vendor == X86_VENDOR_HYGON)
+		microcode_ops = init_hygon_microcode();
 	else
 		pr_err("no support for this CPU vendor\n");
 
diff --git a/arch/x86/kernel/cpu/microcode/hygon.c b/arch/x86/kernel/cpu/microcode/hygon.c
new file mode 100644
index 000000000..50d5e2ab5
--- /dev/null
+++ b/arch/x86/kernel/cpu/microcode/hygon.c
@@ -0,0 +1,860 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ *  Hygon CPU Microcode Update Driver for Linux
+ *
+ *  This driver allows to upgrade microcode on Hygon CPUs.
+ *
+ */
+#define pr_fmt(fmt) "microcode: " fmt
+
+#include <linux/earlycpio.h>
+#include <linux/firmware.h>
+#include <linux/bsearch.h>
+#include <linux/uaccess.h>
+#include <linux/vmalloc.h>
+#include <linux/initrd.h>
+#include <linux/kernel.h>
+#include <linux/pci.h>
+
+#include <asm/microcode.h>
+#include <asm/processor.h>
+#include <asm/setup.h>
+#include <asm/cpu.h>
+#include <asm/msr.h>
+#include <asm/tlb.h>
+
+#include "internal.h"
+
+#define HYGON_UCODE_MAGIC		0x4859474F
+#define UCODE_EQUIV_CPU_TABLE_TYPE	0x00000000
+#define UCODE_UCODE_TYPE		0x00000001
+
+#define HYGON_CONTAINER_HDR_SIZE		12
+#define HYGON_CONTAINER_HDR_MAGIC_OFFSET	0
+#define HYGON_CONTAINER_HDR_TYPE_OFFSET		4
+#define HYGON_CONTAINER_HDR_LENGTH_OFFSET	8
+
+#define HYGON_SECTION_HDR_SIZE			8
+#define HYGON_SECTION_HDR_TYPE_OFFSET		0
+#define HYGON_SECTION_HDR_SIZE_OFFSET		4
+
+#define HYGON_MSR_PATCH_LEVEL			0x0000008b
+#define HYGON_MSR_PATCH_LOADER			0xc0010020
+
+#define HYGON_PROC_REV_ID_FAMILY_SHIFT		12
+#define HYGON_PROC_REV_ID_BASE_FAMILY		0xF
+
+#define HYGON_UCODE_FW_NAME		"hygon-ucode/microcode_hygon_fam18h.bin"
+#define HYGON_UCODE_PATH		"kernel/x86/microcode/HygonGenuine.bin"
+
+#define hygon_container_hdr(_buf, _field) \
+	(*(const u32 *)((_buf) + HYGON_CONTAINER_HDR_##_field##_OFFSET))
+
+#define hygon_section_hdr(_buf, _field) \
+	(*(const u32 *)((_buf) + HYGON_SECTION_HDR_##_field##_OFFSET))
+
+#define hygon_extract_proc_family(_proc_rev) \
+	(HYGON_PROC_REV_ID_BASE_FAMILY + \
+	 ((_proc_rev) >> HYGON_PROC_REV_ID_FAMILY_SHIFT))
+
+#define hygon_pages_crossed(_start, _size) \
+	(((unsigned long)(_start) ^ ((unsigned long)(_start) + (_size) - 1)) >> PAGE_SHIFT)
+
+#define hygon_container_data(_buf)  ((_buf) + HYGON_CONTAINER_HDR_SIZE)
+#define hygon_section_data(_buf)    ((_buf) + HYGON_SECTION_HDR_SIZE)
+
+struct hygon_ucode_patch {
+	struct list_head list;
+	void *data;
+	unsigned int patch_size;
+	u32 patch_level;
+	u16 equiv_id;
+};
+
+struct hygon_microcode_header {
+	u32	data;
+	u32	patch_level;
+	u32	reserved0[4];
+	u16	processor_rev_id;
+	u16	reserved1;
+	u32	reserved2[9];
+} __packed;
+
+struct hygon_microcode {
+	struct hygon_microcode_header	header;
+	unsigned int			payload[];
+};
+
+struct hygon_cpu_equiv_entry {
+	u32	cpu_signature;
+	u16	equiv_id;
+	u16	reserved;
+} __packed;
+
+struct hygon_cpu_equiv_table {
+	unsigned int entry_count;
+	struct hygon_cpu_equiv_entry *entry;
+};
+
+struct hygon_container_desc {
+	struct hygon_microcode *mc;
+	u32		     patch_size;
+	u8		     *data;
+	size_t		     size;
+};
+
+static const char ucode_path[] __maybe_unused = HYGON_UCODE_PATH;
+static u32 bsp_cpuid_1_eax __ro_after_init;
+static LIST_HEAD(microcode_cache);
+static struct hygon_cpu_equiv_table equiv_table;
+
+/*
+ * Read the microcode revision of the CPU we are running on.
+ *
+ * Early-boot safe: no IPI, no scheduler, no smp_processor_id() per-CPU
+ * state dependency. Must be called with preemption disabled or in a
+ * context where migration cannot happen.
+ *
+ * Always returns 0: native_rdmsr() cannot fail without raising #GP.
+ * The int return type matches get_patch_level_cpu() for interface
+ * symmetry.
+ */
+static int get_patch_level_local(u32 *rev)
+{
+	u32 cur, dummy __always_unused;
+
+	native_rdmsr(HYGON_MSR_PATCH_LEVEL, cur, dummy);
+	*rev = cur;
+	return 0;
+}
+
+/*
+ * Read the microcode revision of @cpu.
+ *
+ * For late-boot contexts (sysfs reload, CPU hotplug, collect_cpu_info)
+ * where the scheduler and IPI infrastructure are up. Must NOT be called
+ * from the BSP early path -- use get_patch_level_local() there.
+ */
+static int get_patch_level_cpu(unsigned int cpu, u32 *rev)
+{
+	u64 val;
+	int ret;
+
+	ret = rdmsrq_safe_on_cpu(cpu, HYGON_MSR_PATCH_LEVEL, &val);
+	if (!ret)
+		*rev = (u32)val;
+
+	return ret;
+}
+
+static u16 find_equiv_id(struct hygon_cpu_equiv_table *et, u32 sig)
+{
+	unsigned int i;
+
+	if (!et || !et->entry_count)
+		return 0;
+
+	for (i = 0; i < et->entry_count; i++) {
+		if (sig == et->entry[i].cpu_signature)
+			return et->entry[i].equiv_id;
+	}
+	return 0;
+}
+
+static bool is_valid_microcode_container(const u8 *buf, size_t buf_size)
+{
+	if (buf_size <= HYGON_CONTAINER_HDR_SIZE) {
+		ucode_dbg("Truncated microcode container header.\n");
+		return false;
+	}
+
+	if (hygon_container_hdr(buf, MAGIC) != HYGON_UCODE_MAGIC) {
+		ucode_dbg("Invalid magic value (0x%08x).\n",
+			  hygon_container_hdr(buf, MAGIC));
+		return false;
+	}
+
+	return true;
+}
+
+static bool verify_cpu_equivalence_table(const u8 *buf, size_t buf_size)
+{
+	u32 cont_type, equiv_tbl_len;
+
+	if (!is_valid_microcode_container(buf, buf_size))
+		return false;
+
+	cont_type = hygon_container_hdr(buf, TYPE);
+	if (cont_type != UCODE_EQUIV_CPU_TABLE_TYPE) {
+		ucode_dbg("Wrong microcode container equivalence table type: %u.\n",
+			  cont_type);
+		return false;
+	}
+
+	buf_size -= HYGON_CONTAINER_HDR_SIZE;
+
+	equiv_tbl_len = hygon_container_hdr(buf, LENGTH);
+	if (equiv_tbl_len < sizeof(struct hygon_cpu_equiv_entry) ||
+	    buf_size < equiv_tbl_len) {
+		ucode_dbg("Truncated equivalence table.\n");
+		return false;
+	}
+
+	return true;
+}
+
+static bool is_valid_patch_section(const u8 *buf, size_t buf_size, u32 *patch_size)
+{
+	if (buf_size < HYGON_SECTION_HDR_SIZE) {
+		ucode_dbg("Truncated patch section.\n");
+		return false;
+	}
+
+	*patch_size = hygon_section_hdr(buf, SIZE);
+
+	if (hygon_section_hdr(buf, TYPE) != UCODE_UCODE_TYPE) {
+		ucode_dbg("Invalid type field (0x%x) in container file section header.\n",
+			  hygon_section_hdr(buf, TYPE));
+		return false;
+	}
+
+	if (*patch_size < sizeof(struct hygon_microcode_header)) {
+		ucode_dbg("Patch of size %u too short.\n", *patch_size);
+		return false;
+	}
+
+	return true;
+}
+
+static int validate_patch_section(const u8 *buf, size_t buf_size, u32 *patch_size)
+{
+	u8 family = x86_family(bsp_cpuid_1_eax);
+	struct hygon_microcode_header *mc_hdr;
+	u16 proc_id;
+
+	if (!is_valid_patch_section(buf, buf_size, patch_size))
+		return -1;
+
+	buf_size -= HYGON_SECTION_HDR_SIZE;
+
+	if (buf_size < *patch_size) {
+		ucode_dbg("Patch of size %u truncated.\n", *patch_size);
+		return -1;
+	}
+
+	mc_hdr	= (struct hygon_microcode_header *)hygon_section_data(buf);
+
+	proc_id	= mc_hdr->processor_rev_id;
+
+	if (hygon_extract_proc_family(proc_id) != family)
+		return 1;
+
+	return 0;
+}
+
+/*
+ * Attempt to consume one container from the ucode blob.
+ *
+ * This function processes a single container starting at @ucode. It verifies
+ * the container's CPU equivalence table, locates the equivalence ID for the
+ * current CPU, and then scans all patch sections inside the container.
+ *
+ * If a patch matching the CPU's equivalence ID is found, the function fills
+ * @desc with the patch metadata and the container's bounds, and returns 0.
+ * Otherwise, it returns the total number of bytes consumed (the entire size
+ * of this container) so the caller can skip it and continue scanning.
+ */
+static size_t try_consume_container(u8 *ucode, size_t size, struct hygon_container_desc *desc)
+{
+	struct hygon_cpu_equiv_table table;
+	size_t orig_size = size;
+	u32 equiv_data_len;
+	u16 cpu_equiv_id;
+	u8 *buf;
+
+	if (!verify_cpu_equivalence_table(ucode, size))
+		return 0;
+
+	buf = ucode;
+	equiv_data_len = hygon_container_hdr(buf, LENGTH);
+
+	table.entry = (struct hygon_cpu_equiv_entry *)hygon_container_data(buf);
+	table.entry_count = equiv_data_len / sizeof(struct hygon_cpu_equiv_entry);
+
+	cpu_equiv_id = find_equiv_id(&table, bsp_cpuid_1_eax);
+
+	buf  += equiv_data_len + HYGON_CONTAINER_HDR_SIZE;
+	size -= equiv_data_len + HYGON_CONTAINER_HDR_SIZE;
+
+	while (size > 0) {
+		struct hygon_microcode *mc;
+		u32 patch_size;
+		int ret;
+
+		ret = validate_patch_section(buf, size, &patch_size);
+		if (ret < 0)
+			goto out;
+		else if (ret > 0)
+			goto skip;
+
+		mc = (struct hygon_microcode *)hygon_section_data(buf);
+
+		if (cpu_equiv_id == mc->header.processor_rev_id) {
+			desc->patch_size = patch_size;
+			desc->mc = mc;
+
+			ucode_dbg(" match: size: %d\n", patch_size);
+		}
+
+skip:
+		buf  += patch_size + HYGON_SECTION_HDR_SIZE;
+		size -= patch_size + HYGON_SECTION_HDR_SIZE;
+	}
+
+out:
+	/*
+	 * If we have found a matching patch, record the container's base pointer
+	 * and its total size, then return 0 to indicate that @ucode already points
+	 * to the correct container.
+	 *
+	 * Otherwise, return the total number of bytes scanned, allowing the caller
+	 * to skip this entire container and try the next one.
+	 */
+	if (desc->mc) {
+		desc->data = ucode;
+		desc->size = orig_size - size;
+
+		return 0;
+	}
+
+	return orig_size - size;
+}
+
+/*
+ * Find the container that contains a patch for the current CPU
+ *
+ * The ucode blob may consist of multiple containers concatenated together.
+ * This function iterates through them by repeatedly calling try_consume_container().
+ * Once a container with a matching patch is found, it fills @desc and returns.
+ * If no matching container exists in the entire blob, @desc remains unchanged.
+ */
+static void locate_patch_container(u8 *ucode, size_t size, struct hygon_container_desc *desc)
+{
+	while (size) {
+		size_t consumed = try_consume_container(ucode, size, desc);
+
+		if (!consumed)
+			return;
+
+		if (size >= consumed) {
+			ucode += consumed;
+			size  -= consumed;
+		} else {
+			return;
+		}
+	}
+}
+
+static bool apply_hygon_patch(struct hygon_microcode *mc, u32 *cur_rev,
+				  unsigned int patch_size)
+{
+	unsigned long patch_start = (unsigned long)&mc->header.data;
+	unsigned long patch_end = patch_start + patch_size - 1;
+
+	native_wrmsrq(HYGON_MSR_PATCH_LOADER, patch_start);
+	invlpg(patch_start);
+
+	/*
+	 * Invalidate the next page if the patch image crosses a page boundary.
+	 */
+	if (hygon_pages_crossed(patch_start, patch_size))
+		invlpg(patch_end);
+
+	get_patch_level_local(cur_rev);
+	ucode_dbg("updated rev: 0x%x\n", *cur_rev);
+
+	return *cur_rev == mc->header.patch_level;
+}
+
+static bool load_builtin_microcode(struct cpio_data *cp)
+{
+	struct firmware fw;
+
+	if (IS_ENABLED(CONFIG_X86_32))
+		return false;
+
+	if (firmware_request_builtin(&fw, HYGON_UCODE_FW_NAME)) {
+		cp->size = fw.size;
+		cp->data = (void *)fw.data;
+		return true;
+	}
+
+	return false;
+}
+
+static bool __init find_microcode_blob(struct cpio_data *ret)
+{
+	struct cpio_data cp;
+
+	if (!load_builtin_microcode(&cp))
+		cp = find_microcode_in_initrd(ucode_path);
+
+	if (cp.data && cp.size) {
+		*ret = cp;
+		return true;
+	}
+
+	return false;
+}
+
+/*
+ * This function handles microcode loading during the VERY EARLY boot stage
+ * (before vmalloc is available). The entire operation must be done in-place
+ * within the initrd memory.
+ *
+ * Flow:
+ * 1. Read current microcode revision.
+ * 2. Locate the microcode container blob from initrd.
+ * 3. Traverse the Equivalent CPU Table to find the matching microcode patch.
+ * 4. Apply the patch if it is newer than the current revision.
+ */
+void __init load_ucode_hygon_bsp(struct early_load_data *ed, unsigned int cpuid_1_eax)
+{
+	struct hygon_container_desc desc = { };
+	struct hygon_microcode *mc;
+	struct cpio_data cp = { };
+	u32 rev;
+
+	bsp_cpuid_1_eax = cpuid_1_eax;
+
+	get_patch_level_local(&rev);
+	ed->old_rev = rev;
+
+	/* Needed in hygon_load_microcode() */
+	ucode_cpu_info[0].cpu_sig.sig = cpuid_1_eax;
+
+	if (!find_microcode_blob(&cp))
+		return;
+
+	locate_patch_container(cp.data, cp.size, &desc);
+
+	mc = desc.mc;
+
+	if (!mc || (ed->old_rev > mc->header.patch_level))
+		return;
+
+	if (apply_hygon_patch(mc, &rev, desc.patch_size))
+		ed->new_rev = rev;
+}
+
+/*
+ * a small, trivial cache of per-family ucode patches
+ */
+static struct hygon_ucode_patch *find_cached_patch(u16 equiv_id)
+{
+	struct hygon_ucode_patch *p;
+
+	list_for_each_entry(p, &microcode_cache, list)
+		if (p->equiv_id == equiv_id)
+			return p;
+
+	return NULL;
+}
+
+static void add_to_cache(struct hygon_ucode_patch *new_patch)
+{
+	struct hygon_ucode_patch *p;
+
+	list_for_each_entry(p, &microcode_cache, list) {
+		if (p->equiv_id == new_patch->equiv_id) {
+			if (p->patch_level >= new_patch->patch_level) {
+				/* we already have the latest patch */
+				kfree(new_patch->data);
+				kfree(new_patch);
+				return;
+			}
+
+			list_replace(&p->list, &new_patch->list);
+			kfree(p->data);
+			kfree(p);
+			return;
+		}
+	}
+	/* no patch found, add it */
+	list_add_tail(&new_patch->list, &microcode_cache);
+}
+
+static void clear_microcode_cache(void)
+{
+	struct hygon_ucode_patch *p, *tmp;
+
+	list_for_each_entry_safe(p, tmp, &microcode_cache, list) {
+		__list_del(p->list.prev, p->list.next);
+		kfree(p->data);
+		kfree(p);
+	}
+}
+
+static struct hygon_ucode_patch *find_hygon_patch(unsigned int cpu)
+{
+	struct ucode_cpu_info *u_cpu_info = ucode_cpu_info + cpu;
+	u16 equiv_id;
+	u32 rev;
+
+	if (get_patch_level_cpu(cpu, &rev) != 0) {
+		pr_err("Failed to read microcode revision for CPU%d\n", cpu);
+		return NULL;
+	}
+
+	u_cpu_info->cpu_sig.rev = rev;
+
+	equiv_id = find_equiv_id(&equiv_table, u_cpu_info->cpu_sig.sig);
+
+	return equiv_id ? find_cached_patch(equiv_id) : NULL;
+}
+
+void reload_ucode_hygon(unsigned int cpu)
+{
+	struct hygon_microcode *mc;
+	struct hygon_ucode_patch *p;
+	u32 rev;
+
+	p = find_hygon_patch(cpu);
+	if (!p)
+		return;
+
+	mc = p->data;
+	get_patch_level_local(&rev);
+	if (rev < mc->header.patch_level) {
+		if (apply_hygon_patch(mc, &rev, p->patch_size))
+			pr_info_once("reload revision: 0x%08x\n", rev);
+	}
+}
+
+static int hygon_collect_cpu_info(int cpu, struct cpu_signature *csig)
+{
+	struct ucode_cpu_info *u_cpu_info = ucode_cpu_info + cpu;
+	struct hygon_ucode_patch *p;
+	u32 rev;
+
+	csig->sig = cpuid_eax(0x00000001);
+	if (get_patch_level_cpu(cpu, &rev) != 0) {
+		pr_err("Failed to read microcode revision for CPU%d\n", cpu);
+		return -EIO;
+	}
+	csig->rev = rev;
+
+	p = find_hygon_patch(cpu);
+	if (p && (p->patch_level == csig->rev))
+		u_cpu_info->mc = p->data;
+
+	return 0;
+}
+
+static enum ucode_state hygon_apply_microcode(int cpu)
+{
+	struct cpuinfo_x86 *c = &cpu_data(cpu);
+	struct hygon_microcode *mc_hygon;
+	struct ucode_cpu_info *u_cpu_info;
+	struct hygon_ucode_patch *p;
+	enum ucode_state ret;
+	u32 rev;
+
+	if (raw_smp_processor_id() != cpu) {
+		WARN_ON_ONCE(1);
+		return UCODE_ERROR;
+	}
+
+	u_cpu_info = ucode_cpu_info + cpu;
+
+	p = find_hygon_patch(cpu);
+	if (!p)
+		return UCODE_NFOUND;
+
+	rev = u_cpu_info->cpu_sig.rev;
+
+	mc_hygon  = p->data;
+	u_cpu_info->mc = p->data;
+
+	 /* Skip update if current revision is already newer than the patch */
+	if (rev > mc_hygon->header.patch_level) {
+		ret = UCODE_OK;
+		goto out;
+	}
+
+	if (!apply_hygon_patch(mc_hygon, &rev, p->patch_size)) {
+		pr_err("CPU%d: update failed for patch_level=0x%08x\n",
+			cpu, mc_hygon->header.patch_level);
+		return UCODE_ERROR;
+	}
+
+	rev = mc_hygon->header.patch_level;
+	ret = UCODE_UPDATED;
+
+out:
+	u_cpu_info->cpu_sig.rev = rev;
+	c->microcode	 = rev;
+
+	/* Update boot CPU's microcode revision as well */
+	if (c->cpu_index == boot_cpu_data.cpu_index)
+		boot_cpu_data.microcode = rev;
+
+	return ret;
+}
+
+void load_ucode_hygon_ap(unsigned int cpuid_1_eax)
+{
+	unsigned int cpu = raw_smp_processor_id();
+
+	ucode_cpu_info[cpu].cpu_sig.sig = cpuid_1_eax;
+	hygon_apply_microcode(cpu);
+}
+
+static size_t load_equiv_cpu_table(const u8 *buf, size_t buf_size)
+{
+	u32 equiv_tbl_len;
+
+	if (!verify_cpu_equivalence_table(buf, buf_size))
+		return 0;
+
+	equiv_tbl_len = hygon_container_hdr(buf, LENGTH);
+
+	equiv_table.entry = vmalloc(equiv_tbl_len);
+	if (!equiv_table.entry) {
+		pr_err("failed to allocate equivalent CPU table\n");
+		return 0;
+	}
+
+	memcpy(equiv_table.entry, hygon_container_data(buf), equiv_tbl_len);
+	equiv_table.entry_count = equiv_tbl_len / sizeof(struct hygon_cpu_equiv_entry);
+
+	return equiv_tbl_len + HYGON_CONTAINER_HDR_SIZE;
+}
+
+static void clear_equiv_cpu_table(void)
+{
+	vfree(equiv_table.entry);
+	memset(&equiv_table, 0, sizeof(equiv_table));
+}
+
+static void hygon_cleanup_microcode(void)
+{
+	clear_equiv_cpu_table();
+	clear_microcode_cache();
+}
+
+/*
+ * Return a non-negative value even if some of the checks failed so that
+ * we can skip over the next patch. If we return a negative value, we
+ * signal a grave error like a memory allocation has failed and the
+ * driver cannot continue functioning normally. In such cases, we tear
+ * down everything we've used up so far and exit.
+ */
+static int try_verify_and_cache_patch(u8 family, u8 *fw, unsigned int leftover,
+				unsigned int *patch_size)
+{
+	struct hygon_microcode_header *mc_hdr;
+	struct hygon_ucode_patch *patch;
+	int ret;
+
+	ret = validate_patch_section(fw, leftover, patch_size);
+	if (ret)
+		return ret;
+
+	patch = kzalloc_obj(*patch);
+	if (!patch) {
+		pr_err("Patch allocation failure.\n");
+		return -EINVAL;
+	}
+
+	patch->data = kmemdup(hygon_section_data(fw), *patch_size, GFP_KERNEL);
+	if (!patch->data) {
+		pr_err("Patch data allocation failure.\n");
+		kfree(patch);
+		return -EINVAL;
+	}
+	patch->patch_size = *patch_size;
+
+	mc_hdr = (struct hygon_microcode_header *)hygon_section_data(fw);
+
+	INIT_LIST_HEAD(&patch->list);
+	patch->patch_level  = mc_hdr->patch_level;
+	patch->equiv_id = mc_hdr->processor_rev_id;
+
+	ucode_dbg("%s: Adding patch_level: 0x%08x, proc_id: 0x%04x\n",
+		 __func__, patch->patch_level, patch->equiv_id);
+
+	add_to_cache(patch);
+
+	return 0;
+}
+
+/* Scan the blob in @data and add microcode patches to the cache. */
+static enum ucode_state parse_and_cache_patches(u8 family, const u8 *data, size_t size)
+{
+	u8 *fw = (u8 *)data;
+	size_t offset;
+
+	offset = load_equiv_cpu_table(data, size);
+	if (!offset)
+		return UCODE_ERROR;
+
+	fw   += offset;
+	size -= offset;
+	if (size < HYGON_SECTION_HDR_SIZE) {
+		pr_err("no patch sections in container file\n");
+		return UCODE_ERROR;
+	}
+
+	if (hygon_section_hdr(fw, TYPE) != UCODE_UCODE_TYPE) {
+		pr_err("invalid type field in container file section header\n");
+		clear_equiv_cpu_table();
+		return UCODE_ERROR;
+	}
+
+	while (size > 0) {
+		unsigned int crnt_size = 0;
+		int ret;
+
+		ret = try_verify_and_cache_patch(family, fw, size, &crnt_size);
+		if (ret < 0)
+			return UCODE_ERROR;
+
+		fw   +=  crnt_size + HYGON_SECTION_HDR_SIZE;
+		size -= (crnt_size + HYGON_SECTION_HDR_SIZE);
+	}
+
+	return UCODE_OK;
+}
+
+static enum ucode_state prepare_microcode_blob(u8 family, const u8 *data, size_t size)
+{
+	enum ucode_state ret;
+
+	clear_equiv_cpu_table();
+
+	ret = parse_and_cache_patches(family, data, size);
+	if (ret != UCODE_OK)
+		hygon_cleanup_microcode();
+
+	return ret;
+}
+
+static enum ucode_state hygon_load_microcode(u8 family, const u8 *data, size_t size)
+{
+	struct cpuinfo_x86 *c;
+	unsigned int nid, cpu;
+	struct hygon_ucode_patch *p;
+	enum ucode_state ret;
+
+	ret = prepare_microcode_blob(family, data, size);
+	if (ret != UCODE_OK)
+		return ret;
+
+	for_each_node_with_cpus(nid) {
+		cpu = cpumask_first(cpumask_of_node(nid));
+		c = &cpu_data(cpu);
+
+		p = find_hygon_patch(cpu);
+		if (!p)
+			continue;
+
+		if (c->microcode >= p->patch_level)
+			continue;
+
+		ret = UCODE_NEW;
+	}
+
+	return ret;
+}
+
+static int __init save_microcode_in_initrd(void)
+{
+	struct cpuinfo_x86 *c = &boot_cpu_data;
+	struct hygon_container_desc desc = { 0 };
+	unsigned int cpuid_1_eax;
+	enum ucode_state ret;
+	struct cpio_data cp;
+
+	if (microcode_loader_disabled() || (c->x86_vendor != X86_VENDOR_HYGON))
+		return 0;
+
+	cpuid_1_eax = native_cpuid_eax(1);
+
+	if (!find_microcode_blob(&cp))
+		return -EINVAL;
+
+	locate_patch_container(cp.data, cp.size, &desc);
+	if (!desc.mc)
+		return -EINVAL;
+
+	ret = prepare_microcode_blob(x86_family(cpuid_1_eax), desc.data, desc.size);
+	return (ret > UCODE_UPDATED) ? -EINVAL : 0;
+}
+early_initcall(save_microcode_in_initrd);
+
+/*
+ * Hygon microcode firmware naming are in family-specific firmware files:
+ *    hygon-ucode/microcode_hygon_fam18h.bin
+ */
+static enum ucode_state hygon_request_microcode(int cpu, struct device *device)
+{
+	struct cpuinfo_x86 *c = &cpu_data(cpu);
+	enum ucode_state ret = UCODE_NFOUND;
+	const struct firmware *fw;
+
+	if (force_minrev)
+		return UCODE_NFOUND;
+
+	if (request_firmware_direct(&fw, (const char *)HYGON_UCODE_FW_NAME, device)) {
+		ucode_dbg("failed to load file %s\n", HYGON_UCODE_FW_NAME);
+		goto out;
+	}
+
+	ret = UCODE_ERROR;
+	if (!is_valid_microcode_container(fw->data, fw->size))
+		goto fw_release;
+
+	ret = hygon_load_microcode(c->x86, fw->data, fw->size);
+
+ fw_release:
+	release_firmware(fw);
+
+ out:
+	return ret;
+}
+
+static void hygon_microcode_fini_cpu(int cpu)
+{
+	struct ucode_cpu_info *u_cpu_info = ucode_cpu_info + cpu;
+
+	u_cpu_info->mc = NULL;
+}
+
+static void hygon_finalize_late_load(int result)
+{
+	if (result)
+		hygon_cleanup_microcode();
+}
+
+static struct microcode_ops microcode_hygon_ops = {
+	.request_microcode_fw	= hygon_request_microcode,
+	.collect_cpu_info	= hygon_collect_cpu_info,
+	.apply_microcode	= hygon_apply_microcode,
+	.microcode_fini_cpu	= hygon_microcode_fini_cpu,
+	.finalize_late_load	= hygon_finalize_late_load,
+	.nmi_safe		= true,
+};
+
+struct microcode_ops * __init init_hygon_microcode(void)
+{
+	if (boot_cpu_data.x86_vendor != X86_VENDOR_HYGON)
+		return NULL;
+
+	return &microcode_hygon_ops;
+}
+
+void __exit exit_hygon_microcode(void)
+{
+	hygon_cleanup_microcode();
+}
diff --git a/arch/x86/kernel/cpu/microcode/internal.h b/arch/x86/kernel/cpu/microcode/internal.h
index a10b547ed..f8b624255 100644
--- a/arch/x86/kernel/cpu/microcode/internal.h
+++ b/arch/x86/kernel/cpu/microcode/internal.h
@@ -60,6 +60,9 @@ struct cpio_data find_microcode_in_initrd(const char *path);
 #define CPUID_AMD1 QCHAR('A', 'u', 't', 'h')
 #define CPUID_AMD2 QCHAR('e', 'n', 't', 'i')
 #define CPUID_AMD3 QCHAR('c', 'A', 'M', 'D')
+#define CPUID_HYGON1 QCHAR('H', 'y', 'g', 'o')
+#define CPUID_HYGON2 QCHAR('n', 'G', 'e', 'n')
+#define CPUID_HYGON3 QCHAR('u', 'i', 'n', 'e')
 
 #define CPUID_IS(a, b, c, ebx, ecx, edx)	\
 		(!(((ebx) ^ (a)) | ((edx) ^ (b)) | ((ecx) ^ (c))))
@@ -86,6 +89,9 @@ static inline int x86_cpuid_vendor(void)
 	if (CPUID_IS(CPUID_AMD1, CPUID_AMD2, CPUID_AMD3, ebx, ecx, edx))
 		return X86_VENDOR_AMD;
 
+	if (CPUID_IS(CPUID_HYGON1, CPUID_HYGON2, CPUID_HYGON3, ebx, ecx, edx))
+		return X86_VENDOR_HYGON;
+
 	return X86_VENDOR_UNKNOWN;
 }
 
@@ -127,6 +133,20 @@ static inline void reload_ucode_intel(void) { }
 static inline struct microcode_ops *init_intel_microcode(void) { return NULL; }
 #endif  /* !CONFIG_CPU_SUP_INTEL */
 
+#ifdef CONFIG_CPU_SUP_HYGON
+void load_ucode_hygon_bsp(struct early_load_data *ed, unsigned int family);
+void load_ucode_hygon_ap(unsigned int family);
+void reload_ucode_hygon(unsigned int cpu);
+struct microcode_ops *init_hygon_microcode(void);
+void exit_hygon_microcode(void);
+#else /* CONFIG_CPU_SUP_HYGON */
+static inline void load_ucode_hygon_bsp(struct early_load_data *ed, unsigned int family) { }
+static inline void load_ucode_hygon_ap(unsigned int family) { }
+static inline void reload_ucode_hygon(unsigned int cpu) { }
+static inline struct microcode_ops *init_hygon_microcode(void) { return NULL; }
+static inline void exit_hygon_microcode(void) { }
+#endif /* !CONFIG_CPU_SUP_HYGON */
+
 #define ucode_dbg(fmt, ...)					\
 ({								\
 	if (IS_ENABLED(CONFIG_MICROCODE_DBG))			\
-- 
2.34.1

