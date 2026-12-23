Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012526;
	b=BvkWTAz6VMurciiaEkirn6/KM3wozZag47tujTZkrW4D86ALT/0Oqj0+ZZZyyhtcs2VF
	 9pKqHeCevQ32bdNfJou69oOXA/0ODTlpWeYMMgC/scSZ7u0kQG3D5iCw0GR/d7zfjXLHw
	 aVRyV76FZRBTo5HtHrXT0aIbqDzVXijIaj5BJq71NokvGSRyj6PP1xQuGTqw24tbmATB+
	 BStS99EPP0PWarh1z0rShfpexy1xBLyDiFizPiwQ49bsSRdIKVMh9cOF9fB3Osn0CNr2m
	 d2frvirZtNIW/rxS/mRtuhtN8F44YZVjzSV3e3wZwAdlsIoi8+ZxjhHnR0bw9/7gKow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=T6TT9eCeZUoe8BfJBbevMt4cpOMEno+VObteQnguXLM=;
	b=mUdBEwCwZhDYULBZE1r1H/1WAIAoi24TxrSeXTg0Mn6f5SIGqRi07/myRcV4r34NwPDX
	 IpIUXj8uiyR3N5QBudpv0hRvc5oXH4LmAUscy2bSuTMt6UvZumpZvqHxhLJS/xzNUXgTW
	 fo96H4KGB+Sepv9QnnBXY4itqONcEt2yQ4bMJNvhmbW2MJ9B2lBnLT7QmzcJwwS/xnHzw
	 2sY/Ao0i2KNoNyzBBBCdCOYv66kII2ZAHr//agm+EQOr3Nqqa0SHBxcoBr3tdziPOOR/y
	 ZPT+ZZtOwE0gLNsbYh0sYlsZ5DTKkFQDkRIj6DI/hOcoTwbjifiCt/uXtR/NwNcRXsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OxuVMH7c;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4D4606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F4D4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OxuVMH7c
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1088384c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012525; x=1798617325; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T6TT9eCeZUoe8BfJBbevMt4cpOMEno+VObteQnguXLM=;
        b=OxuVMH7ciPj/9oguGMlIM7v2C6akUOoz4M6IkxUUg2+6Q1Ine91oNAr2U7fSLwUdyc
         ySt0hfhpu6fxMiuju3BybAA5ksIHylRNZcmR6tlPBlq2ytC5y8dic7MSOWW9q9KVyanH
         j/+J2pE3+DNTJ0sHUadIkBG65kaK88MAzCDcsouOOXQNekOYoY/Wo9PKG9YWncAYqJ3R
         AU/wQfx8pXDIvzNHReV34vKaL7CtWdC2DTkq23X6XO2YTHpM85UHK0qOW2gNYPpjjiIN
         Jpei6+8cXq90e6RjL3j62w2VQN1vvSgsGh5kG1I98bTx0FH3+8vZe+zBgCB0zSjV0Y7Z
         BvTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012525; x=1798617325;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T6TT9eCeZUoe8BfJBbevMt4cpOMEno+VObteQnguXLM=;
        b=Simx7TyQWAT/GLoR4WPh4yL98ppGfMHmA/JJazmUVmD1wOHGjBgaF4UsnBwa+AHF9i
         Ng1nzi0ujqrD6f4zJ5TEjfEYF6w6TuJRnXq5RgpsfwmqxaOSjOTNT9vrHFc2SuMAsHOa
         zQrKM1VZj++DyELsGFr2aHgWt/naA+FC1NThI3Rdi1cWfTJrmD7YEWICd1pofaR/2uVe
         CVdg2pfYLaIIeFQkmBXCF1tXCDqRplmtN0oGnQ/Bv+EQk95ccovxBS+sMal6ofqXRJgS
         SCBgw4BIzZnDuyp+kG5J6B6izIvrpL71r9VWOO8upgUyLvlqIQazRA9vQpP0x0Ix6Pe3
         BHQg==
X-Forwarded-Encrypted: i=1; AL+hErGKb3JE37y2natDhBU3MYq3Pgtwz3l2Daidfqor7+SjrowcATToMUG5MOCklPaEVem3C2n3DtW3ufne6tI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwnCLJskzBn2rL1D+cY4Ufn5/FoWdKtkpj6li/kTBHBx4SqWjF
	jXoUvvSwiaQcicQ+e/mqyPB4/wrTbRcis4m77rbvl6qUoW+VljQ1ZrXV
X-Gm-Gg: AZFdTZf07zLwOcHrTrWhjx9n+OIv5XuJwCENQujlK9Duur2piZFjdgOsoxqmqi/E8O2
	i0XmaVsfKQokr+f4ByWjOznHTUI0Q++dyrUZSUuWWB1rXt7N9yTALChCfChekPCjMqbx70GDMzc
	O6GwKlaY7SrtKnCs8pbNBcuyAxsm+YJkioaQSDIavoDLpKzYnr1wdZ/8CIFeMZOTII6gJiXGNoK
	tqxHVdcGuOpOGaLlQh1Yebm2UQ+LdpEtAS6vdwVPf6ASp6C6k7FcavlB8c1z4Fdxiqj6rzg3Him
	2VpU0Byavl9+onMcC8qsTiwYft4OZzSSTqB3SMfAMLVi3s9CmRdvQVSfbaamNJ/pov78I11r2pF
	l7QwSqUpvV1AC1JlLiUsIHUTqai/f8L7a+JpZiWYj47Pi+XJDqgOE2HDxFWxvZuXpcCWFZ5VB94
	k3p8msMW4HIFOoKRCtCqvocRt39OkOpSeOIQbmcl8WTRHZWll3UKd9hQt3y/b/5qv9xYcg5Chme
	SwbfXt8jkM4c5AuMb5FFC20fm5a7GmqpRDGKAiuIqUlvs93nSResJTkl8itnBG0LeIYp0zCqaTP
	vAHfxSyvLCcHV0cQkDzUTOZfJzjSTlO8NMN8Oq1qLc3/QmSbz824pGzz9jaBvA==
X-Received: by 2002:a05:7022:b1a2:20b0:1b7:5df6:a606 with SMTP id a92af1059eb24-1c9b80913b4mr4273317c88.13.1798012525397;
        Tue, 22 Dec 2026 23:55:25 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm40198105c88.5.2026.12.22.23.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:55:25 -0800 (PST)
Subject: [PATCH iwl-net] ixgbe: release PCI resources when devlink allocation
 fails in probe
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:55:18 +0000
Message-ID: <179801251857.3138179.5550762032080124813@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

If ixgbe_allocate_devlink() fails in ixgbe_probe(), the device has already
been enabled with pci_enable_device_mem() and its regions requested with
pci_request_mem_regions(). The error path jumps to err_devlink, which sits
below pci_release_mem_regions() in the unwind ladder, so the regions stay
claimed. In addition, 'adapter' holds an ERR_PTR at this point, so the 'if
(!adapter || disable_dev)' check before pci_disable_device() is false and
the device stays enabled.

A later probe or rebind of the same device then fails in
pci_request_mem_regions() with -EBUSY.

Clear 'adapter' on the failure and move the err_devlink label above
pci_release_mem_regions(), so that both the regions are released and the
device is disabled. The err_pci_reg and err_dma paths still land below it,
as before.

Fixes: a0285236ab93 ("ixgbe: add initial devlink support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    ixgbe_probe() (ixgbe_main.c:11612-11615): pci_enable_device_mem() and pci_request_mem_regions() succeed, ixgbe_allocate_devlink() returns ERR_PTR(-ENOMEM) when devlink_alloc() fails; goto err_devlink lands at ixgbe_main.c:12072, below pci_release_mem_regions() (12071), and pci_disable_device() is skipped because adapter is an ERR_PTR (non-NULL) and disable_dev is false.
    
    Similar fixes:
    - 85308d999c4b ixgbe: fix memory leak and use-after-free in ixgbe_recovery_probe() (recent ixgbe devlink/probe unwind fix)
    - The existing err_pci_reg/err_dma labels show the intended order: release regions, then disable the device when adapter is NULL.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
index b9496f0bee13..b12865db644b 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -11612,6 +11612,7 @@ static int ixgbe_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	adapter = ixgbe_allocate_devlink(&pdev->dev);
 	if (IS_ERR(adapter)) {
 		err = PTR_ERR(adapter);
+		adapter = NULL;
 		goto err_devlink;
 	}
 
@@ -12068,8 +12069,8 @@ static int ixgbe_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	free_netdev(netdev);
 err_alloc_etherdev:
 	devlink_free(adapter->devlink);
-	pci_release_mem_regions(pdev);
 err_devlink:
+	pci_release_mem_regions(pdev);
 err_pci_reg:
 err_dma:
 	if (!adapter || disable_dev)
-- 
2.43.0

