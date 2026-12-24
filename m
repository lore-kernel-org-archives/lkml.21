Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107401;
	b=c0zwYImgKR+cxu4rpw4oojruB7QUOCc6amtnL9ddt0xlir1obfEaKmzD14+Hj4wz8pn3
	 dxIgHag/QywACUBThDvR2+uto7CgC3XSDQEZeLnMO5rdHCGZ19cUFovy+c64hXX22GL/h
	 vHz8vxuGW9UB3DAm1JM1Frz6XwPpU2drdTw8dL8bLXYxZu27ZrbTo99wNLFLRDTbf8QAP
	 Izn2xHtx7Yj7I+WbrwFm68nHD3UNsmTjyxzR/oVMfEmzrDBE+wZrvaORu7OoXNsQXZCSc
	 b0CTFt/00zMZ7O0hFI/SZHmVkyhY24KKhmXPer/EWyxo3YUKy068l9lcg3wP9sMNm7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107401;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gXq4cWnyycgeVq8T6LIKJYjDNRUNhvhvZ88tWSx1Cyc=;
	b=kR515QH0ISBlxuyfAa/H8v6P99iNAyIizb/NX2uQlal5kqo2qlFf+d++Kszcy3nKy2XU
	 WNNiPzFLbObienZ8kraRB5Fr29t/OeI9eoR8UJhDrPGStldk3Sh0hFffiYwd1sGMF7Usa
	 BZAEoep8fKOjiqO0PnIm4ZwZhk0wMYrCQ+pkZln5SwRwc354dF6yDJTELLLES989rvWQr
	 0wW29fkCUR6G68OyhhD/Nz/qoMIFD3qDIc+22Xm9b4nkFsXWlR/D1HJt9ySbjUXTOZfC3
	 6X135M1yrF3kErpwnzIhmS0OlN0RpwFxp50aN6zBK5edvA9SmX37sCAepQYI4EpgZQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=jG0tjIqi;
	arc=none smtp.remote-ip=79.135.106.96
Received: from mail-10696.protonmail.ch (mail-10696.protonmail.ch [79.135.106.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56537606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56537606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=jG0tjIqi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798107398; x=1798366598;
	bh=gXq4cWnyycgeVq8T6LIKJYjDNRUNhvhvZ88tWSx1Cyc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=jG0tjIqiVOfGcZ/2OMk694oEDrLs1F+MPBWQ5xdXFNv4svEZG83jlAYT2r9BJieJ7
	 6Uw/2X86nzSmKbbJSCVb54tczWNZoMaLPIqTCTB8xw850/fYYC4JnCdRbWvbI31/fq
	 ysEqZoGUcAGC80WhySicKVCbVX/0K1ph7qE0sQ10o5/SIMgY9koWfswtPCNnK7xkRM
	 W4DHPBtIy6Zhl8Gm36Ex2AU0FKbwnbTg6py7HiqNLhIbpRxaGzS9TD/cU+q9N4Qo+g
	 WNiPMm0pc1EWGh+q0zSP7lJ0Wkpfj25wq5cHMv/qNml1lB4eefuONwRBjSG1NZSQUC
	 SkC2/WPePfSTQ==
Date: Thu, 24 Dec 2026 10:16:34 +0000
To: "kuba@kernel.org" <kuba@kernel.org>
From: veltoscore@proton.me
Cc: Felix Fietkau <nbd@nbd.name>, Johannes Berg <johannes@sipsolutions.net>, Kalle Valo <kvalo@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v4 0/2] wifi: mt7601u: add Access Point (AP) mode support
Message-ID: <yJ1exxjwNeMD2Gh6dSJnb1d6xf_64Gei6CJrYJgRBCKwqk8dn2ExMNToTGGNUUHAcqOPUwAIZJ6FnnLlCRGWRsEMCiMhhaFbzedTYL_iwGw=@proton.me>
In-Reply-To: <20261224-mt7601u-ap-mode-v4-0-737ce73381dd@proton.me>
References: <20261224-mt7601u-ap-mode-v4-0-737ce73381dd@proton.me>
Feedback-ID: 240210057:user:proton
X-Pm-Message-ID: c113161dc27929f953cf55f648ca75812a71f90e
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

Apologies, I missed Jakub's Nack on v3 [1] before sending v4.
Dropping this series =E2=80=94 thanks for the explanation and review.

[1] https://lore.kernel.org/r/20261223084939.7beeee79@kernel.org
