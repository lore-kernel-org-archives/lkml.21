Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948231;
	b=G0T9dAzMEVRoZDpHjMViSgUJzFrQ5V09PIZYmrIHYn6OLIaq7VPm5wzcF3sdM6rn/C4q
	 Ak77jnKTJVrHhIdOtFQW6MSMlSqN7nVAZd/CCbxi5cxDUemqgwmTHoJ1bHiFjCsgwK/OZ
	 lWJpWJOIRzzHNUxk8LxD3aP9IrPgvJxbxuEercpV67DKmBeA9XK5DbgF4rhWjJzPWIX+i
	 bQN4iCavS5HX5pHRzEuDz8QQ/m71EbUccqehB9EkYKDe3f3lySRzVkLxghc1Rw6NfEjuy
	 FupvWMCOsrmLlZGpmvhT2I40dHxajAay1rjl8+vF0PNnZGpa1NLEIcwlSXcmTza2wQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948231;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=TwC9bvnnyL0Zk7MDfcVfSpy1jbK8BxDsrnPGAqoNAYU=;
	b=K9eQgquO0jOyyDazf04e2GCQCLcKeXlMagqQ8FNMyQS0xS75bEwS44Rz6OtjRgQsb3HC
	 o9JJ92p1RfAvPkpClrJgou/RJT2KDEZ8AxNnmi6CbNPskPIsfbKZK7wuNS0uw53U6FXh+
	 Zj7dlRj2XpPXscWG4D/XVhpWIw71AS7SK7eu+qvAWJ1+Nd+MC/9zjEPumRxjr9ixJnmwQ
	 2BOd2QvV/+0/dLv9Hghh/zRJ3E6GqioL+SXUBELnDYUkzYsHhNV8w2l7tlq4xQFG3nID4
	 uC2tU5MLv3AMqfsaq1v6YQTCPpDfvprM+gK+0nbisYeb3siWz5EK187ID6N/HJSEcBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MXoAyKcw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uL9Bud1Z;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DAE606A6A4;
	Fri, 11 Dec 2026 00:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90DAE606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MXoAyKcw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uL9Bud1Z
Date: Fri, 11 Dec 2026 00:17:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796948227;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TwC9bvnnyL0Zk7MDfcVfSpy1jbK8BxDsrnPGAqoNAYU=;
	b=MXoAyKcwN6C6hR4H4HaHYCKZfc6pyDXpIrLh2cyAZTAvmvQsxDsuioUD884aN9LPruwixh
	/MuAxHh096QnrzQdJCZCcoBifKOKQzrdYdg2Nimwe7HYvCg8TDjwONnLsgA5Itu+iU326z
	Ox6XOmv+TDrM+uJ81/EtbOAYDPGgGBNJgFusV9eHGlDz3q/Q7ASZjweWgA8E+rQhpYj7Lc
	zt85LiOkJYD8COcopu8gY2z641pMs64mQ/5t4HpIh6m4XWr8pSxJnPGmDCMv0nhOAvYji3
	69cT3/KIc++uXgZbJlfUTUw4BkhBLP1mXbGSEgPlNkf2zMPO0j6QOUWYVJUCdQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796948227;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TwC9bvnnyL0Zk7MDfcVfSpy1jbK8BxDsrnPGAqoNAYU=;
	b=uL9Bud1Zw2uewTEV0LGY8g7BvXt4qehyE6IzETu37804kLYRnPKZTTM4TpKzvRKfHewlwO
	yrLLdvqRZX1P7kBw==
From: "tip-bot2 for Dave Hansen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: x86/tdx] x86/tdx/seamldr: Add a container structure for module images
Cc: Chao Gao <chao.gao@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210135704.43196-2-chao.gao@intel.com>
References: <20261210135704.43196-2-chao.gao@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179694822674.3159326.7047765952119713271.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     b6bcceba6e6dca018c840d65ed1fa59c90506ef6
Gitweb:        https://git.kernel.org/tip/b6bcceba6e6dca018c840d65ed1fa59c905=
06ef6
Author:        Dave Hansen <dave.hansen@linux.intel.com>
AuthorDate:    Thu, 10 Dec 2026 05:56:46 -08:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Thu, 10 Dec 2026 15:59:40 -08:00

x86/tdx/seamldr: Add a container structure for module images

The current TDX module ABI only supports modules which are ~2M in
size.  New modules will be bigger and do not fit in the existing ABI
structure.

Prepare for this by adding a container structure. This currently only
contains only the old ABI structure. It will be expanded with the new
parts of the ABI soon.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Link: https://patch.msgid.link/20261210135704.43196-2-chao.gao@intel.com
---
 arch/x86/virt/vmx/tdx/seamldr.c | 48 ++++++++++++++++++++------------
 1 file changed, 31 insertions(+), 17 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index b1137ca..9c04f1b 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -54,6 +54,15 @@ struct seamldr_params {
 static_assert(sizeof(struct seamldr_params) =3D=3D 4096);
=20
 /*
+ * Linux-defined container for SEAMLDR ABI structures. One of these
+ * structures holds all of the metadata for the P-SEAMLDR to load a
+ * TDX Module. Simplifies allocation during module loading.
+ */
+struct seamldr_alloc {
+	struct seamldr_params	root;
+} __packed;
+
+/*
  * Serialize P-SEAMLDR calls since the hardware only allows a single CPU to
  * interact with P-SEAMLDR simultaneously. Use raw version as the calls can
  * be made with interrupts disabled, where plain spinlocks are prohibited in
@@ -143,23 +152,26 @@ static void populate_pa_list(u64 *pa_list, const u8 *vm=
alloc_addr, u32 vmalloc_l
 	}
 }
=20
-static void populate_seamldr_params(struct seamldr_params *params,
+static void populate_seamldr_params(struct seamldr_alloc *sl_alloc,
 				    const u8 *sig, u32 sig_nr_pages,
 				    const u8 *mod, u32 mod_nr_pages)
 {
-	params->version		=3D 0;
-	params->scenario	=3D SEAMLDR_SCENARIO_UPDATE;
-	params->module_nr_pages	=3D mod_nr_pages;
+	struct seamldr_params *head =3D &sl_alloc->root;
+
+	head->version		=3D 0;
+	head->scenario		=3D SEAMLDR_SCENARIO_UPDATE;
+	head->module_nr_pages	=3D mod_nr_pages;
=20
-	populate_pa_list(params->sigstruct_pages_pa_list, sig, sig_nr_pages);
-	populate_pa_list(params->module_pages_pa_list,	  mod, mod_nr_pages);
+	populate_pa_list(head->sigstruct_pages_pa_list, sig, sig_nr_pages);
+	populate_pa_list(head->module_pages_pa_list,	mod, mod_nr_pages);
 }
=20
 /*
  * @image points to a vmalloc()'d 'struct tdx_image'. Transform
- * it into @params which is the P-SEAMLDR ABI format.
+ * it into @sl_alloc which contains the ->root of the P-SEAMLDR ABI
+ * format.
  */
-static int init_seamldr_params(struct seamldr_params *params,
+static int init_seamldr_params(struct seamldr_alloc *sl_alloc,
 			       const struct tdx_image *image,
 			       u32 image_len)
 {
@@ -194,8 +206,9 @@ static int init_seamldr_params(struct seamldr_params *par=
ams,
 	if (memchr_inv(header->reserved, 0, sizeof(header->reserved)))
 		return -EINVAL;
=20
-	populate_seamldr_params(params, sigstruct_start, header->sigstruct_nr_pages,
-					module_start,    header->module_nr_pages);
+	populate_seamldr_params(sl_alloc,
+				sigstruct_start, header->sigstruct_nr_pages,
+				module_start,    header->module_nr_pages);
 	return 0;
 }
=20
@@ -316,7 +329,7 @@ static int do_seamldr_install_module(void *seamldr_params)
  */
 int seamldr_install_module(const u8 *data, u32 data_len)
 {
-	struct seamldr_params *params;
+	struct seamldr_alloc *sl_alloc;
 	const struct tdx_image *image;
 	int ret;
=20
@@ -329,24 +342,25 @@ int seamldr_install_module(const u8 *data, u32 data_len)
=20
 	image =3D (const struct tdx_image *)data;
=20
-	params =3D kzalloc_obj(*params);
-	if (!params)
+	sl_alloc =3D kzalloc_obj(*sl_alloc);
+	if (!sl_alloc)
 		return -ENOMEM;
=20
-	/* Populate 'params' from 'image'. */
-	ret =3D init_seamldr_params(params, image, data_len);
+	/* Populate the fresh allocation from 'image': */
+	ret =3D init_seamldr_params(sl_alloc, image, data_len);
 	if (ret)
 		goto out;
=20
 	/* Ensure a stable set of online CPUs for the update process. */
 	cpus_read_lock();
 	init_state(&update_ctrl);
-	ret =3D stop_machine_cpuslocked(do_seamldr_install_module, params,
+	ret =3D stop_machine_cpuslocked(do_seamldr_install_module,
+				      &sl_alloc->root,
 				      cpu_online_mask);
 	cpus_read_unlock();
=20
 out:
-	kfree(params);
+	kfree(sl_alloc);
 	return ret;
 }
 EXPORT_SYMBOL_FOR_MODULES(seamldr_install_module, "tdx-host");
