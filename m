Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839122;
	b=CowI157Br5024a23jWouj7DpuHplxmbyFJ6RJOf4phPK/s959+hw4v/d1a+s0sAgro6W
	 LwlKie/N7hR23gkjpd0ecs89aSoMXx6gwKSU2CWJO/iZsIpWbKVIDNt0MJWv4gwoAeIEE
	 OP2/sc9ZFTB7KeveiSQALu/nNp7PxAHPyTcxw8Qcku59BqFtOeV6CW3zSw0LlSzN8Iwjp
	 0ffdq95AZ7h33zyJjpV2vT1sokIPqNczgADHTUwYgdlhap4sSvtyZZ33FgNhfLditQUIS
	 Zm24jb4zEie67wkn/d2dS9yHQmr6I16gQcVg0TqWMfOxeLKI1EyB/rzpN+vBqgXVPWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1bFYXTnvDkifYd7WDUhsw95oUF/6djr4LXNq9vP4k/o=;
	b=AUEXo8TBrISTU2nFvJ+ets5mSmf4yWTaxitnrvFNfSMoVq5kpha5WsiH9WeIHomVFeAz
	 jQOIorOgpMdE7VbRvvqXQtMZGJnadspTvdcVooh5NKOJggCHRyPznSEHRf35LrZKDTI6Y
	 Gnccx081Qiul74NXeNlkm+8Q4NBoxPPeIH/aghFKLcXco5w+VHmzjM6EDKA3IjSlzNIHF
	 ASvaI0KJ+7BTa7WuzhF3lX84I4noOzurFIOcRg5sK4wr9GpnP8A0yMX7KD9UYS5APws8o
	 N6DtaBxj/+6l7f8zEbXSgS6aX6rjsw1VftJb/5/q3KrxeKrc2XIZOUgok9wTQu1Jl0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKN12ZLO;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F8760A2616
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F8760A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKN12ZLO
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8910d8f6so4444215e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839120; x=1798443920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1bFYXTnvDkifYd7WDUhsw95oUF/6djr4LXNq9vP4k/o=;
        b=XKN12ZLO4LxZxz85ftz77j/zY9Rl6tmE3ckJAq/gEjAXB3p/xSdHFdDfxNuJ8gyLVc
         ATgrkBhErC3lsQu2u7ulnekvanD7FEgMZtktQvFyzG3PZXZz+CideHZZ56w7cIt5Y4Y4
         L2Pwn2wlWD2p5l/kbDJydUF64MNK9SAbixRVfxjMah3B38Sy3kI7+rXNiQSD07X9eHqz
         yuaWV71i2pDUnrOb646AqZNeQqx3AQ6x6MJ6imh0Z8VgP9g+9+ynQFmYdR6jb+47pyce
         msi3Zr4qaNsrHaI7PFBH3Vxz4apzKUsI3gikQGha+qf1Om0eHbm3NieT6qxpHfnJPUzv
         ApCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839120; x=1798443920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1bFYXTnvDkifYd7WDUhsw95oUF/6djr4LXNq9vP4k/o=;
        b=JXk2WPT911ZPC4qH+Zh0hzFyLDAzrswDPCUbISbEmkRxyZkjr4L2gu9vjmNjkU6pKN
         0ozZ+JB+sPe5fOzMtrhCg9/O4Ymi3uANI306e9RvRbCEN63CNv9eiIJQum7Qebz5WCAY
         yQEFKLJijlM96aqQFJp08rRBza8wPj44HTkgh/wKxVbAIosdfewlKXt/LUGTra7YYt1e
         RVy8wBodE3c1PVPdvs6gI768yDJTY8KNdhQBRddIlJ3E29s8k1hI4qRaQ/Y8/PIrQzek
         VkMfR+faxzcsYhoew3EAA0X6juwtk+f3XsR0cSpLgBv9gIpsy0zm6TnxlW+shSNt7OFH
         UOjA==
X-Forwarded-Encrypted: i=1; AL+hErHkZjtQfJ4of0wHd9s5r9MvgxqZqAvjHh7lWBguuHLYeCDTvwbAtlZWPdpWpLoT93ZhOHF2OXHLnWkLxQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM8W9gAgXD4Wf5R+X86MwRwDUuyF/rG1ftat8WorTvmgJdIkZZ
	ejCA8g4+lnfyqm9yu+Iu30KivYheEIoBkm9RBuK1aXGoxo8gJvyk9wxE
X-Gm-Gg: AZFdTZeY94xSVV5nQyfFw3suSy+kriWbFrHVFTGF0XELgEZMYuWMy8M5SwBlzv7TO4K
	TDN1MseIOa8+qHWatodFYZJp+4NyUbi3MneAeT2v4teim+83JJ/XYcn/DGwHi7ca94WfKakBQdM
	X7tSMduyANhAifs5VKk3/03IKudMWvkKqT+4j3LchzGzdwsJvK5tUbQuwoppDXNRvLeuoQaRjUG
	5vsGSxgtPEjEms3Ygppl6wVC5FdZPfJInzPjt2KyMmE7EVhBBf2eApl0Fyf8QtYMb2p6aO4ynzz
	3tqteF1RNnUZtbwVk7p/RWsE8iQ0b8ZVtqNeZgC+BfdQ92VugVekwPwSF64XBKgVvmRFfFd7AkT
	euWrJkclqOSa5zJrd06nSLqM5zX45eT6jmosRPrkYLSohFi7dVbi+piv1qQXXNz6zAne2bXADwF
	S8yaTB8WZPNsCMFWn8vvI9Qs7g9owe/cW6KtwOrFWgng4DrxE3dTwPvhau9bhR3m0BbIGF/+va7
	oOv2ypXqtMBflbhNzsh5x/j1SlqegJpeb9465spHjntomxTC1YpwWVfFJ2XPJjJjE/NY/z15eXt
	YSWnxxrJn6lZZAzbfdSEkVEMKrmOLTfdg2DANI78nAnjD2yODiUnw/AlRSXA6B5q8mwZoIubyy9
	vQ733aK+pqJa07Fpfpp/GK5uOOPI/Fd+MFYXVmJ5kDjqeOG5a9I4fXUTCctwY+kw35d29olBMmH
	7MOqDtmOOCs4sNEqWFEv5sFoPjJ1HPrwQw4KwyBMa5pWmaFih3+mzFe46fziJnAqUuPRvgs/A/u
	MJAYc6kLllzgywjEPyw
X-Received: by 2002:a05:600c:8b18:b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bdb2533637mr103266965e9.1.1797839120084;
        Sun, 20 Dec 2026 23:45:20 -0800 (PST)
Received: from esteban.home ([2a01:e0a:acb:e8a0:85ee:7fb6:d37:aa58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm146264315e9.12.2026.12.20.23.45.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:45:19 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>
Cc: Antoine Pichot <antoine.pichot@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sebastian LUCAS <sebastian.lucas@actia.fr>,
	David Lin <yu-hao.lin@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Subject: [PATCH wireless-next 6/6] wifi: mwifiex: pcie: enable host MLME on 88W8897
Date: Mon, 21 Dec 2026 16:45:09 +0900
Message-ID: <20261221074510.27297-7-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221074510.27297-1-antoine.pichot@gmail.com>
References: <20261221074510.27297-1-antoine.pichot@gmail.com>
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

Laptops with the Marvell 88W8897, such as several Microsoft Surface
models, cannot connect to a network that accepts only WPA3 because their
firmware cannot do the WPA3 login (SAE). This patch enables host MLME on
the 88W8897, so that wpa_supplicant does it. As on the other chips, it
is used only when the firmware reports key API v2.

This patch depends on "wifi: mwifiex: fix host MLME STA disconnect
handling" (Link below): without it, the driver stalled for 10 to 61 s in
7 of 14 disconnections by the AP.

Tested on a Surface Book 2, firmware 15.68.19.p21: WPA2, WPA2/WPA3 and
WPA3 networks and hotspots, roaming, suspend.

Found, written and tested with an AI coding assistant (Claude Code with
Claude Opus 5.5 and Claude Fable 5.2) under my direction; I reviewed the
patch and the test results.

Link: https://lore.kernel.org/linux-wireless/20261208-mwifiex-host-mlme-fixes-v1-6-ed6d16639549@gmail.com/
Signed-off-by: Antoine Pichot <antoine.pichot@gmail.com>
---
 drivers/net/wireless/marvell/mwifiex/pcie.c | 3 +++
 drivers/net/wireless/marvell/mwifiex/pcie.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/net/wireless/marvell/mwifiex/pcie.c b/drivers/net/wireless/marvell/mwifiex/pcie.c
index ba3b711278f5..359d8025bb3b 100644
--- a/drivers/net/wireless/marvell/mwifiex/pcie.c
+++ b/drivers/net/wireless/marvell/mwifiex/pcie.c
@@ -160,6 +160,7 @@ static const struct mwifiex_pcie_device mwifiex_pcie8897 = {
 	.mem_type_mapping_tbl = mem_type_mapping_tbl_w8897,
 	.num_mem_types = ARRAY_SIZE(mem_type_mapping_tbl_w8897),
 	.can_ext_scan = true,
+	.host_mlme = true,
 };
 
 static const struct mwifiex_pcie_device mwifiex_pcie8997 = {
@@ -399,6 +400,7 @@ static int mwifiex_pcie_probe(struct pci_dev *pdev,
 		card->pcie.mem_type_mapping_tbl = data->mem_type_mapping_tbl;
 		card->pcie.num_mem_types = data->num_mem_types;
 		card->pcie.can_ext_scan = data->can_ext_scan;
+		card->pcie.host_mlme = data->host_mlme;
 		INIT_WORK(&card->work, mwifiex_pcie_work);
 	}
 
@@ -3174,6 +3176,7 @@ static int mwifiex_register_dev(struct mwifiex_adapter *adapter)
 	adapter->mem_type_mapping_tbl = card->pcie.mem_type_mapping_tbl;
 	adapter->num_mem_types = card->pcie.num_mem_types;
 	adapter->ext_scan = card->pcie.can_ext_scan;
+	adapter->host_mlme_enabled = card->pcie.host_mlme;
 	mwifiex_pcie_get_fw_name(adapter);
 
 	return 0;
diff --git a/drivers/net/wireless/marvell/mwifiex/pcie.h b/drivers/net/wireless/marvell/mwifiex/pcie.h
index de901b3b59ad..0e3db47de9fd 100644
--- a/drivers/net/wireless/marvell/mwifiex/pcie.h
+++ b/drivers/net/wireless/marvell/mwifiex/pcie.h
@@ -154,6 +154,7 @@ struct mwifiex_pcie_device {
 	struct memory_type_mapping *mem_type_mapping_tbl;
 	u8 num_mem_types;
 	bool can_ext_scan;
+	bool host_mlme;
 };
 
 struct mwifiex_evt_buf_desc {
-- 
2.56.1

