Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691897;
	b=4ywM91jmpGAnorWVpFHQyawfFVoQexQPuJkc655uyr5gB4ewtB4X5UMHk3XWg8WWJd+p
	 dIi4gQ2UhJnVJAV1jOb4C0hAHWFihcJLLizTtTXOy1Afu74AbzhQNep6qdO7tof/s1Jl4
	 aPAgLAzETKFYhlLOTSQVQExx36b3/D4EpT+OA24to4lw68XIzhHceKflPsry+NCmU0OEp
	 BEFGcWD//KelE+NxPzeQGDCrX4xUGcNm+/sGtWK8WHcwXgnREfCEjyd+Vrc7qJRqszDqt
	 8agXgYcI7I4mU7oWCbYZdnD8Y3ZedXcSccmCY2VhvdRdws7otIIJty8qrSOfHl5O+rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
	b=QcKlvh8Z75W2CrAwggsmdDh6+ZScmgr0TUhoYl8Kcce+naM1DLCVQL2ndsHQ+4Wmktjq
	 02IijMDHdiwQrJp8N/KU26GRZQInCnZdoXePNy4PbsWqw+3sjw8liJwH82CUTefgQHtYV
	 sNuCZgKMq1fRhkQUWoWHXnzh6TncLnJPcouN+y/zmWMx0t2OKVp/JVAugyaCsBEAkdDjU
	 ihFTYT6VD9rcgGyCICZLvlBBCQc2h+BdDsnsiefiNjgmHQPoBnWjje8VOjgEcHJ2bD6V0
	 Gro+tyQZ/Vdz+8puaEDpYWMqxmsSa3NjBP6ju0s9VIAKVNM4h1kG2z+IEP0eqY69I5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNt7x6xk;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855D5606A688
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 855D5606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNt7x6xk
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3869f03af6aso524402eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691897; x=1797296697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=iNt7x6xkD8r5DsQR3FyhrCs3SHzoGz0InWn+X1IUa+weEquIqvWLD1CLIc9MQhNBao
         Hy1BXGLAjMec99UtGs2DdkY4k9lfDxaGvYhpZ70HeGUJSBderda4M9LWuByjtgfrFEnv
         /zXoJzqt9sILuI1xs8mftVJ6qfqwUTVR0331KS1AGqZuCmik3jAJudD8ETSFKegwsC9/
         nDeT87nH9rj+Odb3xXIrTXRt06Q1C8aH4GBv0qqd1NUzrnmizk+3eX3nJljegBHVQDwS
         V1YjvsjqWiUiMGrgIhsKBfGLWfEFDZaaoB3TgDhxtseO0+bBJdqrUxevb3ZQQorEG32v
         m37A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691897; x=1797296697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=C94ugv+crAdvw7HJC9Xe9jw5MWA18vYSwxUtHFZEvC4rolL2vBVFAv8vrfMI19apA2
         imvSqJYu7V56FYojR7Vgx5K97bZ0VcPLyCvdGodhO9xrPsoc7WzBwpw9CCNeK1Cj4PC7
         03veJw12GiR7/ximKbl9QJ4+l0v/xL74/XqAj9KHxhYjb4odLsVfWfUzNkL3ywsMbyA+
         OXWKxdo3e6J0jx85yJUynqQ4Ypw4BrB3nPeLYFMb6aLJrWCQYbP8It+49mK6Lnfckkjd
         hmGvR7GREXlIb7k6ImXmrXAOcGmfd8DURtvYKmtVcOdFJu71X1kZFfiqVJp5IZaJCDD3
         HXPw==
X-Forwarded-Encrypted: i=1; AL+hErF4FvZQyFG+CRkFGhzVeGHxUbdKHoFSTR/1rWxpHIS0+6HuW8Vy1YjEbPbEW38oF/faJxfJbH4HwSDgKm4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTbhjqTUPv8Y7IiRlfNaSoERytksvtjegQv8EFzkfz98omTZYo
	gKRccRE2VbiCKt0CsZcIZD8LFTYv1nS0ClQ8us9w2kAbfNBMLJKQGmbN
X-Gm-Gg: AZFdTZc88yib+XkSsKflDeD7OHnqJj2R7Uh0L1qNIO3Cd4g0zR2esYUcZSfLipRc6rk
	ikn8p7TAO/8K9pcDxvv63XF+JCePZ+lBjc9z2uofNKr6LtcCBvHIYFxmno0haqQ2cypHUWOD7Tx
	4Wn4uwGdXdiSbcZvZjBgd/d3hHzqFYNaFhnJ6Nccp+vgr+EX9wMRmuyCTDCMlv94xCczH2cxpdd
	d/0VbjCGC2djK2uKXLlZuNhShpnVFT4cEnP8t6Lfi8nPLYffNuTR0XxIyO+zdkQFYAlrk/gdp9F
	ZlkblC3ClGHwxATawygLJtadHju55VRjzTFEsT8Mkdi2xLW90R/e9tEF4xmGh2AA336F9joszLd
	jx+4yTaebWHSbnRwQcCLmDOyi/8Lah5k7Prjv/VipkG8Uu5zKtM6+5O4aT4DWNZAVhIKNybG+Hy
	T60GbeVnVM93uV0akib1UlNpGJR+2xDYhai1z/EmrFWugh/yKuhn/J5YUhpTvgev6wHH1pnvJvC
	sClO7iDdHu4TkRWHXnckMUWxc+ka3mTl8XWRp/9RVJuImKEZECHpKvQ+6NmGvg05otRG19NF8lu
	7gc15t1u
X-Received: by 2002:a05:7300:430a:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-389abf83f66mr1526850eec.13.1796691895787;
        Mon, 07 Dec 2026 17:04:55 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.04.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:04:54 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v6 02/10] net: au1000: clear all-multicast mode when restoring hash filtering
Date: Mon,  7 Dec 2026 17:04:40 -0800
Message-ID: <20261208010448.2916600-3-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208010448.2916600-1-f.fainelli@gmail.com>
References: <20261208010448.2916600-1-f.fainelli@gmail.com>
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

MAC_PASS_ALL_MULTI remains set after IFF_ALLMULTI is cleared or the
multicast list shrinks below the filter limit. Clear it when programming
the selective multicast hash so unwanted multicast traffic is filtered
again.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index cd25248f4e3a..58bc8e1b539d 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -1042,7 +1042,7 @@ static void au1000_multicast_list(struct net_device *dev)
 					(long *)mc_filter);
 		writel(mc_filter[1], &aup->mac->multi_hash_high);
 		writel(mc_filter[0], &aup->mac->multi_hash_low);
-		reg &= ~MAC_PROMISCUOUS;
+		reg &= ~(MAC_PROMISCUOUS | MAC_PASS_ALL_MULTI);
 		reg |= MAC_HASH_MODE;
 	}
 	writel(reg, &aup->mac->control);
-- 
2.53.0

