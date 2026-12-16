Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398376;
	b=l2rV7a4ILPHZr+iXyb5h9qz2Qwpk7ajcGgHzLWZErjoTd3Nb1pIkab4Dls09S0JaMUK8
	 nzKgDi/1s2UtFWB9c+Y644y4p1AU7UhPDXC0ELgwagvxcsL1RiOwLIUgHd+4t4ZDKwvhE
	 xhk/OrJn0FwGsMcXXA/vTLbXKecN81KXeQwnLGb8YzON3FxjBanf0aiJWFZOFwfSXSTDU
	 vyGOBVHeqNrZoXPvEsvDnP67MApzYw+2m81I+5FI8zQNp7LsDs/uNq9DvnU/ouZq7LwDk
	 kFN8j2X/gDCdqV9XcXjiRhrBE+oclaORjpuOGib2qF7AxDU5DbqU3j6YFz2klSsrI1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398376;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sPi2EI1Ljiu1Rl/hlgCj1VUG3m/VNi8g4su3V5Bkr6s=;
	b=hengwwK/MpXpsDPjGTEg7HwBiqn4pLf9klrb+KDXqUIhsotDR6eHyK8LKSs5D3doXEXI
	 WfcjHmdxfBEf/VwfciVnDfBU+/urRzSZNz6oclR/T5Vm7ucr4UyjrIWC5xRKZ5zdiVvVp
	 kyR5PhSi0DjztX/YgmA+ihHY1BuqXjbYj3kZTxuvR/3B9Xepsy6/CMQEbQIAlwVCfj/j0
	 uxuplcPKiyyEMBXPy8A8++nq7IoC419AjVWmC/0ItnJkIuDpkRegp8cINIqb5/73bmnJC
	 nwsLblAvopK25AC8CbAXJl765T8Y3QrO+sQx+DpOeoSUVDYDwzhuvJwUd4dTYwgPY1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=IfeIOMWS;
	arc=none smtp.remote-ip=79.135.106.117
Received: from mail-106117.protonmail.ch (mail-106117.protonmail.ch [79.135.106.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2C1606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC2C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=IfeIOMWS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797398372; x=1797657572;
	bh=sPi2EI1Ljiu1Rl/hlgCj1VUG3m/VNi8g4su3V5Bkr6s=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=IfeIOMWSrT+hHryTVmtWGz63m1UzVgV691NuC2c+7shhky/EEelX0Tj76UGp9z7DL
	 HwQJj5Aj8lMNEQLfLvfnLBc6OTNp9972G/5TfiEhTH5b37n7jyZCvvDW/hjpwDK42i
	 QFcVfV5vnKuBmacjxLDmAeZhoXUTxeNaB2cYSvUvP+ntw1ScalOmOp4jU2sPtq8cDS
	 QHhkWU6MyKZA68UbGfZoj6KlE32KMY7L/UznxNDRLCph6JxnvIC36o/gHoy3H/kNpu
	 ypLQYp5WD8Ucet1Tsn4GiOPV0HpXOXQp/5sxWoyEpkre0L6GZ4COBP2D2xFC5/V+XB
	 fvAdvFe7Fsy7Q==
Date: Wed, 16 Dec 2026 05:19:25 +0000
To: =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>, Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: Mario Limonciello <mario.limonciello@amd.com>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH v2 0/2] platform/x86: asus-armoury: fix notifications for grouped attributes
Message-ID: <20261216-asus-armoury-grouped-notify-v2-0-ac455582615f@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: a6413b61ce370e9067e8a5aebd5bc716d9217996
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Both fixes are the same mistake: the code identifies an attribute by
attr->attr.name, but callers always pass a current_value attribute, and
that name is always "current_value". sysfs_notify() therefore resolves
nothing, and asus_bios_requires_reboot() never matches.

Patch 1 threads the group name down to the notify calls; patch 2 uses
it for the reboot check, so it needs patch 1.

Changes in v2:
- Rebased onto pdx86/for-next.
- Link to v1: https://lore.kernel.org/r/20260828111232.74443-1-yaseen@ghoul=
.dev

---
Ahmed Yaseen (2):
      platform/x86: asus-armoury: fix sysfs_notify() of grouped attributes
      platform/x86: asus-armoury: fix pending_reboot for grouped attributes

 drivers/platform/asus/asus-armoury.c | 23 ++++++++++++-----------
 drivers/platform/asus/asus-armoury.h | 16 +++++++++-------
 2 files changed, 21 insertions(+), 18 deletions(-)
---
base-commit: 08682ae9f796869bd78bb579e5b56d05ff2aca34
change-id: 20261125-asus-armoury-grouped-notify-a3153b01bfd0

Best regards,
-- =20
Ahmed Yaseen <yaseen@ghoul.dev>


