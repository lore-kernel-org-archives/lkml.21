Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181418;
	b=DwWiq76QIzCPyz3MBcgVYjQstiUUlTqBKlEFb4/1BMW+NTBtNxXkg9yv+qoONVkKC12Y
	 kE2tLVlNsGQwRUiZ6ixNyZ8ziNYTkzw3/3U4aPfIWcAbvF/NLQr+ZYnfcFXlaN9YIOzLF
	 y/3WtqMqK6va/h3GjJlmWLzjSCLCdGmkFQxkSmeuzb/9D9WCBdCeXN138Z/P2/aIqRvVb
	 ZBmx1KKW5g+TyKq2mSwGB9zUbmaglLr+1mB2GID+1VoTOcwJSG8ExtGBNr7upP1EAD53H
	 8pBUNh/aDitJ6YUK6mbbwtsUH8oNyUcNOYrJCz7vATf8iMqbCKT9di67kJWvjmQ5yqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ed3N9zyaXsZuSZ+s0kRI7YOE/OnX2663gR24hGK9AUg=;
	b=n1U4RyxpyYX7JZ3EIBBZ8WyVmmLKwfGpxhFNw4jOcmZ2LCRYAPBqsIKu6gXjrjQahLB3
	 yW18f+R9IhZOs/tvNB0rIfXCmy8Ql/Zz9VJPK0ATsBp61z/EQCHpdCsAPoz9PR7ApUR6q
	 TF9bNSE18rYOZijFle+GzUvnUygbxq0bGKv23AAw20RP3YbatMFBdrRMqX5aNLKmyKK7e
	 FbNVrT5gNSGPr2gQfpjSUiZ+pczBDa3LMYMaKKeJpbM0XAAZrMTzokhrvK+GgRCV6b913
	 B7lzKhLTVpIr5ktc6t3suWBXZQXP9ykL/jmP3V0ZOo/vrWB0nBQZZlNf1UuSb1XEsIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agW5jOyA;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CA3606A6B3
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CA3606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agW5jOyA
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so7539626f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181417; x=1796786217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ed3N9zyaXsZuSZ+s0kRI7YOE/OnX2663gR24hGK9AUg=;
        b=agW5jOyAiC/Qx7mRfLyj7SMGO/4jS/9ysOwNZtTCP3oNex0GCeT9c7LzOjpgZGtRga
         7TOuxPGjWchGUN7wfc8MzV7KMv50fQvqsfue2ASJXn2uVO3D8UP1T9Oz6aEPP42/e6l7
         Xb7ebinYEnM7oqUIbyofgWkPg1ebe8s6hABxvVsJW5CXSXl1CAqDH4A7DODMn5LX8IFa
         lsY3Kn4SzjPv1N8eJHe7JlFWFJrORJU5JjVKeC6lE8bd3OXV4+SPAEca6DeviAZeaPIW
         3b/c9JeveZI7NEh/nypdoPXLYj9GxejaRK+iPF255tF1oHtHKYYE0k6wl8PloLxpR2zX
         h40Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181417; x=1796786217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ed3N9zyaXsZuSZ+s0kRI7YOE/OnX2663gR24hGK9AUg=;
        b=O+atrELXPoyUq2Un+bgYBB69TIHctODHl3NlA4GPhnqex/MR7v8GA+VrKamMk1Bo8K
         1PvchaeClR0BxRP4aUXrmhgNvmFf9MKDuMOhvczihlGj4qygmnorhAone+8f/01YZ4C5
         PHjEqjlu0P+HtRwfp68KyTUlnCh9s/2kbBs1SCzy+Laxw2u87EJNnr9RtxqNabO0N1g3
         K663lRg4MaNy5Arafv5vH+bNdeCaaaZzaypiwCTgjUlfcEGHC191T4PlhnoZlnrN34D4
         +s+NkPimAjj/1pKNf73RtgnFli0XHhqTW0AC9aexYMo/a0590A+TUcJ1HRt6ehgg1Jo6
         XK1Q==
X-Gm-Message-State: APuU4Z9yUfTAu1GTiRdDltsk9rZsJ0vQN7rhGwlDq3oLcfy90zw7wxlv
	yG1dTCBKQuu1cQ5ckLQeqqckV6xcvP2/la1/QnomkPa6OqeunVy0yEAsCP2EpavAbnhvO30U
X-Gm-Gg: AZFdTZcRA3FKdqWK9jINY0bAMSvvYjGy/hycQi72IeY4otVvH3mNjax3YDh5fXn7tAM
	jZNPpOGu22WOb37D04+hTncAOVmMTY5yZ6nDm9enjIhm5/PlU2qm0+/gFneFt9Od34MOXW/e18Z
	yNVSQZuEx5bWXB+uOIreq33yMtkmZrP0TWen1ZrBG64yXCwtLm/uFbIu2fumQYiEaL1IUdLZeA+
	/kZ0aGDT2z1u0HZZfrxlgrYO3FlqzTGgLTsrP3H98tnp7qMPLa1bM8vqhLfYrOSbCqfo12e7RtX
	jCJkQv28IZLPSutedXb3av89V9Kop6i4yg2gx1syZYxph0Jqnh5YxHBa3q8XUN3z7yJPR4rlyH2
	hP62UNF8Rb+xsLDthaqoUYTlrFpL+h80AfY4JQWxnZhtgqNs8iS5dbS5x2/sjHsikQwmMvZ7qbQ
	xBHX1t5jefo/QNxwUBoZ2xFhJ3TbC0Qu7LLEr+H0W2N2EMQsFNelMbTZz5puGF39PgCKE3tYpQD
	Gl7Kzx3tYVO3MAKLhUjDQztXGs8dsuAiakuarixSH8x1c3hqjfOR+JC9Y326dph59NqyYfdApdb
	KOnV5n30WIQQ49czt/ZS5myihx9+iRSUg2/Axg==
X-Received: by 2002:a05:6000:2288:b0:4ab:1d39:92cb with SMTP id ffacd0b85a97d-4abab6de737mr70550861f8f.2.1796181416596;
        Tue, 01 Dec 2026 19:16:56 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:55 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org
Subject: [RFC PATCH v2 02/13] mtd: mtdswap: Initialise mtdswap_ops with a page size variable
Date: Wed,  2 Dec 2026 03:16:23 +0000
Message-ID: <20261202031647.1690622-3-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a
compile-time constant, so it cannot be used in the static initialiser
of mtdswap_ops, whose .blksize is PAGE_SIZE.

Define the structure with DEFINE_GLOBAL_PAGE_SIZE_VAR(), which
initialises it at boot when the page size is not fixed and is an
ordinary static initialiser otherwise.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/mtd/mtdswap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/mtdswap.c b/drivers/mtd/mtdswap.c
index 7b20e49d5a25..469902a4d397 100644
--- a/drivers/mtd/mtdswap.c
+++ b/drivers/mtd/mtdswap.c
@@ -1472,7 +1472,7 @@ static void mtdswap_remove_dev(struct mtd_blktrans_dev *dev)
 	kfree(d);
 }
 
-static struct mtd_blktrans_ops mtdswap_ops = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(struct mtd_blktrans_ops, mtdswap_ops, {
 	.name		= "mtdswap",
 	.major		= 0,
 	.part_bits	= 0,
@@ -1485,7 +1485,7 @@ static struct mtd_blktrans_ops mtdswap_ops = {
 	.add_mtd	= mtdswap_add_mtd,
 	.remove_dev	= mtdswap_remove_dev,
 	.owner		= THIS_MODULE,
-};
+});
 
 module_mtd_blktrans(mtdswap_ops);
 
