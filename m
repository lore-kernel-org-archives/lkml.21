Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797077049;
	b=UI+w904KFx9cfYcVpeUHmoIg8SfqxTnacxJwx2MHY6SyZaXONNirjTuLQqkJJF3u/S9Q
	 10eOtvuxh5dOQqO0TiBgnGL4Aj7cUVh9oCv0qK4iNCZAHZEPagDzMoPMagW51ZK+uQzRc
	 2/GJSJwRIhfcOF1BeA/G5CfOVvHLvoYsnVWcILx8iqeJdoWuuKjdJBbDX3ujBXkgur/Mz
	 B4wbuv2917wtMjjwChIJybfkwT78ZIT6N73TAAx7t4tWNCL3uriRYFFNM5BCLqZVWPXWm
	 /edBC7RPSVf0Du+NZx+20GGZun3CgNl0AMIGBvyGpUtdxhHQKtITzvb2aSjfjsHDK/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9/JBfkkAHuHas2CenBbcLr4A9m85Op5f5X5xft3Uzao=;
	b=uTyEKEqxPJLBE9yYNQ/KhctNf/T9TG0HXk0SLm8iz6+OA0Vcv2hsjxV5AacbN3gKgSLf
	 HhCpXxcuPQiaXcyeDMoRBX7KadlDhtZWQfnsQgM1tIiq7EnlHCOmmsRaJn/L94twN9N8b
	 jDirwv2aQgSlckS+/EIfBJu+SVfNayII0Lu+LgPTmZtywD2R5TlBbgK+8QASOfWhS2S3Z
	 fQwCLBnBQbDCFWsHXbAIZDwnEWCdW9vUSMNwXNlDHepRsCRiJd5II0jzEmWxqny1AU6Pd
	 mkFaktqfCMsNdXx49E1bt8RMHpAQ1C73s9SaAXDBLV1sNMOSPBIfQOO6uGwMjV6dFag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CO1kM1LH;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7486606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7486606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CO1kM1LH
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f4b1592265so606935ad.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797077048; x=1797681848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/JBfkkAHuHas2CenBbcLr4A9m85Op5f5X5xft3Uzao=;
        b=CO1kM1LHSFjxL1jgQU6x9b/ZSpJQHTK/qswSkapUkR5DZ/KNohEz5cp8ZKdfPyFTip
         uQCJknBi+j3KVtWixFEHrf7T4BfPJdzT9ZZqMXbdi3kY0dhqSPla9xV3qwT4QFdCgsa7
         wo0AKHqYtynWJF7bO56mfy2L38HtloGP7T1Cl4frpnS5WiwrgavhZhtYcl7CITtnCok7
         iYmB6UauokcI/MZ40e53wK8SaAYYEFYeXEu4Jhe9U6hov/6MfiERTG2/HsjJoUh5sveb
         2La/YjvEXS2aNBlXd9HSB//Tv1aCowW2+h7v6nVTISO77UFDJkrbMTPRNC+O7KZltpw4
         kJrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797077048; x=1797681848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9/JBfkkAHuHas2CenBbcLr4A9m85Op5f5X5xft3Uzao=;
        b=AEVJXQU+n1BqWOkUo+bTMexcs9KkqYYXj2zwYoIt5DtpeszDUD8gk9f5SkkIKuJkIr
         ZBmxX+f84rzn8ll7X7L9Ul6MP0wHIe8YpSPMBEWb8p44gSTAq6stCY526cLhDyHVbuyE
         rO6eaWVg8ToWtCv3sUTEZnN9o7Zp/ILq8UzTdOPC2Qw4jhshI/6Y4JSWyIJonhwCzuRF
         woUdV91d4+ugKK5vjY5jZ1vUzYu5SKxE11EuP/Nfv1qdmVEM0Qqsj+EnBbC52+QCdsc7
         hv9O4I7SO9ogQZuCYYdIpTV4Wj6JGYTSctc9HpkbkQZy3GCAxhF6fAv48IzVmutPXvaG
         Bg7Q==
X-Forwarded-Encrypted: i=1; AL+hErFp4UjQ3+4d4K00ruZvSU8KGiUlz7c2qF5X56TxxCMyeSLHAUugRXhd5oaY6FjkBQKCJQXNkdQaQBvnVO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXYH7DK7/44xzvPoiGpALtjA6Ij794n3Pk/f2Utd+YTX9yojnq
	iApkMoIUHpeAe4tcQnEEwUvV+rVijLYWs925EgLBrfRG0nTYGP2J8fR1oP7t+g==
X-Gm-Gg: AZFdTZerR/11tn0d2Eu0w+BqjyBLwbjKcfUqu0PUtTW4/Wa5Lr/jCyEXYK2sPnSvWlo
	7GZwsWUSSqKLkhToyi8fxcTW1nREkLKCBR4aJMeV+ElHO2KDOJS+hLkWEbh1kYXEpfir8oDA6TK
	2IBUe3mN+fITrgQSHAfLUQ5LaLiKnx/p3GBO53xT7rp0sdIccgypZGZzMbTIivOdIKOGA5pKZ06
	MUdXzp4exwJ8Kql4w/qKwmFQgfdfNwt/UEyhDb4RD+Gt1rezfwYVL+q1DIA6wjh60yiMf/f6Q6Z
	X6j8yXMvbMi2rIfY//+2i34Dlka3Zx4Kgm8hzTki8qzkKmbgC3fVKlY40M+tf4urIJXPvizcRqG
	XmWsnj9hDytDRrdleeCh4I6oqIvH2P2vjrxqkhylAAaVzYWkGd0q4FTiZ5pEiw5D1f8uSEy/iR8
	rvytb4QUcIAf2ekMNio4H4k8r05j3E1y/Gy+dZKY+pkndGEVcWHLVk6QvmAnC1SMUZsBD0jwti0
	egsYqkucyGNdvsG+6yn7dl7eMFB8hdfBPt/S5sg2ZeNYBg6RazUEB9Lhbq241S4P216tOWPE7z0
	U4Cowtlo3Ovh4lmpavhj/PNQMhYraLdfMPs1OERLCfEnvJKa0KMiLf126ZgWrDTcems=
X-Received: by 2002:a17:903:160c:b0:2e9:5c55:c472 with SMTP id d9443c01a7336-2f49f558fc0mr10958635ad.42.1797077048040;
        Sat, 12 Dec 2026 04:04:08 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71b69sm1902125ad.47.2026.12.12.04.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:04:06 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: svechnikovstanislav8@gmail.com
Cc: almaz.alexandrovich@paragon-software.com,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhanxusheng@xiaomi.com,
	Jonathan Pitre <jakeld@gmail.com>
Subject: Re: [PATCH] fs/ntfs3: accept $BadClus:$Bad one cluster past volume end
Date: Sat, 12 Dec 2026 20:04:01 +0800
Message-ID: <20261212120401.2070230-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210195757.9654-1-svechnikovstanislav8@gmail.com>
References: <20261210195757.9654-1-svechnikovstanislav8@gmail.com>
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

Hi Stanislav,

On Thu, Dec 10, 2026 at 10:57:57PM +0300, Svechnikov Stanislav wrote:
> Allow the one-cluster overshoot for the $BadClus:$Bad stream only.  All
> other attributes keep the strict volume boundary checks.

Jonathan Pitre reported this in [1], and I sent a fix in [2] that
relaxes the bound for all attributes.  Yours is narrower, so I would
rather see it applied than mine.  A v2 could carry:

Reported-by: Jonathan Pitre <jakeld@gmail.com>
Closes: https://lore.kernel.org/all/CADjMKxV2F-vgD6kVoo58j83p9Cc-xn1U_L6T7V5Y+FNNHaGUNQ@mail.gmail.com/

Tested on 6ad211033e3e with 64K-cluster images of 4095 whole clusters
and $Bad forged in $MFT and $MFTMirr:

  $Bad covers      before     after
  4095 clusters    mounts     mounts
  4096 clusters    -EINVAL    mounts, write and remount work
  4097 clusters    -EINVAL    -EINVAL

Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

[1] https://lore.kernel.org/all/CADjMKxV2F-vgD6kVoo58j83p9Cc-xn1U_L6T7V5Y+FNNHaGUNQ@mail.gmail.com/
[2] https://lore.kernel.org/all/20261119070319.3803611-1-zhanxusheng1024@gmail.com/

Thanks,
Zhan Xusheng
