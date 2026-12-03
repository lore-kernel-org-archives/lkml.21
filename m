Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332877;
	b=UinLvYgIC+WJsDh4AaNnNU808DeaTciR3DVYwR4xX3BCOX2StEv0vKGyiSDOF1mYXM4J
	 3arNXKhJWLWgI/vmKci0XAA/k7PXjObM3xct4dqXl1UIA6SEJv7lG9opLffA/Iqk0lGgi
	 Y/rFGJBYCslptbYx63TLgeYtcgFT635nGUzEiiPw1TMcaKMW2PDttXIybJn08QI6ZN/w6
	 nxu4dS4uMwXYleFpxn0VrXG3S708o+dzKxjzO45V1CYd5L/N1fR423QOzxWYIP7MAOM78
	 N1Rsmj7dwiXt31C1T/AP56fXkZsPtBYRG038AIRwih0T/JtzRFZFjK40sJZ+4AkkzlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yFlPPqmXrhGSMNHJJNKNVVNpa2TMIRVICnNkK9QGeoo=;
	b=JMdx1zPBfaXTFujtVnun9Qt+9v0Q+1fjKEd6TXrh7sMVMZRBagghPTSicKhZaBh0J0ot
	 8Oyf43vf9q6G++idJvIw0Ij4Lc8GkAdX9GhczAiQBGn/O4Tv91X7Efy8rfa3TN+bBeYAp
	 smxGaIczPfQcQ5jiWeybNnuC1CqkLSvr6Nn2RoDbaDUqQCY3c1avneeAWLKYRSLRfyiA2
	 gdgTAyirM9vwelo7y4HLmaM3ZAwF94Ja0IjuNEJdeG0NceDlD74oYfINkoMG012F83AQ0
	 jd4IhxUu8SFh51fIu4d8H4YSoEqqwvQCiLnUfQlZhM1xKW7UbEn5dbbZJIhkBDxiEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=er4NqxMC;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A757606A335
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A757606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=er4NqxMC
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so1815975e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796332876; x=1796937676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yFlPPqmXrhGSMNHJJNKNVVNpa2TMIRVICnNkK9QGeoo=;
        b=er4NqxMCz9wkQh1GI2qmBv8/03iPcD8xxUQ8znrBS7ZYdENEr9GipEtWHfIqkOx6V6
         QYmklK4Q6qsZk1C6JjU8xQFfzRzF05okeSsowNe4qvY5bwijBJYLirWk0fYY6n3a0YQD
         fApkC4U1zhizTcOW86dw18V0jeQHrnHYT08FtlT4al0L65L3bX4majEP9E8NGVoj0wxN
         CsRxjTRruyU0+raI5qs9thLJIYBQXiiLWlx+wl8uLFdUHiN6T3BECdbgyPdl1UfxPwZH
         zZfUlBSUf6Bc8Pmo819NDPWpkwPGJ1cCq/bJ2tS0gWS8lAhWR/JnBnGJPn+axpndH+JF
         NfUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332876; x=1796937676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yFlPPqmXrhGSMNHJJNKNVVNpa2TMIRVICnNkK9QGeoo=;
        b=yY12e6LYCek6D0+gpdW4i1vUrv3m0bhZusGvWXxhamI9nBEEGQxXh/Mv9kpAY65fx/
         OtlSdMyoFJPGdvc3U8QJhKkBv/btrFAI8dcG/p/dB+7EL+aG3xUW1A0NarJerHXjgxbj
         wIFAFo2gz0WNAeosMhf4nownKagNzl7GjMTz8guv11+xgN3ldoszxsFL1CAVOF+4tmgs
         SlDh+TDwvRXmquA/DB4Dz9HAR73ibq+7CrzX8yiiNog2mL1MzjOFmkYJqe3EEirxy200
         NSWOaxR5RocAMP+MamfhTEd4EB/fdWfURhzsX4+BfnctVLW4rntnBI9eOSVmFhWrPUcx
         BCSw==
X-Forwarded-Encrypted: i=1; AL+hErHIu/dMGPyppKxIJupCmZcbu1psqjehYHLVbc5S7yfumlbOPg1dCm9SIcXRLJqfihpKG9EXjcTSkW2bSpc=@vger.kernel.org
X-Gm-Message-State: APuU4Z97grBNkY+t1rC8EXPexz2W/D0OSzZTB1XbEGxFkeXxch4civf7
	D/TYXp/1AokcA59kv4Wog2isciRQwmVpPERVpx205QcGPC1/zP0qpRLubOTFarT6
X-Gm-Gg: AZFdTZeQxPIs5/FKmXGMWhhsDdX9dI+WLiGpnk0GWW4WJ/XWufUEel9byrFnaSu37px
	rxvUKenpizBGWL+cRJYjdbLdEaOvUi76TCdb4vEHjVDN3OYYV3tKxOvR42mXjGG/oUmce7G+yll
	IreeKlYpNR8rGowOA4J6yUzvhFcka/zmQG6UMWE5Dr7UKodMb1qN3ZINE3OM55+vMDhhsUoiOtg
	IqIp22ms72J2numziPcibrno2x6+ERfDvgpAAptYG7NIqxlRXjV3wOWBkFAC9E6cj8kUoFuuOhl
	5T+B1upkAqAu8FznhPgNoyik37FhZNDB7lrJVIqVj66T1nfR/1mTfryu9da2nT0DLjT+p9KK8Rp
	Bryw8ry5U3+2wPpNHff42k3ediJlVk/aAHH/vADu8AuXCtUfdz/52qf2geyFXjcAG5F7VI64kMh
	ykyCv/cF9r4rNaUnWj0gNcNL8viPQs30I1hY3gfxApLGL0mGq4PFvNNkotbBGssQQrARu73/QR3
	0maUE/z49G7Bcyt48a08V7bRn6MyAMkWOHgKYUkIB/8aZyKPrzRGh8Zjoyl/BW4/37faPHxQNlS
	q5nYCZChJfLEQuwCpJr/8dwWLNHOJN6vymsU9wRmpMPh15af7Gr5hw==
X-Received: by 2002:a05:600c:64c9:b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bb88804d1cmr921046505e9.5.1796332875650;
        Thu, 03 Dec 2026 13:21:15 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b6dccsm4177535e9.2.2026.12.03.13.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:21:15 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: tsbogend@alpha.franken.de
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] MIPS: OCTEON: size PKO_REG_QUEUE_MODE from the fixed queue map
Date: Thu,  3 Dec 2026 21:21:14 +0000
Message-ID: <20261203212114.42640-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202131515.3630964-2-orgads@gmail.com>
References: <20261202131515.3630964-2-orgads@gmail.com>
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

sashiko's review asked for a Fixes tag on this patch. The count has
been read before the interfaces are probed since the driver was added:

Fixes: 80ff0fd3ab64 ("Staging: Add octeon-ethernet driver files.")

I can send a v3 with it if that is easier.

Orgad
