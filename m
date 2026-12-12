Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062485;
	b=Z37oWwwW6smPFhVXMXc2VFkdlNZL2pPFy0ApbWEMKE23KgYu5KQO/3izAMckygt/7MzW
	 QmfAF4zP5GWDGcqXmykloEVwUbw656A0HPK8NmdBLex8hhqRFIdHziGasC0pvNty1/Lzg
	 A4rFmb+H1jaAV2aZemK01KlYJJw4If9Cy+e6Jd5ZCbDIuB/R4R36Z5SU3SsK+orJyMsEl
	 mi5YpHChfa9tTYqMz8WGiVmSw2pd4pNFe+7BRamz1h9D7nVMc0sj7INzUNcCqKcwvNVuw
	 HQzBX2YEPOTMg6iWOoFOlq77wqG7yIHF3JrVEeh0D3JFfrhDkG1Jx1A+yyeL3OrOLYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062485;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/MIqqKFAlhimN6y21VetMMW4c2VLSgHbyOZXLpfL4SQ=;
	b=iPNcNcHs5duD3xE+qNzKdm37Y0CcTEKuVRyWkLDdwKYZPVtBiD2ULT5fqGldeF6KVN1i
	 qcGJkvAGgaGKQQ/lVTQ/0ttv3LXHzq/BvQBuZMLmzwGJ1j35Sq5iKNOXMzbHJXswq9gAn
	 7dNgImdtAyjit24W889zeOm8Q8X9Jm6GJK3Gh3qmQW7dcNMFaNP0iOFzJn8CtsXQPolhQ
	 AeBiYc/XfJNHuarKrk8B/plKCBkJyEU4AwPp4pn+OvSe9zyuNGofLEv63BFquHITiUisQ
	 vZWZbiIxDvBVpzxA9e+uPsU30nb3LjkPALy8nz4zxvq1Pg2yXh3TTHPdnmQcsBZ/AaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=UAc1HDkP;
	arc=none smtp.remote-ip=220.197.32.18
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F22606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=UAc1HDkP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/M
	IqqKFAlhimN6y21VetMMW4c2VLSgHbyOZXLpfL4SQ=; b=UAc1HDkP2WtaQvWqFN
	PSu5tXMuNgz0PAY0Ncjj5kXzLYJ6lgA/90L+3dcs4qirTAAArln7RqXlP3KpJjpc
	xJ1X/92thSWlP2VcGzulb7LOa7Zt/63BtuicNY+xI+FZsEgeQpb96fgsXbDeLXa3
	J4Kz4R23mERjVM5ffExyILHro=
Received: from deepin (unknown [])
	by gzsmtp1 (Coremail) with UTF8SMTPA id Mc8vCgDHr4QE_xxrfiimCA--.61179S2;
	Sat, 12 Dec 2026 16:00:05 +0800 (CST)
From: Ziran Zhang <zhangcoder@yeah.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Nilay Shroff <nilay@linux.ibm.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jordan R Abrahams-Whitehead <ajordanr@google.com>,
	Marco Elver <elver@google.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	linux-kernel@vger.kernel.org,
	Ziran Zhang <zhangcoder@yeah.net>
Subject: [PATCH] list: make list_count_nodes() take a const head
Date: Sat, 12 Dec 2026 15:59:55 +0800
Message-ID: <20261212075956.12809-1-zhangcoder@yeah.net>
X-Mailer: git-send-email 2.51.0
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
X-CM-TRANSID:Mc8vCgDHr4QE_xxrfiimCA--.61179S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xw4UGw1rCw17AFy8KF45Jrb_yoWkWrg_C3
	4rXr17Cr48ArsY9w10gF929F1rtw17JFykZr1IvFWUA34DGan09an5GF1DAw1DWrnrZr98
	G3Z5GrWvkrnrWjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: x2kd0wpfrgv2o61htxgoqh3/1tbiOQXio2sc-wWnCQAA3e

list_count_nodes() never modifies the head it traverses,
so make the head argument const.

No functional change.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Ziran Zhang <zhangcoder@yeah.net>
---
Resend with collected review tags.
Link: https://lore.kernel.org/all/axp2nUfxyDcSpIIh@ashevche-desk.local/
Link: https://lore.kernel.org/all/771a9a6f-6404-4f7c-bec5-84a711009247@linux.ibm.com/

 include/linux/list.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/list.h b/include/linux/list.h
index e3753695e..8448d34b6 100644
--- a/include/linux/list.h
+++ b/include/linux/list.h
@@ -805,7 +805,7 @@ static inline void list_splice_tail_init(struct list_head *list,
  * list_count_nodes - count nodes in the list
  * @head:	the head for your list.
  */
-static inline size_t list_count_nodes(struct list_head *head)
+static inline size_t list_count_nodes(const struct list_head *head)
 {
 	struct list_head *pos;
 	size_t count = 0;
-- 
2.51.0

