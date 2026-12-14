Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269473;
	b=r6Wrx5FSqe8Fke6EYHVlsQIYiAYxtzcgYK6LLLd61eGrtGXPChv/T6kHr1OCaVIQSQzl
	 DidX0bvHGFA2o0UgFxqPE0lj4TsTc8yUkRj1tyseTtgiWHwnLGStqEqHsUp55iggc+k2p
	 1hLmlIjPLPxYW5vhMtKn+qX75BFf3+aDJ2XYWSi+BeeKajAeSrWhhFADfwtrdZehPNicL
	 qELxm/GMYZudTMpg1MAbQr31Y6uJNTdDFtY81kIOnvFP7ealC+/ZAXSuLUQvnED9cFSbF
	 jhjUGctkyvthyE/Kgl3zeiZysjCJ/xmibR2PnAdz7J+vPhp+yH9TJDlardu+JcZCTEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SJB7h4dnZNEoTxgkR699+kwdb7GqY1LCBVByY7KmtQs=;
	b=ojxKj9uI7K5arj8sHsHcV6Wqt20oLkVOWHi+C1sYkdPM6y9zQUsiLlWMWLSxxv/Hwia1
	 6tSnHYx4MUzhLPcf0baGLG+KjJy+/ywmDFPM6QRFZwDkjiPYRpX+xsbH2iBZfjbzvRmV5
	 b0tKZmJQPRSr4ZMbir0kIhXR8aa/6N5+iLScin9mFcmkkgQIu5Xj+hnad0xrOu1XPdPpb
	 24lHB7CY6f09Io4X1O5DCHoEHLTiiBwgcOvBjdBU2Cx6aV2i639onzIr50xggiHNRHE3P
	 3cyH4NurSUVi3IV7NSHailyiGy1qjrcrWBTtOBG19usm2uXC3hXGjcwDkXHe2Wcp/1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqGEnj0t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DA2606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30DA2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqGEnj0t
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-6804a308d57so2946986d50.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:31:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269472; cv=none;
        d=google.com; s=arc-20260327;
        b=Z+8bre6+nNI+KI4v8AIwsHLQOv+RnmX38RHklU9my9ibupFYObqaB/e7JKu8qlau8S
         MwRFQG+dcaID3tIYIpmJv8WAByo4FF/c5Lhs9uNK0EPyWo58nvATuY5GpbCQ4UpP77QL
         kczWI3rV26o51oXCwBsTC8BRDhWp03DiTrjZ884OAgZ8bWr7ECgUqHqZ+bTENnAPDcy9
         qQm71Ck7f1ifYWUKWz+lv11pfL7N9+CWAL8mNACAO99dwzGG+tSaA5v6lRXKBnOPcHsY
         HWQqIjO8GERbusZh8BvWm/CU2FrztVB2UAXEggKHQaE0YYMZaAslxniEUWwO4WlESA//
         A9Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SJB7h4dnZNEoTxgkR699+kwdb7GqY1LCBVByY7KmtQs=;
        fh=/zMeMXseVIdpTBa3QzWnlo6gnv/PYmM5JNgUu80pJcU=;
        b=d01qddTeZowfwj8q7ZHrnQRiFqRL8kpP6KFZv7ZF0uisPoc/rh7kT9c7lRfPPwyQyU
         +2ucBXthf6SZwbXCml7RnIWm8pLfjaOGwiY5JM+luhoYFXCJFCM5VpvqMR2r0ViNsJqo
         2ihUuElYgH/PJAZs4Xgtc4un8n8XW+w74C0nUDPr0Y3n1JGQga7nJquThGkNb46UXniy
         00wZ1vKJPLa5llyBaG2vpy49Doszt11dSaryCjuozar/s1YuHVLbF0MJ9fdgHHbqwj5h
         0HBxgzd4e5MU9O2fouvKSmduNWfGOD7UNumyGP6SFQCJqWFO/JUjd6oxcbvsltQBUpAp
         g3eQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269472; x=1797874272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SJB7h4dnZNEoTxgkR699+kwdb7GqY1LCBVByY7KmtQs=;
        b=aqGEnj0taZaEGv9Qfi/3uJK1tDZHKNhyso748EBgLCU9FfD84BUdsd/r8ds15q7+/+
         Kj5FlKna3OH6b+m6xHapGw6Kb5QzDD2huWloAvj/i/t1uyf1I5Qh3PTjmndqpTAWfY2K
         SZaEkbNd91GuD9h5paz4/S0EjL6LNAihMsGaamja24Q1GCdy5uESfdBogQb2jZ0TwZtL
         v7Pc9A7X75Hv0qmCcerkljvafgE5u6Fuxsi7j4C54ylwmjiEM67CcPuRrPoWR/uX3fnb
         WvS6QUtr78goyketFezk7BiuMUh5te+QDiQy/M7+RC3IxQz5fRXC/q90RXvIpGfhAYME
         wIYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269472; x=1797874272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SJB7h4dnZNEoTxgkR699+kwdb7GqY1LCBVByY7KmtQs=;
        b=PCfoBNQ9UVA1sKq+YAfxvAZqAOOXLPN4q7VD9FjKzvqcu2nmKg8w8zsCoaVghSF0jV
         53IbxKudVnqCxqdzhlw5t3wS3zBeaeReKEQRn6Z6G6nH1ooWpLLy66YN6YLYwq54VK6v
         c+VxA5qXMOAoTfbJiEiJ3ujiJgxNkiSGAlBW1Z8C8a324zDdbT7CKIU7GLgjHkFqVFGv
         rNSb5vYFkMRaiFn9Lo10JE496uvAhx+DRJgGujGTiNga/3brU3R82tzAW51vOl4rlpxo
         Z4AuY382+fvj+GjdpItQzujoyekybVWZJGsMwdWTVVoAjgud7vgl77jlSNm4p0jLyxtJ
         G7pA==
X-Forwarded-Encrypted: i=1; AL+hErFn30sDPy5LV7Cmr82nSPm9H1VhZQo7oDsaGKgML4iaoqcYt0Kbjp1ZDKdAzPar4yiUuIIgoH1Epgy+DS4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPRDGx0sVSssug/WIqkqCsJVRcOU9YH8WvCZJqtRbM40qBxwSE
	YXjTUk1vAn51o7ihox1HtBJFGUQQ/Gr/+ShgUHLa8yg7PW18gWQS48MtII9cc9J7a8hwNd3K29H
	nVQeMYz8r0BI4o2Z5Y5RSKL6OD3O5k4A=
X-Gm-Gg: AZFdTZcgsgOFki7J7zLyzSabYTOi6zVhLruOyfnc5t6pz+IhLIWgs1bwj95QVj+O7RT
	py9nPLWuI+rD3eaeMnhUfG5yh1PV4FldUUiXEyKjhJ2YYyCxUilj+wUEa+XAIke9aqpQzzTocOi
	6+b2Akt5mJ8d+NRJzrG2mljT5NsiqdzY0i7bu20lc9qan/hjrEjd43hwMfpAGJR0ufNVsDasrvm
	hojFGbHhG/1RA5TuEWKjqYQaX/LQBq9RJnxDScGpqvUy/1Bhc6VrMOiP1u2BFvG/+1e08loHedO
	p76/LF4dPOauWPCvTHQP14anPlVWDVgOAY+R6O+NBhi4VHXJoUqLVRmdOCqqy8V0vMUw5uGX88i
	NsXhj01AZxff8qUueNHd1c/RaXAai0TpiBpAJqz4onydBXBRz75qR8hsjZ15JHmSb3le3KfK4n0
	Jdh+WRugU3zb4OkXuJceSfkAeVaBCSWGf566MN1xdxeO4tIb0yYJYvY1yMK8Lwd+32uvXeGWTlr
	6uiKNhvkp5Q2q6uomhDcvCFaVCJ/l9C0kaJ1VOYOGUCx9PRKBy1CmPQeUnAsg==
X-Received: by 2002:a05:690e:191d:b0:67c:2755:712c with SMTP id
 956f58d0204a3-68067e1bf61mr3403147d50.49.1797269472151; Mon, 14 Dec 2026
 09:31:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-5-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-5-gianfranco.mariotti94@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 14 Dec 2026 19:30:35 +0200
X-Gm-Features: Aa3M54oIe1uZbGMF2N3ZZ0KQ3SPv0bE1IOvGjYrKA3uhxr36l8jHZxC_TOlnxLY
Message-ID: <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:06=E2=80=AFPM Gianfranco Mariotti
<gianfranco.mariotti94@gmail.com> wrote:
>
> The FXL6408 and PI4IOE5V6408 GPIO expanders provide per-pin programmable
> pull-up / pull-down resistor selection (register 0x0d) and enable
> control (register 0x0b).
>
> Expose both registers in the regmap access tables and wire up the
> gpio-regmap .set_config callback to support PIN_CONFIG_BIAS_DISABLE,
> PIN_CONFIG_BIAS_PULL_UP, and PIN_CONFIG_BIAS_PULL_DOWN.

Ah, I don't think this is the right path to go. The proper one is to
consider this as a pin control + GPIO I believe. We already made a
mistake with gpio-pca953x to not converting it to pin control at a
time, and now the burden is much higher.

--=20
With Best Regards,
Andy Shevchenko
