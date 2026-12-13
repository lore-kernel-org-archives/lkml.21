Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179994;
	b=huwreA0u12iwUeFyY0/pOhYqR9qQWYNAaaBN1iTbgAz/Yj2QFIwoDFAXLK55OdRTU3G+
	 KsetJcHWohrlUOEk9+i1AYzQ3ylKLBKHi1+AZlIhi9Afj2RbcFrLrWyvyhVPQnDxoGBAe
	 XCHAbeGr8ie8iWh2N4tGm9a0HZHrRAOwAhs4fTGOPoDWCA4RdsY/+G8JhykoLYe3WaG+r
	 ub8DMEvLS1k7fyj0yKh/aKB/QEz34n1XaJFfRELT/LOqK9WtcpfjlGNr0udxLA/i1vBL0
	 0oNJh72YKe+TxspCrKPoxChmvaKgHM/nu8L8Cyad3O1AS2sbcynCkg+N6xF0heJfzIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179994;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=txjk+j79AoC0R1ABlaD8PI7VX+/sp7LObjeL75UQi0E=;
	b=MsxblOk/7sJwiudUu4kf0AlgeJyrNeMCauqQu8eRGmZhzNt7ad/bLOAI38W+Akw0IAGQ
	 uy2dFATUzydOop/pHrAQPw6hZOIBKzqwJyD8ay0skoepCKitH1aAVYiV1s+JZQtA8gBvc
	 9TBXzA8zm9gDrm42Mssa9i/fifg8yTUEKZsql6XgRpQbst9MqcKp4NDEYXYWlMQknaRJT
	 K1lJJZrox5OotVd+rsTwR14mFsm4+DCPJMsRxr97slsbl8bHrp9N+9eplkeT3U4WSqb1a
	 ifhNtOYBAf+haTss53u7GCJP1r8b5ckwNmLc4s+fAxH13B4RAeQ6UlrDqua+RFxYJgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dawidwrobel.com;
	spf=pass smtp.mailfrom=dawidwrobel.com;
	dkim=pass header.d=dawidwrobel.com header.i=@dawidwrobel.com header.a=rsa-sha256 header.s=protonmail2 header.b=BIvTDfi+;
	arc=none smtp.remote-ip=79.135.106.26
Received: from mail-10626.protonmail.ch (mail-10626.protonmail.ch [79.135.106.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5546606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5546606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dawidwrobel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dawidwrobel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dawidwrobel.com header.i=@dawidwrobel.com header.a=rsa-sha256 header.s=protonmail2 header.b=BIvTDfi+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dawidwrobel.com;
	s=protonmail2; t=1797179989; x=1797439189;
	bh=txjk+j79AoC0R1ABlaD8PI7VX+/sp7LObjeL75UQi0E=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=BIvTDfi+97WyCmLi/oz0DckyUYmrLVKaOrtICRCz7ZDXrSBG+C4Q3N0gxrxRqA+43
	 pCeV3rYfauh0eMBQQhsUaF/9yVjH9juefpyx+9++tQJqhCNBo1V1eEkO1sgkVd3Epl
	 wMBojXVSDkNENOCdq+7FByPOCwE3e60ZGeWhQIM3rveOLL0OX3aU+nNMWiDyiVtClx
	 N4JwX3VpsWfsGEIiDhpP7/yrn4XWV6Oqjf0c+sGBP6driO99hCT+hietFw1Gn/odjU
	 TuEaPAKR2OU+w1dHVvYefmrzJxIZB2Nn8KHREmn46E83+IqyJQfL8QbE0tqiZb5GA4
	 MXlb/zdY7qYDA==
Date: Sun, 13 Dec 2026 16:39:41 +0000
To: Bjorn Andersson <andersson@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>
From: Dawid Wrobel <me@dawidwrobel.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jianhua Lu <lujianhua000@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 1/3] dt-bindings: display: panel: novatek,nt36523: add the Mi Pad 5 Pro 5G panel
Message-ID: <d27d430a-5de7-4250-a93b-a37d79d9c2db@dawidwrobel.com>
In-Reply-To: <20261207-sm8250-xiaomi-enuma-v5-1-6cac04b7cb58@dawidwrobel.com>
References: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com> <20261207-sm8250-xiaomi-enuma-v5-1-6cac04b7cb58@dawidwrobel.com>
Feedback-ID: 173987960:user:proton
X-Pm-Message-ID: bd84875db6317a1a16950af0e5fa12f989ec4e73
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

On 7.12.2026 15:16, Dawid Wr=C3=B3bel via B4 Relay wrote:
> From: Dawid Wr=C3=B3bel <me@dawidwrobel.com>
>=20
> The Xiaomi Mi Pad 5 Pro 5G (enuma) ships the same CSOT panel as the Mi
> Pad 5 Pro (elish), so it falls back to the elish compatible. Give it a
> device-specific one in front, so a later difference does not need a
> device tree change.
>=20
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Dawid Wr=C3=B3bel <me@dawidwrobel.com>


Hi Neil

This binding change has been on the list unchanged since v1 on July 30
and has had Krzysztof's Acked-by since August 4, but it hasn't been
picked up. It is the only remaining dependency of the DTS in patch 3/3,
which Konrad and Dmitry had already reviewed as well.

Is anything blocking it on your side? If you'd rather it went together
with the DTS, an Acked-by would let Bjorn take it through the qcom tree.

I will much appreciate your help here.

--=20
With Kind Regards,
Dawid Wrobel

