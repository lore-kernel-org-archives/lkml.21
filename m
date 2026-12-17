Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479210;
	b=EtSV/QBJ52l3ZcoHT18cIXmou+aWAYL6PQ1YRgeZjnND7k9Q2HkVV3MoJq7vtjEOnMX1
	 LWKPuTOmqOFeM/eWP7fDsyVehTyQ++tMlXjbTmYiLxw2dzoWkXVFR9qql1V9CNjT9doRd
	 CyHZDVHXoE3xJt/G1NV0dSjhOfZfpaHOaDfvA0B3R/PQxGOawRgptv7lz/XJhC7dYGkCO
	 eUHEq5z/CkJzKZ7s1BWxMNj5ukS0XutsabKJ6nsaJRtrIfqarIgNmPn7rJ2tQ6qLMd8Kh
	 Frj2LKgHzq6kCqndTAPOPbEOjqCBcCUoTJP0B6VP39AaJRSLGTJisaCMgd5vQGLBpyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=usilsKtMYjzB1spnZOYcGvlgavGJUClNX8jj9zMKvNI=;
	b=CAWmDbsgP8YC2D/Q31AOqFmzqP+MTMM0fruN5GCTsBZtSDp3UIl683kmmvTSJrHA6Inm
	 ANUg4whNYu6ihgTEuxLLlAJhputYKu5uIo7RcUepKGNqs4DIueO0IY+856B65yWQ6pidq
	 sfz/RsgfcdD7nFIUBu78Y17v1tpCYt+D1mMaR08hGdy8ILAQhJdrc0Jf2/DVaXKH0q5iO
	 BcjKoAnJSu95/Wa5m5SCZYYqSOJSSXsW7xchM3jvQPPR0uLLj/gPUHwF1oUUZvVH1UwdA
	 3O8emwWPanF8ANyksqv3tRe/5u8PQy/MTEpf+wSBNEqS4BH43ORbnsxpw8A88mrpoUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5Q9C2zC;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579D7606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 579D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5Q9C2zC
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso62729eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797479209; x=1798084009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=usilsKtMYjzB1spnZOYcGvlgavGJUClNX8jj9zMKvNI=;
        b=o5Q9C2zCppl/PXRN229jd60gxIW6Fwppnn185p0TtLntXwD7QehcVpXY7qbesDTQDY
         Dyy2j+TXnQ5pmBJLOrT204GkUglNqMzL1Nx/QlB4JxXKhTUm/C6pXO/dcTCSea3EN/u8
         llYYrDunjqEo67yNdt8X/7VQZfAgxZd2V0ODxfDipPE8KbM+TbYkD6Bza3spPzjm9nqG
         M/BrB7eVA2+SV3U4OpnydkdVqPset5EkQ3JvsizjyUzuZWeYl2RahPJHCL12oDnaUVZ2
         +m7tt+X019JQXLSaL4UQoFVLUlMj3c4ssXYJy9oaaIt4UZ6waozM7MU6ZKuljW3epg/Q
         TPDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479209; x=1798084009;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usilsKtMYjzB1spnZOYcGvlgavGJUClNX8jj9zMKvNI=;
        b=Cf8nDL3cV/c2ZfTLBN6/niHU8yFKenbqt0vG0KN7+dcEWmEva6OybKY5FjpqiK/6Gh
         DfBvrHqpyPgHe3vQcHmKDhwu99vWAaI4RUqIfypXiRKKGfMD1Wm6plrbVrNwuleXf4dm
         jmrLRNunNn7FfMpazK57dNMUtBIz7hhA2T7nq0jIjYeQ5Xgb6OrKZOxNWL2hut0ab9RU
         KYUS/Afk6BaBSPhdumSuDNwHR3clkEemkX75sT88I5OzQMAizyf+iiPVIPy74qy4BIxg
         njiUHVDdYMEg5Qbmem7/+zoZ632xLJRjJptGZ2E7E2CzyXBUhATrcJCcqcy40aMeo52O
         gwjg==
X-Forwarded-Encrypted: i=1; AL+hErEzSfQ6e4ocHNJgoP7N/82IeStj/6hBAKq3egxajIHKUNOXTJP/DBwpQHX439hRdoA5d4oxTkmfsjn57jQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVAX2TomNBv8OxPKFwRQYlLYFmRZLwabbMXWqZ99jdYiYsUZCK
	afGJioBpFj5p2nq4OiZ/01X2S1qfJAfyX/ptqHnvXTCGTpZ6TCcGTuRU
X-Gm-Gg: AZFdTZd3CiGe7kYaeDZ7bsD8UqEb96vmoWHjoisWV07ubVJ1tAiGQT+9+7vCpcA2+in
	1B0f8vhHNrwP1P8ygFmPesUYH7DssD4Ujx25lmVlq7rWU7UdtI9lMi/mCV3f7kTQMEn8ZLXrgCq
	b4NLKli/muP8r6RP34iLkI83YKe+2F2mcAthtf26NHU46Kl1W/g1aGdGD/PMyEqqFB/nWT/+Whk
	JkDOy4bEMgbvMK+uDAHJIDU8sntCZj/YHqumLKdHZp2gX/BmIlLF1uglHSLfCFyvuWSX3wtlqA1
	IUVbFdvXzjCHGUwmFXwQyPH8P6T87JGjj10JE5CNWEuOH/NDlM9beDKIR/cc/YNWfArhyFKFGy4
	XrgEPD4Px1eDh5pxptGNdbSXGxceyXEEmN79msdJzmKynh/ULzqAZa/ZZDdPII7Ook4QjvONJXz
	0PJlJEsXrYtxplyvW+9/c+Twz1jCnSCWleJ/4a9NJG4BlMTJsp7Ed2a4NWkXhTzWdl+9UBP6L4T
	P2gWXmpdGC6pR0MTSC4g7xeD3OEEJ1Avuyw2nu/a3leuB7Jabt8ACZjLos9zVky+NfHO0MTWdoD
	kgxHVEdxwidryN51n2kXQLiFnf7ERrLq+Xz6YURGztlVFw==
X-Received: by 2002:a05:701a:815d:10b0:1bb:f3a1:f542 with SMTP id a92af1059eb24-1bc0a6fb7b7mr476647c88.14.1797479209245;
        Wed, 16 Dec 2026 19:46:49 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm15485425c88.4.2026.12.16.19.46.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:46:48 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ian Rogers <irogers@google.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] fixp-arith: Keep the 16-bit negative peak in range
Date: Thu, 17 Dec 2026 11:46:40 +0800
Message-ID: <20261217034640.4138679-1-li.richking@gmail.com>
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

fixp_sin32() returns values in [-0x7fffffff, 0x7fffffff], where every
non-zero entry in sin_table[] has non-zero low 16 bits. Using an
arithmetic right shift by 16 rounds negative values toward negative
infinity, biasing all non-zero negative angles by -1 and pushing
fixp_sin16(-90) and fixp_cos16(180) to -32768, outside the documented
[-0x7fff, 0x7fff] range.

Beyond breaking the documented symmetry, returning -32768 causes 16-bit
signed overflow in callers that negate or scale full-scale forces, such
as ff-memless and hidpp_ff_upload_effect() in hid-logitech-hidpp (where
(-32768 * -32768) >> 15 produces 0x8000 and wraps to -32768 in s16).

Use signed division by 0x10000 instead of a right shift so truncation
toward zero keeps fixp_sin16() and fixp_cos16() symmetric within
[-0x7fff, 0x7fff] without pulling in <linux/minmax.h>.

Claude and Codex helped prepare the v2 update, verify the angle table
outputs, and draft this description.

Fixes: 559addc25b00 ("[media] fixp-arith: replace sin/cos table by a better precision one")
Link: https://lore.kernel.org/all/20261119170443.1513294-1-irogers@google.com/
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Changes in v2:
- Use signed division by 0x10000 instead of max(..., -0x7fff) to avoid
  including <linux/minmax.h> and eliminate the -1 bias across all
  negative angles (Dmitry Torokhov).
- Drop the standalone Kconfig option and KUnit test module (Dmitry
  Torokhov).
- Format author name as "Li Ruijian" (Dmitry Torokhov).
- Note the 16-bit signed wraparound in hid-logitech-hidpp in the commit
  description (Ian Rogers).
- Link to v1: https://lore.kernel.org/r/20261210144727.1265192-1-li.richking@gmail.com

 include/linux/fixp-arith.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/fixp-arith.h b/include/linux/fixp-arith.h
index 4d4f4a7d4749..b9fb53f76b8c 100644
--- a/include/linux/fixp-arith.h
+++ b/include/linux/fixp-arith.h
@@ -86,8 +86,12 @@ static inline s32 fixp_sin32(int degrees)
  * The returned value ranges from -0x7fff to 0x7fff
  */
 
-#define fixp_sin16(v) (fixp_sin32(v) >> 16)
-#define fixp_cos16(v) (fixp_cos32(v) >> 16)
+static inline s32 fixp_sin16(int degrees)
+{
+	return fixp_sin32(degrees) / 0x10000;
+}
+
+#define fixp_cos16(v) fixp_sin16((v) + 90)
 
 /**
  * fixp_sin32_rad() - calculates the sin of an angle in radians
-- 
2.43.0

