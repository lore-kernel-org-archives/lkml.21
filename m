Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223374;
	b=TIQtDcBrP8j0UpCFFVELKzH1M08rGQ/NBo3zcNBHKzJqiwD2PKrBT3CvRglUTVF4ApB/
	 Gnq6Hr4bJLQUY5cL9GffqDtOwrS1sZ68RMBajwCA0fvkM/vqBX0Ti40epni0LmiD0w1pD
	 SFzc+Cyzd4Uj40NB1/sFceFPP44DGSqPRjEVrqENQaVIkTE6pSF/x7w2bmY7AVUaUALDh
	 7e92zZZbU0si7JtcByHEzQUmGXWPFrj0/Dqa6gD7R+vMbO5KwKXiWK+MEONvwa36Ggnzy
	 xw8ZGqfrNYZx+KufoSLKiX6wgQoZYCVro2lqVbNSMSB88zN2y9wFFheqjj5vAicGIgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aR1FRDuLcRlmnTRQl9VLNdUZD63Gc52kDdtU/47WBIE=;
	b=0szHfCYGDAx6/8/SYCyKhnOaZ8I3uQArdKz+p0FSD5ktqtDpPYiSbs4rXhpgjja9Euu8
	 FhPWpgxfXFtQTlFRXKQ1i/22DbNd+74XiL6ZDXOWRXxnX+NRod94CyQSGtjAYpfYb6EU/
	 wUPIE1kFghOAitTIKH2/iMhTNaVJBGiV8cv+rLzCSyO1dOz6MRklADCWb2cQZQFUTGsnH
	 pYt4z+6hb8o4qZdsziIfgnmzgvMv81FtB66OljK9CKAo0T5TgtfYWaZygXBuH6o16eVuU
	 2CWf3Hu2RLzyMy2SnJo2Rsbl5yVuu0W9YvwUyi5+aqzYaSqNSJsB8kBsTB71YYTtRVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ua/Kk75P";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEF2606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADEF2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ua/Kk75P
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bb5afa736so1650290eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796223373; x=1796828173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aR1FRDuLcRlmnTRQl9VLNdUZD63Gc52kDdtU/47WBIE=;
        b=Ua/Kk75PN76+un2JTKlOMSgqhiuW1BvjIfc8NSEVzSOV/9twous5cekxAgWoy6Dans
         r0eQB1iwPTqbyp0jjeyILE04WlKEHVWRk8zflZXEaYr+2zU3Zxv0MMMiz9izARrnwpEo
         KBSfUp1OrvPDMmuqtAzqbHqTraQpbmlNPnUigVkq+Vpg8GvIu9N5BISbT2rZijft2Ko1
         RkQrdDaL1axDnf5hDbgnOYr9vZJDMmruzFxj/+d6VuMFQWNKZUQvMj1mIUBXBlws/i/o
         jzTCHcJGEK93WR4vgaKVOSJAcQu2PPRIfdPOpV8EBb/BW+KT/tT1wjfMbLXH6gO7i5MZ
         LJlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223373; x=1796828173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aR1FRDuLcRlmnTRQl9VLNdUZD63Gc52kDdtU/47WBIE=;
        b=c3XWrfDX1f729fbrLjtxZAyUc7rNj6W2tUOtuiNpCKqjerlKKbt6sPJWbgKVKGz/5r
         LCEXLaxReB23pHOQZbQwB0LwzsKtP/uTJKh+nhp6I62i7hgLdQ2QXcU2VS4LbtDQJ8Rj
         CR29qP0vDxyDp3Lr7XKVrrEiuMhLL7dvMuEB59rgk8kcsvOH+VP0SCQrEJ5H2BZrxtE1
         3TYsgq2Z0rSKUzYq31X8W1sFZ2Ah8CeRm/TWv2OgN8t0H4TSxroNHE/lxjHxdGv+vFgQ
         CPVWHPtaQ/K/qiFARs9LM293g9ycIWgRnWOpfLzahx3wgaaoyLfXd3iKt7+Qr7IIO4rt
         swoQ==
X-Forwarded-Encrypted: i=1; AL+hErGfoWIEABe4y/hUmKtJlbCJSyXyvpHjRiyMtY+8lb4+w2DKZeXCSpFN6Ia1n5GJitgW1uI0HubIBAihl2E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vS0V3yrB4Mm6vV3aa7SLFUkXZIZKx/4NyarC6Z4v8gm7JG+rr
	+yZlpyoVqS6uNhlBK4hw0B+EjbwI6ffZGeKCIIUFBOff1ceSB23mShmG
X-Gm-Gg: AZFdTZf+fd6I78V7CnIFHp8ZWMqVpfDY/MzsUJi8376P3QUwS6ojZ2gIdnlh6OT2diM
	iWJaQifD0mwHYwNsUYBCcKyjvtx6h2EABLXCTNIorjODrIHXv8zJkHHWYTSELizVhV8OJUkR/IO
	BAQZfb2jjX82+wkg5WgiXEMA7YyHaT4Z/m0z7CI4LvOyj9w7IMJKPQDqbuNrSEAsnlK8zdwpZ6q
	J5kV3+0F9kaM2+enRsQl9wp2wte/pU/OXl7hOM4qomMGnXOZHPQWnubhOZkQ1CJ5X4RMljr06zt
	vqrDU4AZNJYl4W38x86ZXKYkmoJYAQ4Agd8koZ64Tm+MVp30HVZZqIrioHAyRckJ0o8oLxCiTuK
	/e6L/kYR7Fy+Gky3nQvDF1/40op/N2xpXzvJxtqq1hkHyNsHFeQbL02lyS9ZMc18QGbJ+EkuOg2
	Dm0lqjVUqN12QSV6DVklTyNjd7W2cME+5FCy9sG8bq/LHBdrQAmxrC/vlkpntmTo5TnDvfMjT7t
	vVzennPqfWfOs993jH4V2oHxvOkU30gkfGeC+/q4ekszCW7zpK8Wn5t5x+TEzijpTkLuS2WtlTn
	g0Xb31DmOF2g9NMb+r6QN+t2t8ff63sRoDdxl9sIetF0CiWnIxVV2vZ7PHE6J711ozUsm9Z6W4T
	Hr0MfmV5iVnTdU2q/DI9BVry2at1bCI9wsOHz5iFgXDg8k8NCZiXYRxtbe90EgpY6UCqOfaQauU
	BgVi6MJbp/xHgqryCmXYU9Gwf2TBaKbZcCyJyA71rgv1FYUWlCeR+nocszoJf61KXLFHYXamm2L
	A==
X-Received: by 2002:a05:7022:7f12:b0:1b4:fc41:3b2f with SMTP id a92af1059eb24-1b5568a1b89mr56797152c88.2.1796223372675;
        Wed, 02 Dec 2026 06:56:12 -0800 (PST)
Received: from cachyos-aura ([2409:40f3:1401:f75f:3f:38d6:378a:6978])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm39791833c88.7.2026.12.02.06.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:56:12 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: Noemi Calonego <noemicalonego@live.com>
Cc: Nika Krasnova <nika@nikableh.moe>,
	Bjorn Helgaas <helgaas@kernel.org>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/PCI: Disable D3cold on Intel BE200 Wi-Fi on Lenovo IdeaPad Pro 5 14IAH10
Date: Wed,  2 Dec 2026 20:26:02 +0530
Message-ID: <20261202145602.33664-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DB9P251MB0572902832C0C070892362D3C14C2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM>
References: <20260722021321.68902-1-nika@nikableh.moe> <20261025145044.22228-1-navonjohnlukose@gmail.com> <DB9P251MB0572E2870CA997B8016F0E8DC14D2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM> <20261202060745.1395600-1-navonjohnlukose@gmail.com>  <DB9P251MB0572902832C0C070892362D3C14C2@DB9P251MB0572.EURP251.PROD.OUTLOOK.COM>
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

On Wed, 2 Dec 2026 10:01:12 +0000, Noemi Calonego wrote:
> Navon, you mentioned a possible issue with the WLRT reset line on the
> Yoga Pro 7 14IAH10. Do you think the same issue could be present on my
> IdeaPad Pro 5 14IAH10?

Probably. It is the same Arrow Lake-H platform with the same BE200,
the symptoms match, and d3cold_allowed=0 fixes it the same way, which
is what you would see if WLRT stays high while the slot is unpowered.
Your tables would show whether _OFF has the same gap. With

  sudo apt install acpica-tools
  sudo acpidump -b

you get one .dat file per table in the current directory. If you send
me dsdt.dat and the ssdt*.dat files, zipped, off-list, I can check the
BE200 root port's RTD3 _ON/_OFF and whether WLRT is handled there,
when I have time. The other tables are not needed; one of them (MSDM)
holds the Windows product key.

> I would ideally like to understand whether there is a way to fix the
> underlying ACPI/firmware issue rather than simply preventing the
> adapter from entering D3cold

If WLRT is the cause, the proper fix belongs in Lenovo's BIOS. Until
then, an SSDT override like the diff in my previous mail fixes it at
the ACPI level, and if your tables have the same shape I can adapt it
to them. As said there, it is risky, so the udev rule is the safer
choice.

Navon
