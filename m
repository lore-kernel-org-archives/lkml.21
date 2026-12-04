Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425185;
	b=pCPx1P3l19SFWqMVGaT02mLMEkGKCktjshzmkut2tFxZX+Pv742fl9sgirSkbo9THCTx
	 PQIm15yNRXMzSsxR38405Awd70P6/fi56Quxil68bfYo1UONKshQa8KIytmkSBo8ymJIW
	 Sf+XlxZeW/4J0gLVzBAajszc7/Wzhd/5RTfm7mHL7WHqP6qKb431iJmlOQDNTX0EaT8bX
	 OYM1t9rd1AoCSPExlGKAWA8+z739+7E0B9/DVCIRHKvI68VDEC3PFduSgZ1xjzNUHJPoL
	 kDXXp91DL5Qm2re7CPJTFW775U8Igqnh7Foz1vJ5ea45X9zYiUr3XcQM72gZ2ktAjgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=lJU204ECnBMNJrIrSvMS4X4TyBN4XmneyKOHzaZl88o=;
	b=eoXiXKFZeQKjwuanbRjikrfDSlde/t0IwbS8ciS/vXMLUAiiQuFw8rPmmljeTILyiaFB
	 LP0N/+Zij3H7DKzOiywC4O/zeGS34dmXKV3O8aw9mkxr9Jzvsbbz3zJe00cqxw4VlcR/2
	 2XFKLdyvZP+BJRkovZtRtLFrkKZwjfq7ClrYXQvtKfGIVyYeIpI9j9/8j+nDk+WVoClor
	 tmZfk1aGz9HNo82pXxw7ihLnwqvby+h/IiN8LcXpzsyRLJk3wtpPNR3qwV9i3ngQNBS7d
	 YVql/w9qXMzdT41FOrShAFatE1ZT/HMsLeVl3eJlmmLLfbpoG4zoSAurBT/n6u3iQUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQG1rl9C;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB467606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB467606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQG1rl9C
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae2fb3fe2fso12962451fa.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425183; x=1797029983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lJU204ECnBMNJrIrSvMS4X4TyBN4XmneyKOHzaZl88o=;
        b=cQG1rl9CEpvSN9lEdHMaR1xXyLPifUylqyTuu52nsIcsAB1l6Qr5bA2C6IooguDUD5
         uExrIPS5dUKJiTUxUOQHHPdX+m5awHhOSjQWiimpHfkljWo9p68B+KQsJtPIh5pHk9uB
         Yw0DEe/TxK9po68ac/tVqs2DPoqF/gS+rXw/AMSgIhCQwqtIs9jRkMZrPVKRw19z/kzl
         h4rUZDOkgnWmf91nEReMm10ONPG4yoTGFRe3aO5p0MaSl0Jh4GYPCDGY8xPSQhzpnGsj
         cvNc+llkenBB5o1PJYkLrXF5I85L5PLcqSkJvZiHsRdljVPligQPCn7LL9S75JlRI4if
         0Dng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425183; x=1797029983;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lJU204ECnBMNJrIrSvMS4X4TyBN4XmneyKOHzaZl88o=;
        b=QMO/8n4YYig2cei4MkQ9Kf7jcnRu1nGb7w6eBg+EAysY3VAyWYhV8jy0sQtaPYLIbn
         8VkSPmEF2itWFrsdaszx+jqAEkiiy81lTNUSfAAjkpsboh+dKYCXwU106Bg2xwy8heA/
         ONlyYWMavwi6bi/4ibqLxiAwfjZ+eIsO8jnG+I6JUV7Qv6A2RNiSmDxeXO01GCNx06q2
         GmAkTTS6bnSGJKmQ1n4UiBp4TS3ICw0obter9jttLx3E1/OvF6XIpjJblJRbmWKQenUH
         S0r9RwhU9GJSjf9Q0VTgDRDciZ+3lk0pyQuQwbd2HXj40+v3e0ZDCSE654V1U+mB+9iz
         CI5g==
X-Forwarded-Encrypted: i=1; AL+hErHCQliZZFUwzfvySiPl5WbK48OuIExUHJZphzM6LdHdIQ1OaJZFeIeUUl7pAffrsqVovHh6HeEqN/u7854=@vger.kernel.org
X-Gm-Message-State: AB4q+uEznbbjnb30j7zMCXS1mi8ijVC9HdnJi+sinNu1CgN+M3qrFmwC
	9XG/dpWtHFWQOgBi0TxpSurKdKxbOoiDbmdDYQBU0BgkeBPyqV4gH3vg
X-Gm-Gg: AZFdTZdLNLDFMjguxt1vmP+N60N3h9ECCsWZ6RmCl/DKEZwjtA/+WMMwUGmQgkZgFH1
	qHRJ6egnyGhlj8pztDrEoVyMoJrlWPBuGu0X854PQqqZ9i2JWJapS8R6fGzFuINvsQMBr7PFM9X
	taHVcwO++D8rerwFkyYYxOiIxF0BfS2tUYpMD9GB+EvO/oyKdfpFXVxYrNGJLrJnjNhAWEleQwS
	TJsa1vr1fYu9zeuEFMtnW2VQ2t+THD3rTf+IanRS1L3gOK0iOGbms6600CHWc4zbF1iaTipTIUL
	xXbvq6i/tU4jJFEulfNmWT+TdOBukXmQwklcQxGzTT4uU/UCwurmtt7GraGYUzEn9vkG/wAMKI0
	VuCdVGKe0r5U5YgpbmJeYGCbwONGja/upIU9c3RQzQd1PaIw/cjjktBhMUsYrMX7CAOVJetNRFV
	V1wlcZQRVAPQ8NHsyCMGhi+fWoYkmlf5VjaY3aX56Gk7ZbNPPWolcfZ+ig7GSIMWLTCDt36r6Q3
	x50KC11G4js/pAWLKEyu+1ZS0ZQh/LnmZkCLncmI+A8nYCWmbGRfW1kJiKZXvIiEUC5gX5e8wlD
	X5XDNIc3WGOaGkjBRDp/i9fTlCA0mFqLz8zmR1xXxX6JKjwWbk7QBXGy+qisg8i11jgv5xY7zKm
	1tDVP2U1FDMSWuzlGSUa0z5q7syOQ3BWqqFVm2ed5t4YEtgoNLWZKO3DoABh2fIdiv56WDgOePj
	25sHpTV8ZuYwYAeLmljs4O34kRnZ5/ows=
X-Received: by 2002:a05:6512:3a90:b0:5be:3c86:f24a with SMTP id 2adb3069b0e04-5c38622a1d4mr942981e87.53.1796425182740;
        Fri, 04 Dec 2026 14:59:42 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8947fsm982107e87.55.2026.12.04.14.59.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:59:42 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Casey Connolly <casey.connolly@linaro.org>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Robin Snyders <robin@snyders.xyz>,
	David Heidelberg <david@ixit.cz>,
	Richard Acayan <mailingradian@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] power: supply: qcom_smbx: report charger state changes
Date: Sat,  5 Dec 2026 00:59:25 +0200
Message-ID: <20261204225926.630082-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261003-qcom-smbx-chg-state-change-v1-2-fffaef446932@gmail.com>
References: <20261003-qcom-smbx-chg-state-change-v1-0-fffaef446932@gmail.com> <20261003-qcom-smbx-chg-state-change-v1-2-fffaef446932@gmail.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Oct 03, 2026 at 04:45:22PM -0300, Fabricio Akio wrote:
> Nothing notifies consumers when the charging state changes on its own,
> as when a charge completes, so they can keep a stale status.
>
> Request the chg-state-change interrupt when the device tree provides
> it, and notify consumers when it fires.

Tested on a Xiaomi Mi 9 SE (SDM712, PM660) with patches 1-3 on top of
the sdm670-mainline 7.3.7 tree and the phone's device tree, which is not
upstream yet. With the battery full on the charger, the interrupt fired
when the cable was pulled, and again about a second after it was plugged
back in, when the charger went from "Not charging" back to "Full". The
usb-plugin count moved separately.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (PM660)
