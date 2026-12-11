Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951279;
	b=jSpnwa4BECsOkwlu56zYG9ZXRBdpthqC62Q+PEbDnp8G/oS/IYdI0XBc9uqHbea04QtT
	 dLDgTwHhZW0cCYT7sW+3Cye9baX5TeLTLMzjIgkVtratD95xstKBd0oSmosWqUS+k2NIC
	 hjc8MXKaZJRj0DWG5bHGIvtPO/Kh17PI5mVTLYDpUSK7hmEhlSPWM14ebGpTBEz2QJyXz
	 lWY9R13cpdB7+d8HD4bWqVsOEyNYzvWloaJ3puqMKCNeLekkRldICscVFNAb9gsQvGwZc
	 McV6qSkJKJmK/C0lQN+u4p3WMSEgZSICtH61nQ5H/fCbivGs/bghWwr3Z/H7Ic7yXTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951279;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=JbAwTFkTMh2VumY8NrEmY94tga7xS9nBWdJHsZrMXV0=;
	b=q4xlNgN04esWu3TRRbxyYks4gVT/CGRBlKRUQu6KmT592HLXB+fXYUZfBtQ8snjNhm7W
	 iSTVld2kTfuC3ZxlkXHmPRDTI4ZgLwoUCa8i4EAoDLmTfAWR59Rk7iFKuU3pJsUcZEKDK
	 jKcMyEJ/Y7oQgT4YEODTtY4bNjWjNuxnYhi1nMS9ZxLdSzmVy8L4NOe6v0zjubviT++Rc
	 ew5RVwSTp3Ow7zmSJebXBW0elOzHQvAfzyz/jkG5BMOh2YP/+RiAtelB5LnVgAPqcXlLt
	 PixR2IkdbXya7TdsRc2mIElx5CkBgkBafsE5jW9N0jRQ3eUKaWXKyXkKTM3+kT7qKNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E224606A68C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E224606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b5f67966adso3623887b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:07:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951278; x=1797556078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JbAwTFkTMh2VumY8NrEmY94tga7xS9nBWdJHsZrMXV0=;
        b=yHaXksLVhsjA14thKBMz7nPg+q3/TFO61CNP6YikkD1yCLBM+ytzagbP/4x7uDJvHA
         W/XawwQrY6EndH/tikr8JBDvqUqWu+y9HZEFeJCHvp7+XwB8VmZAni49OhECG71F/Oz9
         7NOOsoeuGa7b46IQjVl7U2Czf/gau6iectavTNqsN9eevVj1y34o5mkwk5EDhIoZj38P
         MYy7+kmXAiSbEb1CYgMK9zHXr171lmEooJtrmoIqzshgWhy+cDw9f83ZAvI07y9BupVz
         R65KDcR92OsSA1h81O08qneXD2kcZnJq7Sp9UMNAtu7aXmoUfiJeFw+JAZVZN2uCIA5E
         HVgA==
X-Forwarded-Encrypted: i=1; AL+hErGSXc5PXkVv4BXvSXYGu8hN8xF3LPmeHCSIrdgGRODQIaO2LoTv9+lMaQBBfjW673R1F/56hbM9N/+bYII=@vger.kernel.org
X-Gm-Message-State: APuU4Z+72ivc4DbDnE8S0M7xo5+XeBklYjFjotkVMwveY2uVGr2B4EVS
	lRQqeJ4/i1YjZIocUpUvnPOfy/jFbjUMex6vUlFcqiNBGbfoGDUBmkuO
X-Gm-Gg: AZFdTZdFLNqGcZibo2Ex+P2xkDrVCTOUvir4IVAPuCbCF4K6l+6XMV3w6c5+2947bUP
	1Z4tDRfqa/qIsF5mdOW27k4OOMXegozsMQt+TBbj/2YCJr/vZwiuaubbrXqGFrvoaLfaW2wL2vf
	TvxdBvDWNfZ6CwCrMbSenN+S1W8CPzUvAlyH6B6HHT0RoiV7to4PYbQRnOjokpd74qszR5BLMiY
	zsBs6Z4y5x3JXJdCsUsVcp9bdxE8RwJ2o3EnKbSWIFbBFe6arVnlsjDoEoAj5WNaitJmgeVHuSf
	dNGgpI9rsaBCUXj9Eximw4grRb3Ookw7TgQZPe9xU6fqp8oZs59HxIl/IyFYq69/CGsBOfUS4Zt
	clgpagUql8M5zWEnEessb2wK3AsQHXYOSA0xdkj9R+UAWVTHtKYL07GaO/TZ32fPY1MDZOJkxXc
	Tuok7VKvqLaJIGh9oHPeeUbPlCUxA0HSEkKkoByDdtl+ZKj6DNYS4nebeJieS3OWXXOlpRvezeP
	9/UdkAPqiUKjIEmOSdkth4meJwS08ejPHXas8S9fLz9vE91yldu8/pMQsxhY+TaZ0lplS12IXmm
	9DVdwv6mBdMmJ7C+mm8L/lLlMU1QFRCOKzMN3qUnGW2fbEpwJ6k1n1SYAigoHoTfd5BdSJnhPfs
	iURvPVeQPel2Rti9+A8jf70iOqNlNajiOA8VZDQohOCR3JDwixfL5ifgNx3m3SECywQG+9WRbFY
	N5AOhPZ3iUR4THPeO4TiIjkUws
X-Received: by 2002:a05:690c:f05:b0:8b5:4cff:d81f with SMTP id 00721157ae682-8b75eadd79dmr6129737b3.42.1796951277924;
        Thu, 10 Dec 2026 17:07:57 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea60483sm3904717b3.6.2026.12.10.17.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:07:57 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 10 Dec 2026 20:07:50 -0500
Subject: [PATCH iwl-next v4 4/4] e1000: disable EEE on a CE4100 PHY under
 phylink
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-e1000-phylink-v4-4-849aa0a0bf52@telaak.dev>
References: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
In-Reply-To: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The MAC has no LPI support. phylink only disables EEE in a PHY when the
MAC implements the LPI operations, so the PHY keeps its default EEE
advertisement. With EEE negotiated, an RTL8211E blinks its link LED about
once a second while the link idles, and a link LED offloaded to the PHY
no longer shows the link state.

Implement the LPI operations with no LPI capabilities, so that phylink
disables EEE in the PHY. With them, phylink also tells the PHY when it
attaches to keep its receive clock running in LPI, as
eee_rx_clk_stop_enable stays false.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000_main.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
index 3c4f6a097a1a..1efadaa3275c 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -1076,10 +1076,26 @@ static void e1000_mac_link_up(struct phylink_config *config,
 	mutex_unlock(&adapter->phylink_lock);
 }
 
+/* The MAC has no LPI. LPI operations with no LPI capabilities tell
+ * phylink so, and it disables EEE in the PHY.
+ */
+static void e1000_mac_disable_tx_lpi(struct phylink_config *config)
+{
+}
+
+static int e1000_mac_enable_tx_lpi(struct phylink_config *config, u32 timer,
+				   bool tx_clk_stop)
+{
+	/* Never called: no LPI capabilities */
+	return 0;
+}
+
 static const struct phylink_mac_ops e1000_phylink_mac_ops = {
 	.mac_config = e1000_mac_config,
 	.mac_link_down = e1000_mac_link_down,
 	.mac_link_up = e1000_mac_link_up,
+	.mac_disable_tx_lpi = e1000_mac_disable_tx_lpi,
+	.mac_enable_tx_lpi = e1000_mac_enable_tx_lpi,
 };
 
 /**

-- 
Git-155)

