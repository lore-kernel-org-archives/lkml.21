Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785782;
	b=tZp4LQHc4g0iBTTe0nnG1H9aVxJc0dqxP+7e/w5zGYbvRGtIzRKzOROZt3L7ges0yqKy
	 2brHDxBfBNTy5t3qSWhV4WpURMgzpVQzvuBsdCZx+C9nW2FDuv4moJKFOVYW4yEg+4AcI
	 t2uT5sPOaYDzhlvYWEhKBBSgBvKS0/06AZl5ei+mGI/jbDNTr5lwLa/iUzSjYUb4QMcl0
	 Vw3kN3jeyfe+SQeEiNTGDlhOYlARIuzboIg1qDqsDSKwlOZsL9SBUuIU93Tsob/L+V7+2
	 zb4OZuza31NTeiQTMn/bbgeq6c4dhzT3gkFVFDQz1Wk7sPi4IaQuL1q/w7d5AMWq52A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWjyGiQPGcuRdY5h3aljqM37Hl/QlgdApzdINraPmRw=;
	b=J53AOqMTiq+aRUlS7Si8S2n71rbGKoeEw/+EahQLJL3r7Cla5i5Z5mY4pSwIw9lqpjQw
	 Mz/1uphYbU06qDry7qxkAN6PHA1Xtkd5s41KQQRsPbEjS+4jMmRKK8yc6rqtnrpIKaU8C
	 9S1PafvIk3z1IBblTikn4XOFm6jtB2lcYayv068IrtG68kHOrnihUCm6C7w4MmnsvKVlr
	 HZy/8NNoE5ULGk829aheBD/9LK/23v165zMD9QwtVXPurstekwtOQXa7zZSuk4B6a2vBt
	 7bDyalTMW17e2aBUMnH7YCeixhi6RZRghHXzagzDkcti6MH9IxcjBnhu+TM9wCQlppA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuNe8n1M;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E15606A337
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E15606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuNe8n1M
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso7992765c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797785781; x=1798390581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWjyGiQPGcuRdY5h3aljqM37Hl/QlgdApzdINraPmRw=;
        b=cuNe8n1M6U+WaiglehSRdcJBiCch4U46FP8PZ4MUV/KeDfVaHJmdmV5VMogzgoXUuR
         IWvUQTH4/3/G0Gxdsue9HBqnDohbSKlBE922vTjv4LzDpbwoNPoxtxDmY0OVbUn3S8zQ
         zbYrSSwTPo/BtD87nbDM+mYm9uHLVR2DxnTXRPoxhZInZeg+Zpg6EJ3QUH0uSmjF6dJ/
         MMTosEfXmSmsL8VODb8uqW6ujpUry2Qmo4BSUACKXTu7I/c3om4AOMy3yDqpOlKThpsH
         QQUFZhkkxPoE1LJNsgGJN/VLREih4p3iCdL381KU/6zGkEM1S+vEmOKktRu3vGslqumV
         tcOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785781; x=1798390581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWjyGiQPGcuRdY5h3aljqM37Hl/QlgdApzdINraPmRw=;
        b=C7R09xueReXkkHVCrGHrfEXtYTjr3H6veQet+VgSW40GTAcJHOWORJ1H0nf69dxD//
         CZ1Od8+1fgwflk89SuULBpwz4C+7Pmuz8FRCT0NpqYKsjGJ3K3GJcWYASPYbWEw1n/SF
         X67fmWNDqRqaZEAJjYvwMcOMAlSRAV8cAX8JlI7wqKbHGLEuyG+TEXv9uzqBVVrbNjNz
         NmDv4wXyX2TmxDvIdiRpJ3O0EYucJR3lwkYBJQCztXU4wqjfIn0Ndp6K1odNnrSTJP5x
         KHLIoKWfR2wo9qhrgv/wlSSB8OOWqVohl8hcxATRCzzzGiygFV+xIDudohY++TPSBckh
         LWtA==
X-Forwarded-Encrypted: i=1; AL+hErHLTdWrFQAY2cYfI55lbmnE7V5zeJeZmqvSENUTlqpbqLKdUJq9G83uIQjHQ2VzJFaGVGanJrLMz++YY18=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5XOt/zRmQGvlx+Q4bKBVwUZct7O1QN+UHyOzPi5VlGVTvqEL8
	TNPQ96HUpcj6ZQ2Exnga5QsWEb3TsHUR6qW8j11BV2cUZDBM3yXYIgJMp3Rh4A==
X-Gm-Gg: AZFdTZeT18jE6Ps9hyQpXes3L16TaETY5T1YlhDOHxkU1+BaDG3iVOuyP4AFiB/71jM
	m5KwentAEnldjvw/x0YljuDcMSLTujW/bZsxSNoE+pVcmZfBxT0EG4b/StatyTe9IgjZccGWsR5
	5tAVim2kSwDNBkrEBc4jxupzurByJK+YkBRvJP2ympL9zrbO3sMRFfXCoEFd3eqEsJ/mfRI5LI/
	ifV9BXGSKqyozzM62zUrw33L0TlmaotILw7fBSPzOUpuGqpocQB9MQfyBE2jQkhhT5tBV1SxjkK
	Y5As1VYMz87G+/VP42GdOLA98UqE84LWD0uYS5u836lYLiGVp0fKYSdf90FPVCrsXJrDARrp+vF
	z9lWa7eIhA7AG6aT4/b97QxXCFow2FnsdIBz9d7ImSla8kKKwqiVBVc0eMuzpBKoLKO/l6koALs
	ip+n6lLgWDKJsB7w/Afo6ukZ/dx83c1KMrsJZ03reCjWsXOxEnxnNtAL0lleZGM6s50DwsvjtuH
	nsoJieU97h2I4qChwUdS4ZaYV7wPavg3y1i142phZYGbrZ+Oqtub35fFBe6wu5KZcVd9WrtKaU+
	LBEbtP1jfVwRF6t7NtSgtU69A/qRsg==
X-Received: by 2002:a05:701a:814d:10b0:1bb:388e:31be with SMTP id a92af1059eb24-1c14e5f568bmr4730826c88.7.1797785781553;
        Sun, 20 Dec 2026 08:56:21 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm16516250c88.14.2026.12.20.08.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:56:20 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: geert@linux-m68k.org,
	kaloz@kernel.org,
	tsbogend@alpha.franken.de,
	Florian Fainelli <f.fainelli@gmail.com>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 2/3] MIPS: Use the generic compat signal set definitions
Date: Sun, 20 Dec 2026 08:54:35 -0800
Message-ID: <20261220165444.2601479-3-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220165444.2601479-1-f.fainelli@gmail.com>
References: <20261220165444.2601479-1-f.fainelli@gmail.com>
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

The generic compat header takes the number of signals from _NSIG,
which is 128 on MIPS. It also uses a 32-bit word for the signal
mask, just as MIPS does.

Drop the local definitions of _COMPAT_NSIG, _COMPAT_NSIG_BPW and
compat_sigset_word. The o32 and n32 signal masks still consist of
four 32-bit words.

OpenAI Codex assisted with the conversion, testing and commit message.
---
 arch/mips/include/asm/compat.h | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/arch/mips/include/asm/compat.h b/arch/mips/include/asm/compat.h
index ec01dc000a41..7e0a9e848ce0 100644
--- a/arch/mips/include/asm/compat.h
+++ b/arch/mips/include/asm/compat.h
@@ -20,10 +20,6 @@ typedef __compat_gid_t	__compat_gid32_t;
 #define compat_statfs		compat_statfs
 #define compat_ipc64_perm	compat_ipc64_perm
 
-#define _COMPAT_NSIG		128		/* Don't ask !$@#% ...	*/
-#define _COMPAT_NSIG_BPW	32
-typedef u32		compat_sigset_word;
-
 #define COMPAT_RLIM_INFINITY	0x7fffffffUL
 
 #include <asm-generic/compat.h>
-- 
2.53.0

