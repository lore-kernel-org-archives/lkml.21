Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798690611;
	b=ZRsl0od3hsCRm0DfV7JsicMxjEDft3wrsBo2ZZa4EiSJ4g2Og/347lxeHAYbBD86N6b7
	 UDA9I4bZasVyPVuJGsxXWBNSENXG5kKX5y5BJ7RKqh1e8eS6NQi8BJve1JnKyybyZSpOr
	 rBoKgdoHYu0nhacmFS0lThVFm7gmP4Uqr/wPptN9h/4k6RZ5wKWlRRSzhTl60XmIt2hdX
	 38UMxaC/kArqrHYMoVxe80Y4XsVwRO+T6i7m4yempcQJyHUf4kAWfUSHfNucp3d9ZMyel
	 vVyJNI7AfoweIkzKRv0pMYsFcnnmN4zT6LCJw10HF6osPEeegntE6CgbIqfuUB2TNbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798690611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oWGZLYZ4tsEOeZDkG7AuVkvGcZinjeJsKgq76F94cZA=;
	b=lNbUhJAvtZAgPQoWVUDYYFTa9ONJtfOCyU+EfgJ8IkG88H3rIfWEoxWbMj1W8H9r5yaJ
	 XjKBveaukzGCd11BP5Zkh4QFxtPGR/id6NOPxACbl54WlLFWWOsGNRgioAtIDMTqmR+WU
	 oYC8HMJt2kyFB/B4XGLB6KVBCseyIPga9valjlFils17f97HTErnvyTC0XWZ1EI42/Kp5
	 OX9o2ZC0kOMchbg0aHCUWLob9d2wA3ytLzK+j0Gn9YanLfzzJI362DpEyDqODxUq7O9I4
	 E+u0cBAs2F6IvULpYnW5vDR5LUwWRHpV8j0V8OPqNeU399qEZpFY1I1EGmQ+XvanTnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xG+z2mlb;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2655606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2655606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xG+z2mlb
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b7839816d1so11267006c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798690610; x=1799295410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWGZLYZ4tsEOeZDkG7AuVkvGcZinjeJsKgq76F94cZA=;
        b=xG+z2mlb8fdTn4jiMfNxKzRy+gSrL/jyKn1aTTzyBvIXbQCQHi2Fc0JW62b0ueTpFn
         z4kHWQNKYDxxCXoBfdVrt/Br2G2meU5p0MNahkKFlWKGW8qIuKztOvcFq6tsJHTHsUHs
         D+j/Eyj2B0R/Wt18v/fGiVnicV9S+18LpVG1zuy0me2tJq3rxldYZskGjWx7KnLHWsQa
         mCg3xypcbPcI5S2/fexXq7m1EtLC98MsoMCBRXa+kjSMfR+oeSyLmyyuGmsa9wcXypxS
         u/lIe+yUYtPXCD0H1I3H9KF3ImaoTtBUvURneP8pPpAPblOhArraKmy2lkAQl/mpCxGF
         6t+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798690610; x=1799295410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oWGZLYZ4tsEOeZDkG7AuVkvGcZinjeJsKgq76F94cZA=;
        b=rEjftTDX/abBrXOy9kxUXApD1Ou94UczailX/UYmg0O09xyd9vnoO62n8jhjX1825t
         dNGGz3DNbZ1fGMdQ9FEy4pw5pzPADwV0T3Fh2RpKxVHBMf+1m7eZHYA91aznE+LVrEFE
         ekUy3Xm43pmWNbjghVuJOGNnZlT4cCFAEWu8dQOOJmCfiqzfHzOmrDpydwNtki4aEc+6
         nyZvWvtuBbSToGv030UkZWXUTfh4AULtgPXADPcZZKxv+0YOIs0SaCqbNuZbVHJDjpHE
         iV4pzUbBzymlKyiwsFkejy4Bmy7bI7B4xTw1jMtcR4b6qd0d1MP+d36oOM+jM1x14hZU
         20MQ==
X-Forwarded-Encrypted: i=1; AL+hErEqJ5nEHbfWV16hHoiNufIDnidIngV7DSmB+HxnhIavsckhmIDhEhED0OtWLhahF9EI9ROfcjKFLNT0184=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaM/adfcKxvDxO3QwukwtWtgpFbDlOU8xCY6F+RC7hDTH/Atsh
	ltg692vhfc3ORAkvlraWK/gegzdbTCQZAyGhcd2YQgWxBgu1KDguCuo5
X-Gm-Gg: AZFdTZeQ3w+3HZLOHMnmoJ/YYaNrJ5mvNWwK32dSgpyhMV6i7cSqsa50E6pcWgG8Ud3
	SyiC0hu1xcn3wUTUa0D8WxvL/7tBKAGdNAVMeN/C+i3xCrurLuuAjwv9GLpXYno1tzwGHTOXWeb
	BWx8m09s+EWevoAplpfRf5e2Uv8QylCL1/78jpLq+UG1xsNdiLuuL9ll48bA5sjHxRGkpjnxRuj
	oW3r2qmflOm/v5YSeFITSQqh6tIYd4q9tH5rlF83TdJQlUhf6m2wkKtai0gajJg1aseWt0XbDZc
	1JdHNvYkuORDl/PmAgvNcuauCoPyApbtfCDgtHUZEfPg7m+fvxfiVS+RTiIXzteR96vC1WsUunM
	5B7b129ZaXzUy48A8eyTfl09+C3XfMbrQn7X+o8cJvJoWyCkFqzy6iz5LAlTzpcWrugo1qHV8Yu
	YGUH23A271TGq+bDn/NIZVE2CY2AHQkR6r54GnqSgdTguHWOYovWtnqkiXwACblbehY177EFPgJ
	UywbR+IvTnn/Dt1OUgsbN9B1PukK3+A9f+LKplpzJ14Y3iAF7GfCDSgMYcN7C121VrDYz4cd9Ob
	7owKMsrkINcqsjElEPTovEfoqOhvqLdxxJou8S3lhCcMHAn+SSjJBAzCVC6Z7q3BxMQcP2TwlM+
	z8SzvljJRq6Uyy6IZ8Qod0lwInpBm1yp1kbO/oKwTINZU05Y=
X-Received: by 2002:a05:701a:cb8c:20b0:1b7:78c9:68b6 with SMTP id a92af1059eb24-1c9b8187e34mr27852753c88.12.1798690609729;
        Wed, 30 Dec 2026 20:16:49 -0800 (PST)
Received: from DESKTOP-2E8F1OB ([2804:1830:101:301:a8dc:5da:b77:82ec])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm100474818c88.3.2026.12.30.20.16.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:16:49 -0800 (PST)
From: Davy Felipe <davyfelipe34@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] hfs: release allocated blocks when extending a file fails
Date: Thu, 31 Dec 2026 01:16:28 -0300
Message-ID: <20261231041640.566-1-davyfelipe34@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <735f1c87434956eab5bde1fa3ec9d75d3a0b6c66.camel@dubeyko.com>
References: <735f1c87434956eab5bde1fa3ec9d75d3a0b6c66.camel@dubeyko.com>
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

Hi Slava,

Thank you very much for the review and for testing v2. I really
appreciate the time you spent on it and your explanations, they helped
me a lot.

Yes, I will check whether HFS+ needs the same fix. I won't be able to
do it today or on January 1st because of the New Year, but I will take
a look on Saturday or Sunday and let you know what I find.

I have also noted what you found about the hfs_file_truncate() leak.

I wish you and your family a very happy New Year!

Best regards,
Davy
