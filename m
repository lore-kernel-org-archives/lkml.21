Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797748059;
	b=nalHCf1S7LQbQ1ZWhdX2AuLQZb+bi1F2kqUSm4lzlEz7UsWFxKGP853fexxfkp6d2hfh
	 NL9/unNBKhC7snE6G0KtrpRNKQB8DU4T2rCp6nJnVGzcEQg83N3t/R7K83JFqhAAk0ZXN
	 NCdqxNqFh5VzoAgcxWRFpxM0zWubGmsQL+somrL/CPnxU2nfFqr4rDuXaXKMM2FodUW+H
	 cXFJBkIaXYAjOwdeYEZ723qXQjnckqDjzir226rhs5wENfUQBtLid5H8+DLoDMCAH38YK
	 QxTHx8hXtLSZDRgZ0HLRBA1LAsWnhHjf7Wl9/ZGdrwOsQ+x8CTomvXApEh1WtTBoxsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797748059;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=wd0cn7DFYU0G8f5e0ciH+l95iXH5R8SlqOiJ065MqfY=;
	b=Y4Y9z3wkgxMERFKIyNvQupPM4AbcYznEQP5ayBUpgWuiU/IA+qBcgsOdpRxq41DTV3A3
	 Hy99F7fWty2pMT6MNZB9pGhrdVH7cKztkJvAIngpJH9LuPF8ISG4/h2iByT7mvRCgezl0
	 Q+4BX9RS300cSozn3+gqbSogAD+tHi1hgAHWS3mJm6SyznnosNl0Rslq9b6zqdKTM7KBP
	 966HlIvYTYqvgjLoNO1O6bOsgfQ9L3WMXvbdBaSFHvE9SV88zot5StHi+lx5E2CV28k6p
	 SAEMXo7MsOlJbhWlvdyfG+9YbPlehCLBSs5OsfHFt8NV3pOO3VUD5YpPtEP+Vjzo5Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=FwSrhJ0Q;
	arc=none smtp.remote-ip=79.135.106.101
Received: from mail-106101.protonmail.ch (mail-106101.protonmail.ch [79.135.106.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B83606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=FwSrhJ0Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797748056; x=1798007256;
	bh=wd0cn7DFYU0G8f5e0ciH+l95iXH5R8SlqOiJ065MqfY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=FwSrhJ0QSaydTI7i7GeCXu7VFTGOwHyEtG8/rKJfGyJMBxMkt5XeTtwJjiBgx/lh6
	 3vx5suuiFz4l2kLTpUobrSISvGXVSLgw46YL7lFAMJsISHWC3DDemVgm5pVrNI4Y4V
	 ENo6iqy4TR9IM9nmtdJ4ge/dN5KKHrV8CdfvdmtvPNHUBn6nkRyJ40FV+H3YdFehP1
	 AQ6JWyKD81cAgwYuXJ7WkHj3/gAzZMLglO0knWQDeD5sUYvtuoDsCzgShjwGx40PjY
	 DFyCHTPkov7U1EdGuVTNBQx1+UVApNDz99Ac8inBa58drCHr0yKEDQAFsoDTq6vFla
	 0l/Cf23wK7/Fg==
Date: Sun, 20 Dec 2026 06:27:31 +0000
To: Rong Zhang <i@rong.moe>
From: wizard28 <wiz28@protonmail.com>
Cc: Ike Panhc <ikepanhc@gmail.com>, Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v3 0/6] platform/x86: ideapad-laptop: Report battery temperature and manufacture date
Message-ID: <XKd5Nfh-DAxHNimNFVAs6StEVrtwJxRJFxjJEakftPerfiHBklRFLs-602GidWbud91no8i7wMqi1IEdzeJbAv1FLyLU8i2xnuQ3PI5gusw=@protonmail.com>
In-Reply-To: <20261218-ideapad-battery-temp-v3-0-b6f5feef30da@rong.moe>
References: <20261218-ideapad-battery-temp-v3-0-b6f5feef30da@rong.moe>
Feedback-ID: 34868085:user:proton
X-Pm-Message-ID: 189d7cec6a6c12c1804fa6521d0249488fe7460f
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

Hi Rong,

I tested v3 on my IdeaPad 3 15ALC6 Ub (82KU) where BAT0 is
the only battery. I applied the six patches on top of for-next and
booted a clang 23.1.7 build.

It all works for me:

  - temp started at 22 C and went up to 25 C under CPU load on battery
  - the manufacture date still reads 2021/12/13
  - charge_types switches between Fast, Standard and Long_Life and back
  - thousands of repeated and parallel reads gave the same values
  - unloading and reloading the module and a suspend cycle were fine
    and dmesg stayed clean

I could only try BAT0 on this one machine.

Tested-by: Sourajyoti Basak <wiz28@protonmail.com>

Thanks,
Sourajyoti
