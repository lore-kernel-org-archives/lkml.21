Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477258;
	b=1atA9zk42La/szGl1acm7UlAs/ErCfwYXRYHVZIYG7gFnu7OOYhKun5L1RBDwDDENO4F
	 W13smPlEaThkNBqb5mVVmkLFT1FSCA+xKhexZJRG8wfYip8478n95miJFcZ9vhZIp9ppx
	 soYAYA5j8L5eyuYvgo88lEkTF+rl4VAJXy/2vysCZ3shurrrHMKvaskkyvrtIKs++9aBr
	 2V/73j6pPna4fB4W/Bz48/DLhGpXahB7e5cpcuZCAXD4M/Udp2yyRgHlAY5Bb4S218QOJ
	 GC1oaOGCyPmr5Rs+zQR9Xq7Tk3T2g/xODTUDIR0GUb5z4aWOkfh/PPIb1B9OVCzbk3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0I9T/7CIrjNWOFFwiotPUvy3MGq/wxnurU3/azxLPf0=;
	b=hyk5BhWtGdhx8+3w53zk0gbrzZ8KxleZa1M+9xDgg/kSTQSWDIbFe9Y/ziWb6t9Lz5xV
	 s23ji4/zHoM19l6moVs5l4+QNZWJX0wGC1wemNiNxm4/iaS4uvoA2smolKBPQmxKtRihx
	 1XXa0YjMqjB+cYUsKUw6JILZLFKBbWYrrE+AxVYKE3Z01okDBIu5WOi9QWPK/BfbPXUeJ
	 YrflIofeMSRgFJitihE//Z6E/3jxsOnJJyNC+1qdzZtORfDJ9peS5rqtJes2mqad0J9O8
	 DswgBPPmLK/zHemj7l7a09bPfLyrbuluu7cCIkuDJ8p9L6iXC62fvNLPPsASkNy/LaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwTq7rug;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D936606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D936606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwTq7rug
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a18d15c4cso379555eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797477257; x=1798082057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0I9T/7CIrjNWOFFwiotPUvy3MGq/wxnurU3/azxLPf0=;
        b=cwTq7rugyCS3SX3tgG/daznPWQkE7/2EAvXKcRb1AKrOMVGpeHv9JseK8L+oy7ULO3
         15KGM7/8VQObDs2cUSdlJy0LMXICj8EhPw7EuteWVrkHyEaIxnbVl5pd/igU79i2F4jx
         8bMK+TaWKBYFq+UuZXg9osvPjELhkjaaNhgKhkKanN8zCoJlr0uZbG5L7G8D2AaGMIHp
         7RI/M5EqbG+Iz7vh3AWhn5Yuu91wv2FDkaygtVCrZbFgGiCOzkTMkC0/zBhSy8A9Yj7l
         NNQfzlsM7w9HGEt/rJ/sVENGQHB1zScXDzvkz9u2Hkh+DR/0Ix3XYGoUH3hq0hiWHI2w
         q37Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477257; x=1798082057;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0I9T/7CIrjNWOFFwiotPUvy3MGq/wxnurU3/azxLPf0=;
        b=NppVgBUk2+7wkidCB1ke+aIdIEX8wbFYkefES5sYqGqKiqnpS5f7MXoyE7XNhc1E3z
         8CMPPyM6jU7vz1UB+kbzj1rKG97jRVyrSMInDdA5BRIK26BPuxCQt8NmpJCqAo6e8RnE
         xqSImQFQGHsmOj60LLr5llr+gQ0eLTxRvi848ECTazp8PE+jFz5eL8AHTI+SVvaMfMe8
         +a2JsFYhaJE5L2jETvCboWqPOmjU79ITt37SQgUB9UZwL0Dm8Fsyxck5kAylaO2cUJCM
         j9szdCx1+J73A/BeOhdfvhMXgKqPZ1UQEAaU0B0bhCofvkJ6xqPVlOYUxENHebZFMw/H
         aH7w==
X-Forwarded-Encrypted: i=1; AL+hErE2YzAHaKWB9oU6T/fyVshBTpfrjXQqwjjlhBv4b+jgdrqezlixCW1AXYPgM9DFJ/2eEcHciXb/he/ztq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgwSVBXRm/0M1TvujpmsPh5MVDFNvwCSlmLmUZ5/Q0Mb7lFApb
	XuJB95690Xx5TrCmItjsiT6vwW/1231EacrZ3HcrlJvIJGkgmpQJ617I
X-Gm-Gg: AZFdTZfgwGH/NjnTca+bK4Vr4m5usU2Lc5LnVpzQxIANSXJgV4OET5WO06ngstKy0mQ
	O8YxtwU0sBJfdTuJboSx53fLhc8TTmdHzTz/hs7pu7Vc5PayPeFibrWGINQJk8zuzaSg1eIbDUy
	6pTVxwrUHWb9tEro95Lmn4AXSh6Lkl0tL7rKtv+sTEPBvz24JT7L8C8YIsnPG+h2hnOs5CbX4Yl
	qJ6zFY4M6mVybj4YB8B41Db0Kq4S7fr4qtSPqp1AfRPy71okN+fKmyILXbFD9DT2wU4mNDwEFu1
	B/h5sEIT8r8O0D+bHbg26yTKCiktEWjsI0wKeN/0Fa+wq7g/rWyHRruIA4rm4ttwv0fVaUL08jg
	zNHdSuDgsk4nXx2rjxDRoKbC+/0VkA0E8YZqioC/rfmXQs747toTDd0Yhqq2IdnIPYf9QtAY3Z4
	f7o0H5m13dscxuwhAvpc/oO9EeoChHOplDQv/M2B3nKVVjX6avdSnpYM1y99YD9Kw0PkdhMB1vS
	osre36h7a8x6i+Ju53aEK63+PMmqHua3lmDNuuIxt4JmqJK7WLb70KMQNtpyDYs74YB5bTqkuVV
	5jk+zZ2CX8nbKyMiuqkZaIgGLh+vVyHkXG2ohHCqmvYGsMBhQ6u2STjHrOGZYCYZOyG/65sm
X-Received: by 2002:a05:7300:50d:b0:386:a7f2:88e2 with SMTP id 5a478bee46e88-38a72619f7bmr497383eec.23.1797477257284;
        Wed, 16 Dec 2026 19:14:17 -0800 (PST)
Received: from localhost.localdomain ([2804:29b8:508d:af45:7888:35d8:46dd:9c00])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm4350378eec.23.2026.12.16.19.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:14:17 -0800 (PST)
From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
To: Daniel Pereira <danielmaraboo@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lucas Adryell Ramalho <lucasadramalho@gmail.com>
Subject: [PATCH 0/3] docs: translations: pt_BR: improve formatting and wording
Date: Thu, 17 Dec 2026 00:14:02 -0300
Message-ID: <20261217031405.39730-1-lucasadramalho@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This series wraps long lines in five guides, uses sentence case in
Brazilian Portuguese headings and restores two missing negations in
the backporting guide.

Lucas Adryell Ramalho (3):
  docs: translations: pt_BR: wrap long lines at 80 columns
  docs: translations: pt_BR: use sentence case in headings
  docs: translations: pt_BR: fix missing negations in backporting.rst

 .../pt_BR/admin-guide/LSM/index.rst           |   2 +-
 .../pt_BR/admin-guide/bootconfig.rst          | 177 ++++----
 .../pt_BR/admin-guide/perf-security.rst       | 225 ++++++-----
 Documentation/translations/pt_BR/index.rst    |   2 +-
 .../translations/pt_BR/process/2.Process.rst  |   6 +-
 .../translations/pt_BR/process/4.Coding.rst   |   8 +-
 .../pt_BR/process/adding-syscalls.rst         |  36 +-
 .../pt_BR/process/applying-patches.rst        |   4 +-
 .../pt_BR/process/backporting.rst             |  12 +-
 .../pt_BR/process/botching-up-ioctls.rst      |   8 +-
 .../translations/pt_BR/process/changes.rst    |  10 +-
 .../code-of-conduct-interpretation.rst        |   4 +-
 .../pt_BR/process/code-of-conduct.rst         |   6 +-
 .../pt_BR/process/coding-assistants.rst       |   4 +-
 .../process/contribution-maturity-model.rst   |   2 +-
 .../pt_BR/process/debugging/index.rst         |   2 +-
 .../translations/pt_BR/process/deprecated.rst |   2 +-
 .../pt_BR/process/development-process.rst     |   2 +-
 .../pt_BR/process/email-clients.rst           |   2 +-
 .../process/embargoed-hardware-issues.rst     |   2 +-
 .../translations/pt_BR/process/howto.rst      |   6 +-
 .../pt_BR/process/kernel-docs.rst             |   6 +-
 .../pt_BR/process/kernel-driver-statement.rst |   4 +-
 .../process/kernel-enforcement-statement.rst  |   2 +-
 .../pt_BR/process/license-rules.rst           |   2 +-
 .../pt_BR/process/maintainer-kvm-x86.rst      |  16 +-
 .../pt_BR/process/maintainer-netdev.rst       |   6 +-
 .../process/maintainer-soc-clean-dts.rst      |   6 +-
 .../pt_BR/process/maintainer-soc.rst          |  18 +-
 .../pt_BR/process/maintainer-tip.rst          | 311 +++++++-------
 .../pt_BR/process/management-style.rst        | 263 ++++++------
 .../pt_BR/process/submitting-patches.rst      | 378 +++++++++---------
 32 files changed, 796 insertions(+), 738 deletions(-)

-- 
2.47.3

