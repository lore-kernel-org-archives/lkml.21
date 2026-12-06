Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591047;
	b=VXNNlrjqXT06GBF0uNSN9AQDKpusgLsCchcC0DLvf4J8F0pz5OFVoW6hoTfko9QMIANA
	 m7sI83DZ0mYYB94QlFeMoq2yLaemG2AX3C90vJ1A6HrDbhWoGa1Iyyxv03/dOf4lwdw4Y
	 b2EHjaFi13xD7p9uvY/d/TB8G2Rxktpw7F91f62rAvj5BVxD3shJvwngueRNBBTbR9YaG
	 7aApxohRo7N0T3L996iD9vILG0giYP12kmTWOOgHIaUQqUia68hzIXCjlhDTKCut79bRs
	 AJUR11TbKLULGhVOSNNzaRipt0E/TQl34QMmV+UShEIU/KsRVdFWDZcQFpDmG/8JSlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=7Vw8z15TqqqB+dCBGf/31LR5NJJrwCkEzwj9v+/urDc=;
	b=s9hbSR0joL6/u8/XxotFVU8afaD8ECFCmiwWWPRgtqDBIX/1UVaJrQZeZnqgmcZUy42x
	 HTbskT+tBaMdrN0yA5byBgliQUp5x8pqitvV7ESI20FiqcO/1h7HwUS4LzwdvNAkTQB27
	 9+ACE9sEvYCIsjytd0vsXp/3Ld3shmdKr1mDXv4JHcjx5GWSgqB0nqblvpRONamErB3vg
	 y8k9cBLPhQUpcnvW520ADsmotaSt3yZ1bGRI0u7lv8xVHLTOXt4Ee+G46pBalC8wRXj6/
	 Jh4BJ2gwkM24LxjemMJSVS8Hs57PCWQsC05cZ8IXhYoM9K6ZEvhZ+Jr+fLxVM/6Mv1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ww0mh0Cc;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A0C606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A0C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ww0mh0Cc
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1835976f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796591046; x=1797195846; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7Vw8z15TqqqB+dCBGf/31LR5NJJrwCkEzwj9v+/urDc=;
        b=Ww0mh0Ccwftr4qxr2EmZZxv0V2bisryGlor4xCerc53L7Opfzj91mCX7Fhq/SiKW2D
         +D4Iicx2Tkaa+ZJh/MJ6Toj96CkhQv4UV1NC+ypqCeJ4Szs+9p+kl5oNRH70pVIgLSi6
         OfjOoIOX+kkdppvqamY1ILx3470vYZi6wrbrch83pWgY/mRZ64Rm3Br0MljKVxlvUAST
         yFEqXFsOkIlrEdjALW5biDVBigJarLgR4VLoB0RxqbC+DGx6GOKaFOdHy5+Mix5NtEbx
         qS+/HuaYxWIjIO0LJqa2RrDBHGIaxFQf9XsDAS+zoSjGx3YRcdyopjmCR9VM3zHwdnK+
         DBxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796591046; x=1797195846;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Vw8z15TqqqB+dCBGf/31LR5NJJrwCkEzwj9v+/urDc=;
        b=ZdG47gomn7i4CptDyL6Fewd3iYFlrB+jHrOwvvTUfaV0cUesPjNNJ/vpd8EZGYiRUx
         O8z8r+1U/nqcxVjTpLJicub4oHvJRXADDPoeup1hrI3onPWHACrYf6FXYvWA19+/Rz8a
         jMigiCKSkIjBIWE600MvVJ2S3I3eLNuAxbXS5vikTObJpBT5SFlTG3j6rShlppJ2k5S+
         330DrnywHKIK66S80rOeCz+NsP2QVcGHPgryqqYslDfH1HkRLcL0fPUBaBADWIAWajBF
         xvjvMnSUaxFle8Rg+iXOyPA5HlmCoysRWrfTUd5d0l83Qb5ilD4N4Hq8Lmb7gdy+otZv
         sacg==
X-Forwarded-Encrypted: i=1; AL+hErF0EGqUv18rE7W5yNVCwBNW4S0FeSCq/QYOUmxV6y6hZY2JvnZEjQzB8C9sC5sDF4ZgI/iXNdTafEmwr0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgZ8XWEo6LkNKdqoVqET+PhJhrCWTT108SMtSn+ycQDlOruee+
	hwNys8Fq1cL8rCd/RxbxJd6OjnR5Z6CqzIrOR9qfWVT9r4lL/JNeUHLk
X-Gm-Gg: AZFdTZchWrJDmbG9/DUmOLl2SQV+uNAugka8pMzTKl6UmCmJw+52tLmp5CWsPW+4iTw
	LQkTuylX1pKtTgUmx2Ynj6lUhHiJeGab80cEHrT5xFD99qHeeTK8uPb0YfZlmsyqB2L3KxzbVCm
	LMgWFcTIL48Y8uHH57dLqQIXlP7BuncFFTm5Z7furbmdgJujv/uUN4BNkRVmsahcuMXdxirkG61
	J0wJUm26aSMqo1ybNnQ5A3S9Uesd0OZr3GuPmbhB5N+8Jc2cYh7/mCj0eIP58IZ8wDzeYxIvDTs
	kSUs5ZLlUNno6Q/keAPUT7/tvPHenvVwbde7UOHLZ/v2HRoKrCB5SsNlp+jCLHK7XZyx96bPGoS
	CyPzK6DgviG4qICTuH8SjaGCou5x1hRHQbgqRCuLt3yDl9ZQ30tUzE3GrBpdvLbo+k51cIOxPvg
	ic74MDFOrXpo4caBufkazIgdUH4pB070rzWZvjRVuTruxQE45tyVUHfcBP2ELPeYgNQAC+zifXg
	YqrJe8gzV3JIt1d2lr60nVtCekOWQ9S5DR9tUKnp+EgUn4PRmqZG5alBVUWdrwoK2yFCJg1FkA2
	/EqHyko1diZPxeXFwMqNQDrY7fLCu2AttrcX5uRN/+aXgbrc+XJ/inlXRImtVLo+lSEzJ9SxR5P
	IuVJSi4u2RphLGafowoAOdPE=
X-Received: by 2002:a05:6000:2992:20b0:4bb:c87d:62bd with SMTP id ffacd0b85a97d-4cf4b1a5121mr18942797f8f.23.1796591045475;
        Sun, 06 Dec 2026 13:04:05 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm20222078f8f.47.2026.12.06.13.04.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:04:05 -0800 (PST)
Message-ID: <d2fa8e2b26271a41d8540ec44393bfe1d1187edc.camel@gmail.com>
Subject: Re: [PATCH] Bluetooth: L2CAP: Accept LE Flow Control Credit with
 identifier 0
From: Andrea Mastellone <artu72@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz
	 <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	cochcoder@proton.me
Date: Sun, 06 Dec 2026 22:04:03 +0100
In-Reply-To: <20261206-l2cap-le-credits-ident0-v1-1-d63fb9b98ee0@gmail.com>
References: <20261206-l2cap-le-credits-ident0-v1-1-d63fb9b98ee0@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Note for reviewers: Kyle Pepper (Cc) proposed a similar change as an
RFC, "Bluetooth: L2CAP: tolerate zero-ident LE credit indications" (v4-
v9, last at
https://lore.kernel.org/linux-bluetooth/20261112023025.187702-2-cochcoder@p=
roton.me/
), based on captures from Nucleus 8 processors. It was dropped from v10
of his series without hardware testing. This patch is the same fix,
tested on hardware with a Nucleus 7 and a Nucleus 8 (traces in the
commit message). Kyle, if you prefer the restrictions of your version
(LE_FLOWCTL mode only, non-zero credits), I am happy to send a v2 with
them, or with your Co-developed-by.

This is also the receive-side counterpart of "Bluetooth: L2CAP: Use a
reserved ident for L2CAP_LE_CREDITS", which stopped Linux from sending
credits with identifier 0 for the same reason.

Andrea
