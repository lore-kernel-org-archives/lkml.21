Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.86.107.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415481;
	b=c16vw/yPRrcuGykFuUb0IKUzOj6HdpUBR/OmVG+BEIhNmaNVsbJ5oPxS9YCdN2ksBm5L
	 JSaUMEnSgdGPWvzGJOdsY5lpLFcOE8Swx8G2xonT07ZW7/OW5XUirlpesgLo0gxTzl4cS
	 V+BHsJgBou5vQ4C+2RMKxjO0PHljDgnrBbqe2c8M9+uLObOH6WWn5XHn5XHhsfhQW78qS
	 DBO88As1q1G/jZL6KiSpIMiWn8/JPHBnjTzwzCQyjtXLEUGsikcdN85l2mzpMrYLwPV2H
	 rcypuQpWTXGfGqHPWooun/+Mc8niiBK48AHGu27vGOl1xKiiWJepPZgCtcLNL13loRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415481;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=7EWAFwmcMddBOjMcSfgo8LI3a65SoU8Rj76n4zKGbp0=;
	b=u+e2d2EKDzegiSP7Qo5KH81TE0j5h4KdaKwULaRROPZ1NSaM/ya31x1Hck8GqKvfLpKu
	 QQ76cvhKi/Q0FsiQ09520teLM2oQIOY2vKFg9VrTFEMwChkVcLyMpVeGYE7vfIheTKV3g
	 rKO40guSJ8GeAyf9tHe6pN3Ro57zrBKNR/1eSpbnXMtGRn5h7RIC2ysindU+K+wQRlP12
	 7g2pxIUvUCzkXRk19PcZauu6CSt86I5dtIbDbFsauO0EOd2wun8BHE0FfWg2dLw4BsBey
	 LgWg7hlQF7E2zUZH3KN5y5+TFpkxKvpQNzsstQZ8XKqdK3A4QRhFV7KRJ/u4b0wWBmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rendec.net;
	spf=pass smtp.mailfrom=rendec.net;
	dkim=pass header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=wz+C7YWI;
	arc=none smtp.remote-ip=80.86.107.70
Received: from mail.mindbit.ro (xs1.mindbit.ro [80.86.107.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21CF606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rendec.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rendec.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=wz+C7YWI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1798415472;
	bh=QVvWKy5dxperUOb39twgFuUNEeUwiUSJN9Ef3r3NTE4=;
	h=From:Subject:Date:To:Cc:From;
	b=wz+C7YWInkOM3dq0CwRXR6DfB4ahdp/H/KufI7bT9BxoSjP4WiIygXDOAbXtrKfzh
	 44eqcifeSOMAik+nHM/k94lU+g9wp0hKOynWKuGTeVeHS7L6dMCiLdLyL4XyaWgmcH
	 +nGeo1a9PoCpsD9+tsASuj2JEmmkbhgORyAALJ56i0WLtBMVvB56bbv2WSxc3Zrsgm
	 gJPJec39PDf9un5iyuamkScdKZtv5zM4Kb41ocGjM7/C4IkiEnf5zesw1D6sWFDQsX
	 KH4B0+DWeZn6Hg47nk1xrT41MBMQbP30ik1RMm1lf1BucxxCMdeh9prrFhdPIoyZpt
	 LEIbr74POEPFA==
Received: from dog.kanata.rendec.net (unknown [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id B5CEF1C0117;
	Mon, 28 Dec 2026 01:51:11 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Subject: [PATCH RFC 0/2] irqdomain: Track domain ownership and parent
 domain lifecycle
Date: Sun, 27 Dec 2026 18:50:14 -0500
Message-Id: <20261227-b4-irqdomain-lifecycle-v1-0-eeea1f048e31@rendec.net>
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
X-B4-Tracking: v=1; b=H4sIADakMWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNz3SQT3cyiwpT83MTMPN2czLTU5MrknFRdA7MUY6MUAwNDSxMzJaD
 mgqLUtMwKsMHRSkFuzkqxtbUAQAX73W0AAAA=
X-Change-ID: 20261227-b4-irqdomain-lifecycle-06d32d001946
To: Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, Radu Rendec <radu@rendec.net>
X-Mailer: b4 0.14.2

This is a first step in handling the lifecycle of hierarchical interrupt
domains. It is a framework to prevent the kernel module that implements
the parent domain from being removed while child domains are present. It
follows the guidelines in [1] and aims to solve #1 described there.

To be clear, this is just the framework, and nothing is fixed *yet*.
That's why I'm sending it as a RFC. I want to be sure I'm on the right
track before I go on and make changes to existing drivers. Assuming the
feedback is positive, my plan is to include additional patches in the
series that change the existing drivers to use the framework. More on
that below.

The suggestion in [1] is pretty straightforward: add an "owner" field
to struct irq_domain to track the owning kernel module, then change the
core irqdomain code to take a reference on the parent domain's owner
when the child domain is instantiated and release it when the child
domain is removed.

But there are some synchronization subtleties that make this a bit more
complicated than it sounds. Child domains are typically created in two
steps: first, a pointer to the parent domain is obtained by searching
the global domain list; second, the child domain is instantiated,
passing the pointer to the parent domain that was obtained previously.
* There's nothing that prevents the parent struct irq_domain from going
  away between those two steps, and if it does, the pointer to the
  parent domain is a dangling pointer by the time it's used to
  instantiate the child; the "owner" field inside is useless. Patch 1
  aims to solve this by adding a refcount to struct irq_domain, to
  protect the structure itself.
* Even with that problem solved, the parent's module can still go away
  between the two steps; the pointer to the parent struct irq_domain is
  no longer a dangling pointer, but the owner field inside it is. This
  is addressed in Patch 2, which also adds the owner field itself. It
  piggybacks on the existing mutex that protects the global domain list
  and the strict ordering enforced in irq_domain_remove(): the parent
  domain is removed from the list before the module goes away, so if the
  domain is still on the list, it means the module is still alive. When
  the child is instantiated, the list is checked first to make sure the
  owner field is still valid.

The patches were written with the intention to *not* break the existing
drivers. That's why patch 1 adds a new set of helper functions that look
up a domain (based on fw/of). These helpers take a reference on the
struct irq_domain, and that reference must be explicitly dropped. To use
the newly added framework, existing drivers will have to be modified to
use the new lookup helpers and drop the reference.

[1] https://lore.kernel.org/all/87cxrck73a.ffs@fw13/

Signed-off-by: Radu Rendec <radu@rendec.net>
---
Radu Rendec (2):
      irqdomain: Add a refcount to struct irq_domain
      irqdomain: Add an owner to struct irq_domain

 include/linux/irqdomain.h | 56 ++++++++++++++++++++++++++++++++++++++--
 kernel/irq/irqdomain.c    | 66 ++++++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 113 insertions(+), 9 deletions(-)
---
base-commit: b4e90b589365b3c14d623a839b5fbece80cbe843
change-id: 20261227-b4-irqdomain-lifecycle-06d32d001946

Best regards,
-- 
Radu Rendec <radu@rendec.net>

