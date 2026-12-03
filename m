Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269595;
	b=DpaCAyEHMBJl359Yxj3l+fVywIJ4g5WWhEwCYMRjoJ5yKjXjKJAS0mB4s18WQO2dL/iM
	 UNdzOR8U/GYE8g9rwAB06LfhQ28zw75MkQ8r5ktPEoziNxIIB5LM8wb3DbDEO5wK832N3
	 XYVMNFMozifQ7f+PuLx46tqEovio7l7NR9my/1sVHRMzXGHKnd1Un9QLrqkR0e8u+6Ujr
	 xvB+M5izxT+FUQYvMIyjftw2Nhcqh6KsX9tZqQLc4H73xTym+BivIy6TSkvtgJik/mfzh
	 GYm1p7/ZDdoSFn9Xgb9JAIt3luxVfuKIf1ReeUF9MJSZ+82mD1XkRrTMYVTioIXAWVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269595;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=9psHokE1eVMyAAyUWDL8qKo7KqlH9erSth54Ng1q6sc=;
	b=be/3A7/JTWmVsBLWkoEwC57OfJKoAsqBd16dVpkFINXY3Qg6bT4VzROhs/1z9+DohErE
	 N1pH+8hMkP4/RDvMylGen4XP964s7fae4ORTvDZqF1vhYpnjtyuNGfiPFnnQkWz9qRRGK
	 1jRNje03yTH8lw8BJradegprZyXbt1wb0J/AfHD1lp0tf1RP+m5ahLtU/dryLEWdMKhLo
	 HI45psQf3Xko2vq9pqvDbn3VcX6p2SpS1MjExVSPnBMBphQ0rl9ZpSuYwZdfb+NYMPyi5
	 P4/jIPfWnJRRJ4pVkeAoHZX8Yk3IzTwOS0b3CLJM1aRFDLph45TcGSy7FH1OkceF7zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F06606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F06606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADHz5AP5hBr9r5FAg--.51738S2;
	Thu, 03 Dec 2026 11:46:24 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nutty Liu <liujingqi@lanxincomputing.com>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] riscv: pi: bound early CPU property strings
Date: Thu,  3 Dec 2026 11:46:22 +0800
Message-ID: <20261203034622.63719-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:rQCowADHz5AP5hBr9r5FAg--.51738S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWFW5XF43WryDGw1fAw4kCrg_yoW5Xr1xpF
	WUWw4F934rtF4rKa9Ykw1fu34rXwsaq347trykC3WSvan8Zry5Zw4Sga4j9r13JFy8ua4Y
	yF4YvFyDKw4UA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkE14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7MxkF7I0En4kS14v2
	6r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrV
	AFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCI
	c40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267
	AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_
	Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUgXo
	cUUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

The early CPU walker compares status and mmu-type as strings and passes
the legacy ISA property to an unbounded string parser. Check for an
in-property terminator before those uses.

Only a missing status defaults to available. An empty or malformed
status does not enable the node. An unusable mmu-type keeps the existing
no-override result for the first available CPU; do not silently select a
later CPU instead.

Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
---
Changes since v1:
Distinguish missing status from an empty or malformed value. Preserve the
first-available-CPU rule for mmu-type.
Review of v1: https://lore-kernel.gnuweeb.org/linux-riscv/36ac8dd9-aaea-ade9-cdd6-dcd470771633@kernel.org/

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 arch/riscv/kernel/pi/fdt_early.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/kernel/pi/fdt_early.c b/arch/riscv/kernel/pi/fdt_early.c
index a12ff8090f190331f555d9e22ce4d1b3e940bceb..6a853fc52a6f8cd5a800a04f8815fbfce4ab53b2 100644
--- a/arch/riscv/kernel/pi/fdt_early.c
+++ b/arch/riscv/kernel/pi/fdt_early.c
@@ -42,9 +42,9 @@ static bool fdt_device_is_available(const void *fdt, int node)
 
 	status = fdt_getprop(fdt, node, "status", &statlen);
 	if (!status)
-		return true;
+		return statlen == -FDT_ERR_NOTFOUND;
 
-	if (statlen > 0) {
+	if (statlen > 0 && memchr(status, '\0', statlen)) {
 		if (!strcmp(status, "okay") || !strcmp(status, "ok"))
 			return true;
 	}
@@ -145,7 +145,8 @@ static bool early_cpu_isa_ext_available(const void *fdt, int node, const char *e
 		return true;
 
 	prop = fdt_getprop(fdt, node, "riscv,isa", &len);
-	if (prop && isa_string_contains(prop, ext_name))
+	if (prop && len > 0 && memchr(prop, '\0', len) &&
+	    isa_string_contains(prop, ext_name))
 		return true;
 
 	return false;
@@ -197,7 +198,7 @@ u64 set_satp_mode_from_fdt(uintptr_t dtb_pa)
 {
 	const void *fdt = (const void *)dtb_pa;
 	const char *mmu_type;
-	int node, parent;
+	int node, parent, len;
 
 	parent = fdt_path_offset(fdt, "/cpus");
 	if (parent < 0)
@@ -210,8 +211,8 @@ u64 set_satp_mode_from_fdt(uintptr_t dtb_pa)
 		if (!fdt_device_is_available(fdt, node))
 			continue;
 
-		mmu_type = fdt_getprop(fdt, node, "mmu-type", NULL);
-		if (!mmu_type)
+		mmu_type = fdt_getprop(fdt, node, "mmu-type", &len);
+		if (!mmu_type || len <= 0 || !memchr(mmu_type, '\0', len))
 			break;
 
 		if (!strcmp(mmu_type, "riscv,sv39"))

base-commit: 0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3

