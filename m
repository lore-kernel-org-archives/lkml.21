Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439420;
	b=5fog1OVE8zh7O82yx++C26wVzg8VtIPUXTdLtM3K0WCnnK/B48wZqxdlgwv9ARQ7ZxAa
	 ehfE7gHRZuZPBF6NxesPaTYyiszw11tV2XyuGQ3di+qFfINNntefJQktMVVFSAzJz1kTv
	 vMBPfWVyluT1BZXDVEhSKW1GzfRILGxsencryvWjVQSEj2JhH8Per/NWi+ADK1Ob1dA5k
	 76gktt6kQcKhkvpSLx07f3qSrKQF2pKSgt/ng4pYgNELlGyXynK7Up0LAzC08vUNSSUFc
	 lSHBb/GTA1M8z9h69Mue4FM7ZozC3twzoAm7y7uKPkmErkgCDQnzmRmSywuvZ/bCTgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oH3biAPCyjkQ/T5r17mCA417muDX9CDrVXOkDyqtnUA=;
	b=D/orVbYidYHr/YHa8A0tZ5BaBWUsXi9D5qXy4Ku9Kqzc+F4u9Tvyo0qWa6+u+dTXRRmN
	 X7xIhcZipAg5QBUHjN5u1N9PRMmEFRvBEs7Kp8PEr0RdSifZgnQc1VRS9EJDae02sCf7E
	 BnzBqNzXaqe8mSiTtOcDZksSLVaVLC/yLSq5fZj5tlTWeEv0XIWhCsiDdnF2PF7cxyQIq
	 7laNixqc6qLDqr+8BPIjImEXaSknO3JFioe8s8mvPYJc3goxJjzGbKuxujhRV5POpmneO
	 teXX4OZjgqmM8zDMRWqhy+nP9TIqjZOkoU0SNH3dMmParXwMAzEzEiKLTNh4iVWCeng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u06gAQbW;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA07660A261C
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA07660A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u06gAQbW
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso1894966a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798439419; x=1799044219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oH3biAPCyjkQ/T5r17mCA417muDX9CDrVXOkDyqtnUA=;
        b=u06gAQbWsM+XtCH63/dgqeTWTAYw/b4nh4PLfOiBjoWqkL2aNmsBQ6dpGergGf12Qa
         VinAV0TnWaHO+I2evxmoEx9tJVcOjHQgeSZMZ/SrLqktfJVZTrudqYOXZqgW69HY4VmF
         xgvENV4RW3LXD3aV4ba0vS0u4FZsp6FhWyGLZURGgGaazEamLftSCBQ+ttDQJT1srUq5
         5esCPwlYm1uDyogqpEEUm+vvJTM1WNn9SqUxP60Nc64aMOvjKuooVpWeoQmB+ypXPVIB
         EakFo4bJ9Hb8czs+aswmZ4OcwC7ldEbFClFRxZ7WXLRtDJnVujWf4GJjCgMbQxd8QERj
         6yUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798439419; x=1799044219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oH3biAPCyjkQ/T5r17mCA417muDX9CDrVXOkDyqtnUA=;
        b=EOUAGdinvHYoHC2eZX0Wlp3dP2vNMaNTrplYIjhkHEPMkXbjVeWTiRbWP0JVqohV2K
         n/RdiIZA1fnhP1jm62aWbSJEsAt00SKsqsueFe+iPQ9bRBKi6mBbTfqTcA86IfIq1W6x
         rr8LHU4b422EknAw44X+0k3bWwrYUEuxUpXe44yhbuV5zBjfD1sCXMqdysqrPdJxHsnu
         +Z3BJCi0YD0c5XT5897E3j4k9JsyXC2Z2p1eT/pV2WUB1KMuZUip7I1QKI/wUDnllT+U
         qJnvAe+hbWLIyP6X/gD3JjnNQlCyTwwChqQzULk+q92tsRdVTVck3B63s2H2mirY62Qg
         xsOg==
X-Forwarded-Encrypted: i=1; AL+hErGlyJ3QPfWlQ99t/Ya8koTG3s+1ehirYUWvMXZfZOcix6ZVAZShoY94855Jowa1m9dfjVxAAOlaiI94eM8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcLXOgHuSyhZTdaA9Tqkn/cIJ2g01LM0CxMdJ6SZ/b8AGkq0h2
	lmVXH1qlThJ8Vp5/INPzpFF/FeEPLft6xY3u8ZoyAygHYckjhoX/sY3WBnVd
X-Gm-Gg: AZFdTZfiV88Ua+IMFsZLxN2kHgpff9EqBFZK3YKjTm4JZAr+6NIP8vYb2feOO7XPa3Q
	lCYMiXokraI7AauDqdkTwy+GfDAOtwDdATe1fEqdskp1KwJKcO5abiGbkEQwJFZQo8IPUc2vloF
	jRrLtpVaY3BFB7pwzZVuOUvJxyK4reeW5g8V6zMOAf9EKxrJZdn4iNxsjcCrCFzS6HrkDUnh0lt
	OB9ZfPi8ZEkJBVulmCA1JJQ6e1a/nMENkMg9OWMlnMKrJNR8Xn6uikKdYcy7WYmp97qcaJND4fE
	VXV7GQGWLoTfcGOhQgFzJ5kVrOBF3UsMJKbSzuzga75IbyIPdhY/PNuUL5fXJ6KS9MLBkQ+IGXB
	PYztJwzuzzYq1bpXlCnvsU/z3SD2xEuhjjotefHKiXLwrpjA9JbQl99vPee6Oew8ScMVmRWZgaZ
	3/Rn9nAI8rqbFNWoMS2erFfI32dMhJvJNVIaQUZLivgdLVBcGaDLn0BHUHW9QJnBOS0wmTGc3mE
	SkxPuZ5GgA1D5EvntakRdLzAD2eBZ4VpCPZhdVKmL+j2It0DAjGFC+zorZOBrPFtDaNOyNXewmh
	9ejIai4WaL4wkdmLaupvcpqAWPsXzEWhIGAnWkNeSE1UjiFwlAy5uQh1n5B7Mt21LZ9lAXgxVJY
	VUQbp0FVk9rPa
X-Received: by 2002:a17:90b:51c3:b0:3bb:9904:9a5a with SMTP id 98e67ed59e1d1-3bbbaf8ed88mr14547474a91.4.1798439418998;
        Sun, 27 Dec 2026 22:30:18 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm40459746a91.14.2026.12.27.22.30.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:30:18 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: akpm@linux-foundation.org
Cc: willy@infradead.org,
	nickolai@csail.mit.edu,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xarray: clear the parent slot before freeing the node
Date: Mon, 28 Dec 2026 15:30:13 +0900
Message-ID: <20261228063013.1878730-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228060024.1838944-1-malhyuk97@gmail.com>
References: <20261228060024.1838944-1-malhyuk97@gmail.com>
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

Hi Andrew,

Thank you for writing the test and for the detailed testing on 2/2.

I read the test in 1/2 and ran it on a79543c10b20 (gcc, with the ASAN
and UBSAN flags of the suite). I added one printf for the counter:

  without the fix:     2 linked frees, check_free_unlinked() fails
  leaf half only:      1, fails
  root half only:      1, fails
  with the fix:        0, all tests pass (SHIFT=3 and SHIFT=6)

For 1/2 and 2/2:

Tested-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>

Thanks,
JongHyuk
