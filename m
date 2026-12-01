Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116100;
	b=4X8HJaA2HcURqiDORVW6xfdpWNcwH0dlckwNo8zuBywrBqMkcUaMSLgokXKjvmMY8067
	 hPh/WGe3UtP1SeYRuHClFPLs6qf5lH3OCDJ8ZqVQBVyWX/RQqTNdeZlD+pk1LP7lGdFdd
	 i4rZad+r9RoQXy+hB94Nyi7Awuxr+4lXj11pDm3tbo1+zuZBOj5fVgjqlvroje1d8bokc
	 PQcapwf57BzGee9XaHfl8OSDitkWRzY9p/u5Es9hfWV57dQI6h/7XMFrfWR8HcIYn/Ysi
	 5FTkKpyAmHWbZeLqQj6zerj9MRx5izxCA3M8LUQD71rKY6nxHcn2vZKMorW8ssHVHsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QdX/WHRA686zWNTCQvEbQQwp6AnCwQBWXb7XUldFIME=;
	b=ZzSpy14usRvgz7ZEK/T2bEoDncFR7lYJMEDUP3MAS6uWuR6gjfK7+ZGszk4OFWEMiTdC
	 s31AbRhyOCUPPcFIIWi0jdIjn+3wbYgM9qEJxwAQ/uSOzTqLBt1zdDmPAtLKgFZz8tfLz
	 iGnuEqHv+xhoP2cvEsrXLLaRNwM/BFaI/yIJcsZiH1TEpXuPTIV2u9ljP2pnWbc1ZMyQQ
	 dms6hdaWjU86ageJWlvFePRHDouzO+YAZEnKP7SttRPIZJMydd3BYvKmJCLmrTBAyxEPb
	 OZlEYuijUKVE2kfgr6JkNAnYH0pMwrZXVWK7bJMP7a6uRmFFRU0i028nzy2vX8IOPAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="McOGh/Q5";
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8319A606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8319A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=McOGh/Q5
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b2f59de176so8094575b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116097; x=1796720897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QdX/WHRA686zWNTCQvEbQQwp6AnCwQBWXb7XUldFIME=;
        b=McOGh/Q5CIoE31JjGubM7XMul3wdQZwAYMflWDIeU7YQh9ccNRZHR7vR9hwC7IcxY6
         yVjsq+MtEyeExbi2caBCCvPmo2eRPH0mStMYVSzHfTvv5ZY70rNX2qrhNXgEV3shuWr7
         Z3rHMsGMR2uXgZ5V9ANNn9GukEkU8OXvmsqnNYuQ3rQd64pQzustyAbMUwGOZEVKJDe3
         7hS9xnTa5S04gD6LgoVpdubLk2TgG2rmLE/2cANHYxYbm3YgobEYr0OycTC7PooeNOlh
         Bt0cFRXd2wiFLTc9O6sPJH0/SuFOV9s7RbHBEt9cK80OXU7Ofpz3P3Y7G/On5rFiRXf/
         tjYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116097; x=1796720897;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QdX/WHRA686zWNTCQvEbQQwp6AnCwQBWXb7XUldFIME=;
        b=FhS6kJ5od5Ynwu1DYdW9Y9PPvRMUmDUTINBqUa1k66Cjg8w/9fJPsDGlSzAtrvoAKN
         VazICofc5ryMyLNq6RvJECsiY2OfdKhsfT0CKDHQyHeOPsiYyuLh5CZLB0f0Au3K78LE
         Jp+2AZ+ixCzfRGEc76sMYDWKtmiCEMdRyeQuzc+jh0Fr/Tu2uoOGy9bcdhDwPg43vAqx
         csAZ4Ugn2NWXQ97h1CmCcct50jDLfxypJgMjFNA/H1AxeZXBUEC9M1doWqCWexu0LYo3
         H/BFyGc2filKwl8GCmx3chzH8rCywtoLQMaYA/FYmn2fKFyAK8DPqRt7CHJiOmOWT/LN
         rkQw==
X-Forwarded-Encrypted: i=1; AL+hErGB9w9+pWmtF7Hp7BrAh/lWgQseC89Ydaqbzu5j6DwNlLU7xLWbhbg98PazNBKd+6cMI6sCGA6v92IxRRY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mmjB8UsCHlr/WECCSGBgM4oBgNcX3so4BUmJVX6w7AXV4xfVk
	cFh9b0z+u/rXL7vEPpzdXElu293Ddka2BgUPfu9TVfGM8bLVTK1gY0B+
X-Gm-Gg: AZFdTZe8rWEVv+URe0BYzDgE+wEt0OW0WRvookPVLjZ3Wx0BHXGt7JJ6bMZgEIhsHQY
	QfgZ0tYCwXeLMpqNbwkLdoAhVLoI9nOmvfjq0P0b+dGG3oaGLJF+GoMFx+aHBf2mOVbYvsPQQhd
	6uJBQx+kO4GVe2bd2q/rctpo1oxCiuSR4QHYyT27YLw9JnXelAqytQIt3C/mwnJuUartFcf+nV9
	M9GCksIgCKBP3hc5WK73IgVIUcl0sYRwVN7+lP9HUfxIFtpN+PuYGmdhd2xigF5kotC6L4dRppg
	SV54E4YewnJCQV5a7ApZo1NN1WwGwKkxlzMOIElb54WZQUDOCgogEPEc+oHw4cM3gYaAYsVDznW
	mLOPN4dGfjgedMrMuN9jpLDR1k+HD7RRZTTp6PtHiLdcKsbmfW+rg7FNr92Ejul8vdqIMe2rc9h
	htn5e9mB2uLdocF+d3DdQ3njoY4lo4XbMPqCjlieRLXRCeQ05pgAJbPM4864ARYa6Usy7hTak1f
	7axDDRLZ/1hJEBNQpYQJeZSVA/N8esnF3Wq11H6PqoiWCbwu5gknGgVvv997GxdCm6/zMoNadx4
	JE21c2exGnqwvoByv9s6RDZnrnXjOUkHMDx7okgeI3mYv3SBlQ==
X-Received: by 2002:aa7:9306:0:b0:8a0:6a3a:f853 with SMTP id d2e1a72fcca58-8c87d51b7damr37042747b3a.58.1796116096691;
        Tue, 01 Dec 2026 01:08:16 -0800 (PST)
Received: from fedora.tailc1fb0a.ts.net ([172.219.65.15])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343fe6csm19798101b3a.37.2026.12.01.01.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:08:16 -0800 (PST)
From: Artem Novak <artem122novak@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: kbusch@kernel.org,
	axboe@kernel.dk,
	hch@lst.de,
	sagi@grimberg.me,
	linux-kernel@vger.kernel.org,
	Artem Novak <artem122novak@gmail.com>
Subject: [PATCH] nvme-pci: add missing newline to pci-dmabuf.h
Date: Tue,  1 Dec 2026 03:08:12 -0600
Message-ID: <20261201090812.23236-1-artem122novak@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Ensure the header file ends with a newline, as required by
the kernel's source code formatting conventions.

Signed-off-by: Artem Novak <artem122novak@gmail.com>
---
 drivers/nvme/host/pci-dmabuf.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pci-dmabuf.h b/drivers/nvme/host/pci-dmabuf.h
index b3c9fd485878..978bbc019af0 100644
--- a/drivers/nvme/host/pci-dmabuf.h
+++ b/drivers/nvme/host/pci-dmabuf.h
@@ -72,4 +72,4 @@ static inline void nvme_init_buf_list(struct nvme_dma_buf_list *buf_list)
 }
 
 
-#endif /* _NVME_PCI_DMABUF_H */
\ No newline at end of file
+#endif /* _NVME_PCI_DMABUF_H */
-- 
2.56.1

