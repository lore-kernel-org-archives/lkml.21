Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667373;
	b=GjvaxiqjwiTezt8J/SB8QHb9+cELDZYiBxtOH3Cw4vhtlIUWT3/j3WbUGx1BXgJMCcP4
	 fzzLOUie9k3qxInoMLqRGC8Xt4IlY66ZGZm4BHrKwFPPydN16iRDyrvVXxO0pacBT4NzZ
	 pxMP7wVbRURpmxVRGJxzzZw3Ox6QVJreCr+awZ4Ng5JrxnlVa1qiUPz3+wGtHHX4+jVuK
	 orKWc+h+uuj6ze+i+5JM72z3cIZtMT/OKSPH+oR5Qqc7iHCXyJlFaeiYcT7ZH6CBEgT5C
	 PTk6faEY56Q8/VoZUMbaZ75tLt2q/4o8af9SB4VKf3cpFp1xw2dxwMTMOyvDUDaUUFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OCv5Xph4DR/wGamwzGJb9hW45QJCFodBh4vhmdmM6Xc=;
	b=5dJHft1hfzVA6F/uzTJr6Ar6S0J09MPLCk4DhibE9+Ey59XDzCX1Ay9Af7j3Q/V7S7fJ
	 QIIot9ucUkpUxhs8UdYf07NG6nPAnNOmMiEKNyL3azcN4ijKjy7fE7YoMBFSC2Cbct+bQ
	 ivN4uDzHPFQAZdrEsAimXM5DrNkoUs96HJVl5PcGxQlC2GUGV0vIHAAdQG0ynfIDeOPQV
	 MSDareL5X7YMLLPmM6EN+DodhxaILMS1VpNG6KzpYDpXKUMeriH1BbQf2kqyQhyVxXlhp
	 uzmSutHurIHCT8UuCOcdBtdaqcVG4H/1f9yVyV3cBOoz1zD1dPLmTbfFK2H9DyJYmfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvcmHkaq;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D78606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D78606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvcmHkaq
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso6370567eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667372; x=1797272172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OCv5Xph4DR/wGamwzGJb9hW45QJCFodBh4vhmdmM6Xc=;
        b=DvcmHkaqjODjHMv0mNX4endHSMxkeFLYfEwiLEtO5K/mN8I7L29QATRox/HTQAerhO
         iUrYPmPYMqdtna9XV6maDYVzPGyTImt330SGArcEU8l59l8wpESZYFoUs/aIFrHIrRW/
         /nJ5t36Jp505lY1W3OwATNb0iHunRcNZ+SCPaRRgwJy/23biHtjqBoBEoz+3eYZvKQcK
         wCmfPqLIIapcN/tGWSZwSYBSbS3u4dbUJOaxNFwfk2ASbU7+4Ad/1dgK+iL82wp8CwZ1
         0XU7R4Qq9YN62vLlgNrAc6y34JvHT+gNF65S4MmPJB0J32v0TVmwf+VWNpDuwTSjYxbt
         Rjyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667372; x=1797272172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OCv5Xph4DR/wGamwzGJb9hW45QJCFodBh4vhmdmM6Xc=;
        b=ycVU9ht6fIe0RW6V+FxXJTEkF6HHH6LlS3x1BlYdkXOwDk3QiDPkq7ie+tJGV9uvOE
         iaTGSuaLg9MYB6r6VSpSeeaju5igAR1R0nCwQ2lUl553/xe7vr3srQCnCU4eca9SVOD8
         NnxGIGczcCG91TuXjlaFnwAqOpZVtGBgD6TfoY47DY8GY9Udl2mCUKBR9DQqXzAkKINr
         v4RqXeZyInwqO1TxYIJnpNCPtdFtBAUqG00pTpNDLTNdYHfyxBGmwPG0W7EN/qxpHPCp
         71UepaPe1nJZ990FHzb8w0BKIF6kMHOI2Op39ApR7R0+XrrLru0j5g6mMePchKcSpW5G
         bUEw==
X-Forwarded-Encrypted: i=1; AL+hErG8URTy/TZgu8RMgfg8KsjLu64Fd2DAhkNI8rT7fGsYj2yM33dJGganCQGjAyKZ/xfm4ffbPxF0UwGSljk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqT4wl2SaEgoJ71BGKC7aNHaxFVDWw5HAmMOCKGOj5+d8A4ItG
	N3xEScdqgXe6Z+dEpxEqEa15nNbuIECn70cknq0J3XvDDsPIiATvwAQdtVw3a8ek
X-Gm-Gg: AZFdTZcv/jOf7YfH942luZdHogjQ+K2paRFc6/sHLF3Ce6JsBcnLLwf7CXLpLNfbfxB
	f5Ngqmig7Tw+N/e7eL6sqK0UCt8cQ4LPDr6bivpq/MbtDQtgoVgK/rz1masC8dJAjLv4A5L7GMy
	dFPqocu+FWbsnlUdNt8uxaKV1dhG0mouawEZjCX1emUOrtJoUkjr6qFEqak1LcnXoTVYICF/MVP
	isuOtZ2CmZLiBqn7PFDXrxzVm4bhR8pZ3LeTRMKFKKA3TXydBgEgR3TuVYX/lEuQ+IjarPbQEgL
	iBivEn26458PY0GgeLkcPhf46pR9X+kTfSYzNO9cWupDDANWzZwLfbDPwyPgIMi8eijzuDKUA3W
	aHinh1fIfFgcmrcvFEPTjs8+Ms9096r0GLeRxAcMF1Kk2A30DAff3zhpcK/RWMP4ZQtkXlf5glB
	+v03s6Gc7WLj83HZR301Yol8mnMlGNt2XGZtkuPa1ZzqpTlaS3Qd8j3ErmEU7GYFqm58Sghfw6q
	8n3QB7UzcpN972ZxePfap1IRFGBMIKUbXQNq0noEMU67cs6TWVZFaIQ3uXMgOCMTVdeezbp1Ahe
	IaNewNt1Erkx5wh3cswkboW272Bpi/1/fZKw+oMRNgo0y/8n32MZ5DJUw1H8taQ2rWc=
X-Received: by 2002:a05:7301:fe94:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-387521ec3b9mr11497501eec.32.1796667372011;
        Mon, 07 Dec 2026 10:16:12 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm51612174eec.21.2026.12.07.10.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:16:11 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-bluetooth@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] Bluetooth: btusb: Use a PM reference during QCA memory dumps
Date: Mon,  7 Dec 2026 10:16:02 -0800
Message-Id: <20261207181602.3668550-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204185017.1687516-1-praneethb2002@gmail.com>
References: <20261204185017.1687516-1-praneethb2002@gmail.com>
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

Please drop this series, both patches. It relies on the kernel-doc of
usb_enable_autosuspend() and usb_disable_autosuspend(), which asks for
the udev device lock. But both only call pm_runtime_allow() and
pm_runtime_forbid(), which do their own locking. Hans de Goede pointed
this out on the related CSR RFC:

https://lore.kernel.org/all/3a36f24f-c7a4-4b9e-b35d-7f046ddf4717@kernel.org/
