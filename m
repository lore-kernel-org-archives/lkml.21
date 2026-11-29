Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942597;
	b=gwsDOhKfO5gpC9oBAqh1uif+n19XUQuOEkpr1lns/I2zlGQxuqjBJhe1pdA1jK4/gnGL
	 ZmCusRHEgovf2PfXaHOxpxbn4/XkLxfoTJw/hZ15K//8xqLOp5t+1wzM2kxChAWzDdALa
	 U2Boo+l7ojn7zT5j9Gj7N8YsLFrG41GJeDuWTtz9gdh02fyRD2FHyWEu0gAL0gK/no3k+
	 VAkn7MO01wRDu/RNoQ2WHrJMTTMMru8Vjo8kjereCV88mfv/ot6JSemG7NZNo8TXUq8R9
	 Pk6K2cm96BFZGQszathUOVqtmrw21uwaItjvZoWzX9l/rwrtX/gvM+s6bN2GEZ5B6AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Po2TcY++VHKT6FW0gPaPV/6YNnTfbX+nFHcfXzSD4pg=;
	b=vOrkLHHBlUwFhlmgO43nkAHagoHO6ZC+S7dfVWYmRos3jM0ljpraaaQ7sTDxfQioEACN
	 NnKsJ2UQZ8NmRW6vqezwAbElaAWhHz59ypv9fQt50TCtEemfpIqMz0cZs58hJ3d/4oIzy
	 5TS0E1hVPlJ/Qw4vBZTmYVWZ1r/PT1HWDzUI3Qj2wuWskcu9bzl4mtH5M5uxYL43KU8mw
	 702Y4SfNeNCbvA4D/l9aY3RIxzt8YPKhbTaUQNZ7dXCxIH19jxdDXWSIuDfO+Br71FmKw
	 vUBzTRog5O2G3IfUj9b96zC2QZtT1yoclU17VNfCMqjtgOzqCAwW9sdN8sqyxDpQR9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFBfmKDn;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B381606A69A
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B381606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFBfmKDn
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2e9ae391a05so64012555ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795942596; x=1796547396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Po2TcY++VHKT6FW0gPaPV/6YNnTfbX+nFHcfXzSD4pg=;
        b=nFBfmKDn9oyz4kJQvQYTYjKvlpiS1ClytshG6ccn7oHC0m5g7YDJ85G6sPWicVOZPZ
         nDN2+xl+Ez+GGVU7lK/RO++3plDT+Z2wrtxbmgwlxlNf9NUIr22Wira91xnoH8QbFKMV
         61AjxCiHOHORErE3VgMbIAjx6JmVD19gyI+i2uQicNlQwJNQV3Rz7yNwe8MylZlsY+z+
         PVKGZ7BoFowo/cx2lHGu6IdS9wCIcCPbWj16xqcTV1gXHT8ichaV3+Ko6cKMkxdzuwkJ
         rJTDMUzssoo7H6YGdMnqHATtM5YBJziTVMFkrSURVE57wyfBPCq+YwTslDA7sNt3RtFP
         Ivbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942596; x=1796547396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Po2TcY++VHKT6FW0gPaPV/6YNnTfbX+nFHcfXzSD4pg=;
        b=GC8NDwqsHXAfbiUPYH3SQfyEYKOsYI9waTN2Yf776YHp0tP2aIPslqi1XYTm7VXMdc
         NCf4BQNPugSXNh2ed409yMofBSfMgF+6cisJbc5OBXPB/s2YaHOcvLHAnWr/TwpKNJFt
         orm56C+LCkqzIZAXL5FvCjib8qAMJ4c86d/vok/FxJ8waL7uBIQIxKeSOVjyzzVE7KiZ
         0yPMrpN1knrk1BzFu8hFmCVSs0+OSa3PhHwX3Ov6JWtGwzNUOnMg6cTVqXqEFHjS8h47
         s9LukGVmEgEGTpVEhKS6zJrKFCt1bFuqdGQVjZWioWEMvI32bnvpPpD+pxTFkHhB5LSL
         r7LA==
X-Forwarded-Encrypted: i=1; AL+hErGsVoYUQTgTx9qFX2ZHQZlJ5MCRZVCXwXuiQ85eLifGO1llNACVgQJbd8t1AwQ380OJP9o+pBmmBj9qMNA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oU2r7cs/1tfgJFQOcjwwXUmlm2dl/cAqrNuZwLXy9ebNeh4IA
	0h6PeCax++nLWHmcwh+g6BTdobiBrmMLi146CRT+f0DaVlT4nlkcXzJQ
X-Gm-Gg: AZFdTZcUB4I2+iH7Zphhh3YWyBZgqiRNE5OKD0m/RWyD8bPj0QSd/BIjVeIdZp7wULw
	/0S94injLXGoQkoJjN8she1UoXI4wPYGh3kYcnp0WWmfQnfGPJ9A0DrvnDD27bkTGxruJCqZ18Y
	BGrIKJ+zB/YMp0728N/lrXxr/z8InN3R2G+1QDBuIeATpcO/OA/jLXsACVXCEj0IX6/asSrGCm0
	cfZZAABUNohqa/PNkjGrPg0MyBRr9UOm0dFuuLRMujtqxXXzlTkbwRXEZupoJBkh0T55Vigl68h
	pzCPpNxXKDqpMrbaHfDTRm9ZjVD53WNt7rV6y6IaeIXnsZy8erl/6s+eXaouiMgYgaBPPRpRIE0
	nT64kU1dKfWWxJ1JjBSKd+W6nN+2FlQTg3ktfHoSnIDczVOQKYRpdT0jH+1We4P/iKgFfyQngpp
	T4z4hgm4Tr37jZk8wxkscNqQhUe6RoTZIhx0U0TjCSPU6o4aFZmXpdgoTcQi35OChy4y6odRKOI
	WqSCG/ORPJzDIJvJgS0oa/4LDwj1OSN03nFFv7EFxMu8M3VszKo1pcvnCXpfXM+gcjy131E3as6
	ZSi8gFGAd4pWyBKZPfYNHhN8CYvYtkmsTwWXq0W4sckCkKwc/LNZPtto1btqiqKQetg4yAO1PHH
	0fyxH0Kz9p7SZwrOIVeDP3i6gFqF7tJPfcBZkP+8wU2ecAxRsMvPIqSmboNkxQQoYHkhCi5TVLr
	GkJqji
X-Received: by 2002:a17:902:ce8f:b0:2f0:ea79:1280 with SMTP id d9443c01a7336-2f0ea791333mr85865305ad.41.1795942596421;
        Sun, 29 Nov 2026 00:56:36 -0800 (PST)
Received: from localhost.localdomain ([2601:1c2:4100:453:29cf:2f71:51d4:4a57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c2091sm144767735ad.20.2026.11.29.00.56.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 00:56:36 -0800 (PST)
From: Jack Wallner <jackwallner@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ajit Khaparde <ajit.khaparde@broadcom.com>,
	Sriharsha Basavapatna <sriharsha.basavapatna@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: [PATCH 4/8] be2net: Use ALIGN() on a DMA address
Date: Sun, 29 Nov 2026 00:56:06 -0800
Message-ID: <20261129085612.22266-5-jackwallner@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129085612.22266-1-jackwallner@gmail.com>
References: <20261129085612.22266-1-jackwallner@gmail.com>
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

PTR_ALIGN() is meant for pointers. be_drv_init() passes it the DMA
address of the mailbox, a dma_addr_t. That compiles because PTR_ALIGN()
casts its argument to unsigned long and back.

A later patch in this series makes PTR_ALIGN() do pointer arithmetic on
its argument so that the compiler can keep track of the object size.
With that change this line gets -Wint-to-pointer-cast and
-Wpointer-to-int-cast warnings on 32-bit kernels with a 64-bit
dma_addr_t (x86 with PAE, for example). I confirmed that with an i386
allmodconfig build.

Use ALIGN(), which works in the type of its argument. There is no change
on 64-bit kernels. On a 32-bit kernel with a 64-bit dma_addr_t the old
form would drop the upper 32 bits of the address. I have not seen that
happen and did not try to trigger it: this is a cleanup and a
prerequisite for the PTR_ALIGN() change, not a fix for a reported
problem.

Compile tested only, including i386 allmodconfig, which has a 64-bit
dma_addr_t.

The change and this changelog were written by an AI coding assistant
(Claude, run in Claude Code) at my direction. See the cover letter for
how it was used and tested.

Signed-off-by: Jack Wallner <jackwallner@gmail.com>
---
 drivers/net/ethernet/emulex/benet/be_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/emulex/benet/be_main.c b/drivers/net/ethernet/emulex/benet/be_main.c
index ac09fd3a4..b2544de63 100644
--- a/drivers/net/ethernet/emulex/benet/be_main.c
+++ b/drivers/net/ethernet/emulex/benet/be_main.c
@@ -5639,7 +5639,7 @@ static int be_drv_init(struct be_adapter *adapter)
 
 	mbox_mem_align->size = sizeof(struct be_mcc_mailbox);
 	mbox_mem_align->va = PTR_ALIGN(mbox_mem_alloc->va, 16);
-	mbox_mem_align->dma = PTR_ALIGN(mbox_mem_alloc->dma, 16);
+	mbox_mem_align->dma = ALIGN(mbox_mem_alloc->dma, 16);
 
 	rx_filter->size = sizeof(struct be_cmd_req_rx_filter);
 	rx_filter->va = dma_alloc_coherent(dev, rx_filter->size,
-- 
2.43.0

