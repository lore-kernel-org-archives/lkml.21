Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727386;
	b=Jm5TAOooGMwuzXGXh7fJUk9dszc09WueRyRc0mkZLyLOgXJBZvc4MKCDqaoOeJ/rC4eK
	 vmVzSUDe1HEEsqcX8UzndnXarE8n2pSRr+npr3aZkZivVC44aSFNOI4eJCc3VN3Dw6zEi
	 6zPytHByXOwKBdaBFHaLwotqR/dJjqCelrxHOMn5WZ8N6rXXCeosoJgMrmAH+ih5cm3Cq
	 eWBj6+27Gq1isBUuETGvo/sOECiiYOe9F3kRBrb61Bzo4FOUF2EupxwUn8VTtxyg+bWeB
	 66fSic4YHw0bg2OQGYL9zqs8gWduLraJnJPHhnGidMhTOUWxNR/8rzg6pQZi3ygqPvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a6hKRgarnJqSANGE9ZeZ9jzIKkUWiBLv/STB1eRbL98=;
	b=jAsHj+QY0ZXmSnY5qYwGF5XY59oWV1mRvRntlraYezFTXmKPJ0npgKfzY7zsoecT8B2e
	 T1w95Kn7veXQyLnCySva7XecPGhiMag8vdUAU/lspi0og61+XcWake1THSXODJvmIl2RM
	 3KXxx9h29hyPTPhlMIRtvgE5vAsyssqFCUwuYfEr4Iw/aQvVrzT+/XW9FTAn9GJDaJCbx
	 17EInIGwh4/FBRYiB4sfRJQPFCuk2yPjMdcQ9Ied31HGJ5L70yVpiBB1Qg5YNOVZGvf8X
	 vOKRh4wIPsEEXUbInu4xIfCe+R92KjLvmIBCZiYEtT/Z9GxyP6U5Eu4UGXjkvGX72MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z/BaYWIt";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886BC606A680
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886BC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/BaYWIt
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce41378f809so1187269a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797727386; x=1798332186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6hKRgarnJqSANGE9ZeZ9jzIKkUWiBLv/STB1eRbL98=;
        b=Z/BaYWItF5R1O+qFgAdYJwXKGmfECW9UP1cq27Qpx0ZOMGLzftjkuOmFY2eRBGGvfv
         3g5Luq7o5aQ9HTNvJ6k66NMJ80/PL+vPiwce4XaOmBrxwNJq9gZKJa09DZVCk/xFtgxD
         TJvHvKuq8eI6p8YhLwC2xxJ4oUrkfP7Pw7R6kVwKz0Fq91JuUX1uq8edJPBcbQ2Rynew
         2WALs6PGgwCqkZBB7oGj54po0mAt1/lHd1/7MYx2MyIvcii1PanaUPu6xcnMKxlvAM2Y
         gML44P30WnudUQ6C7II7pi9etvd4hLbmP0lc1DSdbIIMBS4nn581RvHkdcVDSbMTu/DN
         ZhPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797727386; x=1798332186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6hKRgarnJqSANGE9ZeZ9jzIKkUWiBLv/STB1eRbL98=;
        b=hoddAbkI/72Sp6FeGYHJddMq6Xc7JWPFAI5ydebXFFbAW88UMCfspio67YPQcFXlJf
         rzDz5dWqeA6DmR9l0/9ntHgg0kJd/H8bM0Z5ouKusRx1VSfsJSkDEQJohR0S/ZQ+d3em
         24GPT7OcONkD3zImB1+4DXLjWljZdU6ExGo92Pzg4L3kj7VT0rjrS7gUiXjHWKmAlMJe
         IZkPEpJL+hRTzTRCaqIrHK2ykH4cPDbI9gdBcC2HMN+KDHW1+uMA9wgX57eCH4U5jpgD
         rxW+4Ka9xZyrUyFpAfFePPjG4XNVOwzyJCcgW9kvytDxCAWKfKLa/zJhUxI1AJ7oTTJt
         NbPQ==
X-Forwarded-Encrypted: i=1; AL+hErE721f1gR+Ag0nszoTMN5R9vWcnJOQfNgmysMZ9SfU0r4g56qgX3OlSkf6m4W8lVSiTFHX1knRZJ2VKpPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uETJgVbxGCSpqbV5lL/8lIRc4ihqjwt0ySCxKsqY+b6E2ForjGy
	hNDe4WZZhgneJkEBJ1H095BdXuMAWvTLa6EUpqz+8cuMiitIl3cQW9+V
X-Gm-Gg: AZFdTZeekSV9owduhS6+8K3lQekLuTR8/qS0CYaRYiyw1E7geA6RevhwL2rYgajnpSh
	RVaILdG4yvM4twTnJ6R6dEAgUjjTm1P8g5OxI2JEsMCWRzoNzJejMxyZtQdL+cBYXRGhFwb7/hf
	0Pa6zfBhNzpR+rC1GKEL6HV1QAbiDRutftFbA3/2wN2I7ZbAKXEW0wQ66tjIYFoUFGmK4l1VuPZ
	kF2AVWRqlAq5/ZJUkfLWD4s4jUQsXknTBZfUfHltbz/C24DYaGaSr5P/bEz/pSTi8z9XCawepSN
	qa8kaTeQVSSqu9o4+NJF+u4YcsIysMCjhKBqVfKOBX3RycqK1orJOcLV+8zvV5BVUk1V5lNI8lE
	rVrpJwGTv5A5OingPppWfQ6G5Adf1LRY0Vfeo/lN6hGZJAB2375RkRT+ZpIFWt6MmQAMtIUhsLN
	mpjJsEb2qwxgBoyXYXJcDdMynErIoEdPp2YeMVNBku6q5M4ImTJpXECZ6M8OT0BXE0M8MabB7CA
	1iNooDNE5sDN3dx2TMBUpgNfVzjisiL+9DAOdE15OFBuaCS5+natNZB6qYaC+h7qINJByQT7K4V
	T+XHw3mT0dpW91Z7ChbRl7R8KxSF2FWjPSfqUWotW7wQKTkiR2Bl/AvrhDIaAf3B4y6TedZMdDO
	nue/Ghg7df6PY47rwgHSx1b7qd0+TN+dxuINt+onQJbxxwCoU/zxvz8YcMDx6/oh+onzTG87Y+7
	8AdhPD0MioTmCbwoJEJGJkhXu0/fUiOAPbxR382uSme6dhQHFnDGuD3WcFJilGwHRJHXsu/ODAX
	XJomVfjVzs=
X-Received: by 2002:a05:6372:45b3:b0:3de:8ee8:8323 with SMTP id adf61e73a8af0-42cb679ab5amr2889888637.29.1797727385820;
        Sat, 19 Dec 2026 16:43:05 -0800 (PST)
Received: from localhost (c-76-105-152-216.hsd1.or.comcast.net. [76.105.152.216])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4264993fcsm529386a12.28.2026.12.19.16.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:43:05 -0800 (PST)
From: Bruce Robertson <brucer42@gmail.com>
To: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Markus Probst <markus.probst@posteo.de>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Bruce Robertson <brucer42@gmail.com>
Subject: Re: [RFC PATCH v8 2/4] i2c: rust: implement SMBus access via IoBackend
Date: Sat, 19 Dec 2026 16:43:01 -0800
Message-ID: <20261220004301.57285-1-brucer42@gmail.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
References: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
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

On Tue, Dec 01, 2026 at 23:55:06 +0700, Muchamad Coirul Anwar wrote:
> Implement fallible SMBus byte and word access for bound I2C clients
> using the generic I/O backend infrastructure.

Back in July I offered to rebase my SMB347 charger port [1] onto this
series and report back, since unlike the AS5600 it writes. Sorry for
the delay; here is the report.

I applied patches 1/4 and 2/4 of v8 on their base (v7.4-rc4,
b6a9fa34ce41) and moved the SMB347 driver from my own SMBus helpers
to smbus_io(). Built for x86_64 with gcc, then bound against i2c-stub
in a virtme-ng guest:

 - try_read8(): the three power-supply properties (status, online,
   charge type) read back the values seeded into the stub.

 - try_update(): the config-unlock path does a read-modify-write of
   command register A. With the register seeded to 0x02, it reads
   0x82 after probe: the allow-write bit is set and the neighbouring
   bit is preserved.

So the write side works for a second driver.

The driver also needs the new Sync impl for I2cClient<Bound>: it
keeps a &I2cClient<Bound> in its driver data for the property
callbacks, and with that impl removed the build fails with E0277,
since Data must be Send.

Not covered: word access, a real adapter, and error paths (i2c-stub
does not NACK).

For patches 1/4 and 2/4:

Tested-by: Bruce Robertson <brucer42@gmail.com>

Bruce

[1] https://lore.kernel.org/all/20260708214738.25008-1-brucer42@gmail.com/
