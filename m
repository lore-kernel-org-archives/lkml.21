Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151383;
	b=4nUAVG0+Y1itvLvPITHWs69mm2SyKvvG3TUyGd4dgk0MZQxEuzUIEuvXdS6eu5mHl48M
	 FBNo9NheQEnkaurlFChWuef8FPyr7HOetReo6vQG2Oi0lWgBFH7m/TVYoVjH+IrIh4NRf
	 QBX33JCXzXFMxrlcsC0tYFHPgFLBwEqLhsXxc+LOv5TcvuxZg8WC6+re/CylUfU8lrTmP
	 u2yEFydv7fpiPwXafCQ4hE4BXEyIpBKTPJeKDU3y7g2f55uak7rx5hZHCBw5jWITF8RYo
	 zi+h0zBscMbQ96dnsec2juorkGLumxco1opZtUqKtGPyT4J7VVn254q4IpLxpBumGZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151383;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vXN6VCSmBHjbZIOSXlPjP33CYzU4SBXAQ1wAdRzjXCo=;
	b=bwnv0KWbymrqZeitHAr/+FDw2C4wQHc7ahGT+nm0W0R8ZN1LJ3SeXX/cASG4X7zbmOue
	 mD8Aco/IksfB/4HAkizVlAIeSyrLixUrI/4/zlPJOUANVT6FTehFEcPePXzXL3AKG34Ct
	 wre6Y0WmwSlvv59GruShDX3TX0TaB1DI7cO7Vgp3JMUBYqWR3o8tRO4+or3SPYuByRNTS
	 /tQtmHck3fVXKT1uHLxiKrjneXfmHQSg44xC2uFQ7F1CKJUxPdhfjbwlYH6m8A+mOMVGG
	 PICi/fcXSdyKa7AGe4pFL7p1Vbzwehss8/pcBJZfyIu0K9F/01WZYDSKCfkeT+TrEgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LR+dR3o/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F23A606A33D;
	Thu, 24 Dec 2026 22:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LR+dR3o/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8883A1F000DB;
	Thu, 24 Dec 2026 22:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151383;
	bh=vXN6VCSmBHjbZIOSXlPjP33CYzU4SBXAQ1wAdRzjXCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LR+dR3o/b04qqo2cHsROC8j0XVBGWMi8lXlxEl4ui8t0U0Dm8+sBZeX4Q5TkTdqub
	 YK/Ofjl6jKUm+j1uWm28J+kAgU51e9yGa/0LN4SC5RmXm/lKdiI2d8uRtslBgFdIcF
	 xOeMy/g0fGc1O7H6RtrH3rf15oOEArRGa+YNAdH7CPJ/DQR1CXN8fkYq6KYCs/qoMP
	 SeXqUfPYQYXfpe0j6hvZeG4IQ51vHeFvAqyqNaa12Jnh2PeIQbToRg4gZ5kaacBOS8
	 dtnX2CkPvWawiJHcN2fyRXpjiUlLWWb9OBT1s9hTRLAPboZNk8mM+7nfnPDawcWp8Z
	 SbGLdmvuvtn7A==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	baoquan.he@linux.dev,
	pratyush@kernel.org,
	robh@kernel.org,
	rppt@kernel.org,
	saravanak@kernel.org,
	tatashin@kernel.org
Cc: devicetree@vger.kernel.org,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v1 2/3] mm/memblock: use get_unaligned() for kho memory reservations
Date: Thu, 24 Dec 2026 17:29:37 -0500
Message-ID: <20261224222938.811248-3-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224222938.811248-1-tatashin@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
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

reserve_mem_kho_revive() reads the start and size of a reservation
through phys_addr_t pointers. The two FDT properties are only
four-byte aligned, even when the reserved memory is page aligned.

With CONFIG_UBSAN_ALIGNMENT=y, a kexec with reserve_mem=12M:4096:oops
reports a misaligned load of start. With reserve_mem=4M:4096:log the
shorter node name changes the layout and the load of size is
misaligned instead.

Read both values with get_unaligned() after checking the property
lengths. Use the local copies for validation, diagnostics and
reservation.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 mm/memblock.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/mm/memblock.c b/mm/memblock.c
index 3e356299167c..7728cd5ad2da 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -18,6 +18,7 @@
 #include <linux/memblock.h>
 #include <linux/mutex.h>
 #include <linux/string_helpers.h>
+#include <linux/unaligned.h>
 
 #include <linux/libfdt.h>
 #include <linux/kexec_handover.h>
@@ -2708,6 +2709,7 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 {
 	int err, len_start, len_size, offset;
 	const phys_addr_t *p_start, *p_size;
+	phys_addr_t start, saved_size;
 	const void *fdt;
 
 	fdt = reserve_mem_kho_retrieve_fdt();
@@ -2734,15 +2736,17 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 		return false;
 	}
 
-	if (*p_start & (align - 1)) {
+	start = get_unaligned(p_start);
+	saved_size = get_unaligned(p_size);
+	if (start & (align - 1)) {
 		pr_warn("KHO reserve-mem '%s' has wrong alignment (0x%lx, 0x%lx)\n",
-			name, (long)align, (long)*p_start);
+			name, (long)align, (long)start);
 		return false;
 	}
 
-	if (*p_size != size) {
+	if (saved_size != size) {
 		pr_warn("KHO reserve-mem '%s' has wrong size (0x%lx != 0x%lx)\n",
-			name, (long)*p_size, (long)size);
+			name, (long)saved_size, (long)size);
 		return false;
 	}
 
@@ -2750,14 +2754,14 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 	 * KHO reserves the preserved memory, but that happens later. Handover
 	 * failures can leave it unreserved.
 	 */
-	err = memblock_reserve(*p_start, size);
+	err = memblock_reserve(start, size);
 	if (err) {
 		pr_warn("KHO reserve-mem '%s' could not be reserved: %pe\n",
 			name, ERR_PTR(err));
 		return false;
 	}
 
-	reserved_mem_add(*p_start, size, name);
+	reserved_mem_add(start, size, name);
 	pr_info("Revived memory reservation '%s' from KHO\n", name);
 
 	return true;
