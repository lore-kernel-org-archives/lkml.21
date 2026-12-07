Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665907;
	b=0EYVj/tvQ7CwNpDpTB+gGxAZRhYUnpdrvKYfj0iuB2WFdanrxL8Vyqs/8xbNnN3Op1cf
	 aySCTVE8Ip01nhrCI84mvj9h17HIKzCcnKNn4GhqnF0q8BULR6A8pQs6Tc9fO+cC2BxIY
	 E3DGI3lXNB417MOX0Ix4htzIBivAkpuci39TLzmooj4bbNbydHi96pWKHuyaplRKRbGH9
	 MyGTlWVAbgoTlLJlbEs/exGzj8++0eFFk6ov0NoCl9gxxRUqqopmwrul1wbOkK8mLTuMv
	 2I6E6Ek42TugzaIKZ+LgB72VXx61D1TVgg/0HjLcsYrAITCnfxXC84Akx2MApAYE07A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665907;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=u0/0h7+2NWKteQmfW7VOuG1xCgl4kwhjTrkdWhx/GFs=;
	b=KDGRQoBemTs86AX2T7TOmqzRsznom6/G0BxjkMaFcSX0nJYCSWJ5CvXVDONwGQ2RJBoD
	 4/tej83eQ4oCWOXLT9um57C9dCpZWdnv3JFntaVaX/XikKVocyNG5E2k93fSHZ8ko/k02
	 8Ps9WJjJrSvZlBS4Zd4kvF0x3DFlCjidK+42VA9Vjty+3Ylz5fE/1rdebqpM2Mqia+XJf
	 ZEa9wYHLHNYoUk7+KYNKGlvdiTjayGIU7Jk4RtOAwo4f9N2QGAXw2xe8lkKhoc33DYviv
	 yfVWhPAEBmSQc3U8Umaa3rJFQP7fTs2xaoZ3NmHdniDzYK0pUub7qfANb9HPU6qJKTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=yY4uNzIo;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=N9qTcm7c;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EDB606A685;
	Mon,  7 Dec 2026 17:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96EDB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=yY4uNzIo;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=N9qTcm7c
Date: Mon, 07 Dec 2026 17:51:43 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796665905;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u0/0h7+2NWKteQmfW7VOuG1xCgl4kwhjTrkdWhx/GFs=;
	b=yY4uNzIoayQ6GQvpacqw49dqpDSD+vVu1FaT8HOaUnJ6hoDbcZkAXRvWNH4lcOnhi7Ufz3
	7ug9B+w+B+6ZlMUzc16wZTM4e6Whe1WSJqUAYe2u0CJpJPu8PbIi3R5CZO4yy/FezY2WwX
	hhCG6At30egIWM5Uc0GfeUMg16XAxzacMMqKnDbDx0ENVQKOCew6S8jrLGozcPKU3AnCQu
	0KNQcIvaFkM7IvqBhrDx4NnVa+iYBAVjDdyzwLg72lzY+IGp7jZ9Kkl/fqh6tWZeo9g8Q+
	Am1g1PKZXNp8+xw2LhXIwqxZFHbJXKPi+uJPVmuCagTR6l2P0ZF/sxNsLDa7cw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796665905;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u0/0h7+2NWKteQmfW7VOuG1xCgl4kwhjTrkdWhx/GFs=;
	b=N9qTcm7cwgqpSfa9v27KRkMrRvXzqStazYFyE89eMswfJRUQzQ+jpRJs0eYHnRMhesK0Hg
	F0DzRcwRX83JRoDw==
From: "tip-bot2 for Fil Dunsky" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: irq/drivers] irqdomain: Pass temporary data to initialization callbacks
Cc: Thomas Gleixner <tglx@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261205-cs75xx-intc-v8-1-a8159d212d38@gmail.com>
References: <20261205-cs75xx-intc-v8-1-a8159d212d38@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179666590354.2286038.8876670885407249530.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     56127c0c62a420268f5c5ffefa86b96017b7cd94
Gitweb:        https://git.kernel.org/tip/56127c0c62a420268f5c5ffefa86b96017b=
7cd94
Author:        Fil Dunsky <filipp.dunsky@gmail.com>
AuthorDate:    Sat, 05 Dec 2026 22:59:40 +03:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 18:47:43 +01:00

irqdomain: Pass temporary data to initialization callbacks

Interrupt controller drivers may need the same temporary setup data in
both their generic chip and domain initialization callbacks. Passing it
through host_data requires managing its lifetime outside the core and
risks exposing the transient pointer with a published domain.

Add init_data for the initialization callbacks and clear it before
the domain is published. Callbacks must not retain this pointer.

Suggested-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261205-cs75xx-intc-v8-1-a8159d212d38@gmail.c=
om
---
 include/linux/irqdomain.h | 7 +++++++
 kernel/irq/irqdomain.c    | 3 +++
 2 files changed, 10 insertions(+)

diff --git a/include/linux/irqdomain.h b/include/linux/irqdomain.h
index d8caafc..2c5b9a2 100644
--- a/include/linux/irqdomain.h
+++ b/include/linux/irqdomain.h
@@ -149,6 +149,9 @@ struct irq_domain_chip_generic;
  * @gc:		Pointer to a list of generic chips. There is a helper function for
  *		setting up one or more generic chips for interrupt controllers
  *		drivers using the generic chip library which uses this pointer.
+ * @init_data:	Temporary private data for the domain and generic chip init
+ *		callbacks. It may point to stack memory and is cleared before
+ *		the domain is published. Callbacks must not retain this pointer.
  * @dev:	Pointer to the device which instantiated the irqdomain
  *		With per device irq domains this is not necessarily the same
  *		as @pm_dev.
@@ -188,6 +191,7 @@ struct irq_domain {
 	const struct msi_parent_ops	*msi_parent_ops;
 #endif
 	void				(*exit)(struct irq_domain *d);
+	void				*init_data;
=20
 	/* reverse map data. The linear map gets appended to the irq_domain */
 	irq_hw_number_t			hwirq_max;
@@ -325,6 +329,8 @@ struct irq_domain_chip_generic_info;
  *			domains are added using same fwnode
  * @ops:		Domain operation callbacks
  * @host_data:		Controller private data pointer
+ * @init_data:		Temporary data for the domain and generic chip init
+ *			callbacks. It may point to stack memory.
  * @dev:		Device which creates the domain
  * @dgc_info:		Geneneric chip information structure pointer used to
  *			create generic chips for the domain if not NULL.
@@ -345,6 +351,7 @@ struct irq_domain_info {
 	const char				*name_suffix;
 	const struct irq_domain_ops		*ops;
 	void					*host_data;
+	void					*init_data;
 	struct device				*dev;
 #ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
 	/**
diff --git a/kernel/irq/irqdomain.c b/kernel/irq/irqdomain.c
index 4fdcb6d..daa7894 100644
--- a/kernel/irq/irqdomain.c
+++ b/kernel/irq/irqdomain.c
@@ -332,6 +332,7 @@ static struct irq_domain *__irq_domain_instantiate(const =
struct irq_domain_info=20
 	domain->flags |=3D info->domain_flags;
 	domain->exit =3D info->exit;
 	domain->dev =3D info->dev;
+	domain->init_data =3D info->init_data;
=20
 #ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
 	if (info->parent) {
@@ -353,6 +354,8 @@ static struct irq_domain *__irq_domain_instantiate(const =
struct irq_domain_info=20
 			goto err_domain_gc_remove;
 	}
=20
+	/* The temporary data may live on the caller's stack. */
+	domain->init_data =3D NULL;
 	__irq_domain_publish(domain);
=20
 	if (cond_alloc_descs && info->virq_base > 0)
