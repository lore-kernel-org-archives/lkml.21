Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025186;
	b=clEorl/YeQ9BBHqETavVyAULOYqR+B4KJSn+NewlmBIE225MMz3c3UtrMos9Zb+3o3Yh
	 +ycRPGQCztM5gRBzGiucAXDdUgyPMLbFkMomHs2VO65fox27s9WjfSNQPUOXd6AYQIjUu
	 T+8JWsdodUXAwhOnDSIidHeEsN0o62crIV4bibGwcJWuEY8D4V8qn1OAeG1jLxxs8YZj5
	 2TMLd/Th8YYIPJ0apsBWJYwp6FGGWSeBdB9tYQ1T7CoaLGUc3qk5VLy+FHhDJ3+YxOI3P
	 OOWSgVpuecfTfnG+h/mWlUelGQPFlhkwCz8e2KBLWy36JnTYIqXsLewDzszOb855bNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ASwxxkx6sZg04oOd0FlEM8FLK+9kDQzMJ+woptbTOVM=;
	b=rRdSgNUWKD9bH0G2qyUjdw+//8h+gXx3NXME2ONyUsHZU3vSHFDmvDUfikrw5QORFtid
	 c/YftumrcnoOe/FLu01Wh9sk1lK92yfNEfkynKuKc56h8nN3W2SXkGPyrbHu05nI5yjmj
	 ysWcEnyxRdPHqvqUVaVZyZldK9TOogQ74FAyVnMUYgn6dKB61R+M2GBipjqSRU9sgqKK5
	 +acnYHIa4q4FSZaez9uK9JuWBJtD6pvtsD0WDxwKO5o6RBPI28AIhuKtIs8juNrrFGbQs
	 EYnpVZU6fRPGn36GDfe9L6J9sBa0bA8VBbevLSrLTiWFN5F/ssfeEzjJLC9eeNgqz8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b0f/bZtr";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3F3606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD3F3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b0f/bZtr
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc751eddf25so6204429a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025185; x=1796629985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ASwxxkx6sZg04oOd0FlEM8FLK+9kDQzMJ+woptbTOVM=;
        b=b0f/bZtrnYBCr10g8KEpsTYKqKMX6ExZZDZE6zfPTaXXL6Y0OOjM/9NYJv8FfYh/fc
         02yDzalRdGKxcGhD2TTYXXDZZE9C9aZ5dGQ+bkjOFV0enUAT6v35mj/xx9HtjvSfZYJL
         hEiZ6wxe8edKAM3XDzjLLjKBr5wFSQkY63HVg0N5jVj7B1uCVieR/nE3bBhLPTUsC/MJ
         Lf0ECCs1xuUWHpgXxXREyprlKoYJbB025bVYC9RfxMvN26JuIdcvnwC67cxegcr4cIaz
         Qk/hQgdG4BA0m7fUwG+glWfdQoKaFID4f4iPmq270Ff8nWbq3d7p6dmVuzngCGKaT2t5
         xxPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025185; x=1796629985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ASwxxkx6sZg04oOd0FlEM8FLK+9kDQzMJ+woptbTOVM=;
        b=STfAE0j4OmB2pq64mHGKYW4Vv2QCmLhlnDkjfhLfJH64OPAalbibAsSyAsgizTmL3U
         M/aRKkjt4AiWefHGg/1FQ3P6JOZQGA6X0mrMGX3grw3l647Blr3U/8HUdSgSEL1tJIaa
         awLncIl/yNAOiJUlGMlgt8rajvIhWv4qQwUtZ21kWc6Q78butdUtqzHt4voI3P8pZlHm
         zV7oT0OGj5wIC3k00Px1bQM9uB6dNdTaeccZemMMweHSOXU3qoZKycJjb0ragAfndUHj
         +yHYCkFlHxpxL4jxE2ckB4gJoCLzodJi25x7/NTFJL14T/qC5hAkaU9b3ApiwvQ/4kdG
         OUGw==
X-Forwarded-Encrypted: i=1; AL+hErGiKZRVe5sm+dpJxoP2W5iwPUcgWiHt77EC7PjoOxjYxN4/iNi7huxwCZMlVqFKyFAVtdfpSZjm5AVTPjs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JRPsh91WK69rlNh5trGnjOj/q6g6zb/XEW5ENPNH44IeC9kRo
	TmsAUpROJJCzUcO8AIKGXOuJ9drp329OQn9RPFhcfxUNmZrHS+ITH8FS
X-Gm-Gg: AZFdTZeUiummgnIKlnlOql5BhDAxC7KZv5ijvRkZilK1BseB9F3NOJEP9hbvUgIMNRm
	gF3oW/2kT0SKFmKigQiiAS2y/NB5GnOb3G7y8D2Fy1mvrB75L5BA5rZ2zPsB9XgagHVZWGcpp9r
	PVq1AFNohs741GcUQllGkdRoiOrnUTFO23ZUbW0KD8Rl+3+uw5kYjURuxvzUFnkuFbmneC2rZ3W
	VDJJFR808ztGQgLyl+8DYZsF/u0sJ+6IN7qcluPsLBdFMrrcJMCqQlJYm9rTGEaktS4+/tG1LcE
	TYud8pm83bCPKearF0L3JgN99pwyAYhc/y7lU10tn5pXPAy1RL3TSzrcaH9HugratfxueCNorLM
	8D4s/hCaVXbgFzFdmbEvyiE7ABuejHGjX/vTYQDk5tVxhPRse4qD4YxLxwfT+lAyHgpB20Xr6FX
	/DqdQ48hxWVk71McfR9/rMj+ijAnF+q8zBnuAhC4slgUey40GbxbOdsvTxrO6Td8aO8hfObHGLs
	/D47DDdysPo+XvdO9A6K+llhndt/FInKqDqb8zV3JnwinBrZI6UYwv6S0e4QmlpWmBwrgGjPviP
	4c0IHL3FZWeaPZplU3ojhkATn0+cT888m9HC2lZ2TMAjPxvk3uBzlTnmiPk3i7dNVDPUb1D/Ta4
	DYEEhO27eI5T8
X-Received: by 2002:a17:90b:2e47:b0:3b4:a63:d56d with SMTP id 98e67ed59e1d1-3b41c7e119bmr32997889a91.1.1796025185177;
        Sun, 29 Nov 2026 23:53:05 -0800 (PST)
Received: from localhost.localdomain ([2001:d08:2217:b3e3:b06a:f264:36d2:5fea])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40a878d50sm54153698a91.11.2026.11.29.23.53.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:53:04 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] scripts/config: print string values literally with --state
Date: Mon, 30 Nov 2026 15:52:49 +0800
Message-ID: <acf1744a2e482ab80edb9c7dd1d92ba00830ca1e.1796024119.git.syauqicode@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796024119.git.syauqicode@gmail.com>
References: <cover.1796024119.git.syauqicode@gmail.com>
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

With CONFIG_LOCALVERSION="-n", querying --state LOCALVERSION exits
successfully without printing any bytes. Bash's echo interprets the
decoded string as an option. Values such as "-e" yield only a newline.

Use printf with a fixed format so that each query produces the value
followed by a newline, including when multiple queries are chained.

Fixes: d6686da814c8 ("scripts/config: properly report and set string options")
Signed-off-by: Daniel Syauqi <syauqicode@gmail.com>
---
 scripts/config | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/config b/scripts/config
index ba66b681d..143dae061 100755
--- a/scripts/config
+++ b/scripts/config
@@ -214,7 +214,7 @@ while [ "$1" != "" ] ; do
 				V="${V/%\"/}"
 				V="${V//\\\"/\"}"
 				V="${V//\\\\/\\}"
-				echo "${V}"
+				printf '%s\n' "$V"
 			fi
 		fi
 		;;
