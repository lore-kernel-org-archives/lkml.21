Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=116.50.60.190
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796317850;
	b=gLeY+RBzPbUjDt59T65IjIAGmH5mXL68KubzYEtG1LHHa0TSGm0eRLkqSPvoRyH3yT+F
	 fd5siP8+2zpHA3/EQCfRRhHVFPBG4ERxy4Ony+Emps+auLGZsCp+ef3loir6up6hQQQTc
	 qkZsE4qdVbpEQHsDtBBsjFZV9x5SD228yOS8/iXQclKApqHvRlQhjylltViz+qJejes4B
	 3lksxwIItUoeNR8mEeQOjoXICef80nmYq+wXeclIQAKwhfLSxbKuTonik+9blcGq8BeIB
	 uRmpyMB1LgrymT0ThmlzaTg6B/5YsNTuzfY8jt5K293W5NyQVTAo6SSRC2Yy/fHRREg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317850;
	h=DMARC-Filter:Received:Received:Received:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:X-MailControlDKIMCheck:X-Forcepoint-DLP-Email:
	 X-MailControl-OutInfo:X-Scanned-By:X-Mailcontrol-Refers-To:
	 DKIM-Signature;
	bh=h/KnnhhOCgeT6RC7FeBnAu9tf+y3ymXg9/JTR4+o4cc=;
	b=ELrY11FywJUyUnMu60pnGyqr0cRm7zQYPxEhqbWuvOhM69G92XagKDmVi22yhNxJ5Kjo
	 ybFEH8H5/9s4nupF8XY8g0LUgpLEuaiPyTaFrhh19VjRshSIwmp9DvVlNmAaBTrQUjWo4
	 0/jipmp3YmUKcy4vClgHZYrx7pJqJUR7ARr+AMxlqP+mkXoDv9a2tPQFWNCvOZkxUDESz
	 dJG4IxmDOs06+zgu68kfFVbkjdP/S8ZckpQaWSh5Mz4NuDRqjiMksao3GUuq8W9TxCg29
	 wS1PZdJ/yfEXucQhG4tK+VIYETNNiaRB7NpBTXd/qPt3zx5MRx9Fs0QZ7BZbF2fVUBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lycorp.co.jp;
	spf=pass smtp.mailfrom=lycorp.co.jp;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=Tt6yPppH;
	dkim=pass header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=kBl8FmyI;
	arc=fail smtp.remote-ip=116.50.60.190
Received: from cluster-r.mailcontrol.com (cluster-r.mailcontrol.com [116.50.60.190])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55692606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55692606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lycorp.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=Tt6yPppH;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=kBl8FmyI
Received: (from mailcontrol@localhost)
	by rly05r.srv.mailcontrol.com (MailControl) with ESMTP id 6B3HAefG1611997
	for linux-kernel@vger.kernel.org; Thu, 3 Dec 2026 17:10:40 GMT
Received: from rly05r.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B3HAXWt1611767
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Thu, 03 Dec 2026 17:10:40 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly05r.srv.mailcontrol.com (MailControl) id 6B3HAX9C1611763
	for linux-kernel@vger.kernel.org; Thu, 3 Dec 2026 17:10:33 GMT
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by [10.82.0.115] (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B3HAVXr1611722
	(TLS bits=256 verify=OK)
	for linux-kernel@vger.kernel.org; Thu, 03 Dec 2026 17:10:33 +0000 (UTC)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04580de55so755495ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:10:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796317831; cv=none;
        d=google.com; s=arc-20260327;
        b=XkY3rTDatzU2eR4jiGya/OlPMyPYNEP8ZUXPuaBDGBJwwWmkTIZehTHweVvGFpGBJd
         fwxK+heDAGxyBB70rc1tCcYc30jbL5l1QeMVBjBbcXZinCr79xp+L5Nqz7wchgBTyFuW
         OdbM+9smEcWi07aVQ+Y8C55nBe2dlEYWyz44wzx1U7kPEPrcarYzq1UM2dbWeFme+umJ
         P3D84jI1TJcQrR/XwTlSxA73hG5krNRO/68n0KdFc5KeoOUniTv7gFiWOi9pBmHmeNxP
         s5bAgg4Ic0gs7z+j5tP1oJd8azltcbynkjpY28rDgEpj/ieQ93a9Ej7PR3FcsnqNzZeX
         Z3cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=h/KnnhhOCgeT6RC7FeBnAu9tf+y3ymXg9/JTR4+o4cc=;
        fh=rftfPd++HxASdnaDBKvF3eKF8dsWJ+TGEF5rT/ZHgJQ=;
        b=eXQ1TS8BWdUyzwnLD/VFsPRsD4XQ7/tyYT0EUDcNEmudQ4m2VWwtKDeLWdCsCPl7lf
         QgId901a1CmtFMtKtqVBBRJeesPwdXReDxMvJ3OcDoZcloCVr9LtNeDwSONdJj99OqVn
         cHYWxAKQE/cYkadYQwoE32DxqfIEIdHeMC2ZiDNs4fJ2751GX0n9H1gtZExNugr0zLfv
         pe6COX0ArOhXEVMKbSScM3a/Ocb6kmDuIYQYMsMSSC6M+DE9RFFA7dWoTSwgVtYYznpz
         8dcEhVfLvOjBIPSpEwTpoj0ZSt2SyJgraIFduJX1dr88Mi//+++A0cOZX+zbXhRyKN1b
         0Rzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lycorp.co.jp; s=google; t=1796317831; x=1796922631; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/KnnhhOCgeT6RC7FeBnAu9tf+y3ymXg9/JTR4+o4cc=;
        b=Tt6yPppHMshVNUPS6nWT8wZDs8PrjCJE7AGwWlelLX7yjv5hy4s3xGDSoJoih9LqbQ
         vkjHVljRXAr3/DU3eLk7OQPrV1jJ1n9rBjlwl3QZXEVoANcO00ChRPLeiCYXm839xOOE
         ESEljTXkpsQNF+VLWHKM30OtH9MVdioW1PeNhTVeh2xXZMfUDl380i1OkqD07JZgz7g0
         iyN6V57VxNrLumr9I2KivcdWOrirHhekjM5uct/85k0CGIeLqt9HoXoqp1ZYIK7G6T+d
         7St2XzhnrltY4dL1nlPsqnYDgACcUrglhknz/DqJxoZ+Vv33aqcc/DxJhRi3vDqzfuZu
         HnbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317831; x=1796922631;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h/KnnhhOCgeT6RC7FeBnAu9tf+y3ymXg9/JTR4+o4cc=;
        b=K5ZgfBhMBNLLbghYGk7qUSonCyVsz2+GmIn0zAYvE4qGCEa1vUGfG4N65dQJ3Kb/4J
         98uIwwCZ4h9lUGbS3jP3V8WUhj8MrV1LQu6eMkiZazkmSJLs4VffiMS6RgoUBPLBtwbc
         7KY+IpY2vLtJCq9G+7X+mZDwm9A1jpmbiD2/xj/Dr6QAQU9Hvn+xhMBjU22RWT85UvJw
         bY6hygLpcs9g+Ln2XiiLoZynIbPJUzN1ztMmZMtGxxGbJOgFc8S/haIZ4lD+xpQih55u
         HZrOCrl6u6WdFTC69a76s15gt0w0jJC9dRc0wk0/Nhtm2f4x6P1K5fnXZcba53fnRjmv
         TMHw==
X-Forwarded-Encrypted: i=1; AL+hErEsBGQwCxThGSgQosiMfBMl40XIhHIWQYyyJtOfRM55kWrJOXZO2spbQwck1VaVxE5hrqPuRFdDrmuC4J4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3oVeTPFNz58Bev9SxBVEvMSEZwql2qbOmcKBH3skvKzrlW1eF
	GMEBb7SOpfhSRa0vdaEmDrt7TDIBBrFiOZICviisfAtA15juKhzo1Uovjwp7F+7X7x+tXpkAaZL
	bRf0P6WDUc24Wqu8GWDmhdKK6WjlmhqXIvyMZsxWzdN/Aax3g26/klmsjP0Lw13hlZoh1psti5T
	pzSK/nriefflQZRPXCVgikGk0pZHb8jrM6Fqi6O8/MgQWkSlKEO5UmaIlZbnz+7Qq/ibpkByivv
	9Skvg==
X-Gm-Gg: AZFdTZdrDrabMr9AdJSUAfNKjzzH2Qte7G+s4SpkLfwJ4+p21ZP0QLDIvBMHRXujYPG
	nDuAgA9wxkSY+MQs4UDxbeTEsBd2l9V6vt6lc1MA+au0SUP+9UT4e69Qlk/hR8mlz42LPnT7cMz
	FNGar9UKoRtUyoY1pBhNEdlp5NWYAuHBlc9a0JBWQyQO4gjHC9V0Sd4GvY4e0=
X-Received: by 2002:a17:902:cf08:b0:2f0:59dd:4d07 with SMTP id d9443c01a7336-2f059dd50f7mr440920385ad.38.1796317830865;
        Thu, 03 Dec 2026 09:10:30 -0800 (PST)
X-Received: by 2002:a17:902:cf08:b0:2f0:59dd:4d07 with SMTP id
 d9443c01a7336-2f059dd50f7mr440920185ad.38.1796317830519; Thu, 03 Dec 2026
 09:10:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
 <CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com>
In-Reply-To: <CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com>
From: Kenta Akagi <kenta.akagi@lycorp.co.jp>
Date: Fri, 4 Dec 2026 02:10:19 +0900
X-Gm-Features: Aa3M54oYHviw13guLzhjMpWWJyNWTV5kS0oT3jh0HmkWTOZHRS0l10W8XLGcWBs
Message-ID: <CAHAfc0eq5=YXpUKr5aQ-5aAUR1g+UGqfwTFn730ai33w=qKi8A@mail.gmail.com>
Subject: Re: [PATCH 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
        gerencia@idkmanager.com, mlombard@arkamax.eu, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-MailControlDKIMCheck: cGFzcyBseWNvcnAuY28uanAgW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjMxNzg0MDpGUEtleTEucHJpdjrUJCUJJBqHMb6JBNxxr/KdiuI8J7cTVk39YcgterBv2dAVfYKm4APr5evpvtaEW2sYA5z73GCt/Mvtz175F/nk+XAPoR09O8wjSo++RCATMo6DarFTZGNsIgzatAJ3N7i6bXx7tax3Dk+rDpxdZJK3paLmFT3dCkOerTKGtRRcq4AZDWI0HMPC7Tq4XFyoIzHYCDxVsNH4gcoeBB/TxnYySxgvWA9z+Mskj3fd7BGKHt/rcj8RqbnMokgIPyjELVhsYrXbKfOQWLSljxQeuatLTTp8QN+8Es+hC4Vdob99QncxAcSFc0rx/m0iyTdysqwLNgH6DPLX07/cftZnZ2fz
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 209.85.214.199
X-Mailcontrol-Refers-To: 6B3HAXWt1611767
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=mime-version:references:in-reply-to:from:date:message-id:subject:to:cc:content-type; s=fpkey82084-1; bh=h/KnnhhOCgeT6RC7FeBnAu9tf+y3ymXg9/JTR4+o4cc=; b=kBl8FmyIsHezqQZBCiKC1eDHOCtyc6HG24c92FVpe1hBUctz0hNBTRfkiAKuioLmQmJHRJ+W+YApbe9vCgPUwOJohDW+tDbys9UxxqzxnshnCq84qoAY6NYDlu+AdPZVcOzcAXunaeDSCmSuCpF/cQK6CtvHnAGU9wsfyEi8dWJcxElPLCukHqVGVnc9xGYzRPO38W5A8e+ecNExyZJVPVAwkHfMG3CuhRXzLOM5bWysPGwuOSZXxq40kleUnJamksv2adMksVcJXxs6aRABeGsmgcWeysbtZVjUsS2/U7se937UHLk63iQ98OScrz8RHulPejyl9dCNeZP8SBCtRA==

I'll resend this series as v2 to correct a malformed Fixes tag.
I'll also add a Cc: stable tag to patch 1 to avoid context mismatches
when backporting patch 2.

Thanks,
akagi
