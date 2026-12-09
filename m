Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835327;
	b=CK7ZISoV7KJaqUpQQCIdAgYi3aHyfuE7GTv61JXBZetMf0L0cJngqaM3zMQ+ZA1eLqaa
	 i5Pi+xDiUU4+PxmqfdeCh997zp3LWQqELkwazzEgZyawi/JEdJ/33DQtSJrY492ynY7E/
	 667yKi4z+6+LBJ0mKlrMJJ9Xp32FmtDtKJIw1gSfnCiNQ3ZnCFmGQTfrE8g4NHfnIMDGm
	 tl3c4bYhd6AYeS19r/vMyD83dBSlYAxfJjPnLWCrkpfNdYEggROTl7HOAzM6ai6eAQswe
	 1gf14A61asQKy9NR03p1vHF5rFPTnPkpT3MKaVgSN/aOg5G8dvf1nlyJZPzs6y4TDjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835327;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=1AOwW/YM6N8ifioSKwcLdo8B54i3+KY4HnPUGqZCMvk=;
	b=3wPSeGRIS0Zodvdumxwf0XpOI8wGE3d5a46yU6XeaGDZlJBnO8Z5jaND6wS4+h1HiZqe
	 37I93JXhfQSPEC1nbZxDFl/1Af+SLYtqiwVDMhRssglfVFjQ96s17S7BaiFn8NVsh55Hh
	 SrolnRbscu5ITvCV85nYmDGyagkNtWFz6KM9bBo9n+wIx+yOYvP8crJvRv1DxFdKBxgip
	 RvukctqZT3xG4YftdDEpxkDMgbrjF3a9vWU9V8zluaSVWw6RPvet6IbI4wcanpmWdHyGh
	 9jF6bZ9Q/Ass4seLLJLU8hYb0FOzITrm053DiadNa5Z3nMJ3SAG3H52/+tA30iaTWsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2iCyGAW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CA1606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2iCyGAW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 998B31F00936;
	Wed,  9 Dec 2026 16:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835327;
	bh=1AOwW/YM6N8ifioSKwcLdo8B54i3+KY4HnPUGqZCMvk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=D2iCyGAW/jNVDXDCA7NrMTERfqeaSIfju2dBkeEl5dNxsI1GK+ghkrnwuIMkzyoU/
	 O8QZ5AForVeJ3M4GVUpoHersgGY3BJHsTXs4Jw5h+gdc5ppW0eJkiX6kEbEggsJdey
	 iYIisaef3yem6vsZT5Duj0o6odSuq6YpU6lHC7EIFnOD0w//jeJDe3KJxtxUcmeorT
	 /2tt4nJMvqEVJKaHT5NWKxLWVygHc4izCegL+gmNjYOp4rUkk4QhE5txp6cdpBTjxp
	 OwZtjK7cR8Swl/PQ5NuUo26EIwM9KmMbjmIN7LxJ3e9jjy2tkL0EW29sDwEE9ELKpF
	 HTH21xBtrdGbA==
From: Lee Jones <lee@kernel.org>
To: Pavel Machek <pavel@ucw.cz>, Lee Jones <lee@kernel.org>, 
 Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261129014135.57416-1-ndokutovich@gmail.com>
References: <20261129014135.57416-1-ndokutovich@gmail.com>
Subject: Re: (subset) [PATCH] leds: fix the parameter name in the
 led_set_flash_duration doc
Message-Id: <179683532480.98135.5959511871275570149.b4-ty@b4>
Date: Wed, 09 Dec 2026 16:55:24 +0000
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
X-Mailer: b4 0.17-dev-80538

On Sun, 29 Nov 2026 04:41:34 +0300, Nikolai Dokutovich wrote:
> The parameter is duration, the kernel-doc calls it timeout.

Applied, thanks!

[1/1] leds: fix the parameter name in the led_set_flash_duration doc
      https://git.kernel.org/lee/leds/c/a47c8fdce733

--
Lee Jones [李琼斯]

