Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492675;
	b=tE4Ig8pRlNqRpS5+wz+GBInoMVVGox06CUB3fSEdZPC5rRcKJtH/RFsf2MhGYN2FnuVn
	 UD9WDFn9mVdHP9Sm06NXXyLGqrghtmTOKvdzx64j7BNC1tWOjICGjd70Ez/2wwllBn5ww
	 NvKBHsMxHhu5ZeZd9AKzI3feCMIbWCOQmPl3dAuHTZs2yeUpK9x7bs3Mn4dG2jYIWvt65
	 FItLmVXSEO5SVfCAfRc2GqkkshvAAE1Slugkdr2N9rBLZyluvfngnJXA6K+vZ5cerQn6C
	 NXIrajNvf90+QBckk+7vFfl24f8c35pa+Y+uCWxoMnytZ5l6SRk6/7tNGqResEbee2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bSobQiiQe09ZULOrQgGsvTpHDd4jLn41bFIfacapUX0=;
	b=xM9bt7hSUIcJiKVWX9ua/jhhy3H6MNpZ6FvC4hFNDzLbd9FcwNlj6iSgjQ+xdwfoG9QT
	 ghcXhaSrCBd9Zx5OO62Th82Y+SdR/cuM0hfoKF0Ei9xm82WEFdVGOAzuLv99pUstlr2k5
	 zfolizCbkF3u+/7qtj8cOVAHM/Wf0N9MNL9SoFlGvIHYI8mPEGh9nmw6nZlTSRYvGuztz
	 88q5Rv5E6wLIJyeheuYPfWvo/t4g7KZROwUuXFfIDQ/47gryIz5nynMp+Net404vwL6Ts
	 oXaKqWG7BGSkzG1+jkh1P4z2OYGhvP83aABnTILqY4UZligvgelhOdEui7xM4gFBybA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zT05JDDw;
	arc=none smtp.remote-ip=74.125.225.132
Received: from mail-wm2-f4.google.com (mail-wm2-f4.google.com [74.125.225.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E36606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 21:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8E36606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zT05JDDw
Received: by mail-wm2-f4.google.com with SMTP id 5b1f17b1804b1-4bdc6afb2fbso1288975e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492673; x=1799097473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSobQiiQe09ZULOrQgGsvTpHDd4jLn41bFIfacapUX0=;
        b=zT05JDDwS0XYU4TR0M8GILPYjz27r8LX6QLr0tvS2Q7C2WFjBnuMqzbX4q3uPxA4dx
         hRke7ucHTwr8+FVBJMhVcgC6KPXT/YhqBgloY1ZSmL8uMWEgvjEkMP4S5kgA5JVY1x+7
         gidhc1hVQW1EdgqhXm1EzNZv9Ku04B1Sl8p6/M3tb3zlf5xstFZwSSVzBSoscxFwNRAE
         Riun0w8eTHmlDp6rvMkhweC2T2a7P7Pgff1088O8YnsI3w4ALlNjNgbsREis14sXAV8H
         z3XNgBNcm5tUMx0RDoJxfEGFQBxtfTOHIxbdP2+FPindAtZaDsPV9APfbdkiquXkqdoY
         Nunw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492673; x=1799097473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bSobQiiQe09ZULOrQgGsvTpHDd4jLn41bFIfacapUX0=;
        b=p2V2ChVjv6g53UTAjqKDr+koXlS9AXV09RNEinEJjb0fldgVXNjtkMo7OWx5hQneN/
         zluwEfD7N1tHt9bIYfx7uiorpLHYKz3rZj3pQezhFXT8SdjOd8CBHmFGiwZO3CxbFMzl
         MxDdCuKQZKsk5zfnnl0UoAQdxkZphrzqVCwhOrbfObrls9Rx2mE06SJeY8eRsOgjCZXp
         P02/KOMfwFW7B5JIKZsLp2Mny0HUK/6vCePfL3GvO52cWIH5SvIg9i7HNfkkSukRwKjR
         Wz6Oj8jFoaYFa6zw/DDcbuLYg4yUn9sHxWM1SBSxlPFNtFRJgoVBl7ByvfioHP+i+jiB
         JwMQ==
X-Forwarded-Encrypted: i=1; AL+hErFn3fANR9IkfxHiBiXh4MK9D1RBl5Tpp+mBsmyRd28H7/5xqE1UZb7ZHC4oz/NAoHcKUwH0wQfb3CGKovU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEllq3l3XsfcYxyn9cYl8pKEE75iwwJwEYqtQmLnt1Ys20rPsl2
	l9gh8UMW5oYc3toG2tfjw1eshW6ojJdU71xOoqQXhjnAEBGCjcg2Xph+
X-Gm-Gg: AZFdTZe4CpQcDezKMQ8QVnGJhCQ084zaRaPEVICveJgyYbAT5kwwgxcNUv0ixxjKAhc
	zgfPzj2AcKQIfhHBsszUVU8yMGuX4hEx6szAQakFPJNausXYb3z0Niwb+PcgkJ3jO46VkSBQUBn
	rtW27e4edNaam5VgPGkDbq1KwTFv4tag7RakGqGX/kjmzcK3CLBdNYoj8xVihw2CvxKAt0jkiuO
	k/Aoadzkp1iyiB/VG78o8WSIMkjIUf+E+JzkEONKJZ3iX8Ro6vxUrfAZlMKEpVHWHNMV+9lQGdG
	nXy8xnRGvziUYO0NA3pf0e0eSU6EZmVK4fkOAI5zsZE346pGk/F0aAfM4qP/H/FgM5yrB5ERhBy
	8mYk0RE4ZwBQtq6XjFKfUDdguotOZ+k/N+bmSzaQApDKhDTE4GQ7e6H08vqrovESIxcuO4PWPC4
	B2j+HtO2mBiAs6g94bpxUOmQ/WzwwVROTVn/dkBWCckOx1D9JC2V29OG3xGXj/tGCNhYVp2f0R4
	vUhefplHyWBxDOHMI+/nE4nRu0CSyOdA94V9XlhT0bCTRbrlf3iySBhS22jdSfOKXo1F5qw5xSr
	oyik7ZHe8IIkZO5Rgs7hKhGoNgrVYSy6zG1P0h3/uzRLrlc8R+CiITMIFu73ZvHHNoJfzJa7iOL
	dSOY2E+DB4mAfsWC8KV315fwuZuW0i/LJ
X-Received: by 2002:a05:600c:8b17:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bdcf88fadamr343682755e9.4.1798492673050;
        Mon, 28 Dec 2026 13:17:53 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm354198345e9.4.2026.12.28.13.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:17:52 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: jbrunet@baylibre.com,
	alastair@d-silva.org,
	andrew@lunn.ch
Cc: andrew+netdev@lunn.ch,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	andre.przywara@arm.com,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3 5/5] net: stmmac: sun55i: Add support for Allwinner A733 GMAC210
Date: Mon, 28 Dec 2026 23:17:50 +0200
Message-ID: <20261228211750.467466-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126064345.2569445-1-alastair@d-silva.org>
References: <20261126064345.2569445-1-alastair@d-silva.org>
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

Hi,

I tried v3 on an Orange Pi 4 Pro too, and I get a different result for the
clock. Here SYSCON_ETCS_INT_GMII is fine at 1 Gbps.

Unmodified v3 with the A733 properties (tx-internal-delay-ps = 2160,
rx-internal-delay-ps = 1800, the vendor's 12 and 10 steps):

  TCP to the board     946 Mbit/s
  TCP from the board   938 Mbit/s
  ping -f -s 1400      20000 sent, 0 lost

It's the same with the YT8531's CLKOUT turned off, so nothing comes in on that
pin, and also after five down/ups and one s2idle.

Alastair, I also tried your setup, with ERXIE set, no MAC delays, no RX delay in
the PHY and 1950 ps TX delay in the PHY, but on the internal clock. That gives
945 / 940 Mbit/s and 0 lost of 20000 as well. So I don't think
allwinner,rgmii-clk-ext is needed for this board. What did the stall look like
for you, and what delays did you have then?

The stall I do know from this board is the other way round. The PHY driver turns
CLKOUT off unless motorcomm,clk-out-frequency-hz is set, and with EXT_GMII the
DMA reset then times out.

ERXIE works well here. Without it, and with 1.9 ns from the PHY and nothing from
the MAC, I lose every packet, like Jerome on the Cubie.

It also makes a nice ruler for the delay steps. I stepped the RX delay through
all 32 values with ERXIE off and on. The 4 ns move the working window by about
20 steps, so one step is roughly 200 ps. That fits the 180 ps in this series and
not 100 ps.

For v3:

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander
