Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079288;
	b=N6QICA4s5U75TJgPA0mITN2jH94mOMBldykrv/m2eeQ6gsCM36CXbS264xeeo/cSCYHT
	 Y1U7KzRp7Yjbn02vxpnRdL3JrCEWo+TPFJatbyK2yWdIF35eUept7mU2CyBJbaR0HMUwX
	 aa6My1pnZW/vU17ijQ3OfG1dBCLCmVO7+georvF0EOBb05lLHLZguluTos1VRZpRp3Msv
	 jOGPCrx788lCKdiiejVyi6AGGwmXzTJvhQXZZVq0fKnKMqgSRLSmmZ5oCaLPBQd6uv9tf
	 iC9Rx1Y9zRICyMLZWbeR1hwD1r64G8m3YK059IRvI2wJj8HqZVE3maVBgNRMLYYhQKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aztmTekTv2KBRPNtZ7hcDjjkZLZBJX+9pOoz6lIod20=;
	b=ku27rYf8q+S04J+E3gpyO0cDC46MRnKA3NnaMDeSOgWT0Cf/IBgOLnJb1M6iE4JB2vfS
	 QCWy6JDdPhcQvwcj5+0FbXQ0NIQXa/tk0fQN2raVor9ZW9CkUx2tVHiiA+Sr3talQcaId
	 9bY6N2dyda+DwpLCO6xK59kGViwHIKuMPUgZRkMjlneeDcTmus/cmD2gwVXt4qTc9ACyd
	 eVs2Y7dZ1cJQJfGxN7xHeGMGEAeueRnqaKDWlu6MkOIT2j6LbxTf8ofA0/vMs9n/Vd9fD
	 jL+sypNNJqGqHR77m6UQ+t/Lijl6jNc+ffRjMp2/Ij7waMCJ4SC3zdvzlsO0QYOcvhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="mrlC9AC/";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0528D606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0528D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mrlC9AC/
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso12974395eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079287; x=1796684087; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aztmTekTv2KBRPNtZ7hcDjjkZLZBJX+9pOoz6lIod20=;
        b=mrlC9AC/8sYPP2LI1ieZRs0Lnl64kQZ8TNyNPKVvqHOEGUEnI44CbtHEFT6baU9lvL
         I0eoQVJv6TE43VYTfD6hi/ri1xCYTgSfy0U9IjS3T89V+UP1G0Tw1vdokypWQ9fDwkvD
         z8idsHWD2PGt4q8Wbgpc+fy6s+3GPhmolDr2/G2Yn4ieQXFO6dxYGAEGRVvJUQAhkY/H
         yVDIhRB/vtIJ59YWmvaqr4KEo7t1Gbq7ui29RPZJNbbK4vhcnCd6+iKwdT3cQTxiprE+
         /RCsEDkK3TyJYOlSg55SutYCx4u9XfF3Ov8ekJBreCE56U+lVThRp+a/Nk8rPUXRi85X
         UN6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079287; x=1796684087;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aztmTekTv2KBRPNtZ7hcDjjkZLZBJX+9pOoz6lIod20=;
        b=DDh4C+Rgu3DKBXQCt/olUNXJUOLIW/Yf06KU1E1e4XRcRJqA+IjMtZ3YnRCkEKTP77
         3vFLrW4p2SlzVMcFWM3sZk3/rvOXMMVrmDgzhYDzVlaKyD8Z7DOjuagj1/65UO6XMcNw
         SDY2VJepSjqqEwLac3fRT/lyp5+lFmslJFA7BEVmtKMxs7/p2sI8xRNx2CVm/YwvS1ZP
         eUezAZKEZ5c02d4Sm2ZAU86GU4z6a1QoA79/FoRVyW4Z37thbY9sbHeHifhpnKpFtKwQ
         zNF0woS/vuZTlBIxtYa74PcPpJPq1FyvAUEq8AS12ybGLUcBlQEF/vLQk50ZP4SH/dG6
         xahw==
X-Forwarded-Encrypted: i=1; AL+hErEhRyM8D5CQizfkb4pBB2LnAFmSQWZdfqu5HQT3c69LZ0UiDgPQT+v8EX/xDn4ucTsR+J9ik9wofuHdVSw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9X3KFQh3vaVnO0B/FHVv/bA7k6gJspAH89iyMNQ54hZjUn9FZT
	jmbolZDK4lclTJfA6BcvE1xOW3vHqLpHdTEa4GY2PlomZLYcqlGfclgPW0+QO4PvUpL+RObm1gx
	M55/hehUODw==
X-Received: from dya17.prod.google.com ([2002:a05:693c:6211:b0:386:d2ec:161a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:600a:b0:37b:4a2b:81a
 with SMTP id 5a478bee46e88-3863f13587fmr33619124eec.4.1796079286778; Mon, 30
 Nov 2026 14:54:46 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:23 -0800
In-Reply-To: <20261130225428.99361-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130225428.99361-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225428.99361-8-irogers@google.com>
Subject: [PATCH 07/10] phy: renesas: r8a779f0-ether-serdes: Set .owner = THIS_MODULE
From: Ian Rogers <irogers@google.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Content-Type: text/plain; charset="UTF-8"

phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
the PHY provider module while the PHY is in use, and of_phy_put() calls
module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
phy_create() cannot populate ops->owner at runtime, and
try_module_get(NULL) returns true without incrementing the module
reference count.

Set .owner = THIS_MODULE in r8a779f0_eth_serdes_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 742859441d44 ("phy: renesas: Add Renesas Ethernet SERDES driver for R-Car S4-8")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/phy/renesas/r8a779f0-ether-serdes.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/renesas/r8a779f0-ether-serdes.c b/drivers/phy/renesas/r8a779f0-ether-serdes.c
index 721d8ae527ca..c82e82fe7656 100644
--- a/drivers/phy/renesas/r8a779f0-ether-serdes.c
+++ b/drivers/phy/renesas/r8a779f0-ether-serdes.c
@@ -404,6 +404,7 @@ static const struct phy_ops r8a779f0_eth_serdes_ops = {
 	.power_on	= r8a779f0_eth_serdes_power_on,
 	.set_mode	= r8a779f0_eth_serdes_set_mode,
 	.set_speed	= r8a779f0_eth_serdes_set_speed,
+	.owner		= THIS_MODULE,
 };
 
 static struct phy *r8a779f0_eth_serdes_xlate(struct device *dev,
-- 
2.56.1.839.g22a8290db9-goog

