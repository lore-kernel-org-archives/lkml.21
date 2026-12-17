Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522592;
	b=yJ/dwiYnsIMegR22NDAi8PpNGhBKYlE46IqffMtYIKaZenJiB84qJ0bM+rH5f0cfTMUa
	 JtoeeRV9No6efo5dmi8zRCI6QZvaNoTo0bDYuw5UZdimcDYOKSj4rCdO7fLJ3DAv8F3th
	 x0Tx72rU7t5JCDF0VieyXg/DFD46yuCBSii6Er71DcK5hkISiCApEcMIqvS/pgVdU/3/v
	 G8WeUzYBRjzER1ArcLFn2bm9F13Y3oNwtboZ0hJfz84Zzzw+E/iC1QH4M3GbZ0drafGFN
	 NNx38edw5ve8UHKGQr6JlxEz350Bvj15Ka6uldRz5YDEiCaEEjZ8At85bx83TWl7uhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522592;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hdjMKNdiHCuXTo5M4PfNPllsUiGKMZ2P9vmhMA8XUdU=;
	b=Ix2dLbqSuE8rxh6IA1jfQUQfUQUgHrgaH0Sd1vYk4Y0lLvHEnoUVwA/l2lQXxGGFhsel
	 OiZ3OdO3tvjSxia48guARTa8Zwpi0470wnAFWpz0fehi3yO89ctHUpeHnkc9Jq1VdkHwH
	 Ljberwg+QIRQUxdCjJul/rqxf4lzgcUlKe7cIKJ+SC/Q/JPfX9gtUPIt/dkD7VkslMi7S
	 euDuCii8e63Fu3Hn4jeykY2YP8OgWOWB3sApx7DUxX1zwiQ9yAe3EKG7AJcye38ixOjmR
	 CC9JIcfrNRGMyQWc3Ze+gw3LYcG5hWFV+1Wo5srexWxVtHxHoTWziTNFpigLH+TuZKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b="TjC3F/4k";
	arc=none smtp.remote-ip=203.205.221.209
Received: from out203-205-221-209.mail.qq.com (out203-205-221-209.mail.qq.com [203.205.221.209])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF15606A31D;
	Thu, 17 Dec 2026 15:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CF15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=TjC3F/4k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797522581;
	bh=hdjMKNdiHCuXTo5M4PfNPllsUiGKMZ2P9vmhMA8XUdU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TjC3F/4kACZ+MuYRFk+bm43EgYe/pZCdpxPo3WTmfgjQptGCuoalszYb6bhX/zBYB
	 2LQLfu5r57VPSZaYcMmMbWkBsMJpnLja0ubD1n2cy+TnpTAYwgbTquZFVhzfH1+c4j
	 t6QDzszR0YYUvi6/DrI/5u5/junFAPtL8wzjID5A=
Received: from dDostalker ([122.224.70.37])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id C6538EFE; Thu, 17 Dec 2026 23:49:37 +0800
X-QQ-mid: xmsmtpt1797522577t5gagpxfz
Message-ID: <tencent_BDCABD691DA9C5044EBB89ED8C7C6C1AF006@qq.com>
X-QQ-XMAILINFO: OYfs7Sg8y+Cvq0x7WzNopMWzU7J3jpH2i9R56GYQ3gQfo3A5+VIUzUxGxd9xjV
	 efKPtaLHFgmb3SS5VAGqegcHIXJnL5QavgnmpMObZog0iZULbEnrEjCksN+W7gKTSQFgd7+ngiKC
	 2qA5WXnaAJb9Deb7S3J3MNIR+ZA07fjc+8QjqgYAxxykz7oTU7vRhWg4jCFqzdaoVoz0MXboaTMn
	 ZW3WzBF8QJbQv+PeWLutCs8cahYgKTPnxVFxlr8CQmXzltMVxCazLzGC/EjgDoYDOt3uGzBYkB/d
	 okOvx3Qeh5c89TTqAgye/6Q6Q+/AMEn3BeXxHL+vPwXw+dEMH6dS4d7b2SRsdpY8wE8h34OR1Jsl
	 uwVoyKlzYnANBWKL80lyJlIvryGR/3tD7xXBNtU2Lg1R/oJTWTF+5R2BQHzcu3+yVDd9inrksR26
	 Qx+/FzaIG/CYpLpADYEmqXxtxYoSztdO686lojY37TkfaKQt7+bJSizfvowo3R0WDJ8xAMMtUJPl
	 Y8Bf6AJ0pxmXkBrdMA8khbl3BTALj32wsWrtEM+YbDZlSSafrhoSjSeLTmQj3aEcU4rE9mRjRD3w
	 ETANvbYKiEBLOp2l+ZLg4L8lxilShholBSijRyTN+3Z2IzGkvYfsGJy4ftXNSFnkemwZUwjtiF+T
	 ikUHF1EaoZmqf6WV2+a4paCe63kjKVGdXX8OVFxDPVziFMw115eE99JA6/m5PWTEaWJpil9dHVmi
	 vU3XaGz1kMV+KrE0XzuVJbYCxU8kjb/oy1bZhhhAw2c0a2KdSg/eFmfVjKFDOl9sfU1LdMhDgW7w
	 5gQIrbh4xqaLlXfhhKMDmRL//NM7x3VNp1fdnbGWoEZF5FMJp/DgsndNrHZGA4NbcjBu9QXTiZjP
	 vp3jT66krYkH8mV99AnCOmuGBb0PTIL3FB4wB6YS7AoYRoYfpFT2a/mpBI7yT2+JEWUIHiTmNPSW
	 Xn8RhG1kWxKTPxU0qqMbyH+07pYTYt9Hgk2m2rZjoUCAEiEll//nMcfM4a9KBu79QIwbjH7/UgVT
	 1Tjzjdg55/3OhkcmxfJfJoJhfkwo22+CGv9zaeaBeMqgek5TE4RgQEt9eLJaZ80X6zOGiLlUwboJ
	 Q91CknRZNF1FUnLU0DTo2ofIj/MQ==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
Sender: ddostalker@foxmail.com
From: Ronghan Yu <dDostalker@foxmail.com>
To: alexs@kernel.org,
	si.yanteng@linux.dev
Cc: chao.liu@processmission.com,
	wy@wyuan.org,
	dzm91@hust.edu.cn,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ronghan Yu <dDostalker@foxmail.com>
Subject: [PATCH v2 0/2] docs/zh_CN: translate perf security and LSM BPF docs
Date: Thu, 17 Dec 2026 23:49:33 +0800
X-OQ-MSGID: <20261217154935.111292-1-dDostalker@foxmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215172340.944876-1-dDostalker@foxmail.com>
References: <20261215172340.944876-1-dDostalker@foxmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series adds two Simplified Chinese translations. The first patch
covers access controls and resource limits for perf events and links
the translation from the admin guide.

The second patch describes how to write, load and attach LSM BPF
programs. It adds the Chinese BPF and program type indexes so readers
can find the translation from the subsystem API documentation.

Codex helped prepare the indexes and patch descriptions, refine
terminology and check the formatting.

The new files follow the current header template, which no longer
carries a Translator field (644fa4ac4115).

Changes in v2:

- Patch 1: add a missing verb and a missing comma, drop a duplicated
  word, fix an adverbial particle (de) usage, add the missing space
  after CAP_SYS_ADMIN and remove stray spaces around Chinese
  punctuation.
- Patch 2: add a TODOList listing the entries of the English BPF index
  that are not translated yet.
- Both patches: run a full "make cleandocs && make htmldocs" build
  instead of a partial one; no new warnings or errors.

Link to v1: https://lore.kernel.org/r/20261215172340.944876-1-dDostalker@foxmail.com

Ronghan Yu (2):
  docs/zh_CN: translate admin-guide/perf-security.rst
  docs/zh_CN: translate bpf/prog_lsm.rst

 .../translations/zh_CN/admin-guide/index.rst  |   3 +-
 .../zh_CN/admin-guide/perf-security.rst       | 299 ++++++++++++++++++
 .../translations/zh_CN/bpf/index.rst          |  46 +++
 .../translations/zh_CN/bpf/prog_lsm.rst       | 152 +++++++++
 .../translations/zh_CN/bpf/programs.rst       |  18 ++
 .../translations/zh_CN/subsystem-apis.rst     |   2 +-
 6 files changed, 518 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/translations/zh_CN/admin-guide/perf-security.rst
 create mode 100644 Documentation/translations/zh_CN/bpf/index.rst
 create mode 100644 Documentation/translations/zh_CN/bpf/prog_lsm.rst
 create mode 100644 Documentation/translations/zh_CN/bpf/programs.rst


base-commit: 28ea7058275e78fdf512ade4a40f519552531394
-- 
2.56.1

