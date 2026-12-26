Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271698;
	b=ftA/+Dhyj4K9gxYL2PQy9eMTWssEttsUEvCRkDRnRH4emHaKSYcF+sWGuKlmlUGU7j2S
	 1YwuzpYUO326A1iMDTCyOu3+WcUKZIkrnSimvyHk3ODyNq+W3+X4Go4xbBfAtHUvQHjVn
	 Bg4UNLtJLhVS5Bb05yDCIlnCTBmplZDzM7GfHqjKbzg9EMDbodl+/GSMkvErOCeGI8nI/
	 Ax4DdyzL5tN5AhvDuTwnNz4WIDsYyggRX+TrMFtzR0YNygTJmKQGUAvt3cQidkptcUHLS
	 A7oRa0vuor6qWunTnZ4kEOzdocMYN3h3X6B9wR0//p603Kqiws08aoaE0NLIZq2/nVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cKNO1DuhcKbNRQo55onoUK2KnZTIsnrzsayrp2egDes=;
	b=qMI6roB99GCda4AuJDNPByLTSenKNDcsOg/ZvClTbJOAT7CAgdrhL6ojyU7tqJb+qBb9
	 8W0JJ7YuIJBVCRkrdBwVer06GlyJhZxxzAPEi3gQ4h6nLXo/N53ecdxnpnGL9cHXGrsgW
	 myEWErGfitPMW5yJSuSJD5KXVlxXJWKV5QemHqegWE7KdkqGLJC2YLS0mee7KhYiZN2gK
	 svuMDEd1WLodApys7RePIm5OYwsJmaMQOmPIJKeqoG8oQjJoAVdCrHSBJxBi5ZBFWjt3z
	 aOGDxfTcwzZAerDxMbme4Q8eZz7Tc5whmBHyhcrSHDWt0z7yZiAF4P+6dVjgg/1AKBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X5WihOns;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0732606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 07:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0732606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X5WihOns
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efce28383aso2403402f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:54:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798271696; x=1798876496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cKNO1DuhcKbNRQo55onoUK2KnZTIsnrzsayrp2egDes=;
        b=X5WihOnsAznDs6e5/bKy8G00vcLpdC6zCNGHgZRGQ5SBHXSh3u0B+lAUkmCy6TOYbl
         LXj5AwMKDmLjvW5ziVHeFJVqMxN8o+43V35ly5NXzxpNeXD9QywitAp+e/J2wIfkSpbt
         PyphnKKZZgR57Cg9vp2/0QYfP3yTGoPlzSc9zLnEHUgQn20g6hrF53YEHSOYmEMHWcXo
         PrFTV6mKGKxQm2XZvs3mV+c0aE9SaQJ7x+8u8s8/JPr4Vzx+PNsrKzuTed53gg1HUbhq
         jvGrBlqKecxzz7hs/jH5vNJ9gbvEYORcKVb0ujaINAofbU9tPd7ufYu307pK5EpXB6IU
         2iRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798271696; x=1798876496;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cKNO1DuhcKbNRQo55onoUK2KnZTIsnrzsayrp2egDes=;
        b=Hw1vNpaERyLXRjkeLuszoz5N53jvox/ac39wmRNNCLcZaLcaOYobFLUfENBIr4JcsL
         F8l0QlItYrfxq4SR0Czol3Lgp+yxHC6L6imFY+tnFoOsfZBSM3DASZbetfHuRucf71ir
         HooT/i+w7IxNum+NNB/Yl59XzeyHN50v6kSMuwQ+AQkzHUIMJBZAcabJ0kabGz3m1YJS
         Bgy3w9v0pbnlzV/NAydisO7G0lWZUs8WzD15MQt9pIZtdEBuIj6lDiiUZ8bMJnwndvbq
         KbJA5dTXjwbnJlJ0noF0M5PfpfnwaIiKJxrhEqcbOHZvECYqqK2lHp0pwMPMYjL6bljb
         sdTQ==
X-Forwarded-Encrypted: i=1; AL+hErHBPj6fl3O6gWekGaz8tbZ/3OQAzubitrTugwScOoSUDC9ZHL1B07Dg3oS7ZGd9+h2O/rXERV5PUhHhTmc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw67thc7+C9FDz7pXqUmM+SFb0pW0cEQJzc1NC+705xJcZskz+
	QQ6DyjsN4uU/Xvw0/tTRWPwCelx3P6Ar7d09jcaGhe+5P42B5/9Utyml
X-Gm-Gg: AZFdTZebGoZ1t4CodDoJbByjAZT6VUlVM94fimPM8mD2744MYIGjoPDTko4FYyFSGsw
	mh2sNfR/gcyu4BQhk2jjEvCnciFOvZAOrqSE8fpwcgISDgSW8e13WG+hjb2j2h+ZSUKx37O0BHG
	qio00cwF3vzpD+fa/Lsf0zUQNuyZI8/Cl1toyUZMinQosPUIn363uUgLwxlAUgiiaH+IYZswrOi
	2vPj2P9mXH0E+q2X+/RVpO8TnnVpFS6UVr0eF37uiNmUiFDSzu5W0R7qp/68xq7iwR+RkHHZg5z
	eZjvBPxEbcT2EnufmM7RI/Qa4gpjV9zOeBk1jt02ycZcaKnLiqlikDGHpwqMoUGKrEgpUQp/jkH
	3ZPWCy/0Ts4eWUp6K++lKpA8R8qC017wvv9qYnWhFKV2LLG/CY/xucO46+VXLgDOOfYGWegZcUz
	ALNpMs98uELd8T6wRHr2qECQK5FYeAZwBpHUCis9lptQFQKujRI0+L6dD0xk0D3+KZF69prO4q7
	xpbomXjXpfFTYv51LDFFHAn8Z7EL+6wV5161yjNX08xmaEfmPCLxzjR6DLF7uWqVWnkPSdTtNJA
	8aHmCqKRpo5eNqJZc++6APwVxPgybYjHe7r8JVn/1iuKH+t2ac2A+OAmcjWW/iO59pxR1PSMzL1
	UeTwbHPGiPo6LD7iTvcZb/ZcFCD87KX+iaA4sshMJOt/RRnbzdKSGQRkqVTfJoSCn2S0y0ODitZ
	mXedhjUiAbom2efyL0zNo9H2Tll2Nwe66H24c=
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id 5b1f17b1804b1-4bdcf8c03e3mr216540295e9.15.1798271696102;
        Fri, 25 Dec 2026 23:54:56 -0800 (PST)
Received: from localhost.localdomain ([31.223.72.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm396521875e9.1.2026.12.25.23.54.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:54:55 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Logan Gunthorpe <logang@deltatee.com>,
	ntb@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] selftests: ntb: two fixes for ntb_test.sh
Date: Sat, 26 Dec 2026 10:54:44 +0300
Message-Id: <20261226075446.55545-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Two small, independent fixes for the NTB selftest script, ntb_test.sh.

Patch 1 makes the MSI test wait for the interrupt it triggered, instead
of reading the count once and failing when the interrupt is a little
late.

Patch 2 fixes a typo in the check for -C. Because of it the exit trap
was never installed, and after a failure the module in use stayed
loaded.

The series is meant for Jon's NTB tree. It is based on ntb-next and
applies without any other series, but see [2] below for the merge order.

Tested only on a virtual NTB device in QEMU (qemu-ntb [3], both ends in
one guest, Linux 7.3.6), not on real hardware. The script file is the
same in 7.3.6 and in ntb-next. The -r option (remote host over ssh) was
not tested.

Two ntb_tool fixes that are already on the list matter for testing this:

 - Without "ntb: ntb_tool: accept hexadecimal addresses in peer_mw_trans
   again" [1] the script stops with an error in its first memory window
   test. The full runs (-p 20 -d) were done with [1] applied to
   ntb_tool, and passed.

 - Without "ntb: ntb_tool: fix use-after-free of memory window debugfs
   files on remove" [2] removing ntb_tool after such a failure oopses.
   Today that happens at the start of the next run; with patch 2 it
   happens when the failing run exits. With [2] applied, the failing run
   removes the module cleanly.

It would be best to have [2] in the tree before patch 2.

[1] https://lore.kernel.org/ntb/20261201161658.6286-1-kaynak.oguzhan0@gmail.com/
[2] https://lore.kernel.org/ntb/20261126031954.168544-1-kaynak.oguzhan0@gmail.com/
[3] https://github.com/oguzhankynk/qemu-ntb/tree/v1.3.0

AI (Claude) was used to write the patches and to write and run the tests.

Oguzhan KAYNAK (2):
  selftests: ntb: wait for the MSI before checking the count
  selftests: ntb: fix the check for -C so that the exit trap is set

 tools/testing/selftests/ntb/ntb_test.sh | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)


base-commit: 0aa2e6bc39f17e1199345aaf21278e3ea25e6036
-- 
2.34.1

