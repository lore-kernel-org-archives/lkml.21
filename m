Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402080;
	b=xkGwgRJ4dJ07o3EerZ5sApLZEkDZG9nPFaeXNJ/QGlsb7QwiuxE8P2IP+55CAFVRff4h
	 y+XYQR5FoyuxNjCsH2d0u18yzv4DnfCdzMSwv2W6GoVLNyMXHVja1zjuppeR148RRQdnX
	 zN5SQZ6GMEqM3bWGqZZjHciEbB+PRP6DPk1VxXAKq3WSi+yY2PqRofYTlcQx95eqHkNjq
	 9UaHcIDvGZlJTpbCcBbV/MAQehUkA7H1RggwPzhofZqkVo48yi0UmuRViQXRkbnXxeWkh
	 zKceIll76g1rby4GyIhzyKy16qUfwIyQfDT4XFPMCiawFg//c/xi3bqaO9UghRtpDlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UmxgPj3TPeQ+tN07Hua+/YzdKUDhChDUQNr4tVGCNtI=;
	b=MnwQFAeI50CjZcVnLj00JTX3LKpOucdeL9vcM63K6w9BI5g+Hx1B5ToVSHWKlaKytFAN
	 igHIO6vLJk5yl9ocJu1662TpIJue891T6S3tv6qcZUDGU9Kvu2ukQXFW4rPDrWw8Btsop
	 26WFSYNF1OEXsWAiZ6Ci0nE3KoJ4JECou0QCmuqphhUfv9I/BrBir7lkDSN+m1jAD0rZE
	 IrJB10Ucpc5UL1TtzcqhggXjFxzhaLgdVHh88owwuzxkqIhCD0991NrtrUqHbc2GfWv4i
	 UaXpcntbXqPgBzIH4vbhLuURdH2V0lU7gsuThn4VxHK1ET/4kxtjfA9Rt7jFuau1Isw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6doQJu6;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EED606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48EED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6doQJu6
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso1087910b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797402078; x=1798006878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UmxgPj3TPeQ+tN07Hua+/YzdKUDhChDUQNr4tVGCNtI=;
        b=w6doQJu6gkXzCEvFZQvtolLzx97NGvkWe4XlUr1HFoFloJyCoeV+KO1ZoVvM8bxSyk
         2L6SPGBNz2D0UR45u1sZB8RX1E7yGP0NZOKPW4LdTlJZfC0dIsIneCnm3qIN5tm2wd8/
         xNdc/XCs6cZuTODZQLvDbrMmA8HmXEQB3OlhFRrSCfq/OJKhI/ykeg41SGVdKF6SPcqp
         TNYzb6PgOxSylimppou23FpIbF2usCIwLIy5mTtlvljVCz7jdBc7F5eIkV2rZ76G5s00
         2Jal9bl9Nzb409lIO86STBx0BTzgj1QU6AJsc0I5jpSJQl4NXsG171hlekfZGSWN+ug2
         WJYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402078; x=1798006878;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UmxgPj3TPeQ+tN07Hua+/YzdKUDhChDUQNr4tVGCNtI=;
        b=haysekAh7leuPQkuLtWjgIWpkkmb1tnS9mlq5A25HsTPMSN5CQY3PPGPTHUFPJaWkh
         yHIB6VNBceiEwbYO6tV0pl2oNzsSdZNXU/fQE+Yzfi+15dA/Fz2cJq8TAKaqJRvmTngx
         VghEuXJApyMxWjSXZra8tF/Vtj9V1CszLLTm/SymHMmZLl3y0QR67hURx3wW7KlJ0/LE
         t1j3wt7XdbkiSsB1K2O0eiROBOp++xtpeSfxgyxaiwd4fR2841bDjP0CwIPYM1gQf2Wp
         G2EfmcAKwAOdzxNXxUhlonsW5FSV7QCsBQsj0/lz1CACFtZ+FZzNp/aA9WJYxEPCBIS1
         0DBw==
X-Forwarded-Encrypted: i=1; AL+hErFgwzzrDuOkeu3KX7ImAJQoo1LsQQHTVZ+qVPYYIMdYq53zM1Mx6X4kEyfHwZl2g3GPXaeo4M7lOWYmahs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH69IOvY4rbNcYO31AucKOdmQ7Ypk5hQ62HabrpB5gOwIwXGxKG
	u253/eh04WKXzMlzbu1tX3mh8ggGlkrygSodq0DtOxQ8p/X6jztenV2ju5+E+g==
X-Gm-Gg: AZFdTZeDi31oaOPuyj+7OHDGoRhejKQl3KYUGPOw63i3GfLf+7oAZg8GYK9OXkdjMa8
	ZbfhzcPbjEmA8SolAWbf/kqMsz4Vz+sFEeCeHqMrpm49nXQitCsFZiGd5iCogPHNnjq/JV1VT10
	8ZQDpWHgAOV7p0x2tov0kLWngUdz8Wfm0Z1/GRdFClagEs0h+CydSgNGsjVsrYPSrDCxmX+BYVA
	PrTWuhs/k4Hf6GRgmnc4+12UlUnuLn4E60gF7D6MEAHMNcdXMU6rqb7c83qYSTjqKIpLNiyj1uD
	rci30GAiba06EwzLCjMp1T087y01VroEkf+9v/6/1zKMdFmcTAIbJ3ENShgfMArGDf9HyfxQr8C
	TjgjNiBGeqn9zOiCB/pFAwq79JY6Dyly+ePmHYWmGTL9g7cmKWByYNFOfIQql52UGsppof6pWxd
	LM5+c+TMmMUEQqoa9LTHNQpGqlWV+jiS3U1KYpTJ30J8DuHVAzkhaL3fA1x0ThwpPFCPOWbTwv2
	zdGmx7l0DeOIEdZkxlfp1mVaH7V8DIPHW7iFhoZQhAExf7IU2GFfN5H85JodyVZdxqinqqszEhg
	v8jXAiAGq6LBGa1hiCuFxEMx+MENxX5p5rUQuW+JlWGQPLsQCNsOyVosf+oErOD2CBYACr926s1
	VzsX8lLNgPszalx0rVbro2ntfnMuUyQ==
X-Received: by 2002:a05:6a00:2992:b0:8e4:6e7d:3555 with SMTP id d2e1a72fcca58-8f08d2e1ab4mr1315150b3a.32.1797402078486;
        Tue, 15 Dec 2026 22:21:18 -0800 (PST)
Received: from localhost.localdomain ([2001:e68:82c4:9c00:d8:9b5:ffe9:bbe0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm3903719b3a.34.2026.12.15.22.21.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 22:21:18 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] docs: kdoc: fix crashes in error paths and duplicated tests
Date: Wed, 16 Dec 2026 14:21:08 +0800
Message-ID: <20261216062112.72213-1-syauqicode@gmail.com>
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

Some of kernel-doc's error paths crash before they can report the
problem. The first patch matters most: when a .rst.exceptions file
names a symbol that its uAPI header no longer defines,
parse-headers.py and the kernel-include Sphinx extension raise
NameError instead of printing the "can't find" warning. The second
patch fixes a similar crash in CTokenArgs. The last two remove
duplicated definitions in the unit tests: an incomplete copy of
test_struct_kcov that never ran, and a repeated dictionary key.

With the series applied on docs-next, parse-headers.py prints the
warning or error for a bad exceptions file instead of crashing, and
all eight header/exceptions pairs used by the documentation produce
the same output as before. test_cmatch and test_kdoc_parser pass at
each patch.

I used Claude Code to find these bugs, draft the fixes and commit
messages, and run the tests.

Daniel Syauqi (4):
  docs: kdoc: parse_data_structs: fix undefined name in exception
    messages
  docs: c_lex: fix error report for bracket back-references
  unittests: test_cmatch: drop incomplete duplicate test_struct_kcov
  unittests: test_kdoc_parser: drop duplicated sections_start_lines key

 tools/lib/python/kdoc/c_lex.py              |  2 +-
 tools/lib/python/kdoc/parse_data_structs.py |  4 ++++
 tools/unittests/test_cmatch.py              | 23 ---------------------
 tools/unittests/test_kdoc_parser.py         |  5 -----
 4 files changed, 5 insertions(+), 29 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.47.3

