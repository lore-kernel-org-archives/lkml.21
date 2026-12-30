Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656812;
	b=VSIMCE/PkWvFYBDjB8neCoM3Knpkthbn6B8uzObmB3UbLOeMfK7UnrYFBhCiWMkD7UOf
	 MZLQo2B/5i3mgAzCfUOVulizIB68oY6LHDwYRdb+kOCgMAX3xsqJCqqUHI3+DglfbNLue
	 kvswpZMwc0hJUeBvcJNc05XlcKiaUszz+mwOggU3cRoHjuZS6mTN+VwVYXll4ordXn99G
	 N6Oj7iGC3OciTN0vFj3IfB5wgu69cgRytaTpthQ2K+Twqe2cNuEBqLkzPJBNPVUlDWAeg
	 KBYZX0/qhhbk8ANLFyf/8FwZpifII2hd2AcWWKw9gmVVNN/1QreIk6Z+/UmW86Nt80A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656812;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+q+rwrvm7LsAmqSz7xez6DCrNtfSRpdRV2w8IWIwNRg=;
	b=tEg24ThFtG243JYHHRaOzeyvUe/1ekyw4u3gb3szC3vre3mYIhU1o72APQwo61SBSX6Y
	 XtiEtXdv5ZaGVErOUfPRME/ZA3EFbcQ1BQa3mjQeaZ7u7wBDisAjpRbyDwYJ6W4Wl86bQ
	 g7eTnWBXq0IhZyIjNqdaWufzMEg8IzBbeE5D4tA9q1ujFE6A2snuYOdacH8U1lriURKyw
	 oa64DuvD++fze9IytbpPOybkuFYrE+ecA1GZ25pnA6IaRzI3Obp/CkPHjxAgrv1FrjBdy
	 Q36Q3pO+KR/Yx2Uerl7UG9iNcHa67eDDAx/Mu6JvPxhw8K9vKtH41PFxNUm7WN4X0nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZGhq+Ix;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A19606A697;
	Wed, 30 Dec 2026 18:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZGhq+Ix
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B390F1F000DA;
	Wed, 30 Dec 2026 18:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656811;
	bh=+q+rwrvm7LsAmqSz7xez6DCrNtfSRpdRV2w8IWIwNRg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eZGhq+IxAEG7RVg9VFz8Jtnv6Tk7K3yo1tu1/ZhrParT4tQPKLhGRK80gSuCHgTRp
	 B5exPB5T7kOFMO3oFxTkmP3lNIPWy1bf3KAKW7MBTs+D53QYJfhV9smYroi/oui2yA
	 tfmTUw/mbHU1/HFhjOIPRluKkt2eMzQeoKDJQo/iBZDj453kDRNfHziCHF0QauhvHk
	 /UfMiB206lw9XsHPCwO4Xx7LyxgHeaexGQPz9FUa1+HB4b1r+sDoticlJmd7jUyvet
	 mfWqM95HHIesbi4SbIYmwUEaE3/NB8xNF/TFC2c0mkmaXanKKuwjur/0dkrVbqnblz
	 gwPVAQoNcS3sg==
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
Subject: [PATCH v2 3/3] of: kexec: remove stale kho properties even without kho support
Date: Wed, 30 Dec 2026 13:53:25 -0500
Message-ID: <20261230185325.3308678-4-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261230185325.3308678-1-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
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

A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
properties in /chosen and can reuse the memory they describe. On the
next kexec it copies its boot FDT, but the code that removes those
properties is compiled out. A third kernel with kho enabled can then
try to revive state at addresses that no longer belong to the handover.

Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
new properties only when the current kernel supplies a handover.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
 drivers/of/kexec.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
index bb4e0d9bfd38..e6ccc66df002 100644
--- a/drivers/of/kexec.c
+++ b/drivers/of/kexec.c
@@ -258,7 +258,6 @@ static inline int setup_ima_buffer(const struct kimage *image, void *fdt,
 static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node)
 {
 	int ret = 0;
-#ifdef CONFIG_KEXEC_HANDOVER
 	phys_addr_t fdt_mem = 0;
 	phys_addr_t fdt_len = 0;
 	phys_addr_t bootmem_arr = 0;
@@ -271,6 +270,9 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 	if (ret && ret != -FDT_ERR_NOTFOUND)
 		return ret;
 
+	if (!IS_ENABLED(CONFIG_KEXEC_HANDOVER))
+		return 0;
+
 	if (!image->kho.fdt || !image->kho.bootmem)
 		return 0;
 
@@ -288,7 +290,6 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-bootmem",
 				       bootmem_arr, bootmem_len);
 
-#endif /* CONFIG_KEXEC_HANDOVER */
 	return ret;
 }
 
