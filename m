Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452507;
	b=Qrc3bYmT+G4XkUF8il8DZpyBtgpmwlFSKu/jATEr7MvK+qNxxK4/w7wgsy0SsxnOMXhJ
	 Cj++UsWCacn2I0dOrBEraCy4d4A6aJwGyNko3I8pJo/f0n3tg0mknshC1LeL1nKno9QOX
	 vAvmhlu9V5rIklMgtBiloN3O2O77aEqEILlVW9UKtoezN04ZM4CbePCMVr1sL/jkL4MmV
	 NKUOzwj3w/6oQd/1qenLjfg2pTOg4HPE+UxDyyjUeblaEam0I+4Qy7qSHgzqHiJr5SyjT
	 MO49gDI7fWhDo8anFBV1oSdnBvGbtUY43Vb/jPY2tby1fmdGlRUbC4gAioCwtxR4z0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Transfer-Encoding:MIME-Version:Content-Type;
	bh=e7BrA3j6E5+7zybC0/A5aiXDc3xlJmmsbDA2FElrt8I=;
	b=gg39GD1xkqBNPixWzEgyHzJPAtxaAmZsnecO1KTSrU2nPJBu3Kvzx/5+FBjm/LcXjnGZ
	 HB+rOA50WFau8aQYKcuAeEq5LG/7AW/udXl5jDQZ8ybZ/OCw9FZM6GuKOufj/uluGS61w
	 AqL8RG3P8CvB6lu0oGJMJIj0QmX2zG+77d9eYKcBsinEBH2u1qimQx9WYUUseHzN1+UkJ
	 akMlDT2LKgMUAR8UcfTxpT27PAfrC1SXzyari33vJjQwbtKi37EvDhcEN3cd6KWQ8g0K5
	 H3xTGxhaKyRDdjtQGTMiCyFs9Demm6VlhXA3Q7SKhP6KGLK5wygDW82nOd7ma/zgSQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="itF/scJ1";
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55A3606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A55A3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=itF/scJ1
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c14a204305so1118225e87.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452505; x=1797057305; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e7BrA3j6E5+7zybC0/A5aiXDc3xlJmmsbDA2FElrt8I=;
        b=itF/scJ1Wwwq//uWd/Y7jqj0OBIUNLGWACbcSuy3gNdPxBY2+e2n8PvjWdXP5nWQ/L
         YSuohNTtSANpUT5htIbWZSS6vTFrojIWEV+V6Sg4dvWa3jwwN2jc8yDU0amYYdqWR4bY
         JjFmiuWlsYLS4A0XNip4axxv3uiNx4HbGygtmlNWEgDA6RfItyWx5tla3FWVq9W/MSaB
         PrELF7vzZ8IGB4sK9hhqQQWYRKuuG0CdTuDpbk3flidTaWtIvA2+ljcZnEza+VnHVc5l
         l1FM6AGDpeguBm47M6nLxYePPDGCHATLoasqahcvJA+Lwws2m2/Cq+RQvv4ZHGrNpQ7K
         LaJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452505; x=1797057305;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e7BrA3j6E5+7zybC0/A5aiXDc3xlJmmsbDA2FElrt8I=;
        b=TmzAiWWP5OIPqLL25JAFFzVfvlMwnBROm+pPbwtYYASl9l7cpU5DrG6dV0KBL+GZ6y
         QVNW2A3nsdXk0n1oyjZyDvsbpU2uceMaYOXVusw7xYdXGVNm88koR4b7yBpthHSzaWyE
         zVlZcCkaRjgE/ryZzmTD74P0cQmJD4Np9czOzA3MOZ5KbBp/GzkqS8i+EoG8lxafQSmn
         2we2sbgYdESq3auX8ZhsIOTtjdE1p3klEvLMdFnlYW7ZCO/6nzp1Y7SY5Nzm+i3DoSAA
         ym5dhYiPOun+h3mieKZGh9osP3udeNfSNGPh6K5vrhV6pYTisvSX4VwHbL5LyGt47PSs
         Wugw==
X-Forwarded-Encrypted: i=1; AL+hErHhKHrvMaYgovsKbB+u1btak4TCUZqdMGw1CSp3gxlTw5TcBCyEdvb1YzXs6+wJmpoZOOQ2Iby6uHvnqBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnCm1rQlBaMpVlKkF0wIb16QNE0D/NfXqL2emPe03BKKnL04dz
	o0djZ5HNCysafUTCMRLpvW63854zlU0E3WhOc9pOizqAmJ8tz1mabuy2
X-Gm-Gg: AZFdTZd8o67ZofoOVwBhiYPTFjOx7ZvCwmqOYZz/E8+61J2a947afudcnofqywS+0fk
	JPtiKEaFJpXs9ai2juXCpZdiy99VlYPPZ/g22WKI65ppcnCoAd6g/4rCv1u6qI/gEztnKNe/GAQ
	FVZxV4I+dwK3wXDdgFaJkYIuJ9YVOR3CfJwfWCVTNZcJYmjyrkTZ+lVbguMMWqy1a46foR5AhHo
	IqTnzFsiCirHAb6eapwWjzul17KVREe3QmTih8TEnzbWGeJSRt+9fQPGOEotNI9cR7zQrTQHB/N
	eHdJnNktFawQGDVk6R/YRuX66zdcA1ygtwj7N0z+VVGL3dcx7K5Jpn/3cp74pjgskW+nvh2BuFR
	DxOJ1HBQhdm42ZeOtbQXJ12E5f5mvVyPNFndoVyBzBFZL1JqcMiQ1Ghz/q65LR4/BhZ4WfIh2S+
	94J3PgXR3/6YSYNjJgGhjbyoN2+UTLi+mKekTXT7v1+dfQpZk5pp6jjKvPYODK/mDho5Rmzcnmp
	GkMmWNo9O7Isdg/PAeZI8tkcCRonspR7E1GEFpZhB811EW8QLJ8p1a50Bc5u67YzYMT89vu/HAX
	QhWkRCOq1o6eeDiYj2rbXHX6Ezf9al8ZvXk6VOKw2NS6jiPlTswTIHE=
X-Received: by 2002:a05:6512:2381:b0:5bf:d000:bca3 with SMTP id 2adb3069b0e04-5c3861b0035mr978865e87.49.1796452504703;
        Fri, 04 Dec 2026 22:35:04 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a691esm1245338e87.2.2026.12.04.22.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:35:04 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 andrew+netdev@lunn.ch, willemb@google.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net-next v5 2/3] net: mdio: Add Cortina CS7542 bus controller
In-Reply-To: <179644615714.3146.7992850630581806957@kernel.org>
References: <20261204-b4-cs7542-mdio-v5-2-c9b9b51bf58d@gmail.com>
 <179644615714.3146.7992850630581806957@kernel.org>
Date: Sat, 05 Dec 2026 09:34:53 +0300
Message-ID: <179645249338.5.18151925024678829415@gmail.com>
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
Content-Type: text/plain; charset="utf-8"; format="fixed"

Thanks for the review. The v6 draft uses a 6–20 us timer window for
the polls. The immediate first read and the 10 ms timeout remain in
place. The polling tests and ARM built-in and module builds passed.

The binding now rejects clock-frequency. The new schema validates the
Almond+ DTB and rejects it with clock-frequency added. The driver still
uses the firmware's prescaler and enables the APB input. The APB clock
source is measured, but the divisor encoding is still unknown, so a
rate check based on a guessed formula would be misleading.

The SDK's control register describes START and DONE. I found no
documented idle status or abort command, and have no hardware evidence
for a late completion being attributed to a subsequent transaction.
The draft continues to report a timeout directly, as discussed in the
earlier review.

pw-bot: cr

