Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409780;
	b=zekq2VIXNQwQCpV/upLBnHjpnLGMr8G7NccmXL2rAIvA40Dvj9h5WmR4ngLMM/muxqCn
	 0H7ekMWVDFn/cqQ4XJArtM+egZChDVOOvjtPYmxhIoVExfE0D4nIU4Oe1PUk2JV1wkz73
	 bnFQ6ce/PaYgpX+Rn1W0dVjZXV0a4fwl3iFVD0djap6VUaV3Gmt3H9RJE+Ft1va4s6bQ7
	 7oVgTTGNBiy8dm+/g7f3NarVw00vfeWo3TJEj8Tf60u6f/HEMEeioFKaaXJyeq9eHnQnE
	 YiDOkaK/6At1bcS24HKq5Emn6g98K7BRaI6hn1Yw1ZqgA6wuXGptlsufJ+5GEBRBMLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9rTrK2R29nXTkYAywHO4Hu2HivBZJa7HUCzyXiEPNGo=;
	b=zUhFqmLEa3hZUEF11rfrL+J9Wr4naG4RFe/na8f9NpZVJ1fL+tPe23lOwoWodIzo8N3V
	 fPLwzHl0SloKgk20LjzHJ7tGlaS1ohSno+pYcRdgeDhVLgCrXNyQ53hTuLAFe6hMEcIxg
	 UBm/PnwY+xzsa12ke7rWJKeLVbZ4zaBwAbr/MZSpavm1bEYylDlwHiiawZJyE7EkfT0ib
	 F6HLlSHM80iwmMLRw48QjNt5kIV66HysANwH3URWxq0G6po2KWpvUVeQDtUvLZ9ac+5Jg
	 RlSxkZO0XVy8qpQ+C/YTU/GkqSEskbuMutL5xmONJfUmJeaMBY9rCReKg+7vMTp77kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LnTQxtzy;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8871E606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8871E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LnTQxtzy
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921df8ee95bso12826696d6.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409779; x=1797014579; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9rTrK2R29nXTkYAywHO4Hu2HivBZJa7HUCzyXiEPNGo=;
        b=LnTQxtzytW4HuusCDv27ExV3Q+wxSMW2xOIPVJ6vCMmW7o1yTSa/VN7VOzjHhPKRKy
         FocXVA91IMuZtt5yMOTLW6/rg6GByXFgOrggvnhWxKUiWaLudBeWtCkRw9ujyeeLRD+W
         sU+GVLv3S+RSorE4VeCEAgiIJH3mk6ub4Vl3hBtqixpS4QWQBQ83qyQ3v2b33YBQNu3B
         /y4J/mYIf46vs21AU/OFaTJliDP+Lins0JLcDSpZyLVZ9Hl20qwXuvizvN7bVcrTSP3d
         BKydfSmg7SO2jloZp990QYnDVYTSCQ1hr49m0kC+j3PzfUBM7GF4CloI1ybQgAjlQVJl
         Lwdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409779; x=1797014579;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rTrK2R29nXTkYAywHO4Hu2HivBZJa7HUCzyXiEPNGo=;
        b=BjX0tLr9f4dIAKAu6OLmJiwXp+u7a5Zy0Aa7+FfnYmUR58zS0uTM22WxOFwfHRYdp6
         dBKAf1uxbtHgvZftQ/PmmmBu9DDlcFg5PaFE9cVH0sS6kPtnhQNo7sixXYXO+5x2Bx6u
         VegiFspp0yc6etYlm/N7ZObdYkytxk8dPLv8Y2eIUVQo4eR+qwQ5NjwQ4C15GQ2KoSIF
         BprXMCMa2EtIyORUN2HAEoHeZ4F7/lPBZP7JhLrmV9J+0kjHBY1TysO2hfzSZDcTWLj3
         q++qp6Kv8OGB9Gr2sWe9PaoDqTv8JZUBP3l8gSr2KeTFU5696q5bzXVP34Z/z6fb8++u
         6zjA==
X-Forwarded-Encrypted: i=1; AL+hErEAOFbWjFEx/UP6rkQ5cPJ/H5JSHsxUIVm9yCs+tCh9D37MxXtqAMBhN5Tlx2BXG7szsw/0NBDbIwjVsvU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Id6gaD30KuJPLWtGAkztWTiLJbovA9Dv8ggDlICFStp99lMfA
	pWETPE11Gd5aUdCL6OFyg/nJoUfM9UYPdn27RBcqkGfwD8CH1PKY+z38Tc4ONGS5tog=
X-Gm-Gg: AZFdTZc3Q7jcgt77b2LNf1SYdWlSbZ+i9CXqMjyfl/Tj9QGUvtvYu6hQvQJYIWyaeUE
	HaE/ZiMT7aqhnMs7GezaCC0MVBLn1AxXRYH3M7VQWs3KhHTHwm9ree9g8pH+ru6C3RwqyiINHej
	lStGKmlQGRMtKibITc+UXcktsUttcz53sFO5Jp+vYtBGwdyWxf6mF4gf3CFB6nAzydbUg2mpTbU
	iTo/eRRcyGEIXy8P3psG5f1eGmIpgrnszCCLR27+XSMOwKfk881Cik6cydmltrL2nkNyyfM9X7n
	5B4UxZit4Qa3rwlmkgk5hlIhz5Dv2VlKztx5jGdWaJdn+B+DW9bJmG9mbFv1EbJKh1/YfleWtuF
	636n8zu5zfCs20orfUKL6MgcffhrsiTpKM4Wc/oyoICmlaVWTTwvz6wArdm/ISsDczysl2JHZPT
	E5jfFdevL9Se84Sm5Odpq2qd8vGL65oh48Wp3oXtZ2vGFmrvIP/mRHuieuvIhOnHchk3btvA/cM
	3unUTae1Zx8+B9UpuxL7rhavHFOGnSDytKZfOdAhFTGghh3FO4LtjQNUnPbBzAzxVGuunnLsFln
	lc+S/Z08vMrTW7St8rHXXx1xHCiuapUH+0IfVZl+D1D8YnIdce1A+I+6cQL1zezk0QVPFqJikOI
	=
X-Received: by 2002:a05:620a:6f06:b0:949:8bd3:544d with SMTP id af79cd13be357-94a82ddac9cmr408515185a.58.1796409779488;
        Fri, 04 Dec 2026 10:42:59 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05801f1sm28228006d6.23.2026.12.04.10.42.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:42:59 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] net: mctp: avoid a zero-refcount socket hold
Date: Fri,  4 Dec 2026 13:42:56 -0500
Message-ID: <20261204184258.70828-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

This v2 adds the KUnit case Jeremy Kerr requested. The code in 1/2 is
unchanged from v1 and has his Reviewed-by.

---
v1: https://lore.kernel.org/netdev/20261202164958.49945-1-bugs@stellman-greene.com/

Andrew Stellman (2):
  net: mctp: don't hold a zero-refcount socket in mctp_key_alloc()
  net: mctp: test route input with a zero-refcount socket

 net/mctp/route.c           |  5 ++++-
 net/mctp/test/route-test.c | 30 ++++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 1 deletion(-)

-- 
2.53.0

