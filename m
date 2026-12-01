Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116175;
	b=Hkyz3lCpBbzQPs7U9k+JWhEXcVcol1HvuNSBCNd5ylQLLWXIDJyytctXGH79TN9N9INH
	 3VKa8NovjjmgRQyIcHOuFtsKtc/eYEd/zenq105UrqfjV1WD+7rZZMOGSIGWvnJdEe9nX
	 vD0yzZ76RAiRAvjTKAywSGSGQWi3iY080MULzF9UOkWCngAcfseSc+f8Q4AGwmDNIzmQf
	 zFAZ6QdZou66kTXMx/7Cz79LUQn4YMBCI/vQ52W5BdqU12OIOYGFNMEMwsATO68koKZGl
	 0F0dwjcGX8B7cTp9JaxXY0+tqP/E5sWGSOwmhjGxgPvfCCn+8u7VLo7WL4YS1x9CM2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116175;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=fjGtWmM8KfnG5TilMProjjN086a2DMj9QEEoduKc4wE=;
	b=ig5NodiCOjf9yCRJb/2Vf4W+Ub1nQrcq7/y1hzl6lcCsjTgqHmik9EOypaUtmVSAXdN8
	 Yo/sMnyCYS67WHEVqKKevOnwnc0HBlGX++7K1xDwJaRUOYb5X1IF7Cx+nhvoZY7gMO0HG
	 4uYTag3D5k9X4a7K9SB7mSS2+dhhNJS9DbP0Xzzr0g1BAJ5/B1kxJWpS3bqsDOK3G26On
	 z2vCc1fgunoF5AHt5rPPA12VyEDoMSmNCDiIoZHpOCtqVQODxPE+05zqJqiuyUOGqrArX
	 ec9r4u2nyXR84mliwJhvpVTE/EJWhBei8tgUpdboPMD3bUELlwJzWvS54n1G07YGNLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=wCFAt4Lw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="BQFKq2/E";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44813606A33D;
	Tue,  1 Dec 2026 09:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44813606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=wCFAt4Lw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BQFKq2/E
Date: Tue, 01 Dec 2026 09:09:31 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796116173;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fjGtWmM8KfnG5TilMProjjN086a2DMj9QEEoduKc4wE=;
	b=wCFAt4Lwf+fs5Fda9UnSPID0xxmDdN+hgpA2qYCquInxCpV+nhDGoeyC6rlJTrfJYHsTt1
	OL5Y0dA+HZlnrPjLhSbxFOZliM9INDJDPMcyCc4qfqy/mZFEKCx9mZQiCTwRxAdcVtkchU
	ZFBTuCLCquAKZ1CimiQEjUMuyx0ORjIVGMZRHOLYg9VmbETj+MewarF6pxTS0N3qfRfSXc
	e5+HpYWkH5bZy6RUhkScxYyxtgGjk7LXVlBbyztvNiNfgWYQioEnCEuVvJJKRA8YsmSsS8
	5Pi7ICwNcle/yUkjV9vrOjRwunu+suclw3DswVSpDZFgBGvkMvGwbgoWvxJzQA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796116173;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fjGtWmM8KfnG5TilMProjjN086a2DMj9QEEoduKc4wE=;
	b=BQFKq2/EkcK+PeHFJoU3HgwvHyXJn3nIXQ+O0QAl+duiM46qneJXulwxEy+KTsHmlKZec2
	wL7XZjCmjXUMcYDw==
From: "tip-bot2 for Peng Fan" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/imx-mu-msi: Fix MSI dispatch through the
 parent domain
Cc: Peng Fan <peng.fan@nxp.com>, Thomas Gleixner <tglx@kernel.org>,
 Frank Li <Frank.Li@nxp.com>, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261115-imx-mu-msi-v1-1-8beb58854ca4@nxp.com>
References: <20261115-imx-mu-msi-v1-1-8beb58854ca4@nxp.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179611617183.1190409.5228197620919649402.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     f4d1b28288245264ee6b8c15d7a119ba609e027d
Gitweb:        https://git.kernel.org/tip/f4d1b28288245264ee6b8c15d7a119ba609=
e027d
Author:        Peng Fan <peng.fan@nxp.com>
AuthorDate:    Sun, 15 Nov 2026 22:11:25 +08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Tue, 01 Dec 2026 10:05:24 +01:00

irqchip/imx-mu-msi: Fix MSI dispatch through the parent domain

Since commit 7b2f8aa005bc ("irqchip/imx-mu-msi: Switch to MSI parent")
the driver creates the MSI parent (NEXUS) domain in
imx_mu_msi_domains_init(), but never stores it in msi_data->msi_domain.
The chained interrupt handler therefore calls generic_handle_domain_irq()
with a NULL domain, which resolves the hardware interrupt against
irq_default_domain instead of the MU domain. Depending on the platform
this dispatches an unrelated interrupt or drops the MSI completely.

Save the NEXUS domain so that the handler resolves MU channel numbers
through the domain whose reverse map was populated when the MSI was
allocated.

Fixes: 7b2f8aa005bc ("irqchip/imx-mu-msi: Switch to MSI parent")
Signed-off-by: Peng Fan <peng.fan@nxp.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20261115-imx-mu-msi-v1-1-8beb58854ca4@nxp.com
---
 drivers/irqchip/irq-imx-mu-msi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/irqchip/irq-imx-mu-msi.c b/drivers/irqchip/irq-imx-mu-ms=
i.c
index 54e8d15..3366fc4 100644
--- a/drivers/irqchip/irq-imx-mu-msi.c
+++ b/drivers/irqchip/irq-imx-mu-msi.c
@@ -237,6 +237,7 @@ static int imx_mu_msi_domains_init(struct imx_mu_msi *msi=
_data, struct device *d
 		return -ENOMEM;
 	}
 	parent->dev =3D parent->pm_dev =3D dev;
+	msi_data->msi_domain =3D parent;
 	return 0;
 }
=20
