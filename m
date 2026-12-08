Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689735;
	b=bneOnGnXV4LVrjRbjHyjHqXZIbyMoKPEgMbCXhPYOlprntmykrHBqXliefXEf09YW3Xj
	 APZ2B3apgLEg0N+mZp7H3c2Az99xY7a7q7w0JWTPe0is6VDKaEcBmJyUAyUgWxMmffHYx
	 ygqyv90fsavl84ZXjlBSyLW9570PoRXBGllaoyYHg81MlBm2l4a+sv3OTaqpa1L2Bf8xU
	 Qr/9zZCxiaDu0cdGwh7gmdO+8oR9FfWQT+hhk1rpv8CD10jLozhhuQ2kacQxF7pmc9llN
	 SwFrkuYo4w666FFlGpzlW0c+QV9k71/cvBzHnWVtEYdIiLTsICG/T8KLssQB8VyyNCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dxkr7JxQV8ZV0m3pECGOgMxnGp9VUXcwQGQYWD1bEds=;
	b=ITEBl+5UCZfW70w650zAn98tIUlIi9fe5lCp5c1cDr7hs9pxNAzLnlgNGruJeeIwlipA
	 3nMrupeqowLZHjlv/XEQksdZISX/NfixTsf1QzkGoAO4IwbzPjOItnkERiRlIhxEgax2T
	 ZANB5U9WznYXXUlCa2cl8VOltojD7Ar+TmvaP8EnzGUDBIEc7uhULSWI7xqGnlEkKTY1m
	 Pg8I79jLN1GbHnBM66ASMOaZ/7mekMfwEE0g/lD2XoAXUAJycaBq25yfmk4OqP7U3nNgP
	 hOBrneA1CjE+rJNHf6lPUrOTgJXKhuqRTVzjGWZMMnZ01Q2wnELGoigadjczjrB4XXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XNSOKhw9;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C74C606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C74C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XNSOKhw9
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d60183f9so287668c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796689734; x=1797294534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dxkr7JxQV8ZV0m3pECGOgMxnGp9VUXcwQGQYWD1bEds=;
        b=XNSOKhw9tqWmxmqfJGAi/10OplcrQrFZVUzfZ2b9znmoe6DN+8SjWl+2eZiSEA3vtx
         wpozMLvvj67gMHhlHISUnDMqBHsqXuu/X+7LirbUtzF7hjijXoWRsS3Z584ycQvu5jNE
         KmA1co+QuVtnj7KXzcu7YO4Zm+FGBnprkxPUfgpTBP7XhZ8BQi172d60UEzX0EGSLUy8
         zQdCM8RiipsM1vBTuBgj7GpOIg9Dw506paFBqE4eo+cOF54QWFbeWeKFNsE4r+21tOz9
         2tWEHzWSyYxV/QBfGFHKjwNuk6LywA/ohwvBRE9bNr/5/n+fZ04rdISQgjTqEX5rv3DE
         PN5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689734; x=1797294534;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dxkr7JxQV8ZV0m3pECGOgMxnGp9VUXcwQGQYWD1bEds=;
        b=XYvIRqYFXkP6CB7NDNffX7szG1Pcw8exMuqxXs2xj1w7lNYQjWJavvGaEAH5nmQYmO
         ZnzYuhluGs5HwaApddEE1uQIJf8zi3KVoN31seOmvbA55E4lrvYl1eyn3EAmRut6pwqq
         wcYfOAr4qSsciTatDC+fjNoz9i/8B22IHy/DNJZOPRoE99h/tiaMRcCqBOuHMIM5Ee3T
         jlmXqcfoT9mt2LCPaTUz/optwG29HPe4bmsPMzJxbgyxAc53FuW6dg27Zpu//FkGdkH4
         t/CHtq6of49a4H6AwsIwMr+/53Vzh7BUDoNrDrOHwZGtwJyIHxv99R1zn989SaDecz2T
         hxvA==
X-Forwarded-Encrypted: i=1; AL+hErEDQAwsjO/3yoWV88GqXc+KCL/1FB0y7NEnFmX9tZdZ0IMG9SyJKy3rtdBTn0GLzwIluJ/wjwnZiVw/Qyw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2XfVFaSqScQKzvvqWBhsu0iwXGa2zdhTE5PdQdHpUDsIfWBoQ
	+8rO66MAXx9UeEhJUqzuz0Ftffj5YQSyYrID3S4DHzI65RGggZNzLg1X
X-Gm-Gg: AZFdTZdO6LBYDaKGlX7rdSMMB67dC01vf2f+gkBCS530XNF6/bZYk8XAnhJaklJ/5Am
	WJgXtUKBXJnsb1LZAmSXnu/+VNqNSF3pu39LoWAw2Ladkg72JVUXfQil6BmUQCDb2pHozrgHCQu
	Fy4/xTwvb9GIwMy3zUb6g1psnZMmHRBPHLwWthyOp6Wt3pZMpKaFcEIQhblLdJHQHdGTRYSJuMc
	Z8hhCGTdkQbQqRTJgdjCx6ZkjbbXr/uG1wPGQCgFQOodwoYAU2nxkhb+KmvlbesbJyPt2n7LfEE
	7+Mj1XQkuea7GG7RvFqYTCqukjJzH2c598e3FNzWdHU1A5n9WEXqR3dcj7830DknNSJ2RkpSFi9
	/SSeF89QxXL8PzCHbXiymIOmvZ10iTWd8P26pm3sijI+tLNcjuG4gJNaz9F8N7VC9UuSU6bs8bp
	OROgjsOwIb66/EXU/XeYDrn62604HhTEfIiXWXmgf/e9A06SYS80JE17lq14IRmAxKkyU5lZFvq
	S62dVUzqWcls7AFHs+q9ln9ql9oc0FaeI4O2+mAX7sSSPePTVPXV3PpFvLJROiHwdw2X6GwClg0
	x5S7PWYWLfFUbTIE2h3J4AO+apxymYmmkj1zr8g+bwDpifw58f+z52eM9wdPDZXbgTI/mVMW//c
	fZoBNMIfCFWvAbYkaKw5loyvbalsiKJNtyu9IruN+D6rt7RkVTyxItZ+JTFuvtqgN3V8X2LlOS+
	UKFYJ0dCgSA9FcGt3irLQ=
X-Received: by 2002:a05:7022:438d:b0:1b5:c1c7:6a48 with SMTP id a92af1059eb24-1b5d72399b2mr19127308c88.26.1796689734497;
        Mon, 07 Dec 2026 16:28:54 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm36201550c88.10.2026.12.07.16.28.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 16:28:53 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	olteanv@gmail.com,
	andrew@lunn.ch,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v8 0/2] net: dsa: sja1105: preserve the PTP_CLK pin function on disable
Date: Mon,  7 Dec 2026 16:28:50 -0800
Message-ID: <20261208002852.27463-1-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The EXTTS and PEROUT callbacks share the PTP_CLK pin. Disabling one
function must not switch a pin still used by the other function.
Keep disable behavior independent of the mux selection.

Changes since the mixed v7 series:
- Split out driver patches 1 and 2 as suggested by Simon Horman.
- Keep the EXTTS code unchanged and carry its Reviewed-by.
- In PEROUT, select the pin only after validating and programming
  the timing registers. Do not add rollback after the start command.

Previous series: https://patchwork.kernel.org/series/1224818/
Split suggestion: https://patchwork.kernel.org/comment/27445059/

Coding-assistant support was used to revise the PEROUT patch, prepare
the local regression fixture and edit the changelogs. The mux ordering
follows Simon Horman's review.

Validated with standalone tests that execute the driver callbacks
against modeled SPI and clock operations, and PTP/SJA1105 object
builds on x86_64 and i386 (allmodconfig/allyesconfig, W=1,
KCFLAGS=-Werror). No physical switch was tested.

Ahmad Byagowi (2):
  net: dsa: sja1105: keep pin function on EXTTS disable
  net: dsa: sja1105: keep pin function on PEROUT disable

 drivers/net/dsa/sja1105/sja1105_ptp.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)


base-commit: 654084d994427e8c77dad06a906f851b4c1759c3
