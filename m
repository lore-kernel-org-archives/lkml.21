Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144804;
	b=w63rcKHIufCN6ziHI9P8raXIrr6iwcV/uD4BtObBQtXan5QLp7/iu13pXEkxULViT4th
	 3aKsLSkSAOBW5j6o8Yirl/ZueCzy3SNZRBYpdS/td9lvh81fCvil9IuK9IAMptmzT7x0F
	 Z84hA1E5fQsLro9pwuRxtsGEZEfJ/m3gUkqmN8bcL3zdVcwSi1EDB/7RYObG1aH3TUqnf
	 hBdXRUOXmIsaNf0nOJ4BX1sDEK1D/Tj27h24+6pslB+Z1+OQDKlUnluxZYGjkf/NFZT3L
	 8E/9c7+shjbK0S4fAZpa/HSvD4l+gKWZ6ysF7p340Y1oT3GIY/m5DEcDC1YaPQ5Qh+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=20pMg3ya+qdk/NX363v3dxF0U6WONG6G3Y+z60SB8bE=;
	b=FNZLRzFgNFmzEQDzBH3SQK6/tO/eZgd6JbDzHooti2Qx9eUDc5/TwAL7CgV+/NB7igsP
	 qA8V02cmmxDX0Ilc1Dhn+oOh//3Oj27BGp66D0vg5gFgioYC5nrdibzJEOdeBcdWHOjqr
	 GhFURow9Z2w14WwSNvaHmZuqGWhtMdkq6nGTX/S4r87khv6ig2v1DUS04L3fbsRw5HYvv
	 6Za/OA0dhG/zjxAG7F8JtT2mzpCKVYy3LUMCiNyfrFmeg3vuHoJunMjhD+ygUtP92QtpF
	 aJg22awnoiXq5Vx25ANcybkz+WiXzL0k30ZOdQY5eI/FY94pXoKxXRC9qJ7DeuK0rbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ehAzESLt;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B93606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ehAzESLt
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c516a1623d0so1534356366b.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796144802; x=1796749602; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=20pMg3ya+qdk/NX363v3dxF0U6WONG6G3Y+z60SB8bE=;
        b=ehAzESLtgePDDd3dp96f5MiSpWHvXn552DhLQrAVPMXHZftZPbdGq+9mlwJnTpnVo6
         WkJsjMFWprcg2O0p1R0fTKA6NGAuD84Os6fUO+A+XBsv3/DTfoOpehp4x3lZWIiAtCcP
         vUidwFz2Ftf5d4D9AlMD2Yzqkq8pRJGfKyJY0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144802; x=1796749602;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=20pMg3ya+qdk/NX363v3dxF0U6WONG6G3Y+z60SB8bE=;
        b=keDzY5i9qHp2gZC+TvDhD8EFqhidcq6Wdb/kgfodKGlQSEWEPtf+AhmkPXMhkhBuAY
         C64xTqUaZV2/wEQ9U0ZQEi6AlYY1OHpi7zGM1kOFsrQ8BWtTXOhSsJ4IiPjXiDyMS2Py
         71jxX9XXe3+Tk94VBzEE0PdxpF/QiOOwi7Qu2sAQH9H/IGoqH3B5hOCxf+8Fh81K3yQx
         LGGfMLkvjoOKuZKCFukODZU25Pc9hGzhG66TgLMxKtEGUVvAdJo8QOhuyxRDxV73ACeC
         KT4XjA0btxA/BCBibWwinGUaLf0O3GwH/+T68HOWvIus9miPYEd9f70Fz3rpZf+cG82D
         Mcrg==
X-Forwarded-Encrypted: i=1; AL+hErGMTePyUnXUAtyevNN+PlV6aU+mmZ8MbTw4jIpglQXKUYjFZVYDjrS44WnVK+BOAl8Gm6QUYU1f6AKVx3o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8t+gXsyyxbHBGgkKhwUbcT4KhGU18Xc1Q0bDFYImdXFkGQLFvN
	eM3tMRjgqxWcOijRggG9cu8jVPv3TXm19zadCXM9JTN/F7TFhVU5csyPafyw/0rE4ppK6M0BYnu
	wgLyS9fE=
X-Gm-Gg: AZFdTZdJXZylRd3S+xv0Ba7sP8wcULVH/qQ2FV/93nvKAOmM/C+m/YGAf9iRhLXICHp
	bmR8KqUvLakc+qoM66GSeb5AffwmJw9FLFkXFqjx5petusulmhrv4sVHwk+GA8UYw2a2AWJPlip
	NpGBWqVbFr+jaI5RnyvyLmPsvWzipOpgm5HjBykXaz80rJIsz8QuS2yF9DQfwHDAtGlbGfbvr8L
	b9WCL8Rd/Pc4j1kVeY26zqW5Bf4De6Zz1BkcDyEe2H/wUvE4WlG0V2KeBa5UEhFF24DJq+z3inx
	Djqx+R+MgLKGaRri2YWk7/z72w9x9ujiTwSu75OF0dyg42hPxS9WO/zo18GchZlJ7lpp9c9pC36
	5tW6dgChhJlPWW3ve2m9OGPR8SckCeL+fEbsd9fZ9x0f0VlvqMYkCabzRS5v5WmjVeZrLynSbfY
	h2OJXlYgUGu/JTXqGQWc/U0blZVXQU0orjqHeq5NHEgtRpj3xBVbKRm8pbDskEQq5Io6IeFlVIO
	hKTTgbiM9r9uNDj5Sdj04DgKMxjH/zxSTDlUP6eEut8WH+ZE5CtqDaoZZnBqWOfZ2+d1hCgqURY
	RBZQaJE1B2kGhrWZDxFZmBhW/ZYPxYUZATRctL2YXXjinDhIzE2+SG6T5G+g8p0EYSTL4pAGOL+
	+pg==
X-Received: by 2002:a17:906:da0b:b0:c42:2d07:4c38 with SMTP id a640c23a62f3a-c513a85f70amr2421954066b.26.1796144801808;
        Tue, 01 Dec 2026 09:06:41 -0800 (PST)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com. [209.85.218.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea8063sm1264378066b.45.2026.12.01.09.06.41
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:06:41 -0800 (PST)
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c516a1623d0so1534351266b.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:06:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF8f/U039FMxXlDBMU1lh7ITTWHGYmftUVPDXx9dAVvPumnXzTzDC2qYB5rBqTqe75Y5e/lYKVlb22rr+8=@vger.kernel.org
X-Received: by 2002:a17:907:9692:b0:c40:560a:462 with SMTP id
 a640c23a62f3a-c513a897e27mr3226011666b.32.1796144801153; Tue, 01 Dec 2026
 09:06:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ad35bf0e-4a8a-4ba5-bde8-a79c7235b12c@sirena.org.uk>
In-Reply-To: <ad35bf0e-4a8a-4ba5-bde8-a79c7235b12c@sirena.org.uk>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 1 Dec 2026 09:06:25 -0800
X-Gmail-Original-Message-ID: <CAHk-=wi0CgFPc6SJrqEadLBq8Z8XFCbp=_G=fnS6AUrC3+wtFg@mail.gmail.com>
X-Gm-Features: Aa3M54oHjnUwfiC81IJkApD7DmaVub6a9p1qGImqdT0A35Cblfezkuppbsv8q7o
Message-ID: <CAHk-=wi0CgFPc6SJrqEadLBq8Z8XFCbp=_G=fnS6AUrC3+wtFg@mail.gmail.com>
Subject: Re: -next status as at v7.4-rc5
To: Mark Brown <broonie@kernel.org>, "Ted Ts'o" <tytso@mit.edu>
Cc: linux-next@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 11:57, Mark Brown <broonie@kernel.org> wrote:
>
> Nothing especially stands out other than
> the test failure in your tree

Is this some new test failure? Or are you talking about the ext4 one?

I thought that was fixed by merge df99e82b36ff ("Merge tag
'ext4_for-linus-7.4-rc5-postmerge...")

Ted?

                 Linus
