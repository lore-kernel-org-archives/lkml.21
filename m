Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344518;
	b=5m3O5bTFKImHoumIQGbskr2Fmz6TWh+auKhGYiHT3duoY01/nE2E55pgFEx/f1Pu1jkL
	 LZVOhAdPnJzNo0eTh8Vsv+awlKvWqqSWVjyn9EZ5F7Ao2G88UgATdxIsfjg7U06lx6Cxa
	 VqiKE2tGk7CtDRuu2tmMosiH+ARAkjBUSuXFzKj11Qrmt5I5UsgFLFZ8FkqMpF5SNoQTu
	 kzMnmOYlrHG3eHJ1eG4iTTNXDFTn/6G88uum0vIleK47mPLhIUzcNPqKAN9LcS/NiGviB
	 IrHhEZLOy+IT9QNRHpauIABbwAxHZHvGHJJqzkMiCIpw4DFVX5ePwWM9iHo71ygXCPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344518;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uQZTiI/H0zZ6jHOaHv197ndM/avExgyXrmDEA9TRPQ0=;
	b=WU9trOvzlH9eS4V4VjQnP1lRyrESy94nAFLpFhF+wZba80W/VSaBIHQMQE1PsYZQP0Qc
	 TeDzEkkKIsc/ihMEkXP4KUwo8diPe3PG7VE6wNxqTanqWjzmyesyguXcs8mW3fLSVMV/W
	 Mo9p31wN9s9mAK1YxGYHWdDHfi73FXNy+RYwKQw694DIlIXppty4tW0PQzWFmYKrTmFhh
	 vQA2E2Xn6qhCPTk+FVRnA86iY47dif2Ya4w52j2XnU7KBbvWxPlun8p7fAk5EElDfzKKg
	 ATgOZfIYBsTNHJjYo0Tja1MtXCRvkFzJo3fBkS8sVdsV7zFsBLQi+scTBl8w9cSxP0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="T5/dYZ/p";
	arc=none smtp.remote-ip=91.218.175.65
Received: from mta0.migadu.com (out-65.mta0.migadu.com [91.218.175.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59394606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59394606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T5/dYZ/p
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=B7wLLVhFKoxVkaN/aUepcOz0RA7x+SvhVBibnJOOXXk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344515; v=1; x=1797949315;
 b=T5/dYZ/pKkjbkJ5h4I+V5ZXUX2odnfUKreUBR916wm0yEi94j9jtVXRSWUoCW70dClIMUbFo
 xA36E2O2c4tTfWV9LICovt/iMF3y37B5u7AdWM80V0przAGxJ0mjtFJIQZcxI3G+aDWnQrJXYvS
 tYj28Xdmm/98rpvdTorAfPYU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 46949177f848eac1;
	Tue, 15 Dec 2026 14:21:55 +0000
X-Mizu-Trace-ID: 46949177f848eac1
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	jpoimboe@kernel.org,
	peterz@infradead.org,
	jikos@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: kernel@xen0n.name,
	puranjay@kernel.org,
	rostedt@goodmis.org,
	ardb@kernel.org,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	yangtiezhu@loongson.cn,
	jiaxun.yang@flygoat.com,
	wangrui@loongson.cn,
	liukexin@kylinos.cn,
	guodongtai@kylinos.cn,
	xry111@xry111.site,
	wangyuli@aosc.io,
	loongarch@lists.linux.dev,
	live-patching@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 15/19] LoongArch: Fix EFI linking with -fdata-sections
Date: Tue, 15 Dec 2026 06:19:12 -0800
Message-ID: <20261215141916.16384-16-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215141916.16384-1-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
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

From: George Guo <guodongtai@kylinos.cn>

When building with -fdata-sections, the .init.bss section gets split
up into a bunch of .init.bss.<var> sections.  Make sure they get linked
into .init.bss.

Co-developed-by: Kexin Liu <liukexin@kylinos.cn>
Signed-off-by: Kexin Liu <liukexin@kylinos.cn>
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 arch/loongarch/kernel/vmlinux.lds.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/loongarch/kernel/vmlinux.lds.S b/arch/loongarch/kernel/vmlinux.lds.S
index ce097e25881f..6ce88233e190 100644
--- a/arch/loongarch/kernel/vmlinux.lds.S
+++ b/arch/loongarch/kernel/vmlinux.lds.S
@@ -96,7 +96,7 @@ SECTIONS
 #endif
 
 	.init.bss : {
-		*(.init.bss)
+		*(.init.bss .init.bss.*)	/* from the EFI stub */
 	}
 	. = ALIGN(PECOFF_SEGMENT_ALIGN);
 	__initdata_end = .;
-- 
2.53.0

