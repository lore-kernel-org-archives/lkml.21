Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893138;
	b=4U8BQ+LsNjwm04h4mzxtiHuB1e1DvRCpfEi1scSIXFuaMw7D5dIdN4kfmyyYJyMOpe6v
	 fkSJe3viJ0TKQzBXj8cxsPYiXy0FzJ60jEbUf1q/3H3ZhxJH57Z65p8DmSM2SGIIy+PHg
	 pQJB91/1Yn+HgNHxeCEEeW0zegPlg7lWrtT+nhc0cL0pMYBitfsiofzb4d5jdxWIJcpH0
	 sUKZ1ByEYfuthDmvqyIMNnR3DyaBmf6YzXsMvyh7VniZMUiGH7yvEP05hKP91sUlj7n27
	 MDE8AWU3JECxg6AOUxYKRw7eSFq1Uve94enQf7XbG2I23ER6vhOXs5pVEhdiF5rXioA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=drEbC9VZjAD7+kahDYOunQwVdyrsxo2OEdtdVlwlCxI=;
	b=rz297dtqM1Ej1zi2ctKa17Hm5YzYeqfAEvZpeO0AG6k3Q/8GcaRYT6md7oMkhvKyhICy
	 s/LZHRnWa9OovILyr/+9vEV5qCUc9tYJtM89ldrxO25yyv+fjTiiaahOfWVWeZ4HGe7W3
	 yblnruST9OlVKohfDJsdTtUb/6wR3wa0kYjqf/FYcLxQQuoueXptTKu5soDoWH4pbKLa5
	 U4o5OOqVQBgn54N26kmaIB7rMwFyX4X6A0PUghuT8GAoRSqrex3xiuFZyJf3mGlCJMntg
	 AhVtukgbgQD8yj3FBGj7xpwG9rrYfjg47+Z5XCl8MZOMsqZNdGSY4Bk3ctvXnxhWm3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fI0VOXt2;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB36606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB36606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fI0VOXt2
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso530520eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797893137; x=1798497937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=drEbC9VZjAD7+kahDYOunQwVdyrsxo2OEdtdVlwlCxI=;
        b=fI0VOXt2EbpB89+0D9DrHXZFxFx/cEf4WELFtYOXTIF8p2ERWYbAT6YbnTfTq6ZahB
         glapVVnQ+KkGCNSLayWSQrA/ZHN35c9kUGyAlrlIcZSQZn6WmdolhVNLfEKnGTp67dJF
         E5aafW98hS4hWgy6diNtIqu32aOZjqqrvIZkiLr93J1BPBtjjReS1bho+0nm9J7U9lMq
         ULofJ/VPruM4XJF9avaSIYiaEV7ciISKWhDrsRo1PZ/KL48KFYfsmTylkGcyrJrKHtmb
         2m++V5ffdzKj/Io9nWt1Fu1z48RQMCTE70xNzV1e1U21AYeneTcxP3WlSj7nhPMaChAs
         /Tew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893137; x=1798497937;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drEbC9VZjAD7+kahDYOunQwVdyrsxo2OEdtdVlwlCxI=;
        b=TuL6Cig7OlUSq3aAhLX+QbIQxTgKosd+YGmpPPcQ/xSb+jCiQ37OmJ8VhWiIewu1gx
         DYky7SbRdnfGAi194sqjKVRtlSn074VSPb0cS6MX48zMOm1uENll7z/Cta+XSRmfq++d
         VG+ujbEQQAYqfqeeDbn58Boe4SobQUL90r79/cKZe8QCpJve/YXc0MAhMpPXCM/CVjLF
         eXW5YdJUw8BXsBPO7eEefrtcswD+MzCwI/RBeiyzaXXeaNrA4TQNqSKF4JBmaSP52JF+
         e5+e7POfQb+wTSskjahXV6e7Vf/Su/cCIW8miXAKCj/Jc4ArKn3ZHMJb6G1AQ7Ydhzg7
         zn+g==
X-Forwarded-Encrypted: i=1; AL+hErGMLMtAR7YWAfQK3+FwH+bznC2/+YuCEVzkyO4ZyPi9U7AS3s3AKIVlvN3e5M3WVJJ8PGPcZPIJHH+A3mA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6edDk5ObwQfPAVaZVKZ7xcf+ItUdCQiiCPRxEEo4BO4RCiIAF
	GetdQ+Pyt99ZBORMnWaQSNvaTvhGsfE10/3IjAxuLrmRH+y2pNVN+Glw
X-Gm-Gg: AZFdTZdKTP3uNYly/klr2HYIVkrDmz1TFhANiTLA8RNnT7qKp1A+4AwXTmw2/dtPENi
	vSmfFFjZfZSXNOz3owW7Me8pB5KTeNBv/tQzqVEKxLrlE7oMVsKEPEGCAG47Er/aCv76sx+7Vlm
	wJYI5wD6brKhIKxqn2jFZAa5CjZnrlY9X0FfSSX9Zq0jL7dYKHZeGIvp+Nad+shXg09QFn0vWes
	9znD7DcP4P6aKZX5tb6EMFYyjqdS5QmAz2nAWnUaZNE98svmCwAGq7waj/VEj/9HOeK09b4KSTk
	dhzBrDM0vO7Wiy0uFH44LNnjsIWTk/nWuSgymhk0AUsOpy3+f6yz5/hxChuNqpV6pQqTbC/tGqG
	a8WA4gzRROTx23zb2Z6aYPSIbuf3gj1PkBU+Pl1xFWjdiakeCS5E//B5PLSWD1Zxnj0KXzXIy2y
	p5Uh1C8L/Gc+IsrwzVaczuT3MrHqdiOs0MPCtDduOWk15QZx0Y5Kk3Xk/9cnVZYZC2fDiBYg8hT
	br6n4APw733LqZFK6wZ1XfZjYbY4BSFRjcx8iwQ4XutpFtEu8umMY4tUhhi1nS3qF/5z52P2eLz
	3NGwEo0ilfL6DeizCPgDi7Do4pgLS/oGaBRnZ/gsGYgPCo2bjtVX5sNWgvgEUAT+CUwaO79d
X-Received: by 2002:a05:7301:2f9b:b0:38a:9f3c:3daf with SMTP id 5a478bee46e88-38b27894a29mr6437eec.16.1797893136437;
        Mon, 21 Dec 2026 14:45:36 -0800 (PST)
Received: from localhost.localdomain ([2804:29b8:508d:af45:7888:35d8:46dd:9c00])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm29789595eec.12.2026.12.21.14.45.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:45:35 -0800 (PST)
From: Lucas Adryell Ramalho <lucasadramalho@gmail.com>
To: danielmaraboo@gmail.com,
	corbet@lwn.net
Cc: rdunlap@infradead.org,
	skhan@linuxfoundation.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lucas Adryell Ramalho <lucasadramalho@gmail.com>
Subject: [PATCH v2 0/3] docs: translations: pt_BR: improve formatting and wording
Date: Mon, 21 Dec 2026 19:45:18 -0300
Message-ID: <cover.1797880598.git.lucasadramalho@gmail.com>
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

Changes in v2:
- Keep the bootconfig command line, the output of id and the example
  commit subject on one line each, as Daniel suggested in his review
  of patch 1/3.
- No changes to patches 2/3 and 3/3.

Review of v1:
https://lore.kernel.org/r/CAMAsx6cAzRaY1xU+PWq1KC6+xkrZa3NaFEGBe_D-a=fudUU2Gg@mail.gmail.com

Lucas Adryell Ramalho (3):
  docs: translations: pt_BR: wrap long lines at 80 columns
  docs: translations: pt_BR: use sentence case in headings
  docs: translations: pt_BR: fix missing negations in backporting.rst

 .../pt_BR/admin-guide/LSM/index.rst           |   2 +-
 .../pt_BR/admin-guide/bootconfig.rst          | 172 ++++----
 .../pt_BR/admin-guide/perf-security.rst       | 221 +++++-----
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
 .../pt_BR/process/maintainer-tip.rst          | 308 +++++++-------
 .../pt_BR/process/management-style.rst        | 263 ++++++------
 .../pt_BR/process/submitting-patches.rst      | 378 +++++++++---------
 32 files changed, 788 insertions(+), 734 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.47.3

