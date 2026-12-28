Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475322;
	b=5Vo5wA+5+Bn/gcqbwe40wjcTiDyKz0GVdLKjllHwTxb1ukS841QmOtHpOPuET+tTW+Tm
	 dbGV9t+fL/IbsSb+HBcdx9WH975Ixl7hQbNt9I0Bc+rw4+tehDilvdqoWpCW/Y83agSoH
	 AVt0pWbLc+vvZJmWDgciAOUhm/G6d8W+sv5B3Leb2aXt+jTj60J6UJND4wqDWKZoQ2Xwz
	 VYzzTkRNGx9eVm70aGMeiuzeBr6swOXMnMU/U69X9Fv7muXxPPPb59LnstJC8bP+Uljmq
	 bEHOmMqUkE52LtoIMmODHS35uZkOXeP/49OyVqkB67X0OViwEHOtNMBkZYB/dHqC+Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475322;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=VPq4YM4kBTBkGmsBBKZUPkct8Dr6XHGkOqbU8ve538Q=;
	b=AMKqk3NaVo9NRCjTnq9o5LYs2a1pTz91sVbMQH4Q9atzFVqSRG/1cmQdJaem47q8MBuF
	 NKK8THSCokGomibCcOFFoiAjK9i5dmN6u6nWI2nDh8krF74OCv1wR6rGT4bJ4gM1QY1yW
	 NbXqvjtbwzDdz22OEamIEzOl8e76jFPLvKKq1FEwpW46i+mQW0M2FCVCYIJbdwxCBGlJv
	 cB3vNIMq6JeFUOF0TFeA/G1HPKF9c48pBDVrIvSvA2K6WbYdviYds1anF/EhAf2Sip3AV
	 KXPZcgRI59FAhKPOZm6OPHYN/q/Xw9lCqMhgASVYEMJijZ/vm4D57vjtpftdY1LHNCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VRQvYMRw;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213E0606A31F;
	Mon, 28 Dec 2026 16:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 213E0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VRQvYMRw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=VPq4YM4kBTBkGmsBBKZUPkct8Dr6XHGkOqbU8ve538Q=;
	b=VRQvYMRwGeO+BfQWHVHGosPexitQ5HlG/uT/f4JsdhiQtWjH8it8VT9rfc+d6m
	ex6NxymURibAnVyTkZNtX97cPdqQEox4copqZRhNg1jVDt7kfYk0dmSSiudPIV8I
	pavgwTXis57XQbrV2FquRf5j/Xa5xoqY0GViq5uDGtydY=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDHn04ujjJriySZOg--.14787S2;
	Tue, 29 Dec 2026 00:28:31 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: andersson@kernel.org
Cc: konradybcio@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 0/5] [RFC PATCH 0/8] arm64: dts: qcom: add Lenovo Legion Y700 support (RFC)
Date: Tue, 29 Dec 2026 00:28:30 +0800
Message-ID: <river-v2-12-dts-cover-20261228@163.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgDHn04ujjJriySZOg--.14787S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU22QDUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6w8WGmsyji8FkAAA3F

This is v2 of the River-authored series. v1 was missing
Signed-off-by and had checkpatch issues; v2 adds the
Signed-off-by, commit descriptions and checkpatch style fixes.
checkpatch --strict reports no errors, warnings or checks.
Please disregard v1.

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

[RFC PATCH 0/8] arm64: dts: qcom: add Lenovo Legion Y700 support (RFC)

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

