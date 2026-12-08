Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737796;
	b=ETReWUt8C2setQUeORGpYyY9oUdvYmnTDUczZv9qidbEf4CBxeMEzUKVI8NmQENjMTEh
	 f+UK79PD00FLAUgS+ojEfhLo6DAwhZb4T6ci4V5mpJjWg2/5A1ZjSrL9ujmzdM5Y5As+i
	 ag9iJRzI7mA736X8w/3dfEigkyTCzmvd5uHQ8qw6e83bPuVgjJT+OKpDUrHfFCFiz0yFr
	 IawKvgayljkNuL2FV2yXpD+TurYbXqkh1O4aDtb4K9cjS7UU5b2tktnKCye6xiBOhXTJI
	 XcpYtN51mRMBGaAggIU93cowoVDtMBJuemmsj5bx17SavTwK9QaGnwrfETk/pfJQYzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
	b=ynwxE/j3ZLpGK+bvzP3FxlmjQFf3/KWr5YJkPgOP5p64ADa5EMVOD1IbV9lqFfDS9jf0
	 FgR6XC/qVUn63+JUfpN2oYo+vCsZiQ5SL+F8tpnZ5yjFSbqauiboa6qQiBk4A/mqAm+mH
	 2CW8QXBeo+1hW3KnO3fsrNnBwXBEUL8Jhj7CWp5PkojqYtUsOy1393H9j91JA1x9SyiPZ
	 Uaoq9n8Nb6GqCEkyN3yRlKWPbdYcwc9KZv0Kg2FNUanMnLWmIKERoLjtkmbgUB01mYWll
	 6rJvIuw6MwQT2krcgqaiT5WMmW8zN3I63RrUwyV2x3SrSfMlv4UK6l8ay6y8N/0ubEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suxqIcqe;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE98D60A260F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE98D60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suxqIcqe
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso38569715e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737794; x=1797342594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
        b=suxqIcqeUNg33QDmfa/S6k9t3IS7h5Na5A7ZtdF892E+/pdSntDkb+05GVZwwoT71q
         FDpaGumlPoFaDkUvhlPM+4hUAPKfE73oJurLq2p6jHfPeRMtWZGZ+wIrTnnBUAQOsxIR
         kiIgRB35tK6URWRso0j9ZN6KZ5HB+5GwcBAKM9mOD8PkpsHyUlhs2+MozMPodrxKaCIz
         3BMwl8qXcc2HPCnuT+iVNHTqaFKaPFj1ikmguhilLPansDq3u5+k79opPw/PDCIuct6S
         Ac/Tj2BLqM8VPzHtP9FKe9T6fd3RsY7eQ9udKyBo+kPZO0/jSUlOgnOvmnFOYa/X5eDy
         KmJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737794; x=1797342594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vta4r85+J1pa20RCwZc/GQvuoyca/903272l2BcRjfY=;
        b=YW80LYaDOq/nZ9N0oYMmNJJPAma1U6kdlrz9bAkjaHq82IGqUoskHp/Sn+3is2E3Yt
         HJ01jIvEd8oSzKUQr6gxkYXvEZbnoZgX7HN7bJq540afLckx+sJjPWIVDwTnYI9qmvrM
         g723GfFJXzJM2ZaCXyN27KEcvpabTb5jA/k1ocqKfK+0iq2gpST7aJqzDWcNUs65TRbf
         Of2+XdUl49j3BwjA5/GAHE0ynF+K8hBZkbhuzjvKo4axnYu73K0JOzqt66SVQAQOny5O
         QfMxRD1xrI+fmUfyNxVBvnWI9f/TuU6x6U5OXW2R/CdVAO7pHkohLDQSTziPQYND30kz
         O6Xg==
X-Forwarded-Encrypted: i=1; AL+hErGcTyDbzsE6hpAz1um6xEn07p7bAvZdCkjP//jA+4ib/xbf+M9EWAy6LIfTZwQGZ9UWOZptPykf/Cy4Djg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vMMEY4jYFzcV3bamt9Vq267PfG+P/sSq8FNFKMoJXnL8qhWYE
	1gqxXu4vMmbG8HsdgnF8DqLGC75gplR/JGWHf2pxneVi2zCSkcQjbKWZ
X-Gm-Gg: AZFdTZckpIlW2HDfIS9BSnGLdiFffhSjf0WMuohon+Fie2N5qvSM0skyzrg4tpWYeGo
	pLM48RBn3KHp8WiqwRL1TIuqSJ8eFkzKeVWIGevw83Z57AhUv+qrnP8oWyCVH7PeJ0tVCKpkwnX
	YNobgna5PA/a3sBhtNUrpMrrSFvZDGMu61E7HoE6bfDHWB4nLlWC0KNt7awJyWAB7qCk0IFNdlH
	9pd0wiYz9iz/ye3mJI0ln8caWTSJmypz9aDYdHmvINWbqS5IbsNd3akznEls6I/WpM0lAR/pnS3
	KQkDwH/2uC9i76Bf8jM4tpJiJPOo97MTO7SvBlfdfgfQxmlN0e95TGu/ceq8rKc8D3uDktpxhcR
	MxvZnQgCtCNV2rKRAt8SVBn13GpcQQsUceLrZWD/kM2qtHkYMyVTaX8L+4DMVWHnqW9PpOPF1Sg
	hig1ACNvAKdT0OxI5oPzgIci5LOrvRR3ZKH5/GhTIxrfVoikyN1l98x+w6EQ5AAqjz5xLxyJdBu
	m9+ZfWGl7eCVsGeLevyWC2MoEtVKumhk28Zs5DA4Mhe+bue5qJhuhdERBE9uZh02RqC32187wvn
	Xf4vYwIRF+IZ1zeHjuWTAk3iCc8tx4gl1rl7Uc7kaKYuk7eRaPrFpzxGrx8vCU5C52cFrQU8fWk
	3THtV2kxUxd/uhn4YDqo=
X-Received: by 2002:a05:600c:848d:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bbeb8d50f9mr278124595e9.23.1796737794315;
        Tue, 08 Dec 2026 05:49:54 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc078c209asm65540335e9.1.2026.12.08.05.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:49:53 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH net-next v24 12/15] net: phylink: add .pcs_link_down PCS OP
Date: Tue,  8 Dec 2026 14:49:06 +0100
Message-ID: <20261208134922.236684-13-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208134922.236684-1-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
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

Permit for PCS driver to define specific operation to tear down the link
between the MAC and the PCS.

This might be needed for some PCS that reset counter or require special
reset to correctly work if the link needs to be restored later.

On phylink_link_down() call, the additional phylink_pcs_link_down() will
be called after .mac_link_down to tear down the link.

PCS driver will need to define .pcs_link_down to make use of this.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/phy/phylink.c |  9 +++++++++
 include/linux/phylink.h   | 12 ++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 1a0fa33c4368..a1bca2b1d087 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1382,6 +1382,12 @@ static void phylink_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		pcs->ops->pcs_link_up(pcs, neg_mode, interface, speed, duplex);
 }
 
+static void phylink_pcs_link_down(struct phylink_pcs *pcs)
+{
+	if (pcs && pcs->ops->pcs_link_down)
+		pcs->ops->pcs_link_down(pcs);
+}
+
 static void phylink_pcs_disable_eee(struct phylink_pcs *pcs)
 {
 	if (pcs && pcs->ops->pcs_disable_eee)
@@ -2025,6 +2031,9 @@ static void phylink_link_down(struct phylink *pl)
 
 	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
 				   pl->cur_interface);
+
+	phylink_pcs_link_down(pl->pcs);
+
 	phylink_info(pl, "Link is Down\n");
 }
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index 9ce66b034437..d53319e67f77 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -531,6 +531,7 @@ struct phylink_pcs {
  * @pcs_an_restart: restart 802.3z BaseX autonegotiation.
  * @pcs_link_up: program the PCS for the resolved link configuration
  *               (where necessary).
+ * @pcs_link_down: tear down link between MAC and PCS.
  * @pcs_disable_eee: optional notification to PCS that EEE has been disabled
  *		     at the MAC.
  * @pcs_enable_eee: optional notification to PCS that EEE will be enabled at
@@ -558,6 +559,7 @@ struct phylink_pcs_ops {
 	void (*pcs_an_restart)(struct phylink_pcs *pcs);
 	void (*pcs_link_up)(struct phylink_pcs *pcs, unsigned int neg_mode,
 			    phy_interface_t interface, int speed, int duplex);
+	void (*pcs_link_down)(struct phylink_pcs *pcs);
 	void (*pcs_disable_eee)(struct phylink_pcs *pcs);
 	void (*pcs_enable_eee)(struct phylink_pcs *pcs);
 	int (*pcs_pre_init)(struct phylink_pcs *pcs);
@@ -693,6 +695,16 @@ void pcs_an_restart(struct phylink_pcs *pcs);
 void pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		 phy_interface_t interface, int speed, int duplex);
 
+/**
+ * pcs_link_down() - tear down link between MAC and PCS
+ * @pcs: a pointer to a &struct phylink_pcs.
+ *
+ * This call will be made just after mac_link_down() to inform the PCS the
+ * link has gone down. PCS should be configured to stop processing packets
+ * for transmission and reception.
+ */
+void pcs_link_down(struct phylink_pcs *pcs);
+
 /**
  * pcs_disable_eee() - Disable EEE at the PCS
  * @pcs: a pointer to a &struct phylink_pcs
-- 
2.55.0

