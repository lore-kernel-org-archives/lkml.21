Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592879;
	b=5Jkq2qUzQPM+jz71t+OgY9y1RhCXnufsGkcsC5iUe57wyKNCHQgmJ4rLOk3BbjBDrU9g
	 cucvlQAzek/fVGnXB3TW/NgW379HdmK3uEQXIiEqx4hrmCJp/ftK/y3bOpl4Em0hkNx6E
	 pKQV/qtOXtHB5HRJfn/NTuKy/S75bM43bwnUSaSPQ2qBPTPse+yorJ5OIEXDoDmgkhOOR
	 A1c2V7Wm6Etv+EyuZ6a5M+U2PfrxuyhXzssiZcj9114/BfcRMllwb80SPzkOuQA2JNVGK
	 +IMSHZWRMR3ZNKIlxi97rxrXSLJjaX10CVK+TJxZK1uqxwjP/0xUF4bKtGWRyyyZTew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ozcFWqzmTq3J68JTh6Jde+q3LZLYahiii2bRKO3a3o=;
	b=shFsUBffq983oCBp1CHbFqShcxGify1nOE13uOWT+U0f/OdTKtzzu2SrBv4MCS728cuU
	 FsacI5XLxqoaD7l8w6i/qd6Z22+DmRrtRwiG8OuXNkHFj+z3utCVvBcVum5nh29E/Skng
	 TpFwjYmx/V7DArKgUT6hSLTy1F6rl3wTjP2ta0Q85djWyvtY5W4sYsonYjSYXv88cXEqy
	 aoX2ubn6VRTYDQ37IOOYml85wsnzmZ3R2mWAqpdoN1SaxD2+mKRpr4Bm2CBBwfjcZiz81
	 8AnQjP0MkJJAvoemaqXlzDXKUSqLTIaMuBfXf/Zw4+7RiuZxvGdx3+05s0db0SHsLeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=P3ceSUxw;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95093606A33A
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95093606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=P3ceSUxw
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso3291817a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592877; x=1797197677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ozcFWqzmTq3J68JTh6Jde+q3LZLYahiii2bRKO3a3o=;
        b=P3ceSUxwYktwcKAEQuj72EXRdXjBProq1ddCVbbQb155UtZOJuyEIK7cPKGeTy3x37
         9SIzKTmwtdMnw/rh2kztVaSc6eOxY4MYB5PUfSdDWeLasJorwmrzM5HsEwIPUkOFDtDz
         SQlKZLZ9ShQJcK5SQem1kXRnjpj3uwUin3wyT8lfHAKk+FBfML5FZ0faf2mYSzw7hwMn
         C/NVbX+Soy1UTs0A1q9govrvziUpa1ojUpV6q/RQrAtlbJVls4eszqul0TyEzQSYrJ+Z
         +wOEN0XeS6NwF7e8TQxVpSmcbQ6W4MYA/QJYNF86k8pyhi8p9V4MXUvaSmhaggrRLWnv
         9+Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592877; x=1797197677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ozcFWqzmTq3J68JTh6Jde+q3LZLYahiii2bRKO3a3o=;
        b=Wg31AHKN+vApqqQf/jzZ+s6xRLPADot3DomttYl64UW+PWjG3dhzbB+WwoadXkiEqq
         kkrotr0DkG/BfpsLRf6XpMQ6vVJGk73uYZ9jcP+LejtDTbSDr5DX5SWmdb9uJZ/+7Up9
         ltvGm8oEsslqUIe/oRkjsf/NV+77djpmDJLKKRuBZuXGyFHb3xkWVX6/pMrKwlfSg64u
         mQqSpMG/Q5YavJaVZKWPdPlXLanNXg86zYKQ/gJ8i8eudXJ1cKaUb83IJQlLHDtd50n+
         iVwgZKPLwiS541jbITH6924omqQCcU5KmhQQxs1Ljb6xKLCCNe+ed/KN/7zjFAh6Slbp
         cIHA==
X-Forwarded-Encrypted: i=1; AL+hErGL5E7r2nGcJVcxB9o17tGPhsYqk+I8icnsIsJfA2BvTw2EPK7clwQBkLXkbichdhTHZDWIxAQDytSYAas=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfPhZnvKeUZkTSrrDSoP9lhrv+IK6twdGbBdA3z0PYyOM78NWy
	nGDqU20Q67QovvAo8tS331iEU4nkC6yLpBljm3yjwZBSRy0FOcy8bu+jhuFwhhY00A==
X-Gm-Gg: AZFdTZdfwiMVYvCpcINn2YsFw15TddWzo1/Wz8ehmdpFzJF9O8enYZZzZ8jLUib/a0C
	F4X4+dVcH+JA/sjKWUIfEGU2U/DZtj16PH/+75JY/2XASemdvf/IuL1i+GRUvd61OEz96GG/IiD
	k3NinN/XLhTZQEdni4GjQIZil09iXTEjCvusEKa03bxWfzHobI59DPKasPSEOxLLXT86NlLalX2
	gowFjyN2Wc/2yqPGqS4gs000yfCW6pQUOuuwiiq5Aq28Uxm9eCKdB4UnkRmndi3R55w3LAWQvds
	tdTuWAG6c4QMLcl3qQEtBlbaXDiIi9enX/muwwLRCTqvNUJU3e92/QGmTlRevLInl3JR0F+UmGx
	+23SWtOK/ZrGayGE5Gd518yKf/mZ1847WEsj76QJ3M3qa/7v3ZRiGajIiOSE6ItoKdsAUOzLhin
	b9fKVms+EO4ZxgpeacRGfxBamff8Yf8Usu2ddkNE98JOb3iLXOUZ8vv4q3ChCNazjqmvQn/s7RZ
	41vPkCL8EjzR6aU/hMc8F0kCh7Pu+Z0EKJD1q5BcSuwB8nwfW5Yp0TbwB6Icsf5z31KvOuEBPTj
	B1exzlgzYCdWPTi6R9w9Wc34UETSGva/B+Msbqd+C59c/oEyqUvDNp+ZIDt9wIeWODwDa17eywm
	fbr4XCNzz7cRfMq5y19QcN6SPNNrBSNjymlRkcCCHicBXTAmWnNUZT8GDLhPNgu/m2v8JAA9Nr6
	aKg7C5mJi1dq3PqAsEa76Ha6IumNcfhmlvAiw1dRCA0nAhsT3B43UDyf5mxhRt4XdjLYvGU+chg
	Jp2Qu/ULwJfy2Sjm+XpZV4kxUFOAjuee3ToG2lYnlJk/01SRlx6oZ6FS8F/MeFIWb7e6IzvWDBn
	enJTyL9+BfOzisysflTRlFBbIWpzqXX66TVxc2lYhg8=
X-Received: by 2002:a05:6402:e06:b0:6ba:4ca9:86b7 with SMTP id 4fb4d7f45d1cf-6bcc0c4ff83mr4954613a12.21.1796592876877;
        Sun, 06 Dec 2026 13:34:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:36 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 2/8] wifi: mac80211: use the ampdu argument of ieee80211_calc_expected_tx_airtime()
Date: Sun,  6 Dec 2026 22:34:27 +0100
Message-ID: <20261206213433.2093409-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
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

Since ieee80211_rate_expected_tx_airtime() was split out,
ieee80211_calc_expected_tx_airtime() passes true to it and ignores its
own ampdu argument. ieee80211_tx_dequeue() passes false for a frame on
the VO queue, which AQL is then charged as part of an A-MPDU: its PHY
overhead is divided by 2 to 64 instead of charged in full.

Pass ampdu on.

Found by an LLM review (Claude) of the airtime code.

Fixes: 094dc1619cb0 ("wifi: mac80211: factor out part of ieee80211_calc_expected_tx_airtime")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- No change.

v2:
- New.

 net/mac80211/airtime.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index 55bc451d4a9de..d3b911fb711af 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -843,7 +843,7 @@ u32 ieee80211_calc_expected_tx_airtime(struct ieee80211_hw *hw,
 		u32 duration;
 
 		duration = ieee80211_rate_expected_tx_airtime(hw, tx_rate, ri,
-							      band, true, len);
+							      band, ampdu, len);
 		duration /= 1024;
 
 		return max_t(u32, duration, 4);
-- 
2.53.0

