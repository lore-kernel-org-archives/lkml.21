Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798409463;
	b=0MbeGVvv3CedZ0gJhrGsrIRYS4s3eLUYcTUCyDhWij88NkSpew2h0CHH3Rv7ywNVpYoR
	 yeoqA0J7U636Hh0IPzWi56a/dVlFkJgv9W5aE3s3uh8ygaz9WIRlu447SGmoBg+Iy+x3y
	 Dxy0tGBNfZ31m3INQGE7YwVowM02Me73eie5LXX/Q+7mYAZea2Vku69cAV1CO6R9QTWqt
	 OdMeSp0IPRX9d8lVbYFvzJ8dZg2+VewrFMAmvLt12VpffdSZvajDjAelAi1eJPjvBRqfr
	 mHbI+Maf6NcoL4YaqOpRzt47NoRJ3t3gb0PCsAYZ5F7eUAx1COQ3C/EY97uPlGkybBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=obeo2jr7x+PY6HSMSNW8GvfR2VRFwAtIv0ww0LFN9AU=;
	b=tSmWB9Y+1i8np29JE+foy9ac6QWtZWhzW1THESIkRHvPBZ3EVyk9E3laifu+66HQfw7j
	 FULWK+QMBQrPLpX4i+6RZurODHNn8bPX21nNiNICQ7grXuEst9wnMz+Sk6Bh+x2uI4OaF
	 f3wnLK/4n9r7aQwBsu2EK4c5LMDmdRz9pL9Pn5etcD2KiusqgpJaSTWTc4TVM3BCfTAAq
	 MinlBzGLA9zIrJXnlTJYUsOyKBxIGmBimq3eUu4CaxbhnK8Re3A/GNcLKxYqLpZEQkdGr
	 YvPanejdrKl66ukaKAQ0ycZd9J/tj194DQOjo5SQMWSSvnD1hzE9lwuUuQ9Giz83+Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUEFjHBD;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D012C606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D012C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUEFjHBD
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso8881970eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798409462; x=1799014262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=obeo2jr7x+PY6HSMSNW8GvfR2VRFwAtIv0ww0LFN9AU=;
        b=VUEFjHBDqyZ/CPJLSid+iN9fRDAGJal9V/wW7Ge/3m5FzwIRANcX4RPEuaXjl6J9ot
         Qmmm1FqCTO0IDNFlblL04bRPNisf5Nr/CbgoMbHWqxEqwMKVqm0FuMlc4Rza9UY/amAr
         mlauojFPMtWb4LBzJRBC5HsUZ08oS4ZBBf4hivpDheKhDD92aC6RTUIBrynwwlzjaahd
         SDH8bE4l6eeOJdPQEij7nMyl8sUqLFpw5Wt0pr9ekSc2Lv0ZOY9QBDP7t12/XqvatdLw
         Y0kdB9ktyI5t7NnIF35bSmsbWp//fK1BRdhBfUvO1J7jy/u/EG4VML/exs8jmF4E9yPW
         v8rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798409462; x=1799014262;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=obeo2jr7x+PY6HSMSNW8GvfR2VRFwAtIv0ww0LFN9AU=;
        b=TawV6LjKLOjb3T/c+LTj+ysy5pa74MDJvI2KKCZhv7nqB+Qup1Yh/sGMz2FTGa+mW9
         D6FBvp5yokRrb2Ue+62DIqjdoHOARAoycEsj/Gwbq0640CslHtwrHFpqVv+beDRtlZTq
         LZ0nTrSNZbWxujQhSjCJLKWMAMZUU4cg+SDkJBn3GFcaTrtmORqG5wlElG+8MYOTI0Ft
         rUcIQsbov7umk3OdzII0WedMFbMVtS4evaegQPajuQYEjiQ1ILZMANJNy15X/2CuHONf
         Fk1dbCAPCQY0zscjBOK853MQ5W4Iu0DUjnu8dAartOVKA5FO8LE/d5S/U5AU3HXaNDSF
         lwZw==
X-Forwarded-Encrypted: i=1; AL+hErHdoVidEVrI15qzCEVSF+kpi/dz4hzTSKQzAhaRF8wTzM5YwqJY0LoBRNnEHbP71bz4Eq/1mRtrYGoxwSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8zZ4tc100oIIhp8/lDDCJkMDe4jERQY0tUCz3mAVcrHWdpyCp
	96T9iM4U51kKjnl5Ds7oEslUlAXe3XcDuCKk7Mg9lA3IroJSARW1VIop
X-Gm-Gg: AZFdTZcq4HoJiJqjBnkrH5wGJqaZzLfIHk28P6L+NmPI2VKFfQaXAgFm0JV0rG/z2MQ
	P3dNVp4jdUMFBFozk6wzjUm1Fs3R8T7CD60hkgL7OuoNlbQu3GjMFToi3NfMVd174gdBFNFS4zM
	epLJeQ+mzbgGhBcwLI7favpS9JoD/9y9HexFRHOw8FnVGZtAyLA1PP0oO024gR/9l51uYVS9eCU
	ota5cch4bJpp3m27xsU1bhtMdXImzG6QO47P/2LYgy53tchHwXi1m7v93sev/toYlRmvxbSVHAN
	Ur20cm2xGZDzU7mFm7sc9ArcydQJLiPMkYrzGz9Ax5BXuIPrbyjewUgSwBKoO7oya+V6hL+ir5P
	5ItpC4ZXRb1p2f2+Wj/F7YE7lcTEjV6FPobGKlM7rqsIUFEfZjKsyrFkUDUV2cGNy0ooxoxKvDK
	wdnGkszc3oK7q6CtiSgUTj/dHBD5Mhv3KvXdy1aFxO+4Xioqgp+JCmWzhOagjx7hgagrK4aNIFK
	oZz5fHKUSiqnaInIyqFkcpk2WiT/ysv8FPtSFpYrPhffc+37/JEtKzej75tuHUawmAcBGAKo7Dj
	R1v7XMrewnVzt9BqEm2akGyp0NaEGi7Ydqh9Ogcm1NP8xa8w19eswARhNlQP1oSddMoDdcOihe2
	jlhtg4u05PcM86ZTnLokQFRG9OAGnZA==
X-Received: by 2002:a05:7300:fe0b:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-38b27880f0dmr25442504eec.31.1798409461682;
        Sun, 27 Dec 2026 14:11:01 -0800 (PST)
Received: from tofu.. ([2407:8700:0:53ab:228a:43c4:3cad:b7aa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm20925581eec.10.2026.12.27.14.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:11:01 -0800 (PST)
From: Alan Almeida <alan241093@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Andreas Kemnade <andreas@kemnade.info>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] power: supply: bd71815: Report temperature in tenths of a degree
Date: Mon, 28 Dec 2026 03:40:39 +0530
Message-ID: <20261227221039.860975-1-alan241093@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The power supply class expects temperatures in tenths of a degree
Celsius. bd71815_get_temp() returns whole degrees, so a battery at 29 C
is reported to user space as 2.9 C. bd71828_get_temp() already uses the
right unit.

On a Kindle (8th generation) with a BD71815, running the vendor 3.10
kernel, BD71815_REG_VM_BTMP reads 0xab. 200 - 0xab is 29, which matches
the 29 to 30 C that kernel reports.

Until commit c15f0eabec5a ("power: supply: bd71815: Fix temperature
reading") the value never reached the caller, so the unit did not matter.

The wrong unit is also described in the notes of a BD71815 mainline port
(see Link). The fix and this changelog were written with Claude Code (an
AI coding assistant). Compile tested only; the register value above was
read from hardware.

Link: https://github.com/AndreiVladescu/Kindle8-Linux-Kernel-7-porting-DIY-SBC/blob/HEAD/docs/battery.md
Fixes: 5bff79dad20a ("power: supply: Add bd718(15/28/78) charger driver")
Fixes: c15f0eabec5a ("power: supply: bd71815: Fix temperature reading")
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Signed-off-by: Alan Almeida <alan241093@gmail.com>
---
 drivers/power/supply/bd71828-power.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/bd71828-power.c b/drivers/power/supply/bd71828-power.c
index cb8e3f5a7..c0ac3609b 100644
--- a/drivers/power/supply/bd71828-power.c
+++ b/drivers/power/supply/bd71828-power.c
@@ -230,7 +230,7 @@ static int bd71815_get_temp(struct bd71828_power *pwr, int *temp)
 		return -ENODATA;
 	}
 
-	*temp = 200 - t;
+	*temp = (200 - t) * 10;
 
 	return 0;
 }

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

