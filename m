Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831281;
	b=nn2PvmkkzX6WSrVTWrHh5FfoeOc4WRV8lT50hlNmHwxiGqVBxKd9gks7gk/YnH1h8ggu
	 8uWZhBLZUwh0IjiWNVxHVKPNpGsAmy+JUA2qjouhU3BH4idsTkfxqiyLiS80lwUAYGDML
	 aeM2JYzsY8x6dGob2UD39GamwBOI7BFnl8SZ9EtJ6C8i1EXZC75kuJBiew7jYega2HbaX
	 XTMA6/cFbqdu6gVZje14///sHNcnVSxNAioM1u3m+0vBXN2Kgnhd7cUg94XZ+nyK2ftXs
	 6Up6Lcymj15SRdI45as3+lJxmvOpl4Z0r5pOjSBvb4YoXk9eLE9zVnGHb3lQ13aolMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=DdFXWS87uNxp4497cC3WINMu/qTYLLzH3gY0Kra0PLU=;
	b=tyMUynxr44fb7u0d5aLpI4uHnV6sZfuNZfP11cUJu+kmqkoYEmkEl5U1DLFUHztc2RDo
	 JuGSnDJIlwD1HMgwfkYO9rN3dAeTR2xRfmxWjqWfi2XljPQPTZiK83XckzCR3karaKuAx
	 S8v8AjGs4vFW3/YV+clJ/XolOmZpnodTbY3Mu33I4CnWjjbnoSR6C14kgTQhmK/5f4Y58
	 cYoPMG/pBG/6ACseJvHzTxIJN4fVvaAMVVBIFk7fOuX/RFRTPEDO/6Cyy1WM0k7y3APgm
	 4DZ/e4msFUDBjNa9uslXU/wIaGMEuJkr15ucddq1v/OgWApFBCMX9in4Y8WXdP9cC5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bRxOpFRn;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D7E8606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D7E8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bRxOpFRn
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so807564f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796831279; x=1797436079; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DdFXWS87uNxp4497cC3WINMu/qTYLLzH3gY0Kra0PLU=;
        b=bRxOpFRnPlzjxEIGyAFK6rAk7Nu2o5/jhzS9VrgCy9FQWFOmZcV1cS7DdFlN7rPLzh
         TmF2R6iE89regwi4hU/+3O6cTcIecBfI1KOIjzwvKbJAQ+9W/I/zNnRiHWodPKKQ5LTI
         whK1UiF5WNnH3jMzQrA7zY3Zefzg4OKhnGSs6L6BE9D58FqoKIVkN43pz+Dxqnh7SkVf
         kFk9ac9Z4CjoIqD18HE70mEtEJyWgpRrtMgxHJ/IRD0DFxSb5XxxRAp0QF8+WtMXKJFP
         C33RI9mcgqDxIe2Zmm0wmvINqpUZI4zz7mPQxF7Zjh+4xduCwaHG/B+qq0PpZ0HIEHPw
         6GUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831279; x=1797436079;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DdFXWS87uNxp4497cC3WINMu/qTYLLzH3gY0Kra0PLU=;
        b=snCsXHykTC+rdqAZPvzjsOXwrcejN2GFOfYsGMVh39v5pL8GDxyYFQOEuljGaFbMe8
         pMu9tmIvFAeJ34fp37gM69V3Uji7+1+X4ZrXQXVpruLcszt/PECLl5Ejp9BY9taTur6T
         zF1wAW5naHzLpX+qBwELdz4SvJ8YyW8vSVQi5gaSyJjog6FrBDffiwOJLFx9wY49dgBI
         yGCbxgNX2cwqO2kBoKz4jRZQYRafgIrz7mHVUP83NqGg6gp6Mo6vzbVsdUkSCFVDCnW3
         jk8J+vdpbksIbLNjJ1fzZ1/AlooiuEZPLZKyYtLFxqE2vwaVJiuf264bD9IpA+lMBV70
         fdSg==
X-Forwarded-Encrypted: i=1; AL+hErEcFepmfUf0jekaEySij3hLrDP1FCKX8FDf2u8DoXa8Gd/fSYYiWzkioMGipr05KXzKXGGSlqp5GqT4LJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGbgEdAVvlPPw6wQgTGwkX/OPjlXuiUwlAOu2cWXQr5aZQrNtu
	IW8cQzZNhAy425eQPeN98S8leMMFKsFS8/7IDeG9IdRxoqmd0rGIw/3KsnLnL2YL+8j96MRmwE4
	wWVOv
X-Gm-Gg: AZFdTZcB4HT0S7bkKLAUJ8iJVtzwO9uzPTJiyU5NtJ3p6yig6eRh4JuTUqLLB59tH8i
	MRwiduyJP9+pNGB8kiQtcOyKyjh8QhrQBt/vuE6HlZJIg0SkQcuxTnBbr8H05TXJ+UyKDno9mZI
	TUrbbhgSGpRARlD1bfZifEAlBSke8n2FG5lLQznbWtk0PMubDQgXoj6Kl58+2kJQ+pox9UO6jYn
	CypJP1fA6w2OCOUihLwfCT9SYpl0S5twPB+nNt1wIepaVLQBViEcbPhRtdPNZ35nbYC+pCWWWyh
	XivuSvoiqKaj4Umd/Zx/G1f42DALGGgQrm0++O4XsneLUSPWVpN2cfd2QQVHoGZLzC6I74HJ4vg
	yb957FCA2Ygarx1N6Q0+haOk6zxvdqud43lkMPSlbNCSbQgyAtj9p8Zm+EnwWr0j8yic5/p6aR6
	gnOynrJcws3iW7dA4JmuRnffodZwg0+2v1rgU1ZCPk8JsCQy/L8Rx11aWOcmnr2qPkwAUkufheD
	1BqdDs7oyaReSJ/1/LQtof+1xXhreeZ+UG927x6QR2p8gh2znPHPUnwr/pv60D0NjBsFTH+rEn5
	mbPvZwLlguF01ekgSmjmhpovEYAdC0JkV9T3LRx3tkTJcfqQ
X-Received: by 2002:a5d:6512:0:b0:48d:f99d:a0d3 with SMTP id ffacd0b85a97d-4e04aa168e6mr4708472f8f.46.1796831279483;
        Wed, 09 Dec 2026 07:47:59 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006aa2sm7393164f8f.37.2026.12.09.07.47.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:47:59 -0800 (PST)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 1/2] clk: starfive: Add JHB100 System-1 clock
 generator driver
From: Jerome Brunet <jbrunet@baylibre.com>
To: Changhuang Liang <changhuang.liang@starfivetech.com>
Cc: Brian Masney <bmasney@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261128083554.2993-2-changhuang.liang@starfivetech.com>
References: <20261128083554.2993-1-changhuang.liang@starfivetech.com>
 <20261128083554.2993-2-changhuang.liang@starfivetech.com>
Date: Wed, 09 Dec 2026 16:47:54 +0100
Message-Id: <179683127420.3916230.15978393969007557178.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=227; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=ixoZey7I9lhKNH/60TvEaqD98dKh82vew8XOVsyvpT8=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmSFdqSb7ou9zEKTs6K3HidddFmqTUda1rm1PnslhCQj
 v0f9ii+o5SFQYyLQVZMkaWGu1r8naTWl1nTdW7DzGFlAhnCwMUpABNxWMnw3/9VqIaGT3Cr+Klt
 75y8DnfcFtqUdjvkQJ5gaHi4SWr/A4Z/1nUrj2Uz/S29f4NV3S5/SuOfVcaGNXLWKROWvjuyy1e
 BFQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On Sat, 28 Nov 2026 00:35:53 -0800, Changhuang Liang <changhuang.liang@starfivetech.com> wrote:
> Add support for JHB100 System-1 clock generator (SYS1CRG).

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

-- 
Jerome

