Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581790;
	b=gmsrNKWGSS9EoQuLgNNRLIyevClj5ZtBdL2rqYTj0cNGE5LhBozRtFpbE2lM0dlUQ1+O
	 hJBg13CDK/Y8NfophU3hXfh0+aC3vfE6Zek7fYZI8U0iBLKhkfIkavKXSfN2vsiaPfWI1
	 bDi0d0AhziJvlWPXxX8FH9jZIB0cEPyIVqzJU0YVL0K9Fm+Px1Xa9+aekv24nI3cD90hP
	 HpjzWWfJeWcZskzs+rDiFjUy2CVzEdwaLW2sTW14/NMvbuevXNL9erinAmnGQi6j5P5mB
	 TtsAiZ9cL1xGUpM92zeYkuJ3K6yH5HMXsV3ww69u01JVIWvJxhjl9gfcv7lx3LfhiuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581790;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=CIT5X7WDzMpirF2S8/v6wPj3YimQZaW/doAvml+UEIs=;
	b=nEFEzkGBEmPr1/79cSUqREv1qGsPvLCI6bjadHmT0+4/c/AgInHD6eDn1VobtX7mgFrC
	 URbZ+2i2Cy+vjuLB85XC2h65hZftZynksmdznddgYHF3eQglM0oJpubUZD4ps3wmbOv9e
	 hox1XcbyCqnN9AVPVP4HPgG/YbAwT6lukgx19+rC3DCjq1+eGHjxCqFtSHDKXwIWUJIcv
	 /1f71et1vQSNUEXezRB/eltXeU56fmJ+IJno6Bw7cu6IGZdFLVksCsGokk9wL/boNKJkb
	 Z8UqhZVZphvTXT5LwLuzze+kPF4z9bk7rsn7P8kVro6xpXIAvligDINYG3y4GRf2qiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=q1b1i+0+;
	arc=none smtp.remote-ip=79.135.106.29
Received: from mail-10629.protonmail.ch (mail-10629.protonmail.ch [79.135.106.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147F6606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 147F6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=q1b1i+0+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797581785; x=1797840985;
	bh=CIT5X7WDzMpirF2S8/v6wPj3YimQZaW/doAvml+UEIs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=q1b1i+0+YETCUI0s6//ISqFzr6xM6BHAOAWI9BLJ0zxrZp76p4VSqoCln6Qj5IYZF
	 BUxnKyZfyj/Nkzp3Wgb9kxSnYuaHVs0+l7P9xxhEjsjgrAIWFdf5DJ5Fl2ar+MuEd+
	 KXEI5EPyOx2ZhEmAlKufQ2kw4srXEyAE57jR3KXqdAnjDvQFbG3YEx803+zdzLK+fq
	 O7xe7DwLsMLl7MzSsv80/beAHScGGiAfNaeuVIVbwsbVGWi2VkIWlUSviwkeXU8go4
	 PXX4FV7vPOv0HtveIYbk9eXjQ88nkswTXuT62ckZd3lVcBdoaJTCPA330oe+TPm88T
	 /LvDpKpamUc0g==
Date: Fri, 18 Dec 2026 08:16:20 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 4/6] dt-bindings: timer: mediatek,timer: add MT6835 system timer
Message-ID: <vNMgVEjul-TfwTF10u-DEtLvhl7k6QNnTjsJHRzPx7Z9T-VVvnqrjOEuOTaQ2_E19KZ5gRkxLpw2Li692anB84oTlEeofEiUfENa8lRPOnM=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-4-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <20261218-b4-mt6835-minimal-v1-4-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 364b43a68e64f4042a402d62f14973b46ee88f91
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

On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnul=
l+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
>=20
> The MediaTek MT6835 system timer (SYST) is compatible with
> mediatek,mt6765-timer.
>=20
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman
