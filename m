Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598989;
	b=ryIlhGE8QxS+rCmAlVEA0hCHw15gBmp428/KzLfTYJO7aT/Q6V8IXSDefST7Bpkr7j+K
	 tZPIQlMQrsUiBGgXh1A3nYwchJ3rv3Ktr6sGyGkR5sjqIK/Hmh0vZpzOVLIJnadfyKPrW
	 qYZxD13V0mrOEPNW3WTlaGrLvoNwdTvbHsN5N5OhYklv8diwPf0mto+5PDsnhrhyYUp34
	 xAtT6ZhE2rhGvz96ngDlcff0M9+EUK0qKpkYdL9Q+FCva3FKGsCV9VfJLfV2RNF174R18
	 NvARmtQYZZ3AdrLuhq4rsMtP2Dq8xO4AohmXjes7QwAZUA5m9M5VwjRTgHbGcCbYtdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T/QSI4wMLGBCaUMghkcU0RCMf3YZXzDAvyJWuOKZ5aQ=;
	b=WL4ZDq2bhykidKUFLnixiz3R3JwzLW4x15Cf1cssju3kVWuY102pso7g4pzNuk8z1BFn
	 d+umABcx+xuFEbRwC/jX8VpR5XpeJWRCLO5MpS/aqUSw9s9mU+kr1ZPM55k/rNV5qtitQ
	 9ckC/eEYYTWyHqB7SPIx8ErGsaPraKpYs21nfto5ibNR8vZ2RII2ylq4v2cAywnX4ozyV
	 5rTCGFG5g0Sh59i9ZpcwWXyqXMgf/FqclBuy/bFDzviSsrsPdU/Re/kXD7HPGvQeYgQ0c
	 rf540tdXT/EToLCDFOTdahZqJHAi+IopKIEOB1Nq28I4Nyf1oMR/18wfwHtMQohi0Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ek4v4nN2;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B55606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B55606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ek4v4nN2
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb606491faso15461915e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796598987; x=1797203787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T/QSI4wMLGBCaUMghkcU0RCMf3YZXzDAvyJWuOKZ5aQ=;
        b=Ek4v4nN2RKgjjcxb6YC3IwvyXve7U3Mt95vwLl+9CSaciMlO8lYIIWVGezC7UhCyF9
         PNjNILfyBPMJLosbdx5j13OhDK42yDLSgTboKipKKEOB92wZ5tGM2RJm4CYLgjvYTHce
         58SUvJKLP88rK/uPJ/v7eWej9cZNjTJjJjz9BcWD8Gg+262FnqMFQEBQt50LSxmn6ct8
         Fo/Hgbtqf6D1PRUUM2CBUu/Uklqhdt6wj39heVv/pqQMnT+1VVOPllp/aLtc1eGSgHNG
         Jx1b+6Ct31Yuuvao3G6KzFp2IjOHhEEM8nadZmk7I/tSeJ6uy2Kwi7AiujGKfYgBqlgu
         YBPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598987; x=1797203787;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T/QSI4wMLGBCaUMghkcU0RCMf3YZXzDAvyJWuOKZ5aQ=;
        b=z4q6xZXancUofRc6qtUWIeAScAB/gNhr9wFRvY9dm8wbadB0uVA5VuDwax50qujL7L
         Hjkn4z0e03PQuPPB7TEKrd0RFL11BluLMqmYH6PW1sP1iN8vzDsZoCKrs+7OuDSEK92j
         DuBTPj+rdXIrbk+lJzoO7jVCNVXknieM+mOaDw1LF073lYMMVXWSQhkccL8lQDYFLkbk
         37OK6j4QDzlpZ0NPJl5oKJMnwm372+6IMDHAPxLkEaW6hLmfd2Ig7zB84QJvyphGVPSv
         y6jhBVYcy09xDL4E8I0/c/Addi+jPRs9iozsF0uPGNcysCfvoEjdD+FGpymaWRxOJ/bZ
         3pdw==
X-Forwarded-Encrypted: i=1; AL+hErH4NqYItrEDDN6vHXv4GGQhUsmT5JN/y5P4id65sShleVF9C/RY7Lx0LB3kpnRCF9XHItWHlnep3qzZkDM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/l4WCwdcmrhHezYMYy4pbXi+2b6sR9gEcAjQ6hj4lifWRCHC2K
	H0KtDAcfhSZLoAgVVHDkmZxjjlw0MU21lD3hD4fsTx6UbLFjQseRU2d7u/pCsZCW
X-Gm-Gg: AZFdTZfAi1qGhnu5tiHGULT/zJfDTLY3m7wvzRkVlYqeqxZGJI57mi1MXvUbn9K4dXc
	pqAuz2K+lyL7LMqAndYgEMACv8OSi3diwzddAhUCU8auFhVetUN5VW9DrE4Ir4iHhFWO1bPdy6m
	8eB4HtWzBHgt0YvXXqYkyhm1qOOXSk6mkEb5ha339AnpLqPlHDMhcSasAjbG3v2ogc79Vkk71M3
	9aiqVx1tnYldRgO51Z6X6FsfzW/cQDEtgQ9LZUwP4lYDhpHLol0Ymj39DWHu/QcM6q1++mfhM2z
	nvuHooG2xsGH+DrTpzYCBiB+lV6wCFF+AtHVSQMbrOimDHKyOS9zx9JP6TFJC+HKhtezHU+EQIA
	E+tOuj4e8P3QzuwVwrL0Rh2KpiCsvj9rdFBFHoUarru1y/mpXx6kIEaZCLmSNV9KQc4+qAOKEFB
	CDg210Esz2y36wEj6oxElcJHSwwPsVFle8IkyQCV8fPa05siPbjYymgeurmV/UB06ukPuohCsEV
	UwzMy4NfvssOL63MF7N0kKa19C5Je5WFLTU2AKVG5ySItRSSa0IjL10TYH6DfJ2E4CVFurYha9b
	T2h1LqUG9KwuS+wxnXKxjM/faLfwpnL1gtd4PSmRH4PiEHPeS644neec63PIxz9Xo3WNFamFSz6
	sG8k6NSmKwA0d+qmXUCCoMrrfUN2ROMdUcyi5mYP1w/aTJjEz2gfKxUo/4caFhn59MoJnwI9ANx
	bz1XoepqehlQbswHWe8algKL9opGKLlg4bE2H0oKDfs4vb12mCRcYw25d28CV6L+zoHlS9aE3A8
	MRzmEpxUYhCqe/YUw==
X-Received: by 2002:a05:600c:8907:b0:4bb:6de4:2f7c with SMTP id 5b1f17b1804b1-4bbeb8d50d3mr135622495e9.20.1796598986642;
        Sun, 06 Dec 2026 15:16:26 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-6c6f-935b-8877-4967.rev.sfr.net. [2a02:8434:fda5:4201:6c6f:935b:8877:4967])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm242630585e9.11.2026.12.06.15.16.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:16:26 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] tools/bootconfig: Accept K and M buffer sizes in replay
Date: Mon,  7 Dec 2026 00:16:06 +0100
Message-ID: <c053d5e8bb34b785edca5dfad537c0e436971ade.1796598966.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796598966.git.edumucelli@gmail.com>
References: <cover.1796598966.git.edumucelli@gmail.com>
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

The kernel initializes the tracing buffer with memparse(), which
accepts K, k, M and m as size suffixes. The replay script recognizes
only uppercase KB and MB. A bootconfig containing buffer_size = 64K
therefore fails in the script with an expr error.

Recognize K and M in either case, with or without a trailing B. Keep
the existing handling of sizes expressed in bytes.

Fixes: 7e66ef0046cc ("tools/bootconfig: Add a script to generate ftrace shell-command from bootconfig")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
 tools/bootconfig/scripts/bconf2ftrace.sh | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/tools/bootconfig/scripts/bconf2ftrace.sh b/tools/bootconfig/scripts/bconf2ftrace.sh
index 3df9ca78c51c5d..bf90bc8b2cd7e3 100755
--- a/tools/bootconfig/scripts/bconf2ftrace.sh
+++ b/tools/bootconfig/scripts/bconf2ftrace.sh
@@ -231,14 +231,14 @@ setup_events() { # prefix("ftrace" or "ftrace.instance.INSTANCE") [instance]
 	fi
 }
 
-size2kb() { # size[KB|MB]
-	case $1 in
-	*KB)
-		echo ${1%KB};;
-	*MB)
-		expr ${1%MB} \* 1024;;
+size2kb() { # size in bytes, kilobytes or megabytes
+	case "$1" in
+	*[kK]|*[kK][bB])
+		echo "${1%[kK]*}";;
+	*[mM]|*[mM][bB])
+		expr "${1%[mM]*}" \* 1024;;
 	*)
-		expr $1 / 1024 ;;
+		expr "$1" / 1024 ;;
 	esac
 }
 
-- 
2.53.0

