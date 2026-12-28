Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462423;
	b=MMkhBk170r+hocjdIj0HdusdzseSQIKRhXLpjXhJQrgylEf6sPK9JH+dcSe9WxpEHJee
	 nkbXJYkE4xtTqIHcXCUIfKIqH/6wTqCnLTNMiQSWmN5u6LXTbzOzhX9IIjP9y0HPAahf4
	 bZN3yQJog3QqARBc8/ELwO9nIGlEDHH4qacpFoEp3LtIRGrxzGpsACJO0ee7HnX/7ajum
	 J4+y1kLGDYxds9aTW5UuYTGrL0U2wXvUhqNZpebaJWKIAzsFJfprKC+RHVOaAhNYGn2AB
	 uEISIqc4Li9ICx+s7TgdbcPRQdBrXy0Db5mfp8B3Lm98PONNkt/X1h97HR8ZrGGRvrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462423;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=CnyI5/15yaeyZ3KqWuFHEfsJoAbXvaLG8f0Mc9thJKs=;
	b=Rjleed1driYcL4mHdzQIFH2eABh0Y/JhOpxemIBw7yGe9WodLCW5UVtsVUMXKbeRa5TC
	 iWhy5Kpv2VFYlgsi9voLPAr8uEaaRiReb3sfMLo8o9h+8En8qd6MesGCPO6ELRoUD4j21
	 QjBvGEj95/booUhy/t/mEIrx1OkUuD13KQo3fOvO59SS8JS29XTFPPiZAtfkfAwws9fHE
	 UjgP/CZgwomDWnKY3DrwcGcBt3s/XDh52Dfh7ySB0kcOEa6arncT5V0TbRwbNSHHBXGTi
	 rOvIqXUGPu7gVokvtlVrk8L9tZAE+54w7ye/1+v1JY9eJgkAUgyNT+jKwezCHC5GbZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="l/styokT";
	arc=none smtp.remote-ip=91.218.175.170
Received: from out-170.mta0.migadu.com (out-170.mta0.migadu.com [91.218.175.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBA7606A697
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECBA7606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l/styokT
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rUalcfLLeDRDDHwQXkPNoOcWDQ3fgE4K96J5BsKcQEs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462420; v=1; x=1799067220;
 b=l/styokT076ZD/dO7I3izVpNp5e+1E2ZtfTIdIrROBICYW5YJq1nSTgnJYkUXAw9sHMpiv07
 LS/65PRjGJJbQH24kZUj45G19lIhd6OWH9nN8hJkvb0d43kKqnVKGaNNmoxwNbqm77lrSPTi0WF
 zDGBV+1SdlflpMOzMbQwCqEc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ee92bd0c24b90185;
	Mon, 28 Dec 2026 12:53:40 +0000
X-Mizu-Trace-ID: ee92bd0c24b90185
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 20:53:31 +0800
From: Weijie Yuan <weijie.yuan@linux.dev>
To: Alex Shi <alexs@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>
Cc: linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 00/38] zh_TW process dir update
Message-ID: <cover.1798459083.git.wy@wyuan.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

This series aims to replace these two series as it combines them with
some tweaks for consistency:

1. https://lore.kernel.org/linux-doc/20261123110217.170025-1-chenyou910331@gmail.com/
2. https://lore.kernel.org/linux-doc/20261123110637.172045-1-chenyou910331@gmail.com/

All the tweaks are marked in the changelogs with Chen-Yu's ack via other
channels. But of course yes, Chen-Yu will give an ack here, I assume :).

While I do have some thoughts about these kind of verbose changelogs,
let's push this forward and leave them later, instead of nitpicking.

Sending from my linux.dev address as my domain have a limit on the
sending rate.

 [01/38] docs/zh_TW: process: sync 1.Intro.rst with the English original
 [02/38] docs/zh_TW: process: sync 2.Process.rst with the English
         original
 [03/38] docs/zh_TW: process: sync 4.Coding.rst with the English
         original
 [04/38] docs/zh_TW: process: sync 5.Posting.rst with the English
         original
 [05/38] docs/zh_TW: process: sync 6.Followthrough.rst with the English
         original
 [06/38] docs/zh_TW: process: sync 7.AdvancedTopics.rst with the English
         original
 [07/38] docs/zh_TW: process: sync 8.Conclusion.rst with the English
         original
 [08/38] docs/zh_TW: process: sync code-of-conduct-interpretation.rst
         with the English original
 [09/38] docs/zh_TW: process: sync code-of-conduct.rst with the English
         original
 [10/38] docs/zh_TW: process: sync gdb-kernel-debugging.rst with the
         English original
 [11/38] docs/zh_TW: process: sync development-process.rst with the
         English original
 [12/38] docs/zh_TW: process: sync email-clients.rst with the English
         original
 [13/38] docs/zh_TW: process: sync kernel-driver-statement.rst with the
         English original
 [14/38] docs/zh_TW: process: sync kernel-enforcement-statement.rst with
         the English original
 [15/38] docs/zh_TW: process: sync management-style.rst with the English
         original
 [16/38] docs/zh_TW: process: sync security-bugs.rst with the English
         original
 [17/38] docs/zh_TW: process: sync volatile-considered-harmful.rst with
         the English original
 [18/38] docs/zh_TW: process: sync 3.Early-stage.rst with the English
         original
 [19/38] docs/zh_TW: process: sync coding-style.rst with the English
         original
 [20/38] docs/zh_TW: process: sync embargoed-hardware-issues.rst with
         the English original
 [21/38] docs/zh_TW: process: sync howto.rst with the English original
 [22/38] docs/zh_TW: process: sync license-rules.rst with the English
         original
 [23/38] docs/zh_TW: process: sync stable-api-nonsense.rst with the
         English original
 [24/38] docs/zh_TW: process: sync submit-checklist.rst with the English
         original
 [25/38] docs/zh_TW: process: sync submitting-patches.rst with the
         English original
 [26/38] docs/zh_TW: process: add researcher-guidelines.rst translation
 [27/38] docs/zh_TW: process: add cve.rst translation
 [28/38] docs/zh_TW: process: add applying-patches.rst translation
 [29/38] docs/zh_TW: process: add maintainer-pgp-guide.rst translation
 [30/38] docs/zh_TW: process: add changes.rst translation
 [31/38] docs/zh_TW: process: add handling-regressions.rst translation
 [32/38] docs/zh_TW: process: add deprecated.rst translation
 [33/38] docs/zh_TW: process: add kernel-docs.rst translation
 [34/38] docs/zh_TW: process: add maintainer-handbooks.rst translation
 [35/38] docs/zh_TW: process: add contribution-maturity-model.rst
         translation
 [36/38] docs/zh_TW: process: add conclave.rst translation
 [37/38] docs/zh_TW: process: add threat-model.rst translation
 [38/38] docs/zh_TW: process: add maintainers.rst translation

 .../translations/zh_TW/process/1.Intro.rst    |  18 +-
 .../translations/zh_TW/process/2.Process.rst  | 180 ++--
 .../zh_TW/process/3.Early-stage.rst           | 192 ++--
 .../translations/zh_TW/process/4.Coding.rst   | 395 +++----
 .../translations/zh_TW/process/5.Posting.rst  | 117 +--
 .../zh_TW/process/6.Followthrough.rst         | 211 ++--
 .../zh_TW/process/7.AdvancedTopics.rst        |  49 +-
 .../zh_TW/process/8.Conclusion.rst            |  25 +-
 .../zh_TW/process/applying-patches.rst        | 390 +++++++
 .../translations/zh_TW/process/changes.rst    | 530 ++++++++++
 .../code-of-conduct-interpretation.rst        |  16 +-
 .../zh_TW/process/code-of-conduct.rst         |  54 +-
 .../zh_TW/process/coding-style.rst            | 286 ++++--
 .../translations/zh_TW/process/conclave.rst   |  35 +
 .../process/contribution-maturity-model.rst   |  83 ++
 .../translations/zh_TW/process/cve.rst        |  90 ++
 .../debugging/gdb-kernel-debugging.rst        | 108 +-
 .../translations/zh_TW/process/deprecated.rst | 361 +++++++
 .../zh_TW/process/development-process.rst     |  12 +-
 .../zh_TW/process/email-clients.rst           |  78 +-
 .../process/embargoed-hardware-issues.rst     |  53 +-
 .../zh_TW/process/handling-regressions.rst    | 969 ++++++++++++++++++
 .../translations/zh_TW/process/howto.rst      | 184 ++--
 .../translations/zh_TW/process/index.rst      |  35 +-
 .../zh_TW/process/kernel-docs.rst             | 353 +++++++
 .../zh_TW/process/kernel-driver-statement.rst |  24 +-
 .../process/kernel-enforcement-statement.rst  |  57 +-
 .../zh_TW/process/license-rules.rst           |  90 +-
 .../zh_TW/process/maintainer-handbooks.rst    |  20 +
 .../zh_TW/process/maintainer-pgp-guide.rst    | 793 ++++++++++++++
 .../zh_TW/process/maintainers.rst             | 125 +++
 .../zh_TW/process/management-style.rst        | 294 +++---
 .../zh_TW/process/researcher-guidelines.rst   | 134 +++
 .../zh_TW/process/security-bugs.rst           | 296 +++++-
 .../zh_TW/process/stable-api-nonsense.rst     | 229 +++--
 .../zh_TW/process/submit-checklist.rst        | 159 +--
 .../zh_TW/process/submitting-patches.rst      | 356 ++++---
 .../zh_TW/process/threat-model.rst            | 187 ++++
 .../process/volatile-considered-harmful.rst   | 115 ++-
 39 files changed, 6165 insertions(+), 1538 deletions(-)
 create mode 100644 Documentation/translations/zh_TW/process/applying-patches.rst
 create mode 100644 Documentation/translations/zh_TW/process/changes.rst
 create mode 100644 Documentation/translations/zh_TW/process/conclave.rst
 create mode 100644 Documentation/translations/zh_TW/process/contribution-maturity-model.rst
 create mode 100644 Documentation/translations/zh_TW/process/cve.rst
 create mode 100644 Documentation/translations/zh_TW/process/deprecated.rst
 create mode 100644 Documentation/translations/zh_TW/process/handling-regressions.rst
 create mode 100644 Documentation/translations/zh_TW/process/kernel-docs.rst
 create mode 100644 Documentation/translations/zh_TW/process/maintainer-handbooks.rst
 create mode 100644 Documentation/translations/zh_TW/process/maintainer-pgp-guide.rst
 create mode 100644 Documentation/translations/zh_TW/process/maintainers.rst
 create mode 100644 Documentation/translations/zh_TW/process/researcher-guidelines.rst
 create mode 100644 Documentation/translations/zh_TW/process/threat-model.rst

-- 
2.98.0.224.gaa1675211e

