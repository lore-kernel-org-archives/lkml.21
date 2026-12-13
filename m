Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161116;
	b=zMURb37WUtWYJU8w31BlY4ldUTa4+6UUyABFlF/7U8biH0bdql/dYFc3WnGkx9Jq/cC0
	 csZm4xDaRviLG9kFRtSj3mCnj9xAQQUt2AqwKLc/SI3Obkk91SaZq/af7UQ/CfPMJz72g
	 T1kNu561DSv90VjaSta5YKgH1PXfRGXXDAdVUkKpz2AAww3YtCyXBOkPuWQkkEBa62qTF
	 97LNVfc1ztNsSmqa2Iatl2sPYfJAv93DKfeNV/2FSHRIPdG8rBV2+XxT8iisxg5gWmpbk
	 8Snqg1G0S31AFTrlgsUBSfV70Rxo/P0GiYFZeRtopeuzW1Ayx+4WUnKKvRu9UsJzfNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161116;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ALcQfPiaXPawRznZ9vx2KsLahZBCqxeLAD9BzjGVXok=;
	b=wiLYr+mwcM+RYy55DB0pfKAX1aRSfC1XSoTbbzNvEz1j9t0Csr7wwnCDeofc3cesahEq
	 nHCRI9V+qZV15iVY6ctE5t2XAKqv0sf1biGhQPDCW7CAKtI+9xbDYHJEXjSdFJbAdfkWf
	 bWMatraP7Pnwly263F7JDcjzRBcFLezjsAmLMrjTVybwkJJUez2vIVWfr3cJlOBJDrK69
	 VFpfyr934zPhpo6oXomFkDOoQNodV8lyCFD3B7mN1Qndecxm/Sn0YTO2L4D6LB733GC5D
	 czF8olsn6+b1KlA84DQd6Y795vj6mOfhuWhtTDIXvkOdDJQPAmMal7zuLxO9gqFZltA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1994B606A6B6
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1994B606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1808316f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:25:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161115; x=1797765915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALcQfPiaXPawRznZ9vx2KsLahZBCqxeLAD9BzjGVXok=;
        b=JwjkkeKska31kKXkNEsUAc6Nvc0QFfw+zbMqB6WdBSfclLDf+6cmgfcfUndnGoXiet
         f8mOBRod3FSqStGt38lOy5GjJMpzLywy1TCNYoYCBWHEX1gobPsmeAUCCicX3yH9i14o
         N7UI0w2DzjmenC4AsdmthFad4ct9HCJI5i7oEwpaFbSsqCvxTqFXfUBQGrhKyPQoWTBH
         e6QW6AAR1Ln/U5SInSgudQgf5JJ2M+Qca2U3Tq2mJbo8i9FeIFgLs12fQCxBOrhWunqP
         B7HlvxOkgeK0w4V8mnv4CA0J/c3fcTzfPW3uU2wC1juDmgwiqlS2UzJ24uA+xID/FKQU
         L2XA==
X-Forwarded-Encrypted: i=1; AL+hErHjKkHhRMuRuTX/dfrpf7klxKk0X8MREYfyMsE/2VJUpuyz5cgPQKDCJRkXPXKLQ6QrCjXjE5UTagfPUak=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzb1eSAzwbsdcTscopf+h+/MamlWKJ2K+z9ChZ8sJ5QGS7OVc3
	pGsD56dBzUm8cfUihpib0NGXMUJVzbOX2ij/Debnk1D2MNiAiuOJhged
X-Gm-Gg: AZFdTZcebOiayXNBTCoBfKARM5WmcIqnrh1WhIgzkg/Ww7z/ZJnKV6XxylzhyBkVIiE
	HQgOBmbggMZtxrjA8f4sX4RVz3pSeSj5gYsvL3BQS/NnkyrPB6TBdcHJzCWiftmlMOxQTlPcvX3
	GsLu1ZM10ymb+UrZLKVmI+ZfSndwB5WSWGQzny1fSWMi2nQ2TJZq8XP7yQ8DVj0edqJE01kjlSE
	UOPFTLFGeyaAdyKQWNckhAVd0HwUIxqkOTks51Ep2+sBCdbJiFFghW2hV6coOzoqfl+uzUq120V
	CDUVAKwAR+n+ThW/36BzK5Ld/Gjh+eiezq1TP5ZmwmHXAHxosd2msJbRyKcgwvK2uvJ3CIfa/of
	R+WsufZzcRG/bPxxPgmGF1xmyOfI5kDzgRbDnauCr7IshL8l1x9EHo99iGZ53444/d1M+IEKXRl
	BHa7qegQ+YGQRQtbYeJoKeL99hciCIw+LpiD3vd1OSf45xn2RCXEtZvF0k8+5urjjyd1plSYQvp
	z8x/hAPFxnxa0m+AA/sMljiuns192MxP/ZIk9+q2cYJSTirbFtPtNCRLDspLBH62IOFTUdTO6w7
	KH65aN0V9XaVaSjxDEY+pLQOpVYmcqQN1ggqPnj6XsCHIXUuYMNiilVFT7kb+ezFm6fXUS1OkT/
	8S6kc0HGCeWCr2Yhpgc737/YC
X-Received: by 2002:a05:6000:240a:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4e55532f2a1mr5186740f8f.1.1797161114622;
        Sun, 13 Dec 2026 03:25:14 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:14 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 04/10] usb: host: xhci-plat: add Amlogic T7 support
Date: Sun, 13 Dec 2026 11:25:03 +0000
Message-ID: <20261213112510.961141-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

The USB controller of the Amlogic T7 reports 64-bit addressing but uses
only the lower 32 bits of each address. On a board with more than 4GB
of RAM the command and event rings can be placed above 4GB. The
controller then reads from the wrong place and never answers. A plugged
device is not detected, and the only message is "Error while assigning
device slot ID: Command Aborted".

Only the host role of the controller is supported.

The power domain of the controller can be switched off in system
suspend, so the controller state is lost. Reset the controller on
resume instead of trying to restore that state.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/usb/host/xhci-plat.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 94ab45c10c16..15725e5e8322 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
 	.quirks = XHCI_RESET_ON_RESUME,
 };
 
+static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
+	.quirks = XHCI_NO_64BIT_SUPPORT | XHCI_RESET_ON_RESUME,
+};
+
 static const struct xhci_plat_priv xhci_plat_brcm = {
 	.quirks = XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
 };
@@ -148,6 +152,9 @@ static const struct of_device_id usb_xhci_of_match[] = {
 	}, {
 		.compatible = "brcm,bcm7445-xhci",
 		.data = &xhci_plat_brcm,
+	}, {
+		.compatible = "amlogic,t7-usb",
+		.data = &xhci_plat_amlogic_t7,
 	},
 	{},
 };
-- 
2.56.1

