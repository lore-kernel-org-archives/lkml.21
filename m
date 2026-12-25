Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196939;
	b=m/M4PIerEvyEs7Fchh8z6+4CxjQEiTzVOYTsBgkaYL8GnqOUVPnQ4yEvbDSVvaukaAVq
	 D1hPybR63ivzt5TxSXmmKRec5PUh2VSZROUEptpJf7fg21Kh3ESDCfWZ8rHFYlQ0hD0Mu
	 GaXfIR5T9GSryyDitDL+p32tU1NfUiEMp5wGp1WttNLed7ld+Tf64W9BCq6iJ5WM50EUR
	 XP6hz72qHqeMDfSBaw8KIhA3AocA9us8+y79H0tSbsrgoHldkWLBl6gDvA2YyqIqurXpv
	 2ynr3D80ijQGbbR6dnqEYbSi8W9u4yPfd1POnVrNAWTJGO6bASIVTPLh2PTWs8S/Waw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Dab14qOTmP1mUKUKpbfYPQwmKYneQ41HebPaygetDR0=;
	b=R2Z43fijeQMQV8eHlNjagw4iNa3jYL84p0j7SCvn6s9gYn6LzewDql0dyyvKf3hMjnjG
	 ht8A/w0Y1Vw/CHpdnnWvHaghZ3gvtabS2IOGW42I/J59nz8RRFvf2PxKv3ZQX1/o6qc81
	 7/TVwJR9rCAu8WFU2ohQCtGtc0rGcXt00z7QscmCzdwfN8NbclDRlQf7AfbBJQVomZ0iV
	 KQTcUKW4BPc4BRG/D3IXincVNfHUsjxIHRyA8/7Y729FJdOAhy84Q0JaHNZXnr5BZmmyc
	 VLrI2OFhlkmJwHlG+SRvFK6V5VcujPh+/IxstQcPjfw+PGI3oOgkZievBSKgiDK7Q3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=YiGUFGTq;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70E9606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D70E9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=YiGUFGTq
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so2001612a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798196938; x=1798801738; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dab14qOTmP1mUKUKpbfYPQwmKYneQ41HebPaygetDR0=;
        b=YiGUFGTqEIpUfruq9pMbXP+SiWiVgbBYNey2zv3TWTlp4IiO8olKOEU8qXIj7w4dv9
         rwRC5gjUJt2dv4ADkswV1Tyng3tRN74U/1Z7ZtDiFFRQ4DFD0OEDyzDN7PR12Od9Y1qH
         sDE67lFhsdrVg2v7FxV0e78QzmITU4eHnQh+dkY5jklg0OIaXdVUJpXEejjGglEVEAQt
         HZWIwjIXEYl7V57EzpNUFMC2F+rrNnF3gP2mATrEOKgemuiKv4QtOwPAfE1TkfYgEq39
         tozCN1u2Sa6zkR47RCpJhgrQitEEnrAo37/2bT/+gB4V+upgN6GJltK4mGnmTiDujQ9z
         +IPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798196938; x=1798801738;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dab14qOTmP1mUKUKpbfYPQwmKYneQ41HebPaygetDR0=;
        b=CjpUMahpBfkYwqn7v0Y8BDDy31q9ksehfsT7hzlj8s43w4ct6ldfeutwO86GOvBZ5F
         Iblym/mya4I4Z4HrB1SxV7hj4QMQhcMJXpc/a87BMeHt4AiJe+oMjL1GzJjTYddpZj1Y
         7kKLZIMXpX8Peu9iK+/C0JgMxlapTbJsBWtZORj7w4KSfj3tq1GTXsCIybGoLL5+bboa
         Eq14CJTzAy3C0fxYmMPoxtzhar4CIF3h7v0rAtsI2Pw9SEREgfFNHDQw8IJBai3ZwOxL
         bONknQbQ8JznIGP6L+sADtiAB4++mq1davWV1n1IyY+/OHZBuWDiqPvMJAWF4iXN8l/U
         HtPA==
X-Forwarded-Encrypted: i=1; AL+hErGqtiog+ZFTCNaiUqaiw+S8Zn/3sqs5u+AGhLg0Xa5kh1vd8ro++mEY0eFGXmQH7mz5w2fqBFsFk3KA5jQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5sn3gLLQsZAQ2Af0/SESummUaLrUH1ZUDnBGr9BDgHbHGigJO
	0eLAQ8D1dtl0D3WPyU+hC3Bc6HObxRnJ67K0lueNAAofjpCQpFSdhEKPfCxzd5phEIA=
X-Gm-Gg: AZFdTZf+S4StKMZPDizzCReU/vC63YnWeqcqDYQF/CMxKGYz2R//INSwTi9/feGJIkk
	GxjCpxvsYPMIisKi5hcT5kANzkwTl3oeZGPq9AB6JqNJkQFm0sXFuwiwdkFqr5UkIVrN5obELEx
	fkRh3CvCWOR8mY3gjtee6riVu3tmovK0cbuYWc+HjFWEedwDLIJBGMGFWZ8cdqybUZv5HZBeczO
	4citaq/aUFuHuE0p9ojavg5MYCfYFzeXlOVc7fod1nvFO2ozkAqxhB10uyF+iqdQcN7884lE6vU
	HorB+RhXHqVfLa2xeUyk6PVpkSfIcantGB8+6hox/urmystvXS1NpvoF0YUCeS7xhNFVjeC6H18
	3hz59dixCNtNe2aAvkTbLJxpErDLLTBPefJ9xUmmOHoMUkq5ceL4DoXbxc6bwigeCdMla3s7K9U
	UWzgJr3veiaMiMsKVoyEHjeFRD2mqHFKbtmkpQlC/9rekhoWIho+M5PYPJL7J5nNGG53bugZJ0N
	zMAaRMHbI1fpkgyhI8HlizbCPv/L/VJuE6Gd8qZhuZOijnp662M14fjVZnwuafudHD+BbpRnBMF
	93g2pW7AbEziYa4J21SY9WsLEcXmK+GwFw72om1Di1FE/DwbPDR/jKfYT1gx7Y7QBxBwotyjP1o
	/Qxh0iYFCKSWPtbAI5C+5nqsINkjU0Hh5/D6V80mKB2U+K+pb1g==
X-Received: by 2002:a17:90b:5590:b0:3bb:88b7:ff74 with SMTP id 98e67ed59e1d1-3bbbaead447mr6999841a91.4.1798196937929;
        Fri, 25 Dec 2026 03:08:57 -0800 (PST)
Received: from MacBookPro.lan (112-213-188-224.dyn.ip.vocus.au. [112.213.188.224])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm28122617a91.13.2026.12.25.03.08.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 03:08:57 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	amd-gfx@lists.freedesktop.org
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Tim Huang <tim.huang@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 0/2] drm/amdgpu: Reset the GPU at hibernation freeze without ACPI
Date: Fri, 25 Dec 2026 22:08:45 +1100
Message-ID: <20261225110847.37243-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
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

On a kernel without CONFIG_ACPI the reset that amdgpu_pmops_freeze()
does after suspending the device never happens: it is decided by a
function in amdgpu_acpi.c whose non-ACPI stub returns false. On the one
machine I have, a POWER9 with a Radeon RX 6600 XT, the driver's restore
callback then fails in SMU resume and the device drops off the bus.

Patch 1 makes amdgpu_pmops_suspend_noirq() skip the reset for a device
that amdgpu_pmops_suspend() did not suspend. With ACPI that changes one
case, described in the patch, which I found by reading the code and
could not test. Patch 2 needs it and must not be applied without it.

Patch 2 moves the reset decision out of amdgpu_acpi.c so it applies
without ACPI too. With CONFIG_ACPI it changes nothing.

Out of scope here: on a kernel without CONFIG_ACPI the device is not
suspended at all for system suspend, because the stubs of
amdgpu_acpi_is_s3_active() and amdgpu_acpi_is_s0ix_active() both return
false. The series neither fixes nor depends on that.

These are the two amdgpu patches mentioned in
https://lore.kernel.org/r/20261225001229.42119-1-8@tle.id.au

Tested for hibernation only, on one machine: a Raptor Blackbird (POWER9,
PowerNV) with a Radeon RX 6600 XT, v7.4 plus work-in-progress patches
that add hibernation to PowerNV. The unpatched driver was only run
through a pm_test "devices" cycle, which failed; details are in patch 2.
I could not test a machine with ACPI, system suspend, or an APU.

The patches are against v7.4.

Trung Lê (2):
  drm/amdgpu: Skip the noirq reset when the device was not suspended
  drm/amdgpu: Make the freeze-time reset decision independent of ACPI

 drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.c | 27 -----------------
 drivers/gpu/drm/amd/amdgpu/amdgpu_acpi.h |  2 --
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c  | 37 ++++++++++++++++++++++--
 3 files changed, 35 insertions(+), 31 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0

