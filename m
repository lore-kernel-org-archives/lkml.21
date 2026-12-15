Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355432;
	b=qYBQO7i+hsBAtXrd1ipfYjL6WIArPiYrCEAGddRsKs+EcGgS1IRBun7asN8VG9Oh3zBU
	 +CSjENjvxBj8E6ysE3/90gpIZtwqUE20SqK0PR0CGfrFh3eHoH1wMPunMKrF1wzCJpoAb
	 IwR3WM47gpEeOR5qBPdy5USCzyW3na2haCt8jmAr/2lo1gDTV36ULrQFF3jdqCo9K2pR8
	 2YrrL0R9nlACAd5WmcyHAbWSqayUjkmrQD9Ogu86mnSO8DgNlyCd/1blp7uOjSxvyFAGe
	 iBZ7V1opT05OGJhINVBYxckhRQvxvtiylKjCezdR+md60W80vxpKOaUOsYu8a/oWi+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355432;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7Gv9APtDiDBmg1yyQ7iVTir3tno1A+HHmrvh5/GZWnI=;
	b=GW+b7m4tXc/hc8xo03nZ+j9bSvFVFuL1BubaEp8xClAb4eyzT3+BIbzoc3+h5RjTaHAp
	 KhbljwSEU4pVHzDLd4vy9ok+lgE2YTsb7JezF4PY9caTTzovqsOZRIhOtAEz3+dJpioqL
	 xQn1advcIrY1mzPbQnCmd1M3r2XmAs+9pHM9PDaIAVGAe9VIiblaFP8vl0Ei37d5d8YqC
	 UG5PDLGotObo2JX0LuD07WzTRPA2E1jOsUxiys7U49JTiI3miztiIBREbiLP5hh0msP02
	 6Ep3ZyWRC1V62sDIli90ZLMotiOkaaedm+yf/j3MXk2IQX+JufGMK3lOSFJrfwFXZrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b="yF/BPPva";
	arc=none smtp.remote-ip=203.205.221.210
Received: from out203-205-221-210.mail.qq.com (out203-205-221-210.mail.qq.com [203.205.221.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173E9606A31D;
	Tue, 15 Dec 2026 17:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 173E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=yF/BPPva
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797355428;
	bh=7Gv9APtDiDBmg1yyQ7iVTir3tno1A+HHmrvh5/GZWnI=;
	h=From:To:Cc:Subject:Date;
	b=yF/BPPva5NhEoeXhU4IPL1E8vEJ0+KrIwnOf3wZ2uFp4vMS3eQih4RPIy+JZj+2A8
	 esLX8Bu6/7MdmH1aiHQeaqyU8Db0pBaohhBRc/LvZdjAYl9nn2XViLaI/eVpINR/rG
	 JiZq4wmIepoRVbNRdwVr7Y3dGtSv7aKfEMQC3xJ4=
Received: from dDostalker ([122.224.70.37])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 5E9B140E; Wed, 16 Dec 2026 01:23:41 +0800
X-QQ-mid: xmsmtpt1797355421t6a1pg2om
Message-ID: <tencent_5C60947B9E3A010B2F9C3A93CA1990D87C07@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5R/OUJDuoES5uzZmJABSkWaN7tpp9MRKwq1RYX4AZ5Dr4NBHo0U
	 UF31hkcYGnOeQNPfRdkU9Avo+/ic1VryLwIxgtLVKzRynMjeMsAAIXtPwsAxPHmEmMYWhjNBvACK
	 e6s0SRCEec8Ged8ElzYLxDr1Of3325cTEvbIQxQwg9kAWtgpY2mhwl6jn5qcj6Jiid0QFPwERjeV
	 bD/AA4uDRJ4iHiLvRfbpWSM+TlshuibPzZBFvE3OEeFLNhcheEIa7Vcb0VHv4mbQHJ+mSf+NyR+s
	 YehH8RIayoDx2OBf5i70jQLru/2Efn4P4gxlllMGVmGddvO3e2DLMQ8oQfEkhaBGutS9sfIb6k+0
	 xkiqajro+fjSDz5Rd+wnJ3pCS1o8WpJwlWExgH2DjPhRRV+AYW5KDoCvyeUxvmLSciaSPni9aWQA
	 40Zq4xBcW5pPpM+IWSnm0Pk7jHV4OFwJSizZXuH2gRo4UwylF6lgILTDJsRwCk4NfhOvBbm0x4e6
	 v0cxDJSz7jw7SSuDYe9HJFmyiCfaP4SqfBNSIyTqviiOFsTXIO4ngYc+F2BWaVX7IOS5SUwClM3D
	 igSDTJYs+ZXoc2l8PN+TOBSgKJWhm7ZoOZA/SETOpLt6hOkBj6aU17H1JqNG3seD+a7IFn0D1tix
	 nlhWU8J8r5AwlR4Auq087yAnjWJ404Z6O3Vy+jGgb6jqpc5eNPD5zPnqHNihNGHRd6sHMTHQtugL
	 HAisZLgoXTQt8JKU6yRYVTFgfkK0h43tMxr9a8mg68UYCBRNA2JDJX59WjNOEd9zT5ma9QRoNWE6
	 jhBgTFGmNHdiK44paWIa08hAj6f8fHmGpgAeHhwrW0TdYd7kQWU45sVzMy4w/yvCpzuXyI3xOYf3
	 TjRNS+8jc92LbGANVwZexOoJ1fqPk4FNWwjHTkR4PtmJhl+r/bkjqVQge9pB8uJs6Llimwym3XtG
	 QX9+vPZK0igpxyfOSDAOjfS7nPw4D2ZL77trtCquQU/LknCJmgKoDzjIpcnimbnYSl3TSS1NQk5Z
	 DUNVROLqaIul28xI/SF1s/8ko1rcLIIJ89XBjCH0rCyfF3+0f8
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
Sender: ddostalker@foxmail.com
From: Ronghan Yu <dDostalker@foxmail.com>
To: alexs@kernel.org,
	si.yanteng@linux.dev
Cc: dzm91@hust.edu.cn,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ronghan Yu <dDostalker@foxmail.com>
Subject: [PATCH 0/2] docs/zh_CN: translate perf security and LSM BPF docs
Date: Wed, 16 Dec 2026 01:23:35 +0800
X-OQ-MSGID: <20261215172340.944876-1-dDostalker@foxmail.com>
X-Mailer: git-send-email 2.56.1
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

This series adds two Simplified Chinese translations. The first patch
covers access controls and resource limits for perf events and links
the translation from the admin guide.

The second patch describes how to write, load and attach LSM BPF
programs. It adds the Chinese BPF and program type indexes so readers
can find the translation from the subsystem API documentation.

Codex helped prepare the indexes and patch descriptions, refine
terminology and check the formatting.

Ronghan Yu (2):
  docs/zh_CN: translate admin-guide/perf-security.rst
  docs/zh_CN: translate bpf/prog_lsm.rst

 .../translations/zh_CN/admin-guide/index.rst    |   3 +-
 .../zh_CN/admin-guide/perf-security.rst         | 299 +++++++++++++++++++
 Documentation/translations/zh_CN/bpf/index.rst  |  22 ++
 .../translations/zh_CN/bpf/prog_lsm.rst         | 152 ++++++++++
 .../translations/zh_CN/bpf/programs.rst         |  18 ++
 .../translations/zh_CN/subsystem-apis.rst       |   2 +-
 6 files changed, 494 insertions(+), 2 deletions(-)

base-commit: 28ea7058275e78fdf512ade4a40f519552531394

