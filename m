Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765748;
	b=t1YxMtdxhRzxd1wD0ZJt/R8CdfOpxw2CZP9rBY3oSLHGVerB3bix95deEjLkamVJqyEO
	 NmbIplnSIGKX+c0ZdS7wSYf6CZ5OCLaVaSPBE+z3dNmC/GiG2iUKVoO4Qa52xh28Rk8v4
	 cHlpJIKAJI0WewlaHhCHG8ENRsNf4bAF4GunmVHKQCmLRx7XFsId8GWhjQXR9pJtuESCX
	 f2W9jtDtI1yDI6jcQPNFHrYYLdmHvYHEeNqdpoKLf8oYXOBDfn4Ri68QNtTvVnF95WZ3l
	 unrqGcD9UwrgCcimgHmt3J59x6py6v5ULIFiM3Xs0eoGyjHBWTrzpwrOEFVmzSd16Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765748;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jJspxwmv6AjNf8OYJyjpucSu8ZCjWig0hqKGu4/798M=;
	b=oWOVDesjyYy1Q7zKGgB5B/KUXJ4SxhhzIAbihgOd67yW0Dh61D0A/Au39BOSAYod1DEB
	 BGUIKkmR9YRa2CNikUZ7JFz+NA7ynrfN8s5OvB8tSzMsY0HIENZL9N2j7aNnSqw8h2bEu
	 1QSbuZcxrF+Y9E8bCM2c/r5hkcOkvQaJZI1cu3V3zqVNvRKhpJZohvuFX2OVQAQJatIbs
	 WwyV5LWZEKeq0CODY64JJDqtLg6cC2jrnwCaWJ5TwIWitffRz++9p+qZC3k44cD9vzw4/
	 LOj5QIrgGwBh+8aHUW8zOjlikQlPcUMvn8omOBZzdD49lxS5XTRrbY6ibSO2D1napgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ironrobin.net;
	spf=pass smtp.mailfrom=ironrobin.net;
	dkim=pass header.d=ironrobin.net header.i=@ironrobin.net header.a=rsa-sha256 header.s=protonmail3 header.b=BnYRfjTc;
	arc=none smtp.remote-ip=79.135.106.100
Received: from mail-106100.protonmail.ch (mail-106100.protonmail.ch [79.135.106.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD18A606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD18A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ironrobin.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ironrobin.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ironrobin.net header.i=@ironrobin.net header.a=rsa-sha256 header.s=protonmail3 header.b=BnYRfjTc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ironrobin.net;
	s=protonmail3; t=1796765745; x=1797024945;
	bh=jJspxwmv6AjNf8OYJyjpucSu8ZCjWig0hqKGu4/798M=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=BnYRfjTcekDW3ZtRwXXWg/9eAPmkumnl2QQw9+c5/kqlLgHjNmpJK0r1Uaor0u+Tx
	 AHkXqbKljJHYel63JND6UI0qCmi6eRqxoS+sCEzzUHrF3SpFNReZWdnTv+ciN0r4SC
	 HUR028KUi44af5Eybx0QjV+601xl1UJ5nwMa1i8efR1Pm7XQ/xIM8HMZmX9SwoGgsV
	 o89m7NELugIzydndbX3gV7SdA5UboTvnaIvNWAfsGeuKMg9pYq6hqZASHJw7jNe88k
	 akLqBXiEAQFp9DP0ahl9bkcpbvyejX48vOCNYeb7KI0+roqIYRncVlW8Nty5YN5a8m
	 YD/LXckNjZxsw==
Date: Tue, 08 Dec 2026 21:35:42 +0000
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
From: Alex Robinson <alex@ironrobin.net>
Cc: Steev Klimaszewski <threeway@gmail.com>, Jens Glathe <jens.glathe@oldschoolsolutions.biz>, Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] PCI: Avoid bridge D3 on Qualcomm SC8280XP
Message-ID: <20261208213516.3216-2-alex@ironrobin.net>
In-Reply-To: <20261208213516.3216-1-alex@ironrobin.net>
References: <20261208213516.3216-1-alex@ironrobin.net>
Feedback-ID: 54785507:user:proton
X-Pm-Message-ID: bf00bc8fcd47638d1e6cd2a35b335ddbf6d4897a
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
Content-Transfer-Encoding: quoted-printable

Since commit d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable
Root Ports on non-x86 platforms"), suspend entry crashes on Qualcomm
SC8280XP systems when a Root Port enters D3.

Keep PCI bridges in D0 on SC8280XP until the controller-specific issue
is understood and fixed.

Fixes: d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable Root Ports o=
n non-x86 platforms")
Signed-off-by: Alex Robinson <alex@ironrobin.net>
---
 drivers/pci/pci.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba81443dc4670b214d19c783d0e01aa38b..c540641cf706bb06655fb25965b=
6887e6bc881e5 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3085,6 +3085,10 @@ bool pci_bridge_d3_possible(struct pci_dev *bridge)
 =09=09if (IS_ENABLED(CONFIG_X86) && bridge->is_pciehp)
 =09=09=09return false;
=20
+=09=09/* SC8280XP Root Ports crash the system when entering D3. */
+=09=09if (of_machine_is_compatible("qcom,sc8280xp"))
+=09=09=09return false;
+
 =09=09if (dmi_check_system(bridge_d3_blacklist))
 =09=09=09return false;
=20
--=20
2.55.0

