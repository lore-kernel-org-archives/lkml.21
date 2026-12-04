Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420064;
	b=tqPolDXMKDD6d5qaDmvYf7Vv3eXke9093p7M3isA4dshjF4WFbcapZP7rKEJzMj1wh/1
	 r5EJvVqWkUshURj0iuA3l6dADwFmjVlHydry4XebCeUMESbXyjKV/+shMfdW2VZ6ea7Gu
	 4Rp92bWo6hggp6C5fKnfduFFV9RyrOIHGUj62bLJVBMVewGerQ9+g1LTC9ruHhu7fnWza
	 kbXN7q5iSWr5al6VFcTrIKFcO/ggquUPgf7H4jd/mocxk65wzXe2KAg1ZGZTlcQJ9L8IQ
	 fsw98bSglNUoHG1ve4dK8YS0C1eBPlSrNFKKrA0fPSvV8xFd6kY7RKOW/Nf0gbAGl6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420064;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=JWsFFHJq4iZANfhO0u+dWbXgW7iXRZwKK1cjPFr/lkk=;
	b=sK5F+tmtnDwT8Yj2xOzLvzJsE5EFdhjHtrpr1n9dL9PddAhuR6QnrMJt80NdBOOs0AxO
	 rzAbQXq3QjZRZpzZDkEpptLsxWjz/QQkw7uYRKFSweny65bU4MgmCYx+2MlKCPDGdqSw4
	 8xcRndIvOdF6QhEUAEpJtznSVbFG1sY8rR7L5xQnefEWrw93VdjIPmu1WiwM7A4RrSyIg
	 a/lVXUwDNzu2IBQeGXRweefRKP0oE+SY9g7orh7wYORLvH5PiC7dDrw7xkMlSQif/lder
	 oNcyy1Z0VUF2eIK6y1wuMrIIq/uAZkg7PzbDHdruDkp5bKmELy115POdZ4wG7fUxKmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Uz8YS3va;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36551606A338
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36551606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Uz8YS3va
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C8C8DC026DF;
	Fri,  4 Dec 2026 21:34:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CA830603C4;
	Fri,  4 Dec 2026 21:34:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B3DE511EA0CC9;
	Fri, 04 Dec 2026 22:34:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420062; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=JWsFFHJq4iZANfhO0u+dWbXgW7iXRZwKK1cjPFr/lkk=;
	b=Uz8YS3vatjNSqoHBV8+Jj95ZtL/SSnimmJqIuoVLvVuNo8yX+9pvI9/rOVNloGEJuszQR7
	27Nqe4/89TYxXavsHIimPMC+3XNS7dZPadoy9Vy+43XjXNKEWiHNV0FhbbWQlUl35DDtZJ
	haGh3HJMHp3D0HHneT0G+aU9TKjBqyoiVY2roaya7VNwpSkXN0/WDPFuAZ1iDccnOqAK5U
	uhmqLLGw1DsdjzJigJ1AnHSFCc/8nGARMW70vKsP8txL3kbo3YwSDNgILUqgWCcLAtRqb4
	k/tiGd+7H4DeU8yur2DH6hFVGxuban6ep1VnXjpPUoqSUZlnQBFQSDOwm2UgIA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Ziheng Wei <zihengw03@163.com>
Cc: stable@vger.kernel.org, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261204091047.1768390-1-zihengw03@163.com>
References: <20261204091047.1768390-1-zihengw03@163.com>
Subject: Re: [PATCH] mtd: nand: ecc: release OF node reference when
 platform device is not ready
Message-Id: <179642006147.1379194.2248076284569683213.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:34:21 +0100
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 04 Dec 2026 17:10:47 +0800, Ziheng Wei wrote:
> In nand_ecc_get_on_host_hw_engine(), of_parse_phandle() acquires a
> reference on the nand-ecc-engine device_node. If of_find_device_by_node()
> returns NULL, the function returns ERR_PTR(-EPROBE_DEFER) without calling
> of_node_put(np), leaking a device_node reference on every deferred probe.
> 
> Call of_node_put(np) right after of_find_device_by_node(np).
> 
> [...]

Applied to nand/next, thanks!

[1/1] mtd: nand: ecc: release OF node reference when platform device is not ready
      commit: dab547f4666f6649360053a95104b8c4480f46a8

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

