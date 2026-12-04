Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342745;
	b=tk+QZzhusEKnAarBDsZecGPyuw+8+2WsDq2K8DVA6ip+1c1pWfFw1RrN0RAJSXao6ObJ
	 HibiPuPRVpcNFsi2+UrZgdvp5H1swSndlJw1YJNi3u8aQQKtJopXty2S4cVb8YsMsBCLv
	 RisVLx92X750OjIDBaswVoGQmg9yWP5J855AW7HLpeYJauaa+9fyXEHDaeKrcyXZRO7H/
	 tjOirMseoh/ccxTbgzUly0DFMKjlGK16ub8vjpERxXXo2sbrZuqkTs+SPNH75j/Y402Y1
	 MIa4AtYsh10b19XtUU4Z3Ntnxe+gDvroZaPNeRXRIGReZn+9Dr5mKSbLZk0CpDg4C/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=57K3OZ7UZxgtwYVtBZIqxB9eAWoqDQWyb4tO+TPNbQk=;
	b=4BFI05xYdppUJwPqetmfLWoNOVhH4CyWs4DAgf95bADBbXZY3o/GUk9Ig88DUNz9yJho
	 bHaOANNIe24US8j9iZLl2ns3kbMZm/6zYQoghE3o5ypQaKMrTwmVPPJlGPGvKQKbkOhyz
	 bLDlg+Gh4XbpCSE9OAjg4yvOX6jW7KE6EA5xReirBda3aMg8dbQxG6a9vwqWdBTQbXvGr
	 H0j+vvaU+BM8Y4mo4nLqumPQQ56ulZCGrpa0j0KDWAHQQFAnvXUZ5i2P2EoMqRmzs6Wyf
	 xYRU2qHxSHV4PXKcsrThL1+KJ5YVyP4pZ9Xt/sOTQwSwoM5PGYymHvEAIx508DgcCFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qo2XdQUZ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F072606A683
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F072606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qo2XdQUZ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so216172f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342744; x=1796947544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=57K3OZ7UZxgtwYVtBZIqxB9eAWoqDQWyb4tO+TPNbQk=;
        b=qo2XdQUZwUc9+MqFKLHHA6eTnMTmvezOXW3KYPLupMuLTzdUVPW0vvw4HSUpyIsRGP
         A51y45Kc923dhd7a7b3/CSWDml5a1ZQy68RlaKpPUGPbbRIPJycCxsTauIRCPrFCn56Z
         AHO90W0/lRGifNDhG3jkAu0NK1IBQqGc8jxTcZQzD85UswxBTsrLzkuX3GHQRGXzzmvo
         DjnfM6cSUnsI7N9Uaer7O0KIPc72wG0vaYDV/zIPg4dCl6XOL/BC0VRtsq6LRzE8iGDZ
         XSadWwF18KwgQmEZFxCPVNbuKOjBeSPQlVto3EjfScbp5uqWo5R+91+i0RIwyZT9vP6x
         lzRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342744; x=1796947544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=57K3OZ7UZxgtwYVtBZIqxB9eAWoqDQWyb4tO+TPNbQk=;
        b=0CEkSgzRVkUyeRbstAxElbNSeAB/m9xNbJZ0yb4tXFUf8c7ZzSPlzReMaMwEbOHsOy
         z+DEbqe+r2qvCHb6m8FXxXPOWnFlLi/u7jeiPXLYa4X6g3PFB+bXvQNAw3YjXWnbmmQ6
         ivfq/+bsIdsLRR+solTxwyg158fmsBav3DNsdp5bsjJYaJQGyed3BAjyu5riSSnB7YnT
         uU33IN+2d1w4cPSTW7C70hoYI8wifg3kMgfT8Xy4/Ca1U8hV6QOybq6kEhnBhY0i5FmH
         oEm2EoM+djG1OFRPnwhaES8jX/rOVeFQ8uI+g6j//vBhP82FBTTXKjnxj3UKTN3hVxJJ
         rLzw==
X-Forwarded-Encrypted: i=1; AL+hErGdk8Fp9KsGFPlSjvTZYD59Xe7SOFrXiyIiUzbLINm+dKelPI+Zk86cuHY7FVBWjAySVtkTn/++mz01ImM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RQJXoQyEdiFrpaKxLxvjLuwKSnj0h5uo88ilnO7V9IkMx7oDR
	G8dgWBjuW75KwOUTFg0HwJOsf6mcvFM2y4xxaQ6+jOOgZUElEkFy/+NQ
X-Gm-Gg: AZFdTZdm8d/zQSLcBKhjq28ZeiODFgu5S++yg71vapQ3YEQgFYsFU5Fk4afDUuucwar
	/awIJtdlIS5psC6MaiHN0viPEZ/lZpfW/wDUnhBRHnXKOc9OCAHhpM52pJLnYmXpbe9aCyqr/Gi
	igjHB2P0qEmwifW/vK3M6OIgzlHAEETxc6Rzc2vprVqbgO7be5aZ3LX80APXQkm26dKIB0KBCKZ
	U8Yq523fx2yjrOcMgH+8UaTv5SfnolvBH1E21mxoQo+UUxBFIv/0BbZy/QW13vHYnlroL1KPj3w
	f+0AuF54Y3Zgzc335E2V3dnBMSHjjLmMeKj0dUk1b5VtT7tiNgIK325RkR3tOiUW6oHHVI1Rvxv
	cU1zeB061G1EPV/SljtwrjBnS3yFHFYWP8+U9O6wN20m+hQlhi1M6nkZjXeX4Se5te6aWFZyCEs
	7V1DqNOlQdUzmdrMW9wbIcUVQN7yjs2uVJR/7bdsK03MsVUs6SpHr5mRyu6NSKibNGmX61ZznSZ
	eP4I4Emsd4/PxAuwp0jYyU5hxrUfSSH4M1m46ipe6og8vOmM/Ol4s/6zUS3wmnwjXtBdQgGjWdH
	CjpoNFmHdNxStkXdvCfL7l5AOFfiLGJ+rQto/UkC3mHjeslQ
X-Received: by 2002:a05:600c:1d05:b0:4bb:53e4:a7cc with SMTP id 5b1f17b1804b1-4bbeb8d1ffbmr4029825e9.30.1796342743733;
        Thu, 03 Dec 2026 16:05:43 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:27::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm122761625e9.14.2026.12.03.16.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:05:43 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next 08/11] selftests: drv-net: tc_flower_police: Test rule removal
Date: Thu,  3 Dec 2026 16:05:18 -0800
Message-ID: <20261204000521.3396802-9-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204000521.3396802-1-mohsin.bashr@gmail.com>
References: <20261204000521.3396802-1-mohsin.bashr@gmail.com>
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

From: Mohsin Bashir <hmohsin@meta.com>

Removing a policing rule must also remove the rate limit in hardware.
Add police_delete to verify that a flow is no longer limited once its
rule is deleted.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py         | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index bca1e324e69a..73162c31bd59 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -480,6 +480,21 @@ def police_priority(cfg, slow_pref, fast_pref, expect):
     _check_rate(got, expect, "rule with the lower pref")
 
 
+def police_delete(cfg):
+    """
+    Check that deleting a rule removes the limit in hardware.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+
+    tc(f"filter del dev {cfg.ifname} ingress pref 10")
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_unpoliced(got, RATE_MBIT, "after delete")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
@@ -493,7 +508,8 @@ def main() -> None:
                   police_params,
                   police_independent,
                   police_shared_action,
-                  police_priority],
+                  police_priority,
+                  police_delete],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

