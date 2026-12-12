Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061584;
	b=Nktl2AZIJGAig7lQM55IxNfQQLnFGoHXVSJAnqnICVRRZymjBG5aLyg1Ak3IY40JEWmk
	 yNehOUUOFiwBOZ1pwDs2Yhe+uU+YJKWXygVU+yTxZaH2/7CY1ygb1yw2EFGiKcKkSJMGD
	 rqQGQNh+AWK7NUN+jUK/T8RUvveiUegKjuZ2FFnhGQIC+eMCYEZqj3BCGIxGOFVyFL8pv
	 k36GxpodwkvlKQsL0irwNxzq7p+9OJCD0XW5ATwi1cXKsOe5LgKowD9kn1dhZgM/azW0/
	 x099S48k3duYmQ+hBSSOvFLXU17fkBfrBNE3DauWEx8s0BL9NsxvFTYf1H3LypoaAmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061584;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=r5x8rSrGPjqEYEw3Mnhjw3DUCu7gnQ9Luw4RrKbOEF0=;
	b=1sE4jgpl81q8s66tifWREwofyeIEcztAA3FWao+xM01XmA+oxQ+Q4iBmm4XuVxsYqOW7
	 3N5V3LMwXBejpu+u/JD4rxyR3Zcg6Zq+mdUfzGS8unUrLBjpEigwJ86oiYxLjIAUX8BCl
	 ly1wSm4vxDNuqP8ME5m3fyP0qQre+DTR6qJfBoabtw+kmkFa+L+J3v4r2ltpd0Xcaul0D
	 Rdb5MCowt6Zyp9IAqGXfSRvrUp0VtEZYONEg8pGPKKNv1Z6NErQBlkVY8L+vW9XkE+QvG
	 ulRSkXHiB6Uk3ndN8oZGafrokvZjqj8VRrDaitfnzFubJLA0EfPyK26SPTrPpoCMH5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nlobdxxb;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02B2606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C02B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nlobdxxb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=r5
	x8rSrGPjqEYEw3Mnhjw3DUCu7gnQ9Luw4RrKbOEF0=; b=nlobdxxb7be79RX9uM
	LzZG0KRGVWLefsUO0DFGqlvOkL8CU9iXtoARp11wPjQvgxOk4gAoiyBfZEylDJfI
	VHG25BaRLmMdwIjDNt7Hjeq3ir9+KjR0IPgT8W0d6bgw+c2hypxLy5gFUnZ0QagB
	wN1XIhA78efN29/QEgf1jgdxQ=
Received: from DESKTOP-0QKAPUH.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnj9Gw+xxr0i0KPQ--.12254S2;
	Sat, 12 Dec 2026 15:46:01 +0800 (CST)
From: ZiYue Luo <yyymoon3@163.com>
To: mamin506@gmail.com,
	lizhi.hou@amd.com,
	ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Ziyue Luo <yyymoon3@163.com>
Subject: [PATCH 0/2] accel/amdxdna: Fix locking issues in amdxdna_cbuf
Date: Sat, 12 Dec 2026 15:45:46 +0800
Message-ID: <20261212074548.176094-1-yyymoon3@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wDnj9Gw+xxr0i0KPQ--.12254S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKr15AF1UJr1xur4ktr1DJrb_yoWDZwc_u3
	4rW34xG34Utr4fWF43ZrnYg3sIkFW2gr1kWa4q9Fy7Z34fAF4Yqas3uFWkXw10vF4xJFW7
	XFyDtr4fJasrCjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRtlksUUUUUU==
X-CM-SenderInfo: 5111z0trqtqiywtou0bp/xtbC9hkPMWsc+7ksywAA3D

From: Ziyue Luo <yyymoon3@163.com>

This series fixes two locking issues in the carveout buffer allocator in
drivers/accel/amdxdna/amdxdna_cbuf.c:

1. Use dma_buf_vmap_unlocked() and dma_buf_vunmap_unlocked() in
   amdxdna_cbuf_clear() so dbuf->resv is properly locked before calling
   dma_buf_vmap()/dma_buf_vunmap().
2. Hold carveout->lock around drm_mm_remove_node() in the remove_node
   error path of amdxdna_get_cbuf().

Note: These issues were identified during an AI-assisted static code
audit. The full call chains and preconditions were manually traced and
verified against drm-misc-fixes and torvalds/linux. Both patches were
compile-tested on x86_64 with W=1 and checked with Sparse (C=2); no
hardware runtime testing was performed.

Ziyue Luo (2):
  accel/amdxdna: Use unlocked dma-buf vmap in amdxdna_cbuf_clear()
  accel/amdxdna: Hold carveout->lock in amdxdna_get_cbuf() error path

 drivers/accel/amdxdna/amdxdna_cbuf.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

-- 
2.53.0

