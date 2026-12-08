Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753871;
	b=xZoK/JmM+QiyriyfWDcmu7typG55WnbeF9UmJA21Xp4u7MCEuWziDnoMd1Rv5ERm7vyz
	 mYmwZDTiSbCemFXb3G38No4V00mb9qMz4w72hZeiS2e4yDnBedfi5npL6VS0I7in/dwrf
	 mxsZjnlcskjfJUvZVu2LOf+vr0gIqXO7Rq+kpfSmz/w6pMU3iBoBED+hhrwNc9xnZ3ych
	 wCY3QG2Yxv6bmYhnFF7tmoFwywEK2n8eP4OTsqvpi8lGX18avCzkYFIWI5AdbE617RGgR
	 BF5Ut+CSRdsY086cyZKerrsX+rhw/Io07sQxcBNEdw6LGPUInfw70JY1svTd+DGtVZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HPoCmXHQECaoYrdJInMvTbSYjKzK0itRNjusXskPVgw=;
	b=rldwWf25iDKqbXw3CEl2mi6DiD353F80g9wRBM71C7C4JEA6vevwwOmdLZpF4njp5dVy
	 uFvOFV3UEG758KMOvpSxcPmv2qqvObeDfcCRMNVhAFHsKfP1XcMxHPrhKMCP3RjnHUFYp
	 nbPthDJtxUaItg6rIttTz/nDqfONVYH7O/jLp4WCuTTvRBHgEyUHNIREolxkm+8dLmBEC
	 BEwXnhC6UYRtCZ32LJIDEK2rtWPtYXzuDBsZ6PrzCex/qWIdDCrZdy94L5ZWkBZ1hnciB
	 8HMVJ6mrLWzhaiC3sUobaaLLLm10eGXokyUVDmtzFaIqXMDDxcrh/no8BNpfAzAavpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNnOmcXH;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32ECE606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32ECE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNnOmcXH
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so98051b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753870; x=1797358670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HPoCmXHQECaoYrdJInMvTbSYjKzK0itRNjusXskPVgw=;
        b=oNnOmcXHMqSrrjKwwJfj2tGEw+46J0u5iRzwzgV+d4/+UR8mGXn+XjVhytjJT/ZjrN
         /Q2o+2KNgDHCsH7F89B5AntoYCbST8TMHLDhHxbYQnzupNvgo0OUxFv/fwC8YtbAJHMm
         Yao5ckpu/VivuRaG/QMoh25oaQYsly611kBc4mJClw9+W147dO1L0nCPcxNo+9dGGw4c
         noAOuXsKwJj27HyDeIN9ma33puZ45uB8tBlUj09w40Joo4JKh4uOa5w24kCEDgMbDEBa
         hveEab9PFkx+iVVEbLMurkcgaxQTmcg3NAdiWQzxl9rD4S9TeYgKw8ImkGb4cfdwHM4H
         1m6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753870; x=1797358670;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HPoCmXHQECaoYrdJInMvTbSYjKzK0itRNjusXskPVgw=;
        b=zOEUf37He8g87+NpIdRCSNnSw/RTZOKDAv5yux1JhnHftFVZNeZQYV+vStKEbemS+z
         n85yEFIhhObbRHnJhzF9/yuv7zgxoh1TkokoTFi8AqtNkVtjKtSPNa4Ch4ztCdpmdsD6
         OJdLt0t6Bx26IkJ3YOJ2C+r39mDwSNq4zyomJi9RrcGEUJANtVmDBnI9J+B1k0esyhWy
         HuhLEsFdjLjLlZKOE04aCoaGXOTKG/GS/XqvgmmlL6GlcJzXLQvhkIv5/rmLXRViVtlp
         W6Oi7WgOLyagqREaDJ3l16mn73FuoJleUF0PJZuEq13rUlA09uASEjkZZwdD3KoaYoZE
         LkLg==
X-Forwarded-Encrypted: i=1; AL+hErENS1qTdcpp/CVJrMSa2a4XQ7+HWN+xw7+5mgQ8oeJTOkzffQ5bchs5juAaY3hcqoxaAQwZmiORdjah+0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpIB30KaF5gTw+woXAqFjb9Cis3eWvxeSCPLwBMRrascoIprEK
	BLxQ5cWafinxnTxI9Bz38zHJE/eUBkpz2DByaHIUNOd7cEDIUiDDL60G
X-Gm-Gg: AZFdTZf20RnyO4+d3PMBUa+RqYgzsFaY/kx/6otU4NMHyNXxzx9UvBObUQamRBeovw7
	RfNRaEi+kxJh8lGndaxA/yvzO6Z+Pqge9uoleAJ2VNnBPSJSsELdyX7wl+TmebvTA9U7g/aaYIB
	cL90tPL0Aeip33pY4+ICSZckjLcHc9vEMGDS4PSymeR6B1n46hmWVhK34yvySitPUVyGt0icCQS
	/ws9eI54O1sjCWoaEkVeIiclFxyil307Bwht6EjB3RGwX+bVrcKwVYrYQn9YCwFNvPexS9ZguSY
	/pumEk6opmUqMKEauvC/J3a/X72evhh50RnQN8MQ/EFzkNfwdANRF3CYq/neNoCmi4J6xCRPslM
	fX6wFuqPWL8djA6kRxFCo6yqzu/LxJV26DdIqqz1qeB37jzTmdrImo20RZ1JTf/MDEXkKMY3icq
	Vgd3rcK+flj42AVftr85rxfpJqxfj2zlIaUMeNw4htXFMP9s/oskNRuMPv6iPJ0/oRVOd4gZEwC
	8cT6Odh9xbPiF1SUiga6uKHPpbzieCbmEZt0+9Nef2Iwb/MC8HejoRQwxxSFqf0mMuZJSF7FS81
	oTn7L2h0MilQkN6BqLr0jSH+cdw2i98OE+uDAFgPeB2/tU2P39PxZd962pOQOa5NGnplSQ==
X-Received: by 2002:a17:90b:2e51:b0:3b1:2810:dfd6 with SMTP id 98e67ed59e1d1-3b86f513db2mr401464a91.64.1796753870259;
        Tue, 08 Dec 2026 10:17:50 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd047b1sm5581026a91.2.2026.12.08.10.17.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 10:17:49 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Johan Hedberg <johan.hedberg@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Bluetooth: Fix BR/EDR link key PIN length handling
Date: Wed,  9 Dec 2026 02:17:30 +0800
Message-ID: <20261208181730.77042-1-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABBYNZL4qvtvKar58cCW-R4FbR+uf-6pc2pQ61XqxHTMoACV8g@mail.gmail.com>
References: <20261208151606.62341-1-enderaoelyther@gmail.com> <CABBYNZL4qvtvKar58cCW-R4FbR+uf-6pc2pQ61XqxHTMoACV8g@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sashiko is right. After unpairing while the connection is active,
`old_key_type` is taken from the live connection and is still
`HCI_LK_COMBINATION`, so the quirk for an unknown key type does not
apply. I'll draft a v2 and send it after 24 hours.

Thanks,
Zhao
