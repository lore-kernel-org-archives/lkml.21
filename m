Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587646;
	b=p74CLZVpzCuNbQ09DEQY9brMDe9+1/MtThVKy5LH2IGsNKd9YIBSpBWi56p0ZjxSVU7b
	 EJoW4y+sqogT0+XEHZ8t+t36zbm1SUN08/01U9GIlCR4B+dvw77EfEKSgQKpRXqHbgWrg
	 o6zWNS/68I8vetv1eG7gBKTMXZWAbIJUbbLg8Ik+TIxlYSvZLKDtxwwzMzLaoENwrFPpo
	 2K0ZYbZcYfqCQn65osPg9eoH99gYi4jyr8ofZqPphGjHsbMX8vArOhYBBtEFRnl4KX5Qc
	 DFCUM5/YX74wBU8mvDyReuCarD+vifo6S8Y/vosdxgbUVhir6J9HCBRS1P3vDA70JKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587646;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ibO1KLSVp0TV2Nte6DHk/vbvBTopAQHp5jYdzVqmnHQ=;
	b=QxZ6E3gkAByhM/qswWxJbbcXXmBiTHJrwKmD1kQILO35RMH81Uh3TFw9zZzgFvzxa/bO
	 KSMKNyLSYryJqnt1G3KXp3ehRyu2hgi8VmExjj5sSm9B5MhpKZcEvFA053uc8KohbKs1+
	 F5kptZo5CJuI3iwSvbIb8dHS9g1Po9QzrJO+WWXvrgnXBe1Kj7jf/RYrbS25FxsXe2EjK
	 stcrza9XQLSS8RuRrNcYIWca4oGF1VsoQ+efTREeC6QTfnrj6Q85AcZrYLh35ymvMQCgp
	 93HikYLOBLyd3YLzXL5SaFNNhBUzijMRI9KFrdd4y/W54h8GvVHrlaCc3wS1WGi6DaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=V7aFt4ni;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B13606A31F;
	Sun,  6 Dec 2026 20:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B13606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=V7aFt4ni
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id AA03240E023A;
	Sun,  6 Dec 2026 20:07:22 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id kuFrBS4PxkaY; Sun,  6 Dec 2026 20:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796587638; bh=ibO1KLSVp0TV2Nte6DHk/vbvBTopAQHp5jYdzVqmnHQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=V7aFt4niUNXnbsjYGsLz/yvqxO3Itgrmq0F12dV4TwK06EkDfJ0K/G6HP/iF7pNnf
	 nOyawU2Ey7yao9FPk/XUWyuP9LapRBDbt8Bx+rOk33L57PlmKVeug/bOxrzXTCvD4p
	 y9lVOLMGa4Q7ttVN0HfYe7bqfeooCMX692o9O0NTFvx5VbiF4JAAR1PCiYW07cKZ9c
	 BvaZvvRTKfwxqUVmaSrWqqSmPJ892QMTJYtn2SZcTYTlKoJjIpZ8X0SGnADr2YNdI4
	 eN6vponWVytsWHO3Pq09VBhmngGHwQUp7RXAZ3eQUTXlP/OKFbD8tQgKlh0T9u148x
	 DYEENDOm9NGuu8+Vjj9kFP/9wUTLoxVUVyJQ1ofx+xxYrf0zibB9/DqjWlez4PGFkE
	 McTuKQH7hjs1nnxzdWKzGFFjzfNmYoAaOSGcffLJS0pl8NDfzeNLtYFoRlkJmweL6+
	 FU43NN3V3tNcIgdyyFfH+fRDCc7TkMOXtHXR1UagR2vcwJDXwTguIqgIMCIuy1TNNV
	 a4611i8jBsfjyyGZEKtt0hxixMSmJkqzYRiPhGFjCT+67cghe/XdOgcJ+89sFn12GG
	 Xsz7K9t2aLcufcVw0qfZL11ilMmQcQGf9ernCBZfLmXLlbSonQfwiklzQHhbAnKO4E
	 nzxZYECNUZCLTzFmApGb7F0A=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 4C96440E01B5;
	Sun,  6 Dec 2026 20:07:04 +0000 (UTC)
Date: Sun, 6 Dec 2026 12:07:01 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Tony Luck <tony.luck@intel.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Subject: Re: [PATCH v8 06/10] EDAC/aspeed: Allow reporting an error without
 an address
Message-ID: <20261206200701.GCaxXAZcRS625bMHbj@fat_crate.local>
References: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
 <20261205-edac-v8-6-8a27981a6053@aspeedtech.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261205-edac-v8-6-8a27981a6053@aspeedtech.com>

On Sat, Dec 05, 2026 at 08:53:38AM +0800, Ryan Chen wrote:
> Prepare for the AST2700, which has only one failure address register
> for both corrected and uncorrected errors. When both happen at once,
> one of them has to be reported without an address.
> 
> Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
> ---
>  drivers/edac/aspeed_edac.c | 38 +++++++++++++++++++++++---------------
>  1 file changed, 23 insertions(+), 15 deletions(-)

Does that work too?

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index bc5f4b22f2fd..257d9d50cdf6 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -39,6 +39,12 @@ struct aspeed_mc {
 	enum mem_type dram_type[2];
 	unsigned long mtype_cap;
 	bool unlock_needed;
+
+	/*
+	 * Chip has a single error address register so on multiple-error
+	 * reports only one address can be reported.
+	 */
+	bool single_addr_reg;
 	irqreturn_t (*irq_handler)(int irq, void *arg);
 	void (*set_irq)(struct driver_priv *priv, bool enable);
 };
@@ -78,6 +84,8 @@ static void mcr_update_bits(struct driver_priv *priv, u32 reg, u32 mask,
 static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
 {
 	struct csrow_info *csrow = mci->csrows[0];
+	struct driver_priv *priv = mci->pvt_info;
+	const struct aspeed_mc *mc = priv->mc;
 	u32 page, offset, syndrome;
 
 	if (!rec_cnt)
@@ -85,16 +93,20 @@ static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
 
 	/* report first few errors (if there are) */
 	/* note: no addresses are recorded */
-	if (rec_cnt > 1) {
+	if (rec_cnt > 1 || mc->single_addr_reg) {
 		/* page, offset and syndrome are not available */
 		page = 0;
 		offset = 0;
 		syndrome = 0;
-		edac_mc_handle_error(HW_EVENT_ERR_CORRECTED, mci, rec_cnt-1,
+		edac_mc_handle_error(HW_EVENT_ERR_CORRECTED, mci,
+				     !mc->single_addr_reg ? rec_cnt - 1 : rec_cnt,
 				     page, offset, syndrome, 0, 0, -1,
 				     "address(es) not available", "");
 	}
 
+	if (mc->single_addr_reg)
+		return;
+
 	/* report last error */
 	/* note: rec_addr is the last recoverable error addr */
 	page = rec_addr >> PAGE_SHIFT;
@@ -106,10 +118,11 @@ static void count_rec(struct mem_ctl_info *mci, u8 rec_cnt, u32 rec_addr)
 			     0, 0, -1, "", "");
 }
 
-static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
-			 u32 un_rec_addr)
+static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt, u32 un_rec_addr)
 {
 	struct csrow_info *csrow = mci->csrows[0];
+	struct driver_priv *priv = mci->pvt_info;
+	const struct aspeed_mc *mc = priv->mc;
 	u32 page, offset, syndrome;
 
 	if (!un_rec_cnt)
@@ -117,22 +130,25 @@ static void count_un_rec(struct mem_ctl_info *mci, u8 un_rec_cnt,
 
 	/* report 1. error */
 	/* note: un_rec_addr is the first unrecoverable error addr */
-	page = un_rec_addr >> PAGE_SHIFT;
-	offset = un_rec_addr & ~PAGE_MASK;
-	/* syndrome is not available */
-	syndrome = 0;
-	edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci, 1,
-			     csrow->first_page + page, offset, syndrome,
-			     0, 0, -1, "", "");
+	if (!mc->single_addr_reg) {
+		page = un_rec_addr >> PAGE_SHIFT;
+		offset = un_rec_addr & ~PAGE_MASK;
+		/* syndrome is not available */
+		syndrome = 0;
+		edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci, 1,
+				     csrow->first_page + page, offset, syndrome,
+				     0, 0, -1, "", "");
+	}
 
 	/* report further errors (if there are) */
 	/* note: no addresses are recorded */
-	if (un_rec_cnt > 1) {
+	if (un_rec_cnt > 1 || mc->single_addr_reg) {
 		/* page, offset and syndrome are not available */
 		page = 0;
 		offset = 0;
 		syndrome = 0;
-		edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci, un_rec_cnt-1,
+		edac_mc_handle_error(HW_EVENT_ERR_UNCORRECTED, mci,
+				     !mc->single_addr_reg ? un_rec_cnt - 1 : un_rec_cnt,
 				     page, offset, syndrome, 0, 0, -1,
 				     "address(es) not available", "");
 	}

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
