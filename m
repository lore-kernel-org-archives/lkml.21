Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970752;
	b=kHZeBM2r6gDegQli+8g4QVUMoyIDu+5XyxIVwY+32A0kDFIS04U8X1NEG++w+a+JnKO2
	 OAoNJz0FrTVonbzVDDW/+VrfWSeqHJFq7/7kqlz38kisEBXU84fiq7DRIwrXGnuy4nZNH
	 CsxqUkrpj6K3sx1WvCOxQDMnLzRglpSdM5oGPUrYQywO+AjiRXuyn+dZBqOL1rTpDje+2
	 BSp1irUe945CCzoQCABOaJOZvzSqKkBc+jHtrgPl6XIe/PHiOJyNE3cRTn7OClOsv+ydT
	 Qu2FakFj23+t3XUrZs3w32YizQpj5BHYT5zbfAbL9CmKBvUL8NOX0rJ5CFmFegWixSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6GqkhRTMgKpXqoFhGBKT4XNCcsrCATGL6/Ik28Nb+zw=;
	b=AfwlF2Rm12Cwb7FH4asCCd+jk/sUAA1/sKwVJeQHthpCSTEZYbNV8LKvxrdHl/fGjgKQ
	 j1yhIEfFdT5Sn0NCFcoz/SAgFxawx0JthWdcu4DNWNH8bBiRIexbSEuJqCdURpJKPgRcm
	 7vRT1A6szkjsggyXIAqv1qIE8oee6dRxKFzJh/xPwpITMgPSzl08BFoCAfLb3SJCplysk
	 y8EyX+myJSHuzE8dof3glzcN+jMzF+5kZHJO8EJ4QjtZmP6nnKYKu4Ie3GxW5uhSJrzeP
	 N3FkPBGFIPvcmyQXTIbBJDQMtQ3Cywsc+iciBTzScoAgb0tVYZ0fvYWMjUtOiMxeB8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hzUN3J4A;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B8A606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B8A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hzUN3J4A
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso17131155ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797970751; x=1798575551; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6GqkhRTMgKpXqoFhGBKT4XNCcsrCATGL6/Ik28Nb+zw=;
        b=hzUN3J4ABjGuAknQtQoCWLR1KV/3gARg7HpZyss0j89aClRdWvAtHKGJRkL9l1led8
         rzrbvmoL5Fb8VJwSxOoJBZxDBnUwqss/ViAHXIWVsDgCHznKplt9gx9yck5X/+jDQEzT
         ls6qGksqbwjJnZR3UkaMKqK0MF3G7oZ/9Oow07OZM2BxWVvFprhaqC8n+OjGwCIRIUl/
         ng5hPnxRGaRQafy4CYMrploPWX2kRY3ilR/J6UjJxS5qPPjzm20Krn+NZOuJonex4q04
         3IenmExbtYvNwyoweCFRg4IT0ArVpZP4nTVCcUB9mVdxKamwTySixDatiuyhjAoIBzIc
         ASNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970751; x=1798575551;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6GqkhRTMgKpXqoFhGBKT4XNCcsrCATGL6/Ik28Nb+zw=;
        b=OfU6b+sb8SOibsOaLekChls2b5I1X3zinrBAp+GJOMERayMPaT4I9o6aIxf9UhcnsL
         ibXq2k2+ckEeaYbVHFdRLJGTWSSWGD5PDjY0uZadznSk+wDm79e6B+5+qWwdy6kzy+Yb
         I46K6Ud/9SUKg/e5VA1a2401Vpp1aW9X/UCh5FyYIZDe6BY3BD8WzBgiyEX49P484YR9
         CpMXlpmDnMpmmgy88Js/poAVCCkymOYHWDRHS0K5FXH19R4PWLg2E7BiYS20gzAge8rE
         5zkKusG7VmBL2RnmcQvyi9JRe/9WfUeVqW6k/pNCkBqQhEESRtSRwzMl8Z1fiUoYNPdY
         ql/A==
X-Forwarded-Encrypted: i=1; AL+hErG9JbRKMCLkJdh6o0zQl6hwV8JQW03jwp6CgPci3zceUlvkEMvGVh4MCetQMgj35W9O818VD/ah46yvunc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOdrTGngU+XlMg8Vu+wDyHitehRQ71/XVligc+p7azXRQTZRRR
	1OdD04xYERqpWxfgLpW4BZ6EDCSvZhyHDvSL/yED09WNhWnjjZ7VTR8Jb2asIn2efvIc1QlcoCX
	4EfCLIOtwo2419EPSn1Ntws5jdchAK4tndw==
X-Received: from plcr3.prod.google.com ([2002:a17:903:143:b0:2f5:671e:7903])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e5c3:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f7722f96ecmr26302535ad.20.1797970750987;
 Tue, 22 Dec 2026 12:19:10 -0800 (PST)
Date: Tue, 22 Dec 2026 20:19:10 +0000
In-Reply-To: <20261222-amd-usb4-rp-no-msi-v1-2-2edac94e0a1d@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222-amd-usb4-rp-no-msi-v1-0-2edac94e0a1d@amd.com> <20261222-amd-usb4-rp-no-msi-v1-2-2edac94e0a1d@amd.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222201910.464524-1-rathodpriyank@google.com>
Subject: Re: [PATCH 2/3] PCI/portdrv: Allow quirks to disable native PME per device
From: Priyank Rathod <rathodpriyank@google.com>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Mika Westerberg <westeri@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Andreas Noever <andreas.noever@gmail.com>, Yehezkel Bernat <YehezkelShB@gmail.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, linux-usb@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, "S, Sanath" <Sanath.S@amd.com>, 
	"Natikar, Basavaraj" <Basavaraj.Natikar@amd.com>, "Mario Limonciello (AMD)" <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hey Mario,

Since the UR/DPC issue happens while the Root Port is in D3hot,
disabling native PME permanently also drops in-band PM_PME from
downstream tunneled devices whenever the Root Port stays in D0.

Also, get_port_device_capability() clears PMEIE without clearing
PCI_EXP_RTSTA_PME, and neither runtime resume nor pci_acpi_wake_dev()
clears it either, which can break ACPI runtime wakeup. Clearing pme_poll
would also avoid 1s polling in D3hot before the first ACPI wake.

Thanks,
Priyank
