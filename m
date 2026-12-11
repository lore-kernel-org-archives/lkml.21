Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948231;
	b=3lcbH2SP8Zc7GW53ssrhygSP3TWwfzu1tWqlpoASTeOt6bU0akegQ70OOnCwVHl96Y1r
	 SG5q5yo/TnbSV1T7ecltiVNigs8yrkQXDqJaqHozS3ClnkQeUwD4zSpJ3fMSbOy9hltsH
	 X8X8Ju/j7xMo3VvFoVtN2pJoiXCKbe1V5Qi+JyI07XGyGLftBQyxAqpQojqBfHMFsD2ON
	 KeNdishnHwvF5nDRq2l5jZI4FIAskP16uHe1g6wYkGFlLgOmumbMOWqkKRd4jb409Eidr
	 MEaJ720tVID/x6ea8ttuBFadUN8ZB13KlH5DMmCN7i2OWbIGe5i4hHO29Mw15gmTE2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948231;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=JjBIkQB4hkt6FmzUY9eaKByYYhKXtHE/mgbMQBGadHY=;
	b=UXOEILri0YbU6YcDGHOypKSAlRefCw8sT/QCbzH+w3lJ5LsVmjqi9EsuaPY2VrsPiAYY
	 J38r0RfysHCYEExk0Ku5Pn567A/Itt9r2s9kqbY6fDFX3s6uSeyFkaob82F8DUPpx/TDi
	 /aeCZAajnYdKxqy769P7y338FKK+fbO39OX1SRGD56hrwnq9XHO4svN95J+shSLWrPZPd
	 yb5yuwcmDq/KXLaHf52oZVvS1YYMBDgpb4NgkpSy8+cDoFzqcfozqtFyhJ0DXZtQSyo1A
	 qe7a1xYkrRQactEkMr29t5KnFKfOzG2ILCPnLlPgsF4jjzJhvY3tEApcld4tvZ07Ong==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=owJjPH5X;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tAydZjR4;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6711D606A69E;
	Fri, 11 Dec 2026 00:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6711D606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=owJjPH5X;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tAydZjR4
Date: Fri, 11 Dec 2026 00:17:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796948226;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JjBIkQB4hkt6FmzUY9eaKByYYhKXtHE/mgbMQBGadHY=;
	b=owJjPH5XcmBkpxZ/VV7OR3clrDs0RiUCYqnd32WhafAuyY0I2aNb3rUs2Ra/zkkZK2BBem
	BhL30WTdgJYvaLLWV89Vdn268DQRQapUhghHt5dZM9VYhs3xnuztHBKRltpn6UFNDGtY8S
	jY/MxN2sPkvmaQemkliJ58bVfRTSpbK0u+ZlmRzVKIdAY4OhyGxDkzKO42mXWFtVzPBmSV
	c3db4UgITx09y67Npkv/Rr/IQpyGTOc6tQQ/OXUDWE5C0HuqHZDanc7ALfh2kPXqsvzl7q
	VJ7jduGBJ1VLy4bLXXxabwdmAjwl0fLczB8N0RZZAtqX8k3E5McUaO2yzOeTzA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796948226;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JjBIkQB4hkt6FmzUY9eaKByYYhKXtHE/mgbMQBGadHY=;
	b=tAydZjR4aDJZ70xOr22hmyy7dkMxC4KkJw5CNHTRUW2VJ6gPNg5xwVxpnqnGbK1UQtU74i
	5ALTnnlHFlUXizAQ==
From: "tip-bot2 for Dave Hansen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/tdx] x86/tdx/seamldr: Rework structure assertions
Cc: Chao Gao <chao.gao@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210135704.43196-6-chao.gao@intel.com>
References: <20261210135704.43196-6-chao.gao@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179694822599.3159326.5554851586283774926.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     a6243966f772e7debebeb4f069bb416e269bce04
Gitweb:        https://git.kernel.org/tip/a6243966f772e7debebeb4f069bb416e269=
bce04
Author:        Dave Hansen <dave.hansen@linux.intel.com>
AuthorDate:    Thu, 10 Dec 2026 05:56:50 -08:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Thu, 10 Dec 2026 16:03:37 -08:00

x86/tdx/seamldr: Rework structure assertions

Build on the existing size assertion for 'struct seamldr_params'.

Move over to PAGE_SIZE as opposed to open-coding it. Add a similar
assertion for 'struct seamldr_tail_page'. Also assert that the
resulting allocation structure is page-sized.

Group all of the assertions together so their similarity is
obvious.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Link: https://patch.msgid.link/20261210135704.43196-6-chao.gao@intel.com
---
 arch/x86/virt/vmx/tdx/seamldr.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index bb64588..f82fbae 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -61,8 +61,6 @@ struct seamldr_tail_page {
 	u64	next_pa; /* Points to the next tail page. */
 } __packed;
=20
-static_assert(sizeof(struct seamldr_params) =3D=3D 4096);
-
 /*
  * Linux-defined container for SEAMLDR ABI structures. One of these
  * structures holds all of the metadata for the P-SEAMLDR to load a
@@ -73,6 +71,10 @@ struct seamldr_alloc {
 	struct seamldr_tail_page tail_pages[SEAMLDR_ALLOC_TAIL_PAGES];
 } __packed;
=20
+static_assert(sizeof(struct seamldr_params)	=3D=3D PAGE_SIZE);
+static_assert(sizeof(struct seamldr_tail_page)	=3D=3D PAGE_SIZE);
+static_assert(PAGE_ALIGNED(sizeof(struct seamldr_alloc)));
+
 /*
  * How many pages can a single 'struct seamldr_alloc' reference?
  * This limits the largest loadable TDX module. It is a hard limit
