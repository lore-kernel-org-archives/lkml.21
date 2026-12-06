Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598986;
	b=MiJoP+IJNAjjOKy/TtApOXPbwqS4kVVd/Bd9cUsrh5gRO32ieEzTyS4KwkIQCQV86Bmu
	 /gY9j+MVsj659bODHToYLKR8fERa1OMlM4B+ma/8XVoOWT1xpaDg1WMWgmcs8d+ei22Nh
	 bhuNArbkpx2VdmPCQJK+YKn4W4KAyNJ03Fi1+AIRXCQfUuNLvY3S7sYYWvHoubhYFN/qR
	 euIzxp85S+Et+H2zPZ1LYO0q3dvu4RpHKPKnE6ZG8EYWkJ2Z8nNUxik0hoLWNtFhiRhv3
	 jFq8EOpESR30l17ADCPcWt+9LvehDm74hN+yeEJ0DFT+VPwiPytY7h1i/XzVanRV8FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HVju/QW8ud2NcszW10QUZFj5N9Jihk8bbEPQFavehzQ=;
	b=NXw5o0IDcZ09tt+j8BEft0YXoAWZi8ShMHSt3BCK0xrFScA4Ej5f28sS+9VhqAdoJKQT
	 h9cUbpIGm2SjwdWjq6B17viQDo5u6+YHjb/fEXq0SQdtCCeSnJ84BPUgnI3PAlh8/m72q
	 JVjbjuDqyt4d8Z/Z45HvjwuwCtZGGDIQMAMR1y4/4vTAUQlNhA3jaR8dXcB1GxbeW5+EM
	 4iOGO5fMCjXs/g3LCCbVrBo//7epgWY4+o12IMWQeRwVkKko2qkMijA3gcfKbQvzmFlNT
	 rXn21tJ6X4E1uRclMvUMoJivktqRMA+wve6eOyTwy/seYfujwuzpRm1bYYg70lZEw5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrntRIha;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FCA606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FCA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrntRIha
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so28727995e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796598984; x=1797203784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HVju/QW8ud2NcszW10QUZFj5N9Jihk8bbEPQFavehzQ=;
        b=yrntRIhaB+qu1ZcIX/7g/ItBRCXbW1djZ/8+gjdnro5ueP0+l/lkY4ORCksH3bwwz5
         UQcyU2EVzTD2y1EGI9opI/4UUtsKQncy0HK0+/pOFYbHmGF7Gav83MSd7T81doIz7xN+
         6JaNO8vsyXdRalDtA/sqyBpexeIfrUyK0x8UokTI1DyldlUyqLEq7AHRpqhM/RM9CzKw
         oXpxBZBW65TxEUVnYCVTW3JaXSfXJ2OWkojy7xqBZMjfu70VTgxXaYsCQ8n51oYVFzfX
         SyvKWjf063vZCP9AJ5eqAUWtIJe8TOYPhofURt+vz4ibvP4orIZdNA5UhDR6wznUzEr0
         XvnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598984; x=1797203784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HVju/QW8ud2NcszW10QUZFj5N9Jihk8bbEPQFavehzQ=;
        b=CyXNj9kDoHXRJKvAaYya9GAvRPw6el2U3x5/xwYAKTzIBGWrUae+j+OP9F9PTEquF7
         Tm3ws3QCvxHt3EAcriL8ZU5kK4IXcXgSyHu00ddD85gb1b9MG/Hibtt/rQPkJtcJO1Al
         dVXF3t5IYqz7VboOPTihaAC+rwUk7Di45c6bfc8JokUs+XMbIf7bfCyQpfxtudYkaSvf
         13hmnvtpnZKnG3xjMDFUKEsVB041ci7/79NlAzynh4QPJwzqMHFiyCBGejbzsmeaDF+J
         +lMBaihb+G2W6rQfaiLcervFZFQYNFYNkTL+rs/YadREpWYq2O0EibvDdNCf32Bc8lu5
         6e6g==
X-Forwarded-Encrypted: i=1; AL+hErEcsjhpThXh6VRpbqJgpvl97nK3F2nPdnsiOZtPMjdKcHz65R4iJIlecwWTnk/oD5XQq29dAO48t5j/zVI=@vger.kernel.org
X-Gm-Message-State: APuU4Z99ivZzOJ25tQ33oLmG62LizGrVaWedQTQoFVLwd+mgfMQIzpGV
	XCJD8wvPH+u85AnH7QcvXne6QWlEAhdUkcokuCg9lMLZmYikTMb0UHgvM70EZtQ0
X-Gm-Gg: AZFdTZd2dkPU+jSjkiTkArduDksg0EPnNPQzkLD+fbtM7WYYDANZnv7BmeCX0jeVJPF
	ymIRFC1C9+A+eB3jc/stIXotRfRv01hUpdrUfCfOwSfL7SkeTaJGe7PN8kuBs6gmTF5q8O0gM/V
	F6Y7M/WQaRue1tU7h9XaTYJH/Ljnhvd7jjZsYLTJaRiJvGiPuYFvhOmJn6MZ4htHvH0kTDsKOeM
	VbhR7omsEpdmDqFtPP4zGcKEVvP8GY2LYwqMPJ6mgumtLstX8VXA8OY4ilUlNILtYHSzGfwsR4T
	o9k4R7Y13FPNKqN48r+qE7BwIqLgxff9ZoErvapFY4g9Noh1YTG3mnOStqAcqAGT9uldYnVQEVl
	L+WnI0V4py+GwAPCq+LalN9efhfWCOPaXYZuQpRwhzRMw96apIcs5w7sofMLjnDQh1O+9GDe0eu
	M9fOhAQZ0tD/VXWszBgKpsagkCEcGUMtb5q2KsppTPtmjK4Q9sXhVMGj0tpVwPENp+nmUOvu/xx
	/5+WGupy9hOFlqgSYV+21i+D9pBD2AFG6jKwZ83VQHHwqo2293qogVEzkpY5h2RJQI6KCeAavj5
	S2YwSe1FRwACt4V9VYgb+ytq/OeeAepS9h8qwwzUY7c46ffgI/tJt/gXQrGQTHnR7oPpe7b+ogR
	+f+Izo5ULZpelwzr5wgDhx/nOmze41O0/55sFfoxpKODRV5Qk+fb52cGf81ICwPni6F64Lasuuc
	3IacN8Mpn6rDvPsRby68q0wdf0/UWqsH33GWLsmlHjTfTzNGkIfTn4YzShF0hyEZ33xcHiuT5VD
	2/P1giFVRoq6+R0BQ==
X-Received: by 2002:a05:600c:3b0d:b0:4bb:d92a:6d9a with SMTP id 5b1f17b1804b1-4bbeb84ccd0mr169813845e9.10.1796598983927;
        Sun, 06 Dec 2026 15:16:23 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-6c6f-935b-8877-4967.rev.sfr.net. [2a02:8434:fda5:4201:6c6f:935b:8877:4967])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm242630585e9.11.2026.12.06.15.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:16:23 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] tools/bootconfig: Honor the value limit in tracing script lookups
Date: Mon,  7 Dec 2026 00:16:05 +0100
Message-ID: <8104dd44b815e26ff9d3835608351947dd9dfa06.1796598966.git.edumucelli@gmail.com>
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

The second argument to xbc_get_val() is a limit on the values returned.
Passing it to xargs -L sets the number of input lines per invocation
instead. GNU xargs also warns that -L and -n are mutually exclusive and
ignores -L, so scalar lookups can return multiple values.

Keep one parsed value per output line and apply the limit to those
lines while preserving empty values and reporting parse failures.
Lookups without a limit still return the full array.

Fixes: 7e66ef0046cc ("tools/bootconfig: Add a script to generate ftrace shell-command from bootconfig")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
 tools/bootconfig/scripts/xbc.sh | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/tools/bootconfig/scripts/xbc.sh b/tools/bootconfig/scripts/xbc.sh
index 16ee590661b4c0..44f0c7beed93c8 100644
--- a/tools/bootconfig/scripts/xbc.sh
+++ b/tools/bootconfig/scripts/xbc.sh
@@ -32,13 +32,21 @@ nr_args() { # args
 	echo $#
 }
 
-xbc_get_val() { # key [maxnum]
-	if [ "$2" ]; then
-		MAXOPT="-L $2"
-	fi
+xbc_read_values() { # key
 	awk -v key="$1" '$1 == key && $2 == "="' "$XBC_TMPFILE" | cut -d= -f2- | \
 		sed -e 's/", /" /g' -e "s/',/' /g" | \
-		xargs $MAXOPT -n 1 echo
+		xargs -n 1 echo
+}
+
+xbc_get_val() { # key [maxnum]
+	if [ -z "$2" ]; then
+		xbc_read_values "$1"
+		return
+	fi
+
+	# Keep trailing newlines, which may represent empty array elements.
+	__values=$(xbc_read_values "$1" && printf .) || return
+	printf '%s' "${__values%.}" | head -n "$2"
 }
 
 xbc_has_key() { # key
-- 
2.53.0

