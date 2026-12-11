Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995818;
	b=VbS05q7e4JcfSE2/PECZHSq92MeN+wwDUmCfzT1Cxt6PiKn4ICFw8oKER1lO56YwiAy2
	 QUBp8SwxYN/DJmM7NZ284q1dfCD5fswGvPjpCjWF7dptEmw3c91G9Qdp6tZmw0nyHLFi9
	 bLB/d67lxel8Rk9ZGcAqJHRmEKoUAqwt2bYPOc/WNBfA7pDjUnFlnnurEYOrsa/J8Fop0
	 UoLtWkN7KSlC5y+hcljH+15fCPcLdHmZa7HjniuSmVTZscR6/rPdl+qezuozhP7x3DX6F
	 DwjcSlFIBLj/BIF7EIGwBvZ5cBlgyqtbJNX6pTnONRpRt1QWjDcW27mr3khagh+AD2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995818;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=/S0TCvbFwNEqxYv3Lnvrtqs+MksDveLUSIc3nMrYRXE=;
	b=pzGQAdLf+sK5raDPXNOIkbqgyqNCdZM3jzu1Npiy7Qkz4SmWpaQZs3ddk9VEZs71Q8Un
	 /+pAmxe4XcdRiTv6yhaXb0cDruivWD1x57W4cJuNNKHQlc6tCExnMQUZaC5+qk1UuQgGs
	 L+RnFpCv+HDNnzSqnpuHWtQoG+mCRhN84DDroAVLDS86Qi6Lt9lVK/qKdX8ywkt198eX0
	 Fl1eCXzVxMW8qn4UGuDrqhL6LXNoxKzWltP8k6ASTIvHOWIprbK/r8yhjFpHqDhstrEwy
	 x8xdZ6Fof6U678cFGOIDzlflcxuI8Tfo7xkJYGbCewITlSBcry4Z2pDa8/TPNg/uCfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=VwJM75T4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=T2M2RRKU;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E28606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E28606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=VwJM75T4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=T2M2RRKU
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailflow.stl.internal (Postfix) with ESMTP id 532B61301386
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:30:17 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Fri, 11 Dec 2026 08:30:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796995814;
	 x=1796999414; bh=/S0TCvbFwNEqxYv3Lnvrtqs+MksDveLUSIc3nMrYRXE=; b=
	VwJM75T4JhdFYJc4MCYp5p2fm2F4YO/RqJu+X4CHC0oWYyP1+kHrQ7dozga80O+S
	/8uqmtPgcdLjhbWv3wyfOLKlOF0d2Q9mWaMa3CllI4UBd2Jd9rpxbJgyENcF22c2
	WABoW26slitEhAmn87BVSfDh16Vvv2Kid2S7DD46zsimyx8UntxFAmWBYaOroEpL
	PwjtL9GITpJxHJQMcjyJDEU8rsPxy+jPKeYKTA7SIEYAv6YIIIEabFP+Se1z1Dyg
	Mt6BAfYiLpU31AakaUrzrrfJySy9+BHgG66K2NURypot/iAqev0jF0goFpZiykXY
	7tTYuKzp3hHWXlV5Z513+g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796995814; x=
	1796999414; bh=/S0TCvbFwNEqxYv3Lnvrtqs+MksDveLUSIc3nMrYRXE=; b=T
	2M2RRKUzOhidL3q0HG8uRcbDHeqTh7Z11tpeDBuuPZWAdkkYDiLmXSkfWQjwiQl2
	BeNbR2oPQfVDyxdWs1IRc4pzq+A7dBlishUabSIqNZZpbvOrueypxjbvm4GJIkRw
	v7PenpSxhDg7v9un4GPqQRRS5h269SPfc20jdY/3aR3HsUdpX0kbexx/pbAEdRIZ
	xiAkDxy8eIiPc5pKm5pAOZD6zkasnk9vZ4bC1IgtEUnvWibSW2v6xLUoIitntf4s
	8UvKh5bppxtZxmn87zDRqw51ZdwvRmASDa6rpLCL5yLe7Z62sSqfJh7eesui+QbZ
	0FVBJY+K/OHk1TMVhGCHQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796995814; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:NDSJCxZ3lWSosNzLxIY7u2XaT6Mbm0T86tCQ1Uk/w6u7/s/
	24W7pyyZUM0x0ay86Pw+z9oLGvKKPwyWwNdeRgM+9EadQT95VbP2JeB/yOaceex0
	rxc1DVDwS1v7jC5AYHHNlMacO+jn8fITNa/G8xTDzyEihy3T6P1eQHVeA0SdjYYf
	lNBhQnQyp/unIpPIugLX6/qexWBhC1EnBJGob/kSeRUlxuPUZG13ps4VAEQWG65R
	g3gXxac3yCAExgq+uouahjtG7igN2myByvsSA2MGI+XZDffXlUoYoyAhOFhfGrKU
	LV2FEBo7ZqzeiV+GlSV5YWevr+M+JkEHRyQrdlg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:T/bPMYcQ3aXOcS7W5gh990nV7H08ivt8bZqIaAyzMpc=:/S0TCvbFwNEqxYv3Lnvrtqs+MksDveLUSIc3nMrYRXE=;
X-ME-Sender: <xms:5fobawgQ6E3cq2cenEUoCFmvaSYyyX0xEMUDVyjJ0TP9Hv3A_b4-QQ>
    <xme:5foba_iiA8cZ0RjNef5vdJasVZEhOwMG1FKR4OwaNyRr7ZrQx29urbx-RwPQAMIIy
    YYBwF4_hUKvNCUkDKNmIDc_YMdJoV7D8LYP59t55CEURDIWwNUFOU6A>
X-ME-Received: <xmr:5foba2E-gebLb_pg6p2hWJsPaq4-p4N5-tluFYB8I0MQAe9skNsS7zEahg_SWGMR2png>
X-ME-Proxy-Cause: dmFkZTGJqWmwYT1wh0KjFaIcHnC8jpOBdeLt6WOrSbfjwyyEzNIcvlb7fmYhhBT5YXNdwe
    nxcSwgBaUTDx74ViEO0lwbkeFK3iDGgGCgPIqPH5VH+lgsJJFjg2E5Cyb8rpy5tknsqm5o
    34kLygX1PZZcLlfbDF3d9i99sZ8sCkfY0Cu8fJ7r13SIlwa0SaBKXCNxuQpUl+i5cCnnhL
    qoS75MzFH4I+l/K1bt6KXiHLGOkTp1DI/pc3q7iowNQtvKQVMWEF/dTs/Nm0rDdwY22rSz
    S8bQctnziMG7KneyMMQwoIPDhWSClPQDtNExQxgsJmBXySuoPm20mzH/2Oe7RW3i21qLXo
    ZL0UzFdQiTASQnavJBj1FhrJP8YWTBc0oO8NmkSzNSHfsMn/Q3EZ3WoJpI/HDSlYHzAAjM
    V9l3zHnWKEAFXfbjosZb05BbhtWsXPSZgTkYZXm61NAW/1pAcPjL8B6iH5hlS6/35tjoRi
    BrH03UVVs6r4o6pwsDN1AwGI4vMf6KOxADd7t1cG3Ko1RlanvVvEDeuEZO3DazePqk2TnB
    MiGQVW5kJwDOQ+jlBD7kH+/jUrDUeUiLhTx5of0kGi4ChGLGjjbkERYtMOKaF+/FnkTKM4
    CW/h0UzmOEhQgpuE4Ia6qWxLJcceJ+JMo+Zu8v947o+eV5DB8+8LsBnfojWw
X-ME-Proxy: <xmx:5foba0ABKfB8ZBvyu35z0nBwAxNtq_2mIB393e03bz65egc7BYN0VQ>
    <xmx:5foba0Drgjk8VBOz-K9zxXQnXSDPaBgRmGDLOm0SOriLCcJEyL9gWA>
    <xmx:5foba6Od3xg_ImT8nLPNEBXu51rUolXt6l41_hluDdWDrwxAwd6yRA>
    <xmx:5fobawPekfLjhV1kudyvkitlcZK4fpXOSjZJi2IImtiuHu-wGhoOxg>
    <xmx:5fobaxXkYnQ49_XQj0lg1I0QuFQlRuYESXngGllY-CluMiWdByDScjHj>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 08:30:08 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 	arnd@arndb.de, linux@armlinux.org.uk, robh@kernel.org, krzk+dt@kernel.org,
 	conor+dt@kernel.org, alexandre.belloni@bootlin.com, fustini@kernel.org,
 	soc@lists.linux.dev, linux-kernel@vger.kernel.org
Subject:
 Re: [RFC PATCH 0/3] ARM: Add initial support for the Novatek NA51089 SoC
Date: Fri, 11 Dec 2026 21:30:00 +0800
Message-ID: <179699580055.5214.13823005782707062693@fastmail.com>
In-Reply-To:
 <CAD++jLn335W23mGW9J=qj70TomSf2m7dY8oJsby1qxd=Q0WEiA@mail.gmail.com>
References: <cover.1796227386.git.evan.zean@fastmail.com>
 <CAD++jLn335W23mGW9J=qj70TomSf2m7dY8oJsby1qxd=Q0WEiA@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Linus,

The latest revision of this series is v3. I posted it on December 3
using the NT9856x family name in the subject.

https://lore.kernel.org/r/cover.1796311961.git.evan.zean@fastmail.com

Best regards,
Evan
