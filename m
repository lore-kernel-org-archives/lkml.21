Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.86.107.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593436;
	b=k1DleCcKHqvLC876yhBKFLv/KT4kCR7Qqvz3Km3np4DF2a0v73xKxHmxE2NxBGLaJAFl
	 +4xvxBmBxgR7VzigSniWQznf3HEb8hXMIS3/xvOXcCYnRLkNeKF7WoWksreFApf21AuFM
	 wNHzplRxmB61MA17eOV+23bZrOdQFa7X59Fc3Vct/1sUsoXQ1RoL5qz/wjL2/CySxKz/I
	 9US+/g4sNnlWxS+bLMYXUtO0UJrxF3XqC8AD09yJShQM4L3ixIXg3B0EfIDsz8rNVtuii
	 p2kSJNelcyXg5sl/3MfluB16Obr+XquZ0wnNj1hfI4mdFmQKhdRbXqSUBS7eg6f79jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593436;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=RYtSxadwLD3EGnBgAY/gh7sbUubes0/ac/AhwoGRH5Q=;
	b=Ho+/ue1gZORwNMRyfl4aVPXQwSynw+qztdVX7cjOQeClmNd6fulawiCT6aJ1N3boHgzc
	 M/t6oSupR6xD0PnDfy+4zLBaGdu9vtr4PKAmXjs+hw/goQad7NxfzcKb5I491kDpLsd61
	 9bvcb1lfM064xZy7JJHRGdayp5jxhdnIXOhoPtV1qhUEsot+DhQE+WumMhfnMnMWQzk7J
	 EKrfC8wr+fZnJhvzzSp0402jTdc44E7aioZilN1IAItwJfxhq2Mcg3VwdwHjkFNlm24RC
	 3b7gpVH8MeEb6Xn5DbHUFseXTRo6ZgtFUEA6RvBjJ6sUXl+IRc7JPwqXFmy9P+iJ9TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rendec.net;
	spf=pass smtp.mailfrom=rendec.net;
	dkim=pass header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=pKItp0cU;
	arc=none smtp.remote-ip=80.86.107.70
Received: from mail.mindbit.ro (xs1.mindbit.ro [80.86.107.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A21E9606A68A
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A21E9606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rendec.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rendec.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=pKItp0cU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796593434;
	bh=52+r98OoknYtl6iBxkUOoJlgtq6G8sxxbO0+lsS9TBk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=pKItp0cUacI1a35/SQppNvBVwxbmJYihev1Fk7rQ5EWHg3sdkzNzH9WwS5RdHAgdE
	 IHkUrupBYqLx0FboPLiVyDiJAKWr4sujqTHy/mixCsA5jEQMsZC3BlIImY4IQupjIM
	 YCVkgt+hZvbMga3g0vzR5avIcjcxEgFZ3n658zjmErG2Mcxy+10zJ/GHAs+HWnnRHe
	 D2RsGUIpDqET7hMQHVKIAQtu7eYLmyzOJAMrUsVZI2SnzjCzCsmwfZUsEIJhj5ZhWC
	 6bifh5jvfyOiqek4hEtKbwdYDwKriaAmiQjT7T0An7kPujGl7VRbOL4tRewOB/QjMH
	 HFRTcAzb9xj/w==
Received: from dog.kanata.rendec.net (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 108ED1C00FA;
	Sun, 06 Dec 2026 23:43:51 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Date: Sun, 06 Dec 2026 16:43:06 -0500
Subject: [PATCH 4/5] genirq/irqdomain: Add
 devm_irq_domain_create_hierarchy()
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
Message-Id: <20261206-irq-rm-mappings-v1-4-47f61a6ef487@rendec.net>
References: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
In-Reply-To: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
To: Thomas Gleixner <tglx@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Zhipeng Wang <zhipeng.wang_1@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Fabien Dessenne <fabien.dessenne@st.com>, Marc Zyngier <maz@kernel.org>
Cc: linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, Radu Rendec <radu@rendec.net>
X-Mailer: b4 0.14.2

irq_domain_create_hierarchy() has no devres-managed counterpart, so a
driver that wants a hierarchical domain tied to the device lifetime has
to open-code an irq_domain_info and call devm_irq_domain_instantiate()
directly or use devm_add_action_or_reset() and implement a callback.

Add devm_irq_domain_create_hierarchy() as the devres-managed sibling of
irq_domain_create_hierarchy(): it builds the same hierarchical
irq_domain_info and hands it to devm_irq_domain_instantiate(), so the
domain is removed when the owning device is unbound. The return
convention matches irq_domain_create_hierarchy() (NULL on failure).

Signed-off-by: Radu Rendec <radu@rendec.net>
---
 include/linux/irqdomain.h | 41 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/include/linux/irqdomain.h b/include/linux/irqdomain.h
index 6774a8d542b0fa50201cf7f5582667e5a25042c3..290f76352b985ff789f2ae7f7421087252b48110 100644
--- a/include/linux/irqdomain.h
+++ b/include/linux/irqdomain.h
@@ -638,6 +638,47 @@ static inline struct irq_domain *irq_domain_create_hierarchy(struct irq_domain *
 	return IS_ERR(d) ? NULL : d;
 }
 
+/**
+ * devm_irq_domain_create_hierarchy - Add a irqdomain into the hierarchy
+ *                                    and tie it to a device lifetime.
+ * @dev:	Device that owns the domain. The domain is removed via devres
+ *		when the device is unbound.
+ * @parent:	Parent irq domain to associate with the new domain
+ * @flags:	Irq domain flags associated to the domain
+ * @size:	Size of the domain. See below
+ * @fwnode:	Optional fwnode of the interrupt controller
+ * @ops:	Pointer to the interrupt domain callbacks
+ * @host_data:	Controller private data pointer
+ *
+ * If @size is 0 a tree domain is created, otherwise a linear domain.
+ *
+ * If successful the parent is associated to the new domain and the
+ * domain flags are set.
+ *
+ * Returns: A pointer to IRQ domain, or %NULL on failure.
+ */
+static inline struct irq_domain *devm_irq_domain_create_hierarchy(struct device *dev,
+								  struct irq_domain *parent,
+								  unsigned int flags,
+								  unsigned int size,
+								  struct fwnode_handle *fwnode,
+								  const struct irq_domain_ops *ops,
+								  void *host_data)
+{
+	const struct irq_domain_info info = {
+		.fwnode		= fwnode,
+		.size		= size,
+		.hwirq_max	= size ? : ~0U,
+		.ops		= ops,
+		.host_data	= host_data,
+		.domain_flags	= flags,
+		.parent		= parent,
+	};
+	struct irq_domain *d = devm_irq_domain_instantiate(dev, &info);
+
+	return IS_ERR(d) ? NULL : d;
+}
+
 int __irq_domain_alloc_irqs(struct irq_domain *domain, int irq_base, unsigned int nr_irqs,
 			    int node, void *arg, bool realloc,
 			    const struct irq_affinity_desc *affinity);

-- 
2.47.3

