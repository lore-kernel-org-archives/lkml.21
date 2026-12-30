Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798656854;
	b=CU1xKRnpJL2FIQ4b2eiH8Q/7NDouLrxpqhPyxS5DMiv2hx7sCE8Yu0sPzdTxZhYzqsMR
	 oWhBj8aAHr5lLTglCs6HHGKBSGftCkFzW+PIAFLDYYFpugrWScqcqV4qx5TZM8k4EcX5b
	 OayvCCFrXdrCPMVGwOmfJF984YEIRHjVw3vR8WlkqVTes31gP0gbDzyBGiCRwid/m3uNP
	 DLgAZXRCehCAYin0ijtR5AGOgyQmH3w88D8PGbWU7wagxwydCETR6MGIYx3SSbZSMhszP
	 rMRKRFglASbOekywd9cLpZwB5dH6gN7N/zw5rXRKjVs+pMJYNiDqwsFYqWKJMrpHqPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HhhkgqGzS/ZfBsJl1YQHpxHZNL5HI34eMmnIpc0c4Vg=;
	b=uUVl07FLAqfy+TwpEy2fTgkZfkCX4X7izvb6oY2MEvve/+Js3971vxIknb5211w1mvCI
	 i46kPDLvStKRt4Y+ih8c2gIQey12xY8PZR7OZqUbyn5MpjCub5uioOSpZVfqVoh0Sl0wL
	 89OShjYHroKoV2xC8AdT29aY/WHqzBZ1ivWW9GWUA/VwDhE7XKmeb3/3bIbF6kreri67L
	 c//lp6lv9z1nJ/9wW9MwcrgROEShSxT65x2qEocIEx7U6sHksgB5g3lhDEuTI1uljFluT
	 4iSvlcO2JAWJ0kUYK8oKVfrugn3kVCs0wkOBnXYIWReoC5Zcdohd7EY+C6i4l907G+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nD1RalZG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCDF606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BCDF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nD1RalZG
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6de557d8b86so3302500a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798656853; cv=none;
        d=google.com; s=arc-20260327;
        b=iTa699zw1E+VThD0/3JrRxnjIRPYh5cHdHL9gM6CLo3vUEG3Im/XbLUvaYZ9QcIXea
         nG0XflQ5u2Pd5N3ZHcjxqh7IVtfeT5vYdBG6Ol2RerkpdHVfMzBSwhOyJqt5kFaHKrNE
         q613ZoWEPhav1ctwQMSSXNf0j/XWccRSVBy+1T854IJdFRvWGkwmSPajj6Xj2WVqzN5h
         ffJjeyxGa20/D3eO1B03Iho5Kjh52xXo+ieTqKkSBuhlIBJ17sfHIfI6EOXhuoJugJ8+
         HPGThyq6v31x7gBicbwkk+PPJ0miEQJMEDlgFnq5PmU6zGOgRQdKGEFHZ4yIjKE1KHui
         Ylzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HhhkgqGzS/ZfBsJl1YQHpxHZNL5HI34eMmnIpc0c4Vg=;
        fh=6DZU6VK5cA9ROYQBd8C5nwByDFbrB44t0iu3dbmdbxQ=;
        b=ceF0k21TaolnGwOTbgz/koV+wqGViTmic07VmXxBwocbp9PQZKc1KzwlR9/fuPjog0
         zPPS3kyKaA6rWmydATvncOlntya0EwtahNwJqrobyuMFTo8/dn+MB6FMmj++2w/dS6hU
         mPDh2MsJ/ckpcQh8+xTBasqJKmbh6h9lBr9yjrSO7R7wga1fCFLobJexA1hl5oDf5kuc
         6IjiKNYN6WjzrxFlofp1AHy3kRaFffk1n9J3CLWDy4VSuTvuy72sL61PzG+Do1M5rkfN
         l7hVkeRep09tfp6pf047Gr62xob9k0pt+2fyVlNB9ucE1rkatEVSAkEFulCofdFJ24gE
         c5kQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656853; x=1799261653; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HhhkgqGzS/ZfBsJl1YQHpxHZNL5HI34eMmnIpc0c4Vg=;
        b=nD1RalZGsNyMyTdL6KkgP6UtRaFRb2nb4QxkTsNcIrCKGQB4VIggSrg1Ry3Kj9Nb77
         nI4Qhj38LQrnBjTwlWmpEF7b6ahyf6I/za99A0V0S06VuRuzkgFWrRoIBBrOHJKEIp0S
         hAsOokWSt/WwN6l7CyObUipxfeqo/zTdU8VLfdyQFOcNKBvRQqiFiU3RzDCGMG45sNqD
         eMa1glzEhyzqKnRBKkznP16UDT9AUaQ4QvoWLqktLhuxpsnDy1FVqxBm8hrwX+fYoGjB
         ewoDsg5Us7Hz5Wy+JgpMKkVMYBrrt/IysO33Hc8Jr5WdTRFc0VNJDsAedddNkekWKEin
         pD1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656853; x=1799261653;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HhhkgqGzS/ZfBsJl1YQHpxHZNL5HI34eMmnIpc0c4Vg=;
        b=cgjMfRW8g1DZiVKT5i00md8zB50VHLQc1JhU4jk72ih9nCpfUApg749l5XpYcu8pKk
         Q+REfvNyIiWc4SM+yN/45Wchf7iQcP4cchjk5W1XgDkkJSh84dCkN2yFhsel4QZRPv2f
         FXP0ucT0v6SnTZiBfcMe5IG8xN84wNrTg0u6mnxXU9RSF6FIK4GZ/0imji3fYpHwuyg6
         ezbJYX84GbfuC3SIyyxVJEX/ouJqS8k0KWUQnyIAlTn0CnkGLzuHGN5FINohfRJwjsk7
         dBp16Fsflpi3jw8eEYjX2Lbfv9/gw8MeKmmgKTs88dWezxGKld1cskEZKDTLHi7QSZei
         eWfg==
X-Forwarded-Encrypted: i=1; AL+hErGBOrkJ/yyJrqazxFB4JFaLFdYiPvmS8qBqfslmENOW+yEUab2cHyt8uat00/0xVdU6vubkCgGX0++j+cI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTWIbOoftUh9onY125V16XUNqtH3v++U/qCwKl7jgCemMzbHRw
	D1kb6/fQF4Bf+KMwM3nkfoKhGtKR27oCjHVFmklCDAtdePuFXiEQPgr8tpEF9+V34E2rhFcpgsn
	wlfybrHUxYLFAGUF0J6Fn0bCvBLFfC2k=
X-Gm-Gg: AZFdTZcmTc39LbBJ3A0GuMFHvn6kCIuTG7p4YuboChSWwP3OsARWfbeeIIRJ5O8n4uI
	pqrm6+8PKxW5x8gy1DLpobNNm3EFh8siNaxmOJj+cEZVw0yJHkhFBTpUZuCb7M65aRaFMITjXk0
	jwed/KE3duJ0fasy9BP3NLTNE+nqaJ4Yom6/hHVmKnL5+Gn8pmxonOfYxu0bdr0+4FKTltY+ZJh
	75N7artQGac/kyP6JeofZhmPPojnSQPXKHhkdGYWZUFYDVsY1gUzcydXDpVe6HNZ3OX9lad5ejT
	VEgXqd6xiWPd4Q8n1kS4/gtCh2wDNH+WhScfKJXrvPSrCpOQZrFWo0RCg17wBMKc9jcTd405xKk
	lhC0ixYFSI3ahuRMW8T6r7FhpkfJthzKbkYJi+J4nt1cM/ZMsxcneNgaYCB/MPypUSVV9LtZAwU
	cMaUZgN1GpsoOD5PyYYakk+MXlJSKdfWEkYs+kDPtf7g==
X-Received: by 2002:a05:6402:4145:b0:6ba:4ca9:86b7 with SMTP id
 4fb4d7f45d1cf-6d2ffabd41cmr14288454a12.21.1798656852861; Wed, 30 Dec 2026
 10:54:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <d6a540a3-1b5b-9f93-d77c-592cf18d3033@linux.intel.com>
 <20261230175347.19935-1-me@ciderboi.xyz> <20261230175347.19935-7-me@ciderboi.xyz>
In-Reply-To: <20261230175347.19935-7-me@ciderboi.xyz>
From: Muhammad Bilal <meatuni001@gmail.com>
Date: Wed, 30 Dec 2026 23:54:01 +0500
X-Gm-Features: Aa3M54oTbNPdYPf_hzDhUdZo2iPEOM_PmlaxtigNgu3S_E_jOb5v_G4Nrj65qCU
Message-ID: <CADqcGBm6rBTPZ-8xh_1-E2idSB4Ue6-uY_rA0gCBhaE5nsdXWQ@mail.gmail.com>
Subject: Re: [PATCH v10 6/7] platform/x86: hp-bioscfg: Tolerate string in
 password size element
To: me@ciderboi.xyz
Cc: jorge.lopez2@hp.com, hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Why drop the string? Firmware says utf-16 but encodings ends up empty.
Can it be stored as the only encoding?
