Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600357;
	b=P8tamJY4K6xskwPdFHg5y58iwlAJ3h6A43mro0jNuFFvefSccy4Xpo2b7R9/QfYJaCYu
	 61aO5+JAmJnaCuyP1JuvWeQTDc3ofduoeOX5VhTWiCeuhKGNPh3VGyf69T8cnXO1O/7Yn
	 4lQ+pyofsJgkDub8Rx0aOhFHhvnqMp41FtEExWOfx2tdJaBFNj/TGNuauF2FkIsigHADJ
	 Z2j90tOLrmkGq49Q5bJw2DvQr0KNqmz/lwZkzm8gU17PPgCa437zbarBfwazIvFjUiVY9
	 fAw8KYMtiB5vPkRghYv+N2ljQHs6p2fQqDzAdSfHGaG5bcMgaSVQT3ihuC1nywApT5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Transfer-Encoding:MIME-Version:Content-Type;
	bh=cZCLqSxJpY8kmdaMxBFjskJFAWrX1fY4k++nYRcRAxQ=;
	b=vw3HkZAPcDJaT0/KF15l2AUXidi9qj7RUIfn7T0X8LysKOdMsYatVK70JDLJ8XlnJJ2I
	 kBCM0qR4pYHJQv3NJ+Xb1PrLgPaXfwvyUIGmJ+1d0G5LOtqtB1nHedoNu2QVGsmjtUDN8
	 h0J8Du8VHfsFKOLHdLNt750DMgXBFk7aNmEQRivCXgfOTNrnVS0qu8jfnEliLBu8w9+sX
	 RpBVW1nLXcG/LkMod5MM5icKeXT54FawdhAwhDAwieptAz1+5X1z5I0Hc8hbHO0XOErGo
	 MgNUffBTf/7OkxDrJn1WUrJyWLI7hl0BqqDVSRuKIMFhLRAbUa55kMlYkFttMUevskQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKbsngpO;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF42606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKbsngpO
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3aff7fb5faeso23405811fa.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796600356; x=1797205156; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cZCLqSxJpY8kmdaMxBFjskJFAWrX1fY4k++nYRcRAxQ=;
        b=GKbsngpO0Po9Q0d8Dz+BhbXoTrBdk4K4xhWwbnYvZaRbgwzE1T8hsKcVIljOZE6qxQ
         MBd69RxUOmyQLXL+H0dqOJ0F7ls62Rv3gC09N+/C5cWu6qXcxO9xY3oVXYmPqIxzJ85y
         6WPRr8Xdusl9hBKDSKi3CVcM72mU1R6A7G35RPK2z/V5oqjh1m8PjZrpbZCxLVDo+g39
         rXcgjzQ4oKsFpH0zDtP4qDPEqL2W1vqDh26RDIXwuuJCCJFYCwnmO0qDmqcYbJyBeJgN
         33MRUzW8hz0CO0KALnOujWaZfeX2G9rH0/rGYxua2tPTht5HyyfUqlkqAzt8B3hewhO0
         Bgkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600356; x=1797205156;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZCLqSxJpY8kmdaMxBFjskJFAWrX1fY4k++nYRcRAxQ=;
        b=jjrNoGb6CTf4lP1YS6W1tzoVSAA3Rgxcil+cdlWVD7C1bJZ2G5e4K62Udty71JF353
         mOQ31BYtPl6dP5uKSXx81dolFktNzrlWd4qmHIF5UK1nQNAHP51sigWiBdjHRlrM/Ogb
         AH0ylf7IOCbamgTYfuW2d7eftU4B6uFVHnHUud0OYvLPAhg+8C2F2PMtzofexZWGr4sX
         /ZvIGZqmpbTNOsObkL7GdWxjiImBNZljU65HpWDGOEgF+PAwl8v/uDH9JikJTvQdXshP
         xTjFzpSDgZ91HE556/sLX7eXWiuV3LA33or0Y01YJdwy+g+jSM4xgaxG2voubRFreN6T
         eLzw==
X-Forwarded-Encrypted: i=1; AL+hErFG1qhv4xQ9niyp9tWxHSK/oNi9mrOVh8f64sDprPaGDWvW/kMyeTK5c2u9z03y1KEhmMjJDolLWELViuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzZJ/2vtOd9Uzs+6nRPe9KQaDakIziWMJba5+xtC0+PB5H0jTH
	AMeSSVwNtKGLoPftB/iYiZv+SDz1On2wrpf30I+BhHmHcLvm6iNHQ/Tb
X-Gm-Gg: AZFdTZe+BgfpmhSMz3eLPSYeGHjHYfRyb1oDiNGlBrlDh5gFX93QvXS1EnbqRnCYY62
	mEySlrAaoF8FUxxLCzLpHL0492m6GWZSorQCJX96oft08HYl5MD0MofzEv7Fe0NvFvMC3WutARq
	I3paQtS/KwHRGw9VpVjf9HKLpCV3hSwl9oBpQi1rM03BKWMyO+zbRj3Lao+3So9kE5uaNPEs/3K
	tulz7S3JRrDwxgzW6VmQmZTIwJBzDFE2jKP4APv64zmN1vdwV09ErYgY0ak0Hs5hcW//Rtb3nzr
	bt0up8L0pbGIaO+gqDz6KzhC6kxEB6WiHDdrVeKWeV7GIGylZSoT34wn/KL17DJOMeCauImpNSY
	EFF34jXi6VYfSORc53ryi9mx+wjgU5aYfoGmjaKaDBBNJueiS8alXifcEhI7tq3sn3oDTM3+YWa
	UfbFg/dwdJ9dxWMgzEtlnI3HeXuxUaUTedhsf9TC77ol3Q59hUty270UVQag3xFc95WnkfcTl7l
	d/oFyUj7nLl5roTGL3IXy9YyFccVxssTi8U5a2Bk6wdQdYTaCzM6LGq+/pJKdAVw+oksXl2xR8R
	AazD6GUMxncGW+yitzRzzQWbgtnY+pBYkspQryrf/jBVJdHbHJC9SlI=
X-Received: by 2002:ac2:5695:0:b0:5c1:5be1:2ecf with SMTP id 2adb3069b0e04-5c3861b8115mr2093895e87.51.1796600355467;
        Sun, 06 Dec 2026 15:39:15 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c39f024dc2sm298237e87.51.2026.12.06.15.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:39:15 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Willem de Bruijn <willemb@google.com>,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject:
 Re: [PATCH net-next v6 2/3] net: mdio: Add Cortina CS7542 bus controller
In-Reply-To: <2049d255-3438-4862-90ba-af4fb93b50df@lunn.ch>
References: <20261205-b4-cs7542-mdio-v6-0-228e312ff14b@gmail.com>
 <20261205-b4-cs7542-mdio-v6-2-228e312ff14b@gmail.com>
 <2049d255-3438-4862-90ba-af4fb93b50df@lunn.ch>
Date: Mon, 07 Dec 2026 02:39:00 +0300
Message-ID: <179660034021.5.4772645226449275795@gmail.com>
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

Thanks, Andrew. I have removed the Reported-by and Link trailers
from the new driver and binding in the v7 draft.

Fil

