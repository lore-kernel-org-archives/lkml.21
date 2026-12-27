Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356303;
	b=G8FK30OsEia1bMSloRZby4GdjwKd9869WFCaxLXNXBy9t4h1APjxUiWMVU16d0phDVT4
	 2SA4Z918nasZw2cTSeROdC63edwP3uvCHtMfbxjbtAw+aFdBb3hBjG9CypwX2KyAGppU2
	 a+PylnxdQwrpKmbOx0/Wiwt2Uluhh4+XSxthHhxKXKsvhE/h4FYxydG9NfNyJ2ou9NR3+
	 tXBXlQkih6P5nk3vrCqOH7xufkd/j+BTD9E5cSMSFxZ0F8AqsKuBqbagylIAHcAnT8ZmY
	 RxNWrnvBh90C2+QaehJReIGzkkAuAUJwAQtiKzpTauRSVb3QaFvh9jx3TXlk5Kh7Nlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GZ/xfMpAfSf2KwPqh/OpyPP7AM8Y1ESrO2hOmxdp9NE=;
	b=BylzFqJhC5nmJ5Et8pITDrl7q4rcBRP68PE3nAJybrE75wZQZOP4+FEUrQr/aqMFyS85
	 yY+MEBTVCPjfOX7DiqpKPQ1+ZtUoHUDWHrRWOsJ0mF2jeWvX4c8eD+fl36LYeV2WuqPxh
	 Fdf8BSR9QLc+XBWR+cUlaKXiLEsQ+2TgxWwRhd6Fc9L7JD0AZOZTvUYcg0il5FUO2dYCd
	 Aeht2qQp3leahSra6YrP+/1tMDqgLLuyfblBxFPw4ALmyq13bw3/HKeS8dcaoKsJZDnpR
	 tjFryQj7eK5xu97Us6OL+jRCY4wHW5D7D3zcGHLl+KVHVSEsMRSdA2UNqFQ1sS0CV3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lk+X3Ncb;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B5D606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lk+X3Ncb
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so40697255e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798356301; x=1798961101; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GZ/xfMpAfSf2KwPqh/OpyPP7AM8Y1ESrO2hOmxdp9NE=;
        b=Lk+X3NcbcScs+feTiT1XDPO2hwPoDWO9zSlpo8yNRUCvs1wrkF99V3Q61Nlo1nB5MP
         n0JSHzRGEPAAYnfV6gzX3JUGrcYjFxJ14XQTQrBBq4fIKUxXNI8qrne13a0wU9iDhrox
         vty2d6IzgonQPR0lRfZovbYwaUs3kLNs6Kk1bxpt4jDGsztyx9Zjkw4deSp0IU3vIpSY
         CNYlOiOhpSY/r0QddfpGm3GYvE6jz+BqPS004SgnQJjlKr8DSKkVox8mgxEKc2GE9/Ie
         DKZ8r7lhhLmTW/W6vnYouul1eW07e2nv43kqeIq7WNyPHJ3WS+1Cgqrrdv6Sy2Nr+Znr
         hsRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798356301; x=1798961101;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZ/xfMpAfSf2KwPqh/OpyPP7AM8Y1ESrO2hOmxdp9NE=;
        b=FPmkSAXRYpBJHDCA3jjoPVEEFyxUYosfxGViFzbyZsWLWZy/cm1XhsyK2kWT4tzYpT
         P5R21qtkQ95idUaGZ6r5Md5FSDfTxFvy8dpadxkUoQGGOX6VvPSe2unu9u3oykkoWTUO
         SWEelOEuvmH97GSvKS0NqLSDbzLUy4MEA5Hj4AXlCx7z83nHdL/uZTHuJS0JZgkKpgil
         msm4bbJKo4Z6QBXdYpRsbOs7xHfsbcyfRxLyQTHYlu1QPoMJpMKvcES+QncTpD/qMoZO
         SateTBW/UzL63r6cJ3IG7lpKUZV1ouL0XRkPt/WMq6D+VZq0S4a2NM1AG+1XLWmAYn/O
         K5cw==
X-Forwarded-Encrypted: i=1; AL+hErFQ6flJyuxrwFHzpbsaaQk7cTM9+FTVl3vTia8FPRmOcUNTB0279xbtD5FOjLRc0JR8HuFCXZuVZJt6d3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGkViPI+6Aym9FLVDtEBmdVDvzRLHyVpIzvTwdERy8w+UG8/ee
	SoLjCrvtPDK0dt+nqE5EtKznFo+wr8HL80bLwtVr7e8UGxidhybDEXC2
X-Gm-Gg: AZFdTZfueeWKzgspwMEPodSo1tQvSjsZ3Kl0ayZywiRtMS81WuRrRldRd3w0PUBRFhX
	NsBN/Iy4D3pltg+DDXf2yDcwa2RQM452xRPA3W3HVHd9l9Tds1KVmB/Op27G/ot5QWEpmTg/Fu3
	j/iKT7BT5dABYiM/E1afwnqIBVhCXulzvg08Z13uvoTuK/nGnu2nAu7HDSnKwUdg5/avBzarLlG
	ydyjn+UCDiuJdKWSCzY7sEPqHfJmoIkAW0pOpZFpy1gywSHDeoqJFu5o2Pu9TA0RqE2JzEYQRTA
	OJDnPnDWmj8C+3sopkr2DC2bd/qkXIMPmPf2KJ24CoJQJfgyunMJDgUfewh+pCVZQXGBypg0ahH
	aR+id+QMir9WOfzcD8JyzWeAU8hHdxtyG3jmNsDaEAzp3lJIZOcmgt+1TBSRv+M8n/ftqSzXuIE
	1t4yyKIcvmJnI+Xr2chm5rMgrKK8/0edNI87SRzEjvhM1+cqLkAvzrBqA8MeIO2NcCF7Q3aC8Bv
	dbaKrViAOzoSuiFDTfKpMjotZbNtvG2MkXwUKjjlOckaIsrPlCE+CiBOv2ufeCqZGCjrEJOWZMo
	sz1hLr9rtZQs1UDJU8MkZm6KhYVYASwRys/PjnbmKPaJKShqMbFFULpquDokbWKlSGLxQy1K4nQ
	91ZsWOuzlLom2YnFts9KBCqchLUVv6pk81iXLI6YNw+tVBvrfRcxe5uhhrJI3Ao5hpdQ=
X-Received: by 2002:a05:600c:a00e:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bdcf8b5779mr273835075e9.20.1798356301141;
        Sat, 26 Dec 2026 23:25:01 -0800 (PST)
Received: from DESKTOP-MARC ([2a00:1d36:9c45:b400:6b:8c9d:91de:5d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52855318f8f.9.2026.12.26.23.24.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:25:00 -0800 (PST)
From: =?UTF-8?q?Yusuf=20Mira=C3=A7=20=C3=9Cz=C3=BCmc=C3=BCler?= <ymiracuzumculer@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Subject: Re: [PATCH] drm/rockchip: Only expose dirtyfb when self refresh is used
Date: Sun, 27 Dec 2026 10:24:56 +0300
Message-ID: <20261227072456.1858-1-ymiracuzumculer@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227064914.1999-1-ymiracuzumculer@gmail.com>
References: <20261227064914.1999-1-ymiracuzumculer@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I have now repeated the measurement with this exact patch, on the same
Orange Pi 5 (RK3588S) with 6.18.56, dragging a window for 20 s:

  time in D state (wait_for_vblanks)  0 %   (0 of 1916 samples)
  longest uninterrupted wait          0 ms
  waits longer than 30 ms             0

Xorg logs "Disabling kernel dirty updates, not required." as expected.
This replaces the first note below the --- line of the patch.

Regards,
Yusuf Miraç Üzümcüler
