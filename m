Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.150.92.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049653;
	b=AxlKrXX8BZqr7ZVpzyfvbaG8WaHzx1JZ437FPyFcFYn88sA4sQ6MHpYJPyn5GUUiRDzb
	 N/8NPC+bmDpBNjs7NYefyb3jXqagDkumhHqIEJ+CyPeZqiclOPDHEW2xB/Zx3fUSoBtTL
	 tgtpJxT/h3E6kyXcJR1SagqZnXlRpT3ALnRo2rpPY8vM/1P/NHG1z6lWBoJ+yjwUjTLEo
	 5hpMV8D24rZE4uErFcrpUHJ32hbnCJFZLHXkQ/XwxHlnWNaNr7b8W3zBa9HTse3xUvdZB
	 /J49XmP2kCtHeW0hQ4O+brhladzx1tJMbKdBnmB/ugaqVbL1MppRjToSHnn9spzM7ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049653;
	h=DMARC-Filter:Received:Received:Received:X-Authinfo:
	 X-Hiworks-Remote-IP:X-Hiworks-User:X-MailFrom-INFO:Received:From:To:
	 Cc:Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sNYJ+nx74diYSMmfsFdSgFQsnL8Q15G/8nwv7NTPD9A=;
	b=H5/DP41+Z8MhLjrL/R5WqatvxWt6Wl+DLw6CdmsfjO78NJUcs5k95DeSKquUlE5NUTZN
	 1tRHAJq1/ETxEEpr3nkl8uKltMkIQoMT2TCkTseMUUr8DV0KlwPEhJ6J+K8jc3aMTcRJM
	 lsdfs0iqQ1ozcAgMJ77Qt6zeO2rZcZzZz2+1PvIU86IrYwlDLl508oAIY+Qhitf55wCiF
	 HkPX7EIs6tBpgQweSbuAe6d6gc24Oe9Gq257WdwgMG1HmEBOGnyiLciB3MS3K5Htss4rK
	 7dDDPTpGU6VPgt0z3bSBXe0e6F9YsAMKITmKkR5cE1xBFVUhn7JtBP7PSsJZKyb8JqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nirvanahyj.com;
	spf=pass smtp.mailfrom=nirvanahyj.com;
	arc=none smtp.remote-ip=139.150.92.27
Received: from smtp92-27.hiworks.co.kr (smtp92-27.hiworks.co.kr [139.150.92.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB745606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB745606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nirvanahyj.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nirvanahyj.com
Received: from hi-smtp-node2 (unknown [172.19.0.2])
	by smtp92-27.hiworks.co.kr (Postfix) with ESMTPS id 4jmYLz1Kcczh5JgV
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:27:23 +0900 (KST)
Received: from hi-smtp-node2 (unknown [192.168.71.87])
	by hi-smtp-node2 (Postfix) with ESMTP id 4jmYLz0t65zQLN75
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:27:23 +0900 (KST)
Received: from hi-total-node5 (amphora-3294b420-308a-4b9e-8a1d-bf25580dae1f.openstack.gabia.io)
 	by hi-smtp-node2 with ESMTP id uuofjb3a47jyhmpo;
 	Sat, 12 Dec 2026 13:27:23 +0900 (KST)
X-Authinfo: HIWORKS SMTP authenticated <nirvanah@nirvanahyj.com|114.203.237.180|nirvanah@nirvanahyj.com|261212132722_7945135581>
X-Hiworks-Remote-IP: 114.203.237.180
X-Hiworks-User: (SASL_USER) nirvanah@nirvanahyj.com
X-MailFrom-INFO: <country_code:KR|rbl_level:0>
Received: from [127.0.1.1] (unknown [114.203.237.180])
	(Authenticated sender: nirvanah@nirvanahyj.com)
	by hi-total-node5 (Postfix) with ESMTPSA id 4jmYLx4TlvzSq5kC;
	Sat, 12 Dec 2026 13:27:21 +0900 (KST)
From: Young-Jun Hong <nirvanah@nirvanahyj.com>
To: Steven Price <steven.price@arm.com>
Cc: Boris Brezillon <boris.brezillon@collabora.com>,
 Rob Herring <robh@kernel.org>,
 =?utf-8?q?Adri=C3=A1n?= Larumbe <adrian.larumbe@collabora.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alexey Sheplyakov <asheplyakov@basealt.ru>,
 Vadim V. Vlasov <vadim.vlasov@elpitech.ru>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/4] drm/panfrost: let jobs opt in to all core groups
In-Reply-To: <20261106054210.2893230-5-nirvanah@nirvanahyj.com>
References: <20261106054210.2893230-1-nirvanah@nirvanahyj.com>
 <20261106054210.2893230-5-nirvanah@nirvanahyj.com>
Date: Sat, 12 Dec 2026 13:27:21 +0900
Message-ID: <179704964131.4108664.16562513180674067083@nirvanahyj.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Steve,

After reviewing the test results and the remaining userspace
requirements, I've decided to withdraw patch 4/4.
On the Mali-T628 MP6, enabling both core groups improved throughput from
25.68 to 37.56 GFLOPS (1.46x) with userspace filtering.
However, enabling both groups without the additional filtering rules
produced incorrect results in three tests:

* Read-modify-write (D8): lost updates in 10/10 runs
* TLS spill test: incorrect results in 2/5 runs
* CLBlast FP64 replay (P16): mismatches in 56/56 executions

One GPU fault was also observed.
With userspace filtering enabled, performance remained essentially
unchanged while all observed correctness failures and GPU faults were
reduced to zero.
These results suggest that the kernel opt-in alone is not sufficient.
Safe use of both non-coherent core groups also requires userspace rules
to keep certain workloads on core group 0.
I don't think it makes sense to merge the kernel opt-in before the
corresponding userspace support is ready.
I'll withdraw 4/4 for now and revisit dual-core-group support if the
necessary userspace changes can be developed and reviewed.

Thanks for your feedback.

Best Regards,
YJ
