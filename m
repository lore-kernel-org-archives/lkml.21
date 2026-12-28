Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459581;
	b=Cc9M0D9VVqZE7CrbRky3GAzCRJU71AJHZGaaMVQq1XLpDCEOgmyiNDtdx3I00yP1eswV
	 yLgd9PyxR/KHAdhh31G2SOZ6xPL7yoh+O8QSZeqrAnUWwpaIiTXIi+Cq/QYF9sBkL+DvU
	 8cOOwpTfKQQHHHjzEyGFqkNXo9e2dM9OctQEVgarMEKzTTz3VbBL0RALN/dFdrsbIz68b
	 6CplawGAzLkFiIM43fbVlgQuA/lgGdlr9/7RL2x/g2u61jgBDHE2Z5ZuJnkilWo7q74Hi
	 aag4zUP4p3Mo7jOVTorMyiV3n1MrUGFartq6X6hw9+X8bvJMb1aPjRL1KwvpHPGxlhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3UT/piHzxY1SS2vA21xaI9A0NeGXnaq8hMrg9cKmLJs=;
	b=D3i29BZeH70WYVx6R9vuvACjLHY9V3lzPiZy9vvdID+aK/uejQZdIdnunBQyiR1QjNEZ
	 9mmC+NV4nMYNyQqd8L+k0lua3idWpfOisrLZ07/ij0PPxrg7J/Qp3IXPn/Rryosd5o05N
	 JWaS0Kb/4m/SHmlNC4b2Z2BooYhedsr/DvLKyv3XGTCRDuFmLmkskFmSr/EbocZl+q+SN
	 Kk+U94Eq4V8GGGRIRVzrLw6/76YLmCk9C8JsFldqYtiIQfve2fSXOMSO/nOwizp5HdBnX
	 lMCxmOU56/iO8V4gQNt5ih45V+lu0yjEWbT5tkCGyRgHUDPTIpaS6c77R2HbHz6KMAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=soKQ2koF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446C1606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 446C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=soKQ2koF
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b8fb9dcb2fso47948137b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:06:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459580; cv=none;
        d=google.com; s=arc-20260327;
        b=rRnzsHDvVYjh8pzkXmYX9Jau4QD+HURje0y6sPwgh7zaHSGYRcAW+t7RH+gpLYs+3p
         yoNPimdwAF+GgzqF2OAnQX/2BPx6UsOTBie3VX9Bty43Rj60fy0GHXe8Yr81CdYCDe4c
         Zoj+l30Uus3vJvcZL/Mazjm2nrUKgu9VlVWDTmbmn2cSgpLeXGT4J4rA6skW1qduEOPx
         UFxgW93vzARavjPZ+NhWbqKbUFwZqovqVV1Y7DAPYF7Sb6mzPxNIK3pGTy6Nj68AOYdd
         vPHtJWI2D1kb1xIQpIS545oajNA9tnuxdMSuKJel+ItQGSZW0HHUvfDgTXgyxp1zLoY7
         pV2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3UT/piHzxY1SS2vA21xaI9A0NeGXnaq8hMrg9cKmLJs=;
        fh=kGfRQKzL5yh1Dxx9VDrMpjvxF2SNEr5NXpK2DbdnNPo=;
        b=UKqeMZo3KMBnguqmRU3HLWkIJxsXPNtF7sqmBQ3tsF3m/2krY7mmOnY3Cqt5/Z2ZJl
         Hg2D2Dpx1MNTxuxwgR/yQQLir4RQLAKAchbl4BpnsHGDm7S+VNQ5CaIZATrPfBdQJYC9
         FgFhHICeouKwSjUfHyRHYVNtaL9/6nGCuGEshO7+bx/InxPDm9ts0lq4ISmfYUm4xzpm
         hyQ9sx5pHylo3yNGUB/AIRDjKvm4uefFeEXGURS4vrsPJLr73k+ZIYcEICSD/+HjY2Ks
         id5TGb1ba3RoeAyubLWEO6psIbBEpKh6YNfoD0XJRvtofdWHnici386viwL6iIdbwFvR
         0HNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459580; x=1799064380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3UT/piHzxY1SS2vA21xaI9A0NeGXnaq8hMrg9cKmLJs=;
        b=soKQ2koFOgvJbV+FZY1adlevoJq0tRP8TxazQS/15CGAM7ny28gEYvaGZ7lrqq0y5L
         tqwnLvWjv1WcVfy3+NnhSoFzzsCFRmD1YtrSlTYHG72gOmvsoMR/ze83Ohaf7nQQSTZC
         2hcRTD12GMdElIivfjyfNb9hkw5zs0Kl/ClTQAfzGy5ZORg42vGPUOkBsHekQDN/8KNO
         ovM5RayqiQ/KBnSC4JXgb98GyKT6B8GkY1A1LQaOdjZJ1UEES6NKhlsHqhYBpg9bXrHw
         yAfwe43w3d/7lmFUSCd05QTACW5yRlV9mJdgbpWk41pFWSny1b0cGotROFEch9+hAWif
         gXuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459580; x=1799064380;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3UT/piHzxY1SS2vA21xaI9A0NeGXnaq8hMrg9cKmLJs=;
        b=tWX9rG9S/jcPmKET84DgiGo6tK3c1CQGhhiu1Z+pfpy3fCv6iYqLLxzTbPVWxhGrQg
         /XmoGaqY30Iuxu5afJAptbA3km5ReSvjiCXtqUhJK/C++GlEfxgB/1y3H0Eqi0K+mI8N
         TBn4WipU+M6zXVSbzzy85I5Y1mqeiBIaaGRlj4DSMVgSo3BzMpkV+6aPTJKnTXgcMmKv
         wq1igGrS6PBmNCEkDN5B2Z3Kho4TXo+1ZagWOmvq3cJ77oQpL90VqjhtWVcgB2pctmq9
         SaCy8f8/p6chiE1qfj6jZPclrnSPk1HKq4ua9CRFICdxqHJcLJmoiafRNVJHde06bP0w
         hOjw==
X-Forwarded-Encrypted: i=1; AL+hErHL08io350P/K63xJ6Lq3GxtLHfiVdxIXWFNyg4OChJtM2uZxRF40dYc5HyfqfPZV/zEW/61ZPlK8a2+MI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/uznnY9Fzv/kfYni+u1uibNlxjs5JbX8hYdgU5FhzOzExC3uy
	FDrA+hjRZy3A2o3FinWw4v6afGRPcB+xkGo8/yqVO8TeVQ2/RBKDcsSfhdRAncodq5YVcl5FhRd
	B8z9o+HOgCk1eTFiG8dEGlAjHlhBYTytstWFfHQ5cxg==
X-Gm-Gg: AZFdTZewfb7m3Us5C3qnM6xknysaUGv90nptCgYAmwMfFRdEVq4K82jqnrHpMArha2+
	/hRj4rMMLoouE9IQ8q0eqssYBOAceXNWDPvXYNFRGWqHaVnadQQ2UPT0jGJq0SW8KzJ1wK3/auE
	x7RfxNKrgHBAAFKJnU/X6VvgiTe97I5Aa2eIZ9caV+0rXVinUHxcheCWMHecdD7yv3xjQ6Eh2jZ
	qAXqqpU0FYnRx4ZP3ct2+DqDDoFle8Y640BZRrL7mgm7Iu/5NSOnFgv3tnGxJB7PMTqoArAnGlY
	Jja31ZhiaMcMlsAOOqPTTpQaOwobKGQIZkcaDNXEPDq6QkOAPNUHe+8qZMcr0yOVYBRc2OWA/O/
	or/qNphTEwWoTue4tcRwSk/tkpMIMCj/dtorf1GCXRxEbIsxiACXnPb7l6N+7Vk5BqS7X+x0Hly
	OUBjnhq4yL1N6yN+Ms/R7mWXVqKs9e/1Wod/yA16SVFMf9V8i4iuLgOGtOJ47DTtEwprmaui8C8
	mqtBswpfO3ZcgNZHxCE+WsyptbtFHHHln6eolwtQB98IVbVDwdz5KKJ5w1P6TDIF4fQHEU3jcP/
	gssqOzBLy5h2VBg/8YEqyE0ITIj2eNPnxk8LwIw=
X-Received: by 2002:a05:690e:b82:b0:682:318a:8505 with SMTP id
 956f58d0204a3-682318a8941mr3783458d50.19.1798459580164; Mon, 28 Dec 2026
 04:06:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228120009.149131-1-ankitkhushwaha.linux@gmail.com> <20261228120009.149131-3-ankitkhushwaha.linux@gmail.com>
In-Reply-To: <20261228120009.149131-3-ankitkhushwaha.linux@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:05:44 +0200
X-Gm-Features: Aa3M54pRUQOIEjCj08QDYV54UZtGFZveDnRWyG14vEQc8eZjiY3vJu0uMUcLCJw
Message-ID: <CAHp75VdPgQqKiLmwqDPR+Puoy+E68LD==31n6O+ANzWGs1VThA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] auxdisplay: hd44780: reinitialize display on font
 and line changes
To: Ankit Khushwaha <ankitkhushwaha.linux@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 2:00=E2=80=AFPM Ankit Khushwaha
<ankitkhushwaha.linux@gmail.com> wrote:
>
> according to HD44780 datasheet[1] the number of lines and the character
> font cannot be changed by a function set instruction after
> initialization, unless the interface data length is changed. Changing
> them at runtime gave inconsistent results on the display.
>
> run the initialization sequence again whenever the font size or number
> of lines changes, and reset the cursor position to the start.

Slow down. You sent v1 4 hours ago!!!

...

Since it feels like an AI assisted contribution (otherwise I can't
explain this rush), I won't even bother to look into that. If you want
to get this in, take your time to fix all issues you found with help
of AI before sending a final version that you think is okay for
review. So, I will wait for v3 sometime like next Monday, don't send a
new version too soon.

--
With Best Regards,
Andy Shevchenko
